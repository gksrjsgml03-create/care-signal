const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict')
let click,change
const root={addEventListener(k,fn){click=fn},querySelector(){return {focus(){}}}}
const ctx=vm.createContext({document:{querySelector:()=>root},window:{scrollTo(){},addEventListener(k,fn){change=fn}},location:{hash:''},history:{replaceState(){}}})
for(const f of ['content.js','app.js'])vm.runInContext(fs.readFileSync(f,'utf8'),ctx)
function press(action){
 const tag=root.innerHTML.split('<button').find(s=>s.startsWith(' ')&&s.includes('data-action="'+action+'"'))
 assert(tag&&!tag.split('>')[0].includes('disabled'),action)
 click({target:{closest:()=>({dataset:{action}})}})
 if(ctx.location.hash&&!ctx.location.hash.startsWith('#'))ctx.location.hash='#'+ctx.location.hash
 change()
}
function see(text){assert(root.innerHTML.includes(text),text)}
for(let i=0;i<4;i++){
 for(const action of ['q0','pick0','pick1','q1','pick3','q2','pick2','q3','pick'+i,'result'])press(action)
 see('비용이 걱정돼요');see('식사 준비와 집안일, 병원에 함께 가기')
 press('support');see('추천');press('s'+i);press('choose'+i);see('이렇게 말해 보세요')
 press('consult');see(vm.runInContext('services['+i+'][3]',ctx))
 press('done');press('reset');see('가상 사례로 체험하기')
}
for(const action of ['support','s0','s2','s3','choose3','demo','consult'])press(action)
see('지역 복지 안내 창구')
press('done');press('reset');press('sample');see('공부할 시간이 부족해요')
press('q0');press('pick0');press('pick1');see('disabled')
console.log('PASS: all four support paths, alternatives, sample, reset and validation')
