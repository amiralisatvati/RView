(function(){
  'use strict';
  var body=document.body, root=document.documentElement;
  var cards=[].slice.call(document.querySelectorAll('.card'));
  var groups=[].slice.call(document.querySelectorAll('section.group[data-group]'));
  var q=document.getElementById('q'), empty=document.getElementById('empty');
  var active='all';
  function norm(s){return String(s||'').toLowerCase().replace(/\u064a/g,'\u06cc').replace(/\u0643/g,'\u06a9').replace(/[\u064b-\u065f\u200c]/g,'');}
  function setLang(l){
    body.className=body.className.replace(/\blang-\w+\b/g,'').trim()+' lang-'+l;
    body.setAttribute('data-lang',l); body.dir=(l==='fa')?'rtl':'ltr'; root.lang=l; root.dir=body.dir;
    [].forEach.call(document.querySelectorAll('.switch button'),function(b){
      var on=b.getAttribute('data-set')===l; b.classList.toggle('on',on); b.setAttribute('aria-pressed',on?'true':'false');
    });
  }
  function apply(){
    var term=norm(q.value).trim(), shown=0;
    cards.forEach(function(c){
      var ok=(active==='all'||c.getAttribute('data-group')===active)&&(!term||norm(c.getAttribute('data-search')).indexOf(term)>-1);
      c.hidden=!ok; if(ok) shown++;
    });
    groups.forEach(function(g){ g.hidden=![].some.call(g.querySelectorAll('.card'),function(c){return !c.hidden;}); });
    empty.hidden=shown>0;
    if(term&&shown>0&&shown<=3) cards.forEach(function(c){ if(!c.hidden) c.querySelector('details').open=true; });
  }
  function openTopic(id){
    var el=document.getElementById(id); if(!el||!el.classList.contains('card')) return;
    el.hidden=false; var g=el.closest('section.group'); if(g) g.hidden=false;
    el.querySelector('details').open=true; el.classList.add('hit');
    setTimeout(function(){ el.scrollIntoView({block:'start'}); },30);
    setTimeout(function(){ el.classList.remove('hit'); },2600);
  }
  document.querySelector('.switch').addEventListener('click',function(e){
    var b=e.target.closest('button[data-set]'); if(b) setLang(b.getAttribute('data-set'));
  });
  document.querySelector('.chips').addEventListener('click',function(e){
    var b=e.target.closest('.gchip'); if(!b) return; active=b.getAttribute('data-g');
    [].forEach.call(document.querySelectorAll('.gchip'),function(x){x.classList.toggle('on',x===b);}); apply();
  });
  q.addEventListener('input',apply);
  document.addEventListener('keydown',function(e){
    if(e.key==='/'&&document.activeElement!==q&&!/input|textarea/i.test(document.activeElement.tagName)){e.preventDefault();q.focus();}
    if(e.key==='Escape'&&document.activeElement===q){q.value='';apply();q.blur();}
  });
  document.addEventListener('click',function(e){
    var b=e.target.closest('.copy'); if(!b) return;
    var text=b.parentNode.querySelector('pre').textContent;
    var fa=body.getAttribute('data-lang')==='fa';
    function done(){
      var label=b.querySelector(fa?'.fa':'.en'), old=label.textContent;
      label.textContent=b.getAttribute(fa?'data-copied-fa':'data-copied'); setTimeout(function(){label.textContent=old;},1400);
    }
    if(navigator.clipboard&&window.isSecureContext){navigator.clipboard.writeText(text).then(done,function(){});}
    else{var t=document.createElement('textarea');t.value=text;t.style.position='fixed';t.style.opacity='0';document.body.appendChild(t);t.select();try{document.execCommand('copy');done();}catch(_){}document.body.removeChild(t);}
  });
  var mode=document.getElementById('mode');
  try{var saved=localStorage.getItem('rview-help-mode'); if(saved) root.setAttribute('data-mode',saved);}catch(_){}
  mode.addEventListener('click',function(){
    var dark=root.getAttribute('data-mode')==='dark'||(!root.getAttribute('data-mode')&&window.matchMedia&&matchMedia('(prefers-color-scheme: dark)').matches);
    var next=dark?'light':'dark'; root.setAttribute('data-mode',next);
    try{localStorage.setItem('rview-help-mode',next);}catch(_){}
  });
  setLang(body.getAttribute('data-lang')||'en'); apply();
  var start=(location.hash.indexOf('#t-')===0)?location.hash.slice(1):(body.getAttribute('data-topic')?'t-'+body.getAttribute('data-topic'):'');
  if(start) openTopic(start);
  window.addEventListener('hashchange',function(){ if(location.hash.indexOf('#t-')===0) openTopic(location.hash.slice(1)); });
})();
