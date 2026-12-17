begin;
create table public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 name text not null check(length(name) between 1 and 100),
 city text not null default '', category text not null default 'IT we web',
 profession text not null default 'Freelancer', skills text[] not null default '{}',
 hourly_rate numeric not null default 0 check(hourly_rate>=0), about text not null default ''
);
create table public.jobs (
 id uuid primary key default gen_random_uuid(), client_id uuid not null references public.profiles(id),
 title text not null check(length(title) between 1 and 100), category text not null,
 budget numeric not null check(budget>0 and budget<=1000000), days integer not null check(days between 1 and 365),
 description text not null check(length(description) between 1 and 1500),
 status text not null default 'open' check(status in ('open','progress','done','closed')),
 created_at timestamptz not null default now()
);
create table public.proposals (
 id uuid primary key default gen_random_uuid(), job_id uuid not null references public.jobs(id) on delete cascade,
 freelancer_id uuid not null references public.profiles(id), price numeric not null check(price>0 and price<=1000000),
 days integer not null check(days between 1 and 365), message text not null check(length(message) between 1 and 1000),
 state text not null default 'pending' check(state in ('pending','accepted','rejected')),
 created_at timestamptz not null default now(), unique(job_id,freelancer_id)
);
create unique index proposal_accepted_once on public.proposals(job_id) where state='accepted';
create table public.services (
 id uuid primary key default gen_random_uuid(), freelancer_id uuid not null references public.profiles(id),
 title text not null check(length(title) between 1 and 100), category text not null,
 price numeric not null check(price>0 and price<=1000000), days integer not null check(days between 1 and 365),
 description text not null check(length(description) between 1 and 1500), created_at timestamptz not null default now()
);
create table public.messages (
 id uuid primary key default gen_random_uuid(), sender_id uuid not null references public.profiles(id),
 receiver_id uuid not null references public.profiles(id), body text not null check(length(body) between 1 and 1000),
 created_at timestamptz not null default now(), check(sender_id<>receiver_id)
);
create table public.reviews (
 id uuid primary key default gen_random_uuid(), job_id uuid unique not null references public.jobs(id),
 client_id uuid not null references public.profiles(id), freelancer_id uuid not null references public.profiles(id),
 rating integer not null check(rating between 1 and 5), review text not null default '' check(length(review)<=1000),
 created_at timestamptz not null default now()
);
create index jobs_status_created on public.jobs(status,created_at desc);
create index proposals_freelancer on public.proposals(freelancer_id);
create index messages_sender on public.messages(sender_id,created_at);
create index messages_receiver on public.messages(receiver_id,created_at);
create function public.new_profile() returns trigger language plpgsql security definer set search_path='' as $$
begin
 insert into public.profiles(id,name) values(new.id,coalesce(nullif(left(new.raw_user_meta_data->>'name',100),''),'Täze ulanyjy'));
 return new;
end;$$;
create trigger auth_new_profile after insert on auth.users for each row execute function public.new_profile();
alter table public.profiles enable row level security;
alter table public.jobs enable row level security;
alter table public.proposals enable row level security;
alter table public.services enable row level security;
alter table public.messages enable row level security;
alter table public.reviews enable row level security;
-- Açyk katalog; hususy maglumatlar, e-poçta we parollar bu tablisalarda ýok.
create policy profiles_read on public.profiles for select using(true);
create policy profiles_edit on public.profiles for update to authenticated using(auth.uid()=id) with check(auth.uid()=id);
create policy services_read on public.services for select using(true);
create policy services_insert on public.services for insert to authenticated with check(auth.uid()=freelancer_id);
create policy jobs_read on public.jobs for select using(status='open' or auth.uid()=client_id);
-- Teklip beren hünärmen öz işini hem görüp bilmeli. Recursive RLS-den gaça durmak üçin çäkli helper.
create function public.is_job_participant(p_job uuid) returns boolean language sql stable security definer set search_path='' as $$
 select exists(select 1 from public.proposals where job_id=p_job and freelancer_id=auth.uid());
