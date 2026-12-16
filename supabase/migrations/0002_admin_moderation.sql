begin;
-- Administrator statusy diňe maglumat binýadynyň eýesi tarapyndan berilýär.
create table public.market_admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.market_admins enable row level security;
revoke all on public.market_admins from public,anon,authenticated;
create function public.is_market_admin() returns boolean language sql stable security definer set search_path='' as $$
 select exists(select 1 from public.market_admins where user_id=auth.uid());
$$;
revoke all on function public.is_market_admin() from public,anon,authenticated;
grant execute on function public.is_market_admin() to authenticated;
alter table public.profiles add column blocked boolean not null default false;
alter table public.services add column hidden boolean not null default false;
-- Profil "blocked" diňe katalogdan gizlemekdir, hasaby ýapmak däl.
create policy jobs_admin_read on public.jobs for select to authenticated using(public.is_market_admin());
drop policy services_read on public.services;
create policy services_public_read on public.services for select using(not hidden and exists(select 1 from public.profiles p where p.id=freelancer_id and not p.blocked));
create policy services_owner_read on public.services for select to authenticated using(freelancer_id=auth.uid() or public.is_market_admin());
create table public.moderation_log (
 id uuid primary key default gen_random_uuid(), admin_id uuid not null references auth.users(id),
 kind text not null, target_id uuid not null, flag boolean not null, created_at timestamptz not null default now()
);
alter table public.moderation_log enable row level security;
revoke all on public.moderation_log from public,anon,authenticated;
create function public.moderate_marketplace(p_kind text,p_id uuid,p_flag boolean) returns void language plpgsql security definer set search_path='' as $$
begin
 if auth.uid() is null or not public.is_market_admin() or p_flag is null then raise exception 'Ygtyýar ýok'; end if;
 case p_kind
 when 'job' then
  update public.jobs set status=case when p_flag then 'closed' else 'open' end where id=p_id and status in ('open','closed');
 when 'person' then update public.profiles set blocked=p_flag where id=p_id;
 when 'service' then update public.services set hidden=p_flag where id=p_id;
 else raise exception 'Nädogry amal';
 end case;
 if not found then raise exception 'Maglumat tapylmady'; end if;
 insert into public.moderation_log(admin_id,kind,target_id,flag) values(auth.uid(),p_kind,p_id,p_flag);
end;$$;
revoke all on function public.moderate_marketplace(text,uuid,boolean) from public,anon,authenticated;
grant execute on function public.moderate_marketplace(text,uuid,boolean) to authenticated;
-- Gizlenen hyzmaty göni API arkaly hem sargyt edip bolmaýar.
create or replace function public.order_service(p_service uuid) returns uuid language plpgsql security definer set search_path='' as $$
declare s public.services%rowtype; j uuid;
begin
 select * into s from public.services where id=p_service and not hidden for update;
 if auth.uid() is null or s.id is null or s.freelancer_id=auth.uid() or exists(select 1 from public.profiles where id=s.freelancer_id and blocked) then raise exception 'Hyzmat sargyt edilip bilinmedi'; end if;
 insert into public.jobs(client_id,title,category,budget,days,description,status) values(auth.uid(),s.title,s.category,s.price,s.days,s.description,'progress') returning id into j;
 insert into public.proposals(job_id,freelancer_id,price,days,message,state) values(j,s.freelancer_id,s.price,s.days,'Katalogdan sargyt edildi','accepted');
 return j;
end;$$;
commit;
