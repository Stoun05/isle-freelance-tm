import {test,expect} from 'vitest'
import {canAct,canEnter} from '../src/features/workspace'
test('admin is not a normal role in live mode',()=>{
 expect(canEnter('admin',true,null,false)).toBe(false)
 expect(canEnter('admin',true,'user',false)).toBe(false)
 expect(canEnter('admin',true,'admin',true)).toBe(true)
 expect(canEnter('admin',false,null,false)).toBe(true)
})
test('role actions are constrained',()=>{
 expect(canAct('customer','post')).toBe(true)
 expect(canAct('freelancer','post')).toBe(false)
 expect(canAct('customer','offer')).toBe(false)
 expect(canAct('freelancer','offer')).toBe(true)
 expect(canAct('admin','message')).toBe(false)
 expect(canAct('customer','moderate')).toBe(false)
 expect(canAct('admin','moderate')).toBe(true)
})