$$;
revoke all on function public.is_job_participant(uuid) from public;
grant execute on function public.is_job_participant(uuid) to anon,authenticated;
create policy jobs_participant_read on public.jobs for select to authenticated using(public.is_job_participant(id));
create policy jobs_insert on public.jobs for insert to authenticated with check(auth.uid()=client_id and status='open');
create policy proposals_read on public.proposals for select to authenticated using(freelancer_id=auth.uid() or exists(select 1 from public.jobs j where j.id=job_id and j.client_id=auth.uid()));
create policy proposals_insert on public.proposals for insert to authenticated with check(freelancer_id=auth.uid() and state='pending' and exists(select 1 from public.jobs j where j.id=job_id and j.status='open' and j.client_id<>auth.uid()));
create policy messages_read on public.messages for select to authenticated using(auth.uid()=sender_id or auth.uid()=receiver_id);
create policy messages_send on public.messages for insert to authenticated with check(auth.uid()=sender_id and sender_id<>receiver_id);
create policy reviews_read on public.reviews for select using(true);
-- Serwerdäki atomar amallar. Müşderiden gelen status ýa-da rol maglumatyna ynanma.
create function public.accept_proposal(p_job uuid,p_proposal uuid) returns void language plpgsql security definer set search_path='' as $$
declare j public.jobs%rowtype;
begin
 select * into j from public.jobs where id=p_job for update;
 if auth.uid() is null or j.id is null or j.client_id<>auth.uid() or j.status<>'open' then raise exception 'Ygtyýar ýok'; end if;
 if not exists(select 1 from public.proposals where id=p_proposal and job_id=p_job and state='pending') then raise exception 'Teklip tapylmady'; end if;
 update public.proposals set state=case when id=p_proposal then 'accepted' else 'rejected' end where job_id=p_job;
 update public.jobs set status='progress' where id=p_job;
end;$$;
create function public.change_job_status(p_job uuid,p_status text) returns void language plpgsql security definer set search_path='' as $$
begin
 if auth.uid() is null or p_status<>'closed' then raise exception 'Ygtyýar ýok'; end if;
 update public.jobs set status='closed' where id=p_job and client_id=auth.uid() and status='open';
 if not found then raise exception 'Sargyt ýapylyp bilinmedi'; end if;
end;$$;
create function public.order_service(p_service uuid) returns uuid language plpgsql security definer set search_path='' as $$
declare s public.services%rowtype; j uuid;
begin
 select * into s from public.services where id=p_service;
 if auth.uid() is null or s.id is null or s.freelancer_id=auth.uid() then raise exception 'Hyzmat sargyt edilip bilinmedi'; end if;
 insert into public.jobs(client_id,title,category,budget,days,description,status) values(auth.uid(),s.title,s.category,s.price,s.days,s.description,'progress') returning id into j;
 insert into public.proposals(job_id,freelancer_id,price,days,message,state) values(j,s.freelancer_id,s.price,s.days,'Katalogdan sargyt edildi','accepted');
 return j;
end;$$;
create function public.complete_job(p_job uuid,p_rating integer,p_review text) returns void language plpgsql security definer set search_path='' as $$
declare f uuid; j public.jobs%rowtype;
begin
 select * into j from public.jobs where id=p_job for update;
 if auth.uid() is null or j.id is null or j.client_id<>auth.uid() or j.status<>'progress' then raise exception 'Ygtyýar ýok'; end if;
 select freelancer_id into f from public.proposals where job_id=p_job and state='accepted';
 if f is null then raise exception 'Ýerine ýetiriji ýok'; end if;
 insert into public.reviews(job_id,client_id,freelancer_id,rating,review) values(p_job,auth.uid(),f,p_rating,coalesce(p_review,''));
 update public.jobs set status='done' where id=p_job;
end;$$;
revoke all on public.profiles,public.jobs,public.proposals,public.services,public.messages,public.reviews from anon,authenticated;
grant select on public.profiles,public.jobs,public.services,public.reviews to anon,authenticated;
grant select on public.proposals,public.messages to authenticated;
grant update(name,city,skills,about,category,profession,hourly_rate) on public.profiles to authenticated;
grant insert(client_id,title,category,budget,days,description) on public.jobs to authenticated;
grant insert(job_id,freelancer_id,price,days,message) on public.proposals to authenticated;
grant insert(freelancer_id,title,category,price,days,description) on public.services to authenticated;
grant insert(sender_id,receiver_id,body) on public.messages to authenticated;
revoke all on function public.accept_proposal(uuid,uuid),public.change_job_status(uuid,text),public.order_service(uuid),public.complete_job(uuid,integer,text),public.new_profile() from public,anon,authenticated;
grant execute on function public.accept_proposal(uuid,uuid),public.change_job_status(uuid,text),public.order_service(uuid),public.complete_job(uuid,integer,text) to authenticated;
-- Täze habarlar üçin Realtime. Täze Supabase taslamasynda işlediň.
alter publication supabase_realtime add table public.messages;
commit;
