(async()=>{
  const q=new URLSearchParams(location.search), name=q.get('name'), errs=[]; addEventListener('error',e=>errs.push(String(e.message)));
  const wait=ms=>new Promise(r=>setTimeout(r,ms)), send=d=>fetch('/log',{method:'POST',body:JSON.stringify({name,errs,ua:navigator.userAgent,...d})});
  document.documentElement.style.scrollBehavior='auto'; await wait(2500);
  const H=document.querySelector('.pin').offsetHeight;
  if(q.has('at')){scrollTo(0,+q.get('at')*H);await wait(600);return send({y:scrollY,H,vw:innerWidth,ih:innerHeight,sw:document.documentElement.scrollWidth});}
  const run=async(a,z,secs)=>{const t=[];let t0=performance.now(),l=t0;for(;;){await new Promise(requestAnimationFrame);const n=performance.now();t.push(n-l);l=n;const p=(n-t0)/(secs*1000);if(p>=1)break;scrollTo(0,(a+(z-a)*p)*H);}t.shift();const s=[...t].sort((x,y)=>x-y);
    return {frames:t.length,fps:+(1000*t.length/t.reduce((x,y)=>x+y)).toFixed(1),p95:+s[Math.floor(s.length*.95)].toFixed(1),worst:+s.at(-1).toFixed(1),over20ms:t.filter(x=>x>20).length};};
  await run(0,2.9,3); scrollTo(0,0); await wait(300);
  const hero=await run(0,2.9,8), rest=await run(3.9,(document.body.scrollHeight-H)/H,8);
  send({hero,rest});
})();
