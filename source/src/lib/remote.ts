import {supabase} from './supabase'
import type {Store, Role, Offer, Job, Person, Service} from '../types/index'
function client(){if(!supabase)throw Error('Supabase sazlanmady.');return supabase}
function check<T>(r:{data:T;error:{message:string}|null}):T{if(r.error)throw Error(r.error.message);return r.data}
export async function remoteLoad(user:string|null,role:Role):Promise<Store>{
 const c=client();const [pr,jo,of,se,me]=await Promise.all([c.from('profiles').select('*'),c.from('jobs').select('*').order('created_at',{ascending:false}),user?c.from('proposals').select('*'):Promise.resolve({data:[],error:null}),c.from('services').select('*'),user?c.from('messages').select('*').order('created_at'):Promise.resolve({data:[],error:null})])
 const people:Person[]=(check(pr)??[]).map(p=>({id:p.id,name:p.name,cat:p.category,role:p.profession,city:p.city,skills:p.skills||[],rate:p.hourly_rate,rating:'Täze',reviews:0,about:p.about,blocked:p.blocked,mine:p.id===user}))
 const names=new Map(people.map(p=>[p.id,p.name]))
 const offers=check(of)??[]
 const jobs:Job[]=(check(jo)??[]).map(j=>({id:j.id,title:j.title,cat:j.category,price:j.budget,days:j.days,desc:j.description,client:names.get(j.client_id)||'Müşderi',owner:j.client_id===user,status:j.status,offers:offers.filter(o=>o.job_id===j.id).map((o):Offer=>({id:o.id,name:names.get(o.freelancer_id)||'Hünärmen',person:o.freelancer_id,price:o.price,days:o.days,msg:o.message,state:o.state,mine:o.freelancer_id===user}))}))
 const services:Service[]=(check(se)??[]).map(s=>({id:s.id,title:s.title,cat:s.category,person:s.freelancer_id,price:s.price,days:s.days,cover:'✎',desc:s.description,hidden:s.hidden,mine:s.freelancer_id===user}))
 const chats:Store['chats']={};for(const m of (check(me)??[])){const other=m.sender_id===user?m.receiver_id:m.sender_id;(chats[other]??=[]).push({from:m.sender_id===user?'me':'other',text:m.body})}
 const p=people.find(p=>p.id===user)
 return {jobs,people,services,chats,role,profile:p?{name:p.name,city:p.city,skills:p.skills.join(', '),about:p.about}:{name:'Myhman',city:'',skills:'',about:''}}
}
export async function remoteAction(action:string,data:Record<string,unknown>,user:string){ const c=client(); switch(action){
 case 'moderate':check(await c.rpc('moderate_marketplace',{p_kind:data.kind,p_id:data.id,p_flag:data.flag}));break;
 case 'post':check(await c.from('jobs').insert({client_id:user,title:data.title,category:data.cat,budget:data.price,days:data.days,description:data.desc}));break;
 case 'offer':check(await c.from('proposals').insert({job_id:data.id,freelancer_id:user,price:data.price,days:data.days,message:data.msg}));break;
 case 'accept':check(await c.rpc('accept_proposal',{p_job:data.id,p_proposal:data.offer}));break;
 case 'status':check(await c.rpc('change_job_status',{p_job:data.id,p_status:data.status}));break;
 case 'message':check(await c.from('messages').insert({sender_id:user,receiver_id:data.id,body:data.text}));break;
 case 'service':check(await c.from('services').insert({freelancer_id:user,title:data.title,category:data.cat,price:data.price,days:data.days,description:data.desc}));break;
 case 'profile':check(await c.from('profiles').update({name:data.name,city:data.city,skills:String(data.skills).split(',').map(s=>s.trim()).filter(Boolean),about:data.about}).eq('id',user));break;
 case 'order':check(await c.rpc('order_service',{p_service:data.id}));break;
 case 'review':check(await c.rpc('complete_job',{p_job:data.id,p_rating:Number(data.rating),p_review:data.review}));break;
 default: throw Error('Bu amal birikdirilen ulgamda entek elýeterli däl.')
 }}
