function e(e){let t=document.createElement(`div`);return t.textContent=e,t.innerHTML}function t(t,n=`info`,r=5e3){let i=n===`error`?`danger`:n,a=e(t),o=document.createElement(`div`);o.className=`alert alert-${i} alert-dismissible fade show position-fixed top-0 end-0 m-3`,o.setAttribute(`role`,`alert`),o.style.zIndex=`1050`,o.innerHTML=`
    ${a}
    <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
  `,document.body.appendChild(o),r>0&&setTimeout(()=>{o.classList.remove(`show`),setTimeout(()=>o.remove(),150)},r)}export{t};