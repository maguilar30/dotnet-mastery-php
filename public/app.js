'use strict';
const $=s=>document.querySelector(s), app=$('#app');
const esc=v=>String(v??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const icons=['{ }','◎','▤','▥','≋','◇','☁','⌘','▦','✓','♙','>_','◈'];
let modules=[],questions=[],state={page:'home'},quiz=null,searchTimer;
let progress={done:[],attempts:[],drafts:{},last:null,bookmarks:[]};
let saveTimer, saving=false, dirty=false, sessionNonce='';
function save(delay=0){
    dirty=true;
    clearTimeout(saveTimer);
    saveTimer=setTimeout(flushProgress,delay);
}
async function flushProgress(){
    if(saving||!dirty)return;
    saving=true;
    dirty=false;
    try{
        const body=JSON.stringify(progress);
        const response=await fetch('./api/learning.php',{
            method:'POST',headers:{'Content-Type':'application/json','X-Learning':'save','X-Session':sessionNonce},
            body,keepalive:new Blob([body]).size<60000
        });
        if(response.status===401)location.reload();
        if(!response.ok)throw Error();
    }catch{
        toast('Progress could not be saved. Check your connection and cookies.');
    }finally{
        saving=false;
        if(dirty)save();
    }
}
document.addEventListener('visibilitychange',()=>{if(document.hidden)flushProgress()});
window.addEventListener('pagehide',flushProgress);
const done=id=>progress.done.includes(id), moduleBy=id=>modules.find(m=>m.id===id), allLessons=()=>modules.flatMap(m=>m.lessons), pct=(a,b)=>b?Math.round(100*a/b):0, completed=m=>m.lessons.filter(l=>done(l.id)).length;
function toast(message){let el=$('#toast');el.textContent=message;el.classList.add('show');clearTimeout(el.timer);el.timer=setTimeout(()=>el.classList.remove('show'),2800)}
function nav(){const n=$('#nav');n.innerHTML='<div class="navlabel">Workspace</div>'+[['home','⌂','Dashboard'],['test','◉','Knowledge tests'],['progress','▥','My progress']].map(([p,ic,t])=>'<button class="navitem '+(state.page===p||p==='test'&&['quiz','results'].includes(state.page)?'active':'')+'" data-page="'+p+'"><span class="navicon">'+ic+'</span>'+t+'</button>').join('')+'<div class="navlabel">Learning paths</div>'+modules.map((m,i)=>'<button class="navitem '+(state.module===m.id?'active':'')+'" data-module="'+m.id+'"><span class="navicon">'+icons[i]+'</span><span>'+esc(m.title)+'</span><span class="count">'+completed(m)+'/'+m.lessons.length+'</span></button>').join('');
const total=allLessons().length,nDone=progress.done.filter(id=>allLessons().some(l=>l.id===id)).length;$('#sidePct').textContent=pct(nDone,total)+'%';$('#sideBar').style.width=pct(nDone,total)+'%';$('#sideCount').textContent=nDone+' of '+total+' lessons completed'}
function go(page,module,lesson,tab='learn'){state={page,module,lesson,tab};$('#search').value='';$('#clearSearch').hidden=true;$('#sidebar').classList.remove('open');render();window.scrollTo(0,0);app.focus({preventScroll:true})}
const btn=(label,attrs='',cls='')=>'<button class="button '+cls+'" '+attrs+'>'+label+'</button>';
function moduleCard(m,i){let c=completed(m),p=pct(c,m.lessons.length);return '<article class="card modulecard" role="button" tabindex="0" data-module="'+m.id+'"><div class="top"><span class="moduleicon">'+icons[i]+'</span><span class="tag '+(p===100?'done':'')+'">'+(p===100?'Completed':c?'In progress':'Not started')+'</span></div><h3>'+esc(m.title)+'</h3><p>'+esc(m.description)+'</p><div class="bar"><i style="width:'+p+'%"></i></div><div class="cardmeta"><span>'+c+'/'+m.lessons.length+' lessons</span><b>'+p+'%</b></div></article>'}
function stat(label,num,sub,icon){return '<div class="stat"><div class="label">'+label+' <span>'+icon+'</span></div><div class="num">'+num+'</div><div class="little">'+sub+'</div></div>'}
function home(){let total=allLessons().length,n=progress.done.length,avg=progress.attempts.length?Math.round(progress.attempts.reduce((a,b)=>a+b.score,0)/progress.attempts.length):0;app.innerHTML='<section class="hero"><div><div class="eyebrow">YOUR LEARNING WORKSPACE</div><h1>Build confidence for your next .NET interview.</h1><p>Learn the concepts, revisit the examples, and practise explaining your decisions like a senior developer.</p><div class="btnrow">'+btn(progress.last?'Resume learning':'Start learning','data-resume','heroPrimary')+btn('Take a knowledge test','data-page="test"','secondary')+'</div></div><div class="heroart" aria-hidden="true"><div class="terminal"><div class="dots">● ● ●</div><span class="comment">// keep getting better</span><br><span class="kw">await</span> developer.<span class="fn">LearnAsync</span>();<br><br><span class="comment">// mastery is a process</span><br><span class="kw">while</span> (curious) {<br>&nbsp; Practice();<br>&nbsp; Improve();<br>}</div></div></section><div class="stats">'+stat('Learning paths',modules.length,'Technical & leadership','◇')+stat('Lessons completed',n+'/'+total,pct(n,total)+'% of curriculum','✓')+stat('Tests taken',progress.attempts.length,questions.length+' practice questions','◉')+stat('Average score',progress.attempts.length?avg+'%':'—',progress.attempts.length?'Across completed quizzes':'Take your first test','▥')+'</div><div class="sectionhead"><div><h2>Explore learning paths</h2><p class="muted">Choose a topic to read, practise, and track your mastery.</p></div><span class="tag">'+modules.length+' paths</span></div><div class="grid">'+modules.map(moduleCard).join('')+'</div>'}
function moduleView(){const m=moduleBy(state.module),c=completed(m),p=pct(c,m.lessons.length);app.innerHTML='<button class="back" data-page="home">Dashboard</button><div class="pageIntro"><div class="eyebrow">LEARNING PATH</div><h1>'+esc(m.title)+'</h1><p>'+esc(m.description)+'. Work through the lessons at your own pace, then check what you remember.</p><div class="btnrow">'+btn(c?'Continue learning':'Start this path','data-start-module="'+m.id+'"')+btn('Test this topic','data-test-module="'+m.id+'"','secondary')+'</div></div><div class="card" style="margin-bottom:20px"><div class="sectionhead"><h3>Path progress</h3><b>'+c+' of '+m.lessons.length+' lessons completed</b></div><div class="bar"><i style="width:'+p+'%"></i></div></div><div class="sectionhead"><h2>Lessons</h2><span class="tag">'+m.lessons.length+' sections</span></div><div class="lessonlist">'+m.lessons.map((l,i)=>'<div class="lessonrow" role="button" tabindex="0" data-lesson="'+l.id+'" data-owner="'+m.id+'"><div class="circle '+(done(l.id)?'done':'')+'">'+(done(l.id)?'✓':i+1)+'</div><div class="grow"><h3>'+esc(l.title)+'</h3><span>'+l.minutes+' min · '+(done(l.id)?'Completed':'Study & practice')+'</span></div><span>›</span></div>').join('')+'</div>'}
function lessonView(){const m=moduleBy(state.module),l=m.lessons.find(x=>x.id===state.lesson),i=m.lessons.indexOf(l);progress.last={module:m.id,lesson:l.id};save();app.innerHTML='<button class="back" data-module="'+m.id+'">'+esc(m.title)+'</button><div class="pageIntro" style="margin-bottom:12px"><div class="eyebrow">LESSON '+(i+1)+' OF '+m.lessons.length+'</div><h1>'+esc(l.title)+'</h1><div class="btnrow"><span class="tag">'+l.minutes+' min estimated</span><span class="tag '+(done(l.id)?'done':'')+'">'+(done(l.id)?'✓ Completed':'Not completed')+'</span></div></div><div class="learningtabs"><button class="tab '+(state.tab==='learn'?'active':'')+'" data-tab="learn">Study notes</button><button class="tab '+(state.tab==='practice'?'active':'')+'" data-tab="practice">Written practice</button></div><div class="split"><div>'+ (state.tab==='practice'?practiceHtml(m,l):'<article class="card lessonbody">'+l.html+'<div class="end"><div class="btnrow">'+btn(done(l.id)?'Mark as incomplete':'Mark as complete','data-complete="'+l.id+'"',done(l.id)?'secondary':'')+btn('Practise this lesson','data-tab="practice"','ghost')+(i+1<m.lessons.length?btn('Next lesson','data-lesson="'+m.lessons[i+1].id+'" data-owner="'+m.id+'"','secondary'):btn('Test this topic','data-test-module="'+m.id+'"','secondary'))+'</div></div></article>')+'</div><aside class="card sticky-card"><h3>In this learning path</h3><p class="muted small">'+completed(m)+' of '+m.lessons.length+' completed</p><div class="bar" style="margin-bottom:14px"><i style="width:'+pct(completed(m),m.lessons.length)+'%"></i></div><div class="side-list">'+m.lessons.map(x=>'<button class="'+(x.id===l.id?'active':'')+'" data-lesson="'+x.id+'" data-owner="'+m.id+'">'+(done(x.id)?'✓ ':'')+esc(x.title)+'</button>').join('')+'</div></aside></div>'}
function promptFor(m,l){let t=l.title.replace(/^\d+\.\s*/,'').replace(/ — deeper dive$/,'');if(m.id==='m11')return /^(How|Tell|What)/.test(t)?t+' Use a real example and the STAR structure where applicable.':'How would you apply '+t+' as a technical lead? Give a specific example and explain your actions and results.';return /^(Why|When|What|How) /.test(t)?t+' Explain your reasoning, trade-offs, and a concrete example.':'Explain '+t+' as you would in a senior .NET interview. Define it, describe how it works, when you would use it, trade-offs or risks, and give a practical example.'}
function practiceHtml(m,l){return '<section class="card practice"><h2>Explain it in your own words</h2><p class="muted">Practise recall before reviewing the notes. Written answers are not automatically scored unless AI review is configured.</p><div class="prompt"><b>Interview prompt</b><p style="margin:8px 0 0">'+esc(promptFor(m,l))+'</p></div><label for="answer">Your answer</label><textarea id="answer" placeholder="Describe the concept, trade-offs, and a real example…">'+esc(progress.drafts[l.id]||'')+'</textarea><div class="cardmeta"><span>Draft autosaves to the server</span><span id="words">'+wordCount(progress.drafts[l.id]||'')+' words</span></div><div class="btnrow" style="margin-top:16px">'+btn('Review with AI','data-ai-review')+btn('Show reference notes','data-reference','secondary')+btn('Open in ChatGPT','data-chatgpt','ghost')+'</div><div id="reviewResult" aria-live="polite"></div><details id="reference" style="margin-top:18px"><summary style="cursor:pointer;font-weight:650">Reference notes (self-assessment)</summary><div class="model">'+esc(l.text||'Review the diagrams and examples in Study notes.')+'</div></details><div class="notice">For written answers, evaluate accuracy, depth, trade-offs and practical examples. Open in ChatGPT copies a review prompt with your answer and the relevant context. Paste it into a new chat and review before sending. An API key is needed for in-site AI grading.</div></section>'}
function wordCount(s){return s.trim()?s.trim().split(/\s+/).length:0}
function testView(){app.innerHTML='<div class="pageIntro"><div class="eyebrow">PRACTICE & ASSESSMENT</div><h1>Knowledge tests</h1><p>Choose a topic to test your understanding or take a mixed assessment. Get an explanation after every question.</p></div><div class="hero"><div><div class="eyebrow">MIXED ASSESSMENT</div><h2 style="font-size:28px">Senior .NET readiness check</h2><p>Randomised questions from all learning paths. Review your results and revisit the concepts that need work.</p><div class="btnrow"><select id="quizLen" aria-label="Quiz length"><option value="10">10 questions</option><option value="20">20 questions</option><option value="56">All '+questions.length+' questions</option></select>'+btn('Start mixed test','data-mixed','heroPrimary')+'</div></div><div class="heroart" aria-hidden="true"><div class="terminal"><div class="dots">● ● ●</div><span class="kw">Assert</span>.<span class="fn">AreEqual</span>(<br>&nbsp; expected,<br>&nbsp; actual<br>);<br><br><span class="comment">// test your knowledge</span></div></div></div><div class="sectionhead"><h2>Topic tests</h2><span class="tag">'+questions.length+' questions</span></div><div class="grid">'+modules.map((m,i)=>'<article class="card modulecard" style="min-height:175px" role="button" tabindex="0" data-test-module="'+m.id+'"><div class="top"><div class="moduleicon">'+icons[i]+'</div><span class="tag">'+questions.filter(q=>q.module===m.id).length+' questions</span></div><h3>'+esc(m.title)+'</h3><p>'+esc(m.description)+'</p><span style="font-weight:650;color:var(--teal);font-size:14px">Begin topic test</span></article>').join('')+'</div>'}
function shuffle(a){const b=[...a];for(let i=b.length-1;i>0;i--){const j=Math.floor(Math.random()*(i+1));[b[i],b[j]]=[b[j],b[i]]}return b}
function startQuiz(id,n){const pool=questions.filter(q=>!id||q.module===id);quiz={id,title:id?moduleBy(id).title:'Mixed assessment',items:shuffle(pool).slice(0,n||pool.length).map(q=>({...q,options:shuffle([q.correct,...q.wrong])})),i:0,selected:null,answers:[],checked:false};go('quiz',id)}
function quizView(){if(!quiz){go('test');return}let q=quiz.items[quiz.i],checked=quiz.checked,correct=quiz.selected===q.correct;app.innerHTML='<div class="quizwrap"><button class="back" data-page="test">Knowledge tests</button><div class="quizhead"><div><div class="eyebrow">KNOWLEDGE CHECK</div><h2>'+esc(quiz.title)+'</h2></div><span class="tag">Question '+(quiz.i+1)+' of '+quiz.items.length+'</span></div><div class="bar" style="margin-bottom:18px"><i style="width:'+pct(quiz.i+(checked?1:0),quiz.items.length)+'%"></i></div><div class="card quizcard"><span class="tag">'+esc(moduleBy(q.module).title)+'</span><h2 class="question">'+esc(q.question)+'</h2>'+q.options.map((o,i)=>'<button class="choice '+(quiz.selected===o?'selected ':'')+(checked&&o===q.correct?'correct ':'')+(checked&&quiz.selected===o&&!correct?'wrong':'')+'" data-option="'+i+'" '+(checked?'disabled':'')+'><span class="letter">'+String.fromCharCode(65+i)+'</span><span>'+esc(o)+'</span></button>').join('')+(checked?'<div class="feedback '+(correct?'':'incorrect')+'"><b>'+(correct?'Correct!':'Not quite — here is why')+'</b>'+esc(q.explanation)+'</div>':'')+'<div class="btnrow" style="margin-top:22px">'+(checked?btn(quiz.i+1===quiz.items.length?'View results':'Next question','data-next-question'):btn('Check answer','data-check '+(quiz.selected===null?'disabled':'')))+'</div></div></div>'}
function finishQuiz(){let score=pct(quiz.answers.filter(a=>a.correct).length,quiz.items.length);progress.attempts.unshift({title:quiz.title,module:quiz.id,score,date:new Date().toISOString(),length:quiz.items.length,correct:quiz.answers.filter(a=>a.correct).length});save();go('results',quiz.id)}
function results(){if(!quiz){go('test');return}let correct=quiz.answers.filter(a=>a.correct).length,p=pct(correct,quiz.items.length);app.innerHTML='<div class="quizwrap"><div class="card quizcard"><div class="eyebrow">ASSESSMENT COMPLETE</div><h1>'+esc(quiz.title)+'</h1><div class="resultscore">'+p+'%</div><p>You answered <b>'+correct+' of '+quiz.items.length+'</b> questions correctly. '+(p>=80?'Great work — keep building on this understanding.':'Review the explanations and try again when you are ready.')+'</p><div class="bar" style="margin-bottom:20px"><i style="width:'+p+'%"></i></div><div class="btnrow">'+btn('Try again','data-retry')+btn('All knowledge tests','data-page="test"','secondary')+'</div></div><div class="card" style="margin-top:18px"><h2>Review answers</h2>'+quiz.answers.map((a,i)=>'<div class="resultrow"><b>'+(a.correct?'✓':'×')+' '+esc(a.q.question)+'</b><p class="small muted" style="margin:4px 0">Your answer: '+esc(a.selected)+'</p>'+(!a.correct?'<p class="small" style="margin:4px 0"><b style="display:inline">Correct answer:</b> '+esc(a.q.correct)+'</p>':'')+'<p class="small" style="margin:5px 0">'+esc(a.q.explanation)+'</p><button class="back" style="margin:4px 0" data-module="'+a.q.module+'">Review '+esc(moduleBy(a.q.module).title)+'</button></div>').join('')+'</div></div>'}
function progressView(){let total=allLessons().length,avg=progress.attempts.length?Math.round(progress.attempts.reduce((a,b)=>a+b.score,0)/progress.attempts.length):null;app.innerHTML='<div class="pageIntro"><div class="eyebrow">YOUR STUDY HISTORY</div><h1>My progress</h1><p>Track completed lessons and review your previous assessments. Results and drafts are saved on the server for this browser.</p></div><div class="stats">'+stat('Completed lessons',progress.done.length+'/'+total,pct(progress.done.length,total)+'% of lessons','✓')+stat('Tests taken',progress.attempts.length,'Completed assessments','◉')+stat('Average score',avg===null?'—':avg+'%','All attempts','▥')+stat('Written drafts',Object.values(progress.drafts).filter(x=>x.trim()).length,'Saved responses','✎')+'</div><div class="card"><h2>Learning path progress</h2>'+modules.map(m=>'<div class="resultrow"><div class="sectionhead"><button class="back" style="margin:0" data-module="'+m.id+'">'+esc(m.title)+'</button><span class="small muted">'+completed(m)+' / '+m.lessons.length+'</span></div><div class="bar"><i style="width:'+pct(completed(m),m.lessons.length)+'%"></i></div></div>').join('')+'</div><div class="card" style="margin-top:18px"><h2>Test history</h2>'+(progress.attempts.length?progress.attempts.map(a=>'<div class="resultrow"><div class="sectionhead"><div><b>'+esc(a.title)+'</b><span class="small muted">'+new Date(a.date).toLocaleDateString()+' · '+a.correct+'/'+a.length+' correct</span></div><b>'+a.score+'%</b></div></div>').join(''):'<p class="muted">No completed tests yet.</p>'+btn('Take your first test','data-page="test"'))+'</div>'}
function searchView(term){let q=term.toLowerCase().trim(),matches=[];modules.forEach(m=>{m.lessons.forEach(l=>{let score=(l.title.toLowerCase().includes(q)?3:0)+(m.title.toLowerCase().includes(q)?2:0)+(l.text.toLowerCase().includes(q)?1:0);if(score)matches.push({m,l,score})})});matches.sort((a,b)=>b.score-a.score);app.innerHTML='<div class="pageIntro"><h1>Search results</h1><p>'+matches.length+' lessons matching “'+esc(term)+'”</p></div><div class="searchresults">'+(matches.length?matches.slice(0,80).map(({m,l})=>'<button data-lesson="'+l.id+'" data-owner="'+m.id+'"><span class="small muted">'+esc(m.title)+'</span><h3 style="margin:5px 0">'+esc(l.title)+'</h3><span class="small muted">'+esc(l.text.replace(/\s+/g,' ').slice(0,145))+'…</span></button>').join(''):'<div class="card empty">No lessons found. Try a different keyword.</div>')+'</div>'}
function render(){nav();$('#crumb').textContent=state.module?moduleBy(state.module)?.title||'Learning workspace':({home:'Learning workspace',test:'Knowledge tests',progress:'My progress',quiz:'Knowledge tests',results:'Results'}[state.page]||'Learning workspace');({home,module:moduleView,lesson:lessonView,test:testView,quiz:quizView,results,progress:progressView}[state.page]||home)()}
function getPractice(){const m=moduleBy(state.module),l=m.lessons.find(x=>x.id===state.lesson),answer=$('#answer').value.trim();return {m,l,answer,question:promptFor(m,l)}}
function reviewPrompt(p){return 'Act as a senior .NET technical interviewer. Evaluate my answer to the interview question below, using the reference notes as helpful context (verify correctness independently). Score technical accuracy, clarity, depth and real-world trade-offs from 0–10; provide strengths, gaps, corrections, and an improved concise answer. For behavioral questions, evaluate STAR structure without inventing experience.\n\nTopic: '+p.m.title+'\nQuestion: '+p.question+'\n\nMy answer:\n'+p.answer+'\n\nReference notes:\n'+p.l.text.slice(0,6500)}
async function reviewRequest(body){
        const response=await fetch('./api/review.php',{method:'POST',credentials:'same-origin',headers:{'Content-Type':'application/json','X-Session':sessionNonce},body:JSON.stringify(body)});
        const json=await response.json().catch(()=>({error:'PHP review endpoint returned an invalid response. Check the hosting configuration.'}));
        return {response,json};
}
function addPasswordToggle(field){
    const row=document.createElement('div');
    row.className='passwordRow';
    const toggle=document.createElement('button');
    toggle.type='button';
    toggle.setAttribute('aria-controls',field.id);
    toggle.innerHTML='<svg aria-hidden="true" width="21" height="21" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M2 12Q12 -4 22 12Q12 28 2 12Z"/><circle cx="12" cy="12" r="3"/><path class="slash" d="M3 3L21 21"/></svg>';
    field.before(row);
    row.append(field,toggle);

    function setVisible(visible){
        field.type=visible?'text':'password';
        toggle.title=visible?'Hide password':'Show password';
        toggle.setAttribute('aria-label',toggle.title);
    }
    const conceal=()=>setVisible(false);
    toggle.onclick=()=>setVisible(field.type==='password');
    field.form.addEventListener('submit',conceal);
    conceal();
    return conceal;
}

function showUnlock(result,message){
        result.innerHTML='<div class="notice">'+esc(message)+'</div><form id="reviewUnlock" style="margin-top:14px"><label for="reviewPassword">Private AI review password</label><input type="password" id="reviewPassword" autocomplete="current-password" required maxlength="512"><button class="button" type="submit">Unlock AI review</button><div id="unlockMessage" class="small muted" role="status"></div></form>';
        addPasswordToggle(result.querySelector('#reviewPassword'));
        result.querySelector('form').addEventListener('submit',async event=>{
                event.preventDefault();
                const field=result.querySelector('#reviewPassword'),messageEl=result.querySelector('#unlockMessage'),button=result.querySelector('button[type="submit"]');
                const password=field.value;field.value='';button.disabled=true;messageEl.textContent='Unlocking…';
                try{
                        const {response,json}=await reviewRequest({action:'unlock',password});
                        if(!response.ok)throw Error(json.error||'Unlock failed.');
                        result.innerHTML='<div class="feedback"><b>AI review unlocked</b>Click Review with AI to submit your answer.</div>';
                }catch(error){messageEl.textContent=error.message;button.disabled=false}
        });
}
async function aiReview(el){
        const p=getPractice();if(!p.answer){toast('Write an answer first.');return}
        const result=$('#reviewResult');el.disabled=true;el.textContent='Reviewing…';
        result.innerHTML='<p class="notice">Preparing review…</p>';
        try{
                const {response,json}=await reviewRequest({module:p.m.id,lesson:p.l.id,answer:p.answer});
                if(json.expired){location.reload();return}
                if(response.status===401){showUnlock(result,json.error||'Unlock AI review.');return}
                if(!response.ok)throw Error(json.error||'Review failed');
                result.innerHTML='<div class="feedback"><b>AI interview feedback</b><div style="white-space:pre-wrap">'+esc(json.feedback)+'</div></div>';
        }catch(error){result.innerHTML='<div class="notice">'+esc(error.message)+' You can use “Open in ChatGPT” instead, or compare your response with the reference notes.</div>'}
        finally{el.disabled=false;el.textContent='Review with AI'}
}
document.addEventListener('click',async e=>{let el=e.target.closest('[data-page],[data-module],[data-lesson],[data-resume],[data-start-module],[data-complete],[data-tab],[data-test-module],[data-mixed],[data-option],[data-check],[data-next-question],[data-retry],[data-reference],[data-chatgpt],[data-ai-review]');if(!el)return;let d=el.dataset;if(d.page)go(d.page);else if(d.module)go('module',d.module);else if(d.lesson)go('lesson',d.owner,d.lesson);else if('resume'in d){let p=progress.last; if(p&&moduleBy(p.module)?.lessons.some(l=>l.id===p.lesson))go('lesson',p.module,p.lesson);else go('module','m1')}else if(d.startModule){let m=moduleBy(d.startModule),l=m.lessons.find(l=>!done(l.id))||m.lessons[0];go('lesson',m.id,l.id)}else if(d.complete){if(done(d.complete))progress.done=progress.done.filter(x=>x!==d.complete);else progress.done.push(d.complete);save();render();toast(done(d.complete)?'Lesson completed!':'Lesson marked incomplete.')}else if(d.tab){state.tab=d.tab;render()}else if(d.testModule)startQuiz(d.testModule);else if('mixed'in d)startQuiz(null,Number($('#quizLen').value));else if('option'in d&&!quiz.checked){quiz.selected=quiz.items[quiz.i].options[Number(d.option)];quizView()}else if('check'in d&&quiz.selected!==null&&!quiz.checked){const q=quiz.items[quiz.i];quiz.checked=true;quiz.answers.push({q,selected:quiz.selected,correct:quiz.selected===q.correct});quizView()}else if('nextQuestion'in d){if(quiz.i+1===quiz.items.length)finishQuiz();else{quiz.i++;quiz.selected=null;quiz.checked=false;quizView();window.scrollTo(0,0)}}else if('retry'in d)startQuiz(quiz.id,quiz.items.length);else if('reference'in d){$('#reference').open=true;$('#reference').scrollIntoView({behavior:'smooth',block:'nearest'})}else if('chatgpt'in d){let p=getPractice();if(!p.answer){toast('Write an answer first.');return}let prompt=reviewPrompt(p);window.open('https://chatgpt.com/','_blank','noopener,noreferrer');try{await navigator.clipboard.writeText(prompt);toast('Review prompt copied. Paste it into ChatGPT.')}catch{const result=$('#reviewResult');result.innerHTML='<div class="notice">Copy the prompt manually and paste it into ChatGPT.</div><textarea readonly aria-label="ChatGPT review prompt">'+esc(prompt)+'</textarea>'}}else if('aiReview'in d)aiReview(el)});
document.addEventListener('keydown',e=>{if((e.key==='Enter'||e.key===' ')&&e.target.matches('[role="button"]')){e.preventDefault();e.target.click()}});
document.addEventListener('input',e=>{if(e.target.id==='answer'){progress.drafts[state.lesson]=e.target.value;save(400);$('#words').textContent=wordCount(e.target.value)+' words'}});
$('#search').addEventListener('input',e=>{let v=e.target.value;$('#clearSearch').hidden=!v;clearTimeout(searchTimer);searchTimer=setTimeout(()=>v.trim()?searchView(v.trim()):render(),130)});$('#clearSearch').onclick=()=>{$('#search').value='';$('#clearSearch').hidden=true;render()};$('#menuBtn').onclick=()=>$('#sidebar').classList.toggle('open');
const concealPassword=addPasswordToggle($('#password'));
let registering=false;
$('#switchAccount').onclick=()=>{
    registering=!registering;
    $('#forgot').hidden=registering;
    $('#accountStatus').textContent='';
    $('#fullName').disabled=!registering;
    $('#fullName').required=registering;
    $('#fullName').parentElement.hidden=$('#registrationHint').hidden=!registering;
    $('#password').autocomplete=registering?'new-password':'current-password';
    $('#password').minLength=registering?12:1;
    concealPassword();
    $('#password').value='';
    $('#accountError').textContent='';
    $('#accountTitle').textContent=$('#submitAccount').textContent=registering?'Create account':'Sign in';
    $('#switchAccount').textContent=registering?'Already registered? Sign in':'Create an account';
};
function browserCountry(){
    for(const language of navigator.languages || [navigator.language]){
        try{
            const code=new Intl.Locale(language).region;
            if(/^[A-Z]{2}$/.test(code))return code;
        }catch{}
    }
    return null;
}
async function accountRequest(data,button,error,onSuccess){
    button.disabled=true;
    error.textContent='';
    try{
        const response=await fetch('./api/account.php',{
            method:'POST',
            headers:{'Content-Type':'application/json','X-Learning':'account','X-Session':sessionNonce},
            body:JSON.stringify(data)
        });
        if(response.ok || (data.action==='logout' && response.status===401)){
            if(onSuccess){
                button.disabled=false;
                onSuccess();
            }else location.reload();
            return;
        }
        error.textContent=(await response.json()).error;
    }catch{
        error.textContent='Unable to reach the account service. Please try again.';
    }
    button.disabled=false;
}
addPasswordToggle($('#newPassword'));
addPasswordToggle($('#repeatPassword'));
let resetToken='';
function recoveryScreen(mode){
    $('#access').hidden=false;
    $('#credentials').hidden=$('#switchAccount').hidden=mode!=='login';
    $('#backToLogin').hidden=mode==='login';
    $('#forgot').hidden=mode==='forgot';
    $('#forgot').textContent=mode==='reset'?'Request a new link':'Forgot password?';
    $('#recovery').hidden=mode!=='forgot';
    $('#resetForm').hidden=mode!=='reset';
    $('#accountTitle').textContent={login:'Sign in',forgot:'Forgot password?',reset:'Choose a new password'}[mode];
    $('#accountError').textContent=$('#accountStatus').textContent='';
    $('#password').value='';
    concealPassword();
    $('#resetForm').reset();
    if(mode!=='reset')resetToken='';
    $('#access form:not([hidden]) input:not(:disabled)').focus();
}
$('#forgot').onclick=()=>{
    $('#recoveryEmail').value=$('#email').value;
    recoveryScreen('forgot');
};
$('#backToLogin').onclick=()=>recoveryScreen('login');
$('#recovery').onsubmit=event=>{
    event.preventDefault();
    const email=$('#recoveryEmail').value;
    $('#accountStatus').textContent='';
    accountRequest({action:'forgot',email},$('#recovery .button'),$('#accountError'),()=>{
        $('#accountStatus').textContent='If that email is registered, check your inbox and spam folder for a link valid for 30 minutes.';
    });
};
$('#resetForm').onsubmit=event=>{
    event.preventDefault();
    const password=$('#newPassword').value;
    if(password!==$('#repeatPassword').value){
        $('#accountError').textContent='Passwords do not match.';
        return;
    }
    accountRequest({action:'reset',token:resetToken,password},$('#resetForm .button'),$('#accountError'),()=>{
        recoveryScreen('login');
        $('#accountStatus').textContent='Password changed. Sign in with your new password.';
    });
};
$('#credentials').onsubmit=event=>{
    event.preventDefault();
    const data={action:registering?'register':'login',email:$('#email').value,password:$('#password').value};
    if(registering)Object.assign(data,{name:$('#fullName').value,country:browserCountry()});
    accountRequest(data,$('#submitAccount'),$('#accountError'));
};
$('.avatar').onclick=()=>$('#profile').showModal();
$('#closeProfile').onclick=()=>$('#profile').close();
$('#logout').onclick=async()=>{
    $('#logout').disabled=true;
    while(saving)await new Promise(resolve=>setTimeout(resolve,50));
    await flushProgress();
    await accountRequest({action:'logout'},$('#logout'),$('#logoutError'));
};
async function loadLearning(){
    if(location.hash.startsWith('#reset=')){
        resetToken=location.hash.slice(7);
        history.replaceState(null,'',location.pathname+location.search);
        recoveryScreen('reset');
        return;
    }
    const response=await fetch('./api/learning.php');
    if(response.status===401){
        $('#access').hidden=false;
        return;
    }
    if(!response.ok)throw Error();
    const [m,q,stored,user,nonce]=await response.json();
    sessionNonce=nonce;
    $('#profileName').textContent=user.name;
    $('#profileEmail').textContent=user.email;
    $('#profileCountry').textContent='Country: '+(user.country||'Unavailable');
    $('.avatar').textContent=user.name.split(/\s+/).slice(0,2).map(part=>Array.from(part)[0]).join('').toUpperCase();
    modules=m;
    questions=q;
    if(stored)progress={...progress,...stored};
    render();
    $('.shell').hidden=false;
}
window.addEventListener('pageshow',event=>{if(event.persisted)location.reload()});
loadLearning().catch(()=>{
    $('#access').hidden=false;
    $('#accountError').textContent='Unable to load the workspace. Please reload the page.';
});
