import data from './seed.json'
import type {Store} from '../types/index'
export const cats=[['IT we web','⌘'],['Dizaýn','✎'],['Ofis işleri','▤'],['Terjime','文'],['Wideo','▷'],['Marketing','◉']]
export const defaultStore=():Store=>structuredClone(data) as Store
const key='isle-v02-demo'
export function loadDemo():Store{try{return JSON.parse(localStorage.getItem(key)||'null')||defaultStore()}catch{return defaultStore()}}
export function saveDemo(s:Store){localStorage.setItem(key,JSON.stringify(s))}
export function selectOffer(s:Store,id:string,offer:string):Store{
  return {...s,jobs:s.jobs.map(j=>j.id===id&&j.owner&&j.status==='open'&&j.offers.some(o=>o.id===offer)?{...j,status:'progress',offers:j.offers.map(o=>({...o,state:o.id===offer?'accepted':'rejected'}))}:j)}
}
export const money=(n:number)=>n.toLocaleString('tk-TM')+' TMT'
export const initials=(n:string)=>n.split(' ').map(x=>x[0]).slice(0,2).join('').toUpperCase()
export const states={open:'Açyk',progress:'Işlenilýär',done:'Tamamlandy',closed:'Ýapyldy'}
