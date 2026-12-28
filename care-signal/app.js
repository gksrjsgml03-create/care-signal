const root=document.querySelector('#app')
const paths={
 home:'M3 10 12 3l9 7v10H15v-7H9v7H3Z',
 heart:'M12 21C-7 9 6-1 12 7 18-1 31 9 12 21Z',
 arrow:'M5 12H19m-6-6 6 6-6 6',right:'m9 6 6 6-6 6',back:'m15 6-6 6 6 6',
 search:'M18 10a7.5 7.5 0 1 1-15 0 7.5 7.5 0 1 1 15 0Zm-2 6 5 5',
 spark:'M10 4Q11 12 18 13Q11 14 10 22Q9 14 2 13Q9 12 10 4ZM19 2v6m-3-3h6',
 chat:'M5 17Q-2 4 12 3Q22 3 22 12Q21 21 10 20L4 22ZM8 11h.1m4 0h.1m4 0h.1',
 book:'M12 6Q8 3 2 5V19Q8 17 12 20Q16 17 22 19V5Q16 3 12 6V20',
 leaf:'M4 19Q0 6 20 3Q22 22 4 19Zm-1 2 11-11',
 wallet:'M20 8V4L4 6Q2 6 2 9V20H21V9H3m18 4h-6v4h6',
 check:'m5 12 5 5 9-10',list:'M8 5H4V21H20V5H16M8 3h8v5H8ZM8 12h8m-8 4h5',
 play:'M9 8v8l6-4ZM22 12a10 10 0 1 1-20 0 10 10 0 1 1 20 0'
}
const icon=k=>`<svg aria-hidden="true" viewBox="0 0 24 24"><path d="${paths[k]}"/></svg>`
const btn=(a,t,c='primary',attr='')=>`<button class="${c}" data-action="${a}" ${attr}>${t}</button>`
const row=(a,k,t,s,i=0)=>btn(a,`<i class="tone${i}">${icon(k)}</i><span>${t}<small>${s}</small></span>${icon('right')}`,'row')
const title=(h,p='')=>`<h1>${h}</h1><p>${p}</p>`
const panel=(t,c='')=>`<section class="box ${c}">${t}</section>`
let answers=questions.map(()=>[]), selected=null
const ready=()=>answers.every(a=>a.length)
const answer=i=>answers[i].map(n=>questions[i][1][n]).join(', ')
const target=()=>selected??answers[3][0]??2
const reset=()=>{answers=questions.map(()=>[]);selected=null}
const tabs=[['home','home','홈'],['support','search','지원 찾기'],['ai','spark','AI 번역기'],['consult','chat','상담']]
function home(){
 return `<section class="hero"><b>가족돌봄 청소년·청년</b><h1>가족을 돌보는 나,<br>어떤 도움을<br>받을 수 있을까?</h1><p>4가지 질문 · 약 1분</p></section>
 ${btn('q0', '내 돌봄 상황 알아보기 '+icon('arrow'))}
 ${btn(ready()?'result':'sample',icon(ready()?'list':'play')+(ready()?'내 결과 다시 보기':'가상 사례로 체험하기'),'link')}
 <h2>바로가기</h2>
 ${row('support','search','지원 찾기','필요한 도움과 문의처 알아보기')}
 ${row('ai','spark','AI 돌봄 번역기','내 상황을 상담 문장으로 바꾸기',1)}
 ${row('consult','chat','상담 단계','상담용 요약과 진행 과정 보기',2)}
 <footer>발표용 시제품 · 답변은 저장되거나 전송되지 않아요</footer>`
}
function question(n){
 const [h,opts,multi]=questions[n]
 return `<strong>질문 ${n+1} / 4</strong><div class="progress">${questions.map((_,i)=>i<=n?'<em></em>':'<i></i>').join('')}</div>`+
 title(h,multi?'해당하는 일을 모두 골라 주세요.':'한 가지를 골라 주세요.')+
 opts.map((t,i)=>btn('pick'+i,t+'<i>'+icon('check')+'</i>','option',`aria-pressed="${answers[n].includes(i)}"`)).join('')+
 btn(n===3?'result':'q'+(n+1),n===3?'내 결과 보기':'다음','primary',answers[n].length?'':'disabled')+
 btn('support','답변 없이 지원 찾기','link')
}
const summary=()=>panel(['하는 일','돌봄 빈도','어려움','원하는 도움'].map((v,i)=>`<div class="pair"><small>${v}</small><span>${answer(i)}</span></div>`).join(''))
function result(){
 return title('내 돌봄 상황','내가 고른 답을 모았어요. 지원 자격을 판단하는 결과는 아니에요.')+summary()+
 panel('<strong>먼저 살펴볼 지원</strong><h2>'+services[answers[3][0]][0]+'</h2>'+services[answers[3][0]][1],'mint')+
 btn('support','지원 찾기 '+icon('arrow'))+btn('q0','답변 수정하기','link')
}
function support(){
 const first=answers[3][0]
 return title('지원 찾기','시연용 지원 예시예요. 항목을 눌러 문의 방법을 확인하세요.')+
 [0,1,2,3].sort((a,b)=>Number(b===first)-Number(a===first)).map(i=>{
 const [h,d,,,,k]=services[i]
 return row('s'+i,k,h+(first===i?' <b>추천</b>':''),d,i)
 }).join('')+panel('<strong>사업 조건이 맞지 않나요?</strong>'+btn('s2','마음 상담 보기','link')+btn('s3','다른 복지 정보 보기','link'),'mint')+
 (ready()?btn('ai','AI 돌봄 번역기 열기'):btn('q0','내 돌봄 상황 알아보기'))
}
function detail(i){
 const [h,d,who,where,ask]=services[i]
 return title(h,d)+panel('<strong>이런 경우에 알아보세요</strong><p>'+who+'</p><strong>가상 문의처</strong><p>'+where+' · 방문 상담</p><strong>이렇게 물어보세요</strong><p>“'+ask+'”</p>')+
 btn('choose'+i,'이 지원으로 상담 준비하기')+btn(i===2?'s3':'s2',i===2?'다른 복지 정보 보기':'조건이 안 맞으면 마음 상담 보기','link')+btn('support','전체 지원 보기','link')
}
function speech(){
 const difficulty=answers[2][0]===4?'어떤 점이 가장 힘든지는 아직 잘 모르겠어요':answer(2)
 return `안녕하세요. 저는 ${answer(1)} 가족을 위해 ${answer(0)} 같은 일을 하고 있어요. ${difficulty}. ${services[target()][4]}`
}
function prepare(h){
 return title(h,'상담 문장을 만들려면 돌봄 상황이 필요해요. 직접 고르거나 가상 사례로 시작하세요.')+
 panel('<strong>가상 사례 · 고등학생</strong><p>거의 매일 집안일을 하고 가족과 병원에 가느라 공부할 시간이 부족해요. 돌봄을 나눌 사람이 필요해요.</p>','mint')+
 btn('demo','가상 사례로 체험하기')+btn('q0','직접 선택하기','link')
}
function ai(){
 if(!ready())return prepare('AI 돌봄 번역기')
 return title('AI 돌봄 번역기','답변을 바탕으로 상담 첫마디를 만들었어요. 실제 AI 호출 없이 작동하는 데모예요.')+
 panel('<strong>내가 고른 상황</strong><p>'+answer(0)+' · '+answer(1)+'<br>'+answer(2)+'</p>')+
 panel('<strong>'+icon('spark')+' 이렇게 말해 보세요</strong><p class="quote">“'+speech()+'”</p>','mint')+
 btn('consult','상담용 요약 보기 '+icon('arrow'))+btn('support','지원 다시 고르기','link')
}
function consult(){
 if(!ready())return prepare('상담 단계')
 return title('상담용 요약','1. 요약 확인　→　2. 모의 접수　→　3. 연계 확인')+summary()+
 panel('<strong>가상 문의처 · '+services[target()][3]+'</strong><p>'+speech()+'</p>','mint')+
 btn('done','담당자 연계 시연하기')+'<footer>실제 기관에 접수되거나 전송되지 않아요.</footer>'+btn('ai','상담 문장 보기','link')
}
function done(){
 return title('모의 연계가 끝났어요','가상 사례로 살펴본 상담 과정이에요.')+
 panel('<strong>✓　상담 요약 확인</strong><p>✓　모의 접수 완료</p><strong>✓　'+services[target()][3]+' 담당자 배정 예시</strong>','mint')+
 '<p>실제 신청이나 담당자 배정은 이루어지지 않았어요.</p>'+btn('reset','답변 지우고 처음으로')+btn('consult','요약 다시 보기','link')
}
const screens={home,result,support,ai,consult,done}
const names={result:'내 결과',support:'지원 찾기',ai:'AI 돌봄 번역기',consult:'상담 단계',done:'연계 시연'}
let page='home'
function render(stay=false){
 page=location.hash.slice(1)
 const q=/^q[0-3]$/.test(page),s=/^s[0-3]$/.test(page),n=Number(page[1])
 if((!q&&!s&&!Object.hasOwn(screens,page))||(!ready()&&['result','done'].includes(page))||(q&&answers.slice(0,n).some(a=>!a.length)))page='home'
 const active=s?'support':page==='done'?'consult':page==='result'?'home':page
 const head=page==='home'?'<div class="brand">'+icon('heart')+'돌봄 시그널</div>':btn('back',icon('back'),'back','aria-label="뒤로 가기"')+(q?'내 돌봄 상황 알아보기':s?'지원 상세':names[page])
 root.innerHTML='<header>'+head+'<b>시연용</b></header><main tabindex="-1">'+(q?question(n):s?detail(n):screens[page]())+'</main>'+
 (q?'':'<nav>'+tabs.map(([a,k,t])=>btn(a,icon(k)+t,active===a?'active':'')).join('')+'</nav>')
 if(!stay){window.scrollTo(0,0);root.querySelector('main').focus({preventScroll:true})}
}
function go(a){
 if(location.hash==='#'+a)return render()
 location.hash=a
}
root.addEventListener('click',e=>{
 const b=e.target.closest('button')
 if(!b)return
 let a=b.dataset.action
 if(a==='back'){
 if(history.state?.inside)return history.back()
 return go('home')
 }
 if(a.startsWith('pick')){
 const n=+page[1],i=+a.slice(4),arr=answers[n]
 answers[n]=questions[n][2]?(arr.includes(i)?arr.filter(x=>x!==i):[...arr,i]):[i]
 if(n===3&&arr[0]!==i)selected=null
 render(true)
 root.querySelector('[data-action="'+a+'"]').focus({preventScroll:true})
 return
 }
 if(a==='reset'){reset();a='home'}
 if(a==='sample'||a==='demo'){
 answers=sample.map(v=>v.slice())
 if(a==='sample')selected=null
 a=a==='sample'?'result':page
 }
 if(a.startsWith('choose')){selected=+a.slice(6);a='ai'}
 go(a)
})
window.addEventListener('hashchange',()=>{
 if(!history.state&&location.hash&&location.hash!=='#home')history.replaceState({inside:true},'')
 render()
})
render()
