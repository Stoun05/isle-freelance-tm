export type Workspace='public'|'customer'|'freelancer'|'admin'
export type Page='home'|'jobs'|'services'|'people'|'messages'|'customer'|'freelancer'|'admin'|'myJobs'|'incoming'|'customerProjects'|'myOffers'|'myServices'|'freelancerProjects'|'settings'
export type Nav=[Page,string,string]
const publicNav:Nav[]=[['home','⌂','Baş sahypa'],['jobs','▣','Sargytlar'],['services','◫','Hyzmatlar'],['people','♙','Hünärmenler']]
export const workspaceNames:Record<Workspace,string>={public:'Umumy bazar',customer:'Müşderi',freelancer:'Freelancer',admin:'Administrator'}
export const menus:Record<Workspace,Nav[]>={
 public:publicNav,
 customer:[['customer','▤','Müşderi kabineti'],['myJobs','▣','Meniň sargytlarym'],['incoming','▱','Gelen teklipler'],['customerProjects','◈','Meniň taslamalarym'],['services','◫','Hyzmatlar'],['people','♙','Hünärmenler'],['messages','✉','Habarlaşma'],['settings','⚙','Profil sazlamalary'],['home','⌂','Baş sahypa']],
 freelancer:[['freelancer','▤','Freelancer kabineti'],['jobs','▣','Iş gözlemek'],['myOffers','▱','Meniň tekliplerim'],['myServices','◫','Meniň hyzmatlarym'],['freelancerProjects','◈','Meniň taslamalarym'],['messages','✉','Habarlaşma'],['settings','⚙','Profil sazlamalary'],['home','⌂','Baş sahypa']],
 admin:[['admin','⚙','Dolandyryş paneli']]
}
export const actionRoles:Record<string,Workspace[]>={post:['customer'],offer:['freelancer'],service:['freelancer'],accept:['customer'],status:['customer','admin'],order:['customer'],review:['customer'],message:['customer','freelancer'],profile:['customer','freelancer'],moderate:['admin']}
export function canAct(role:Workspace,action:string){return actionRoles[action]?.includes(role)??false}
export function canEnter(role:Workspace,live:boolean,user:string|null,admin:boolean){return role==='public'||(!live||!!user)&&(role!=='admin'||(!live||admin))}
