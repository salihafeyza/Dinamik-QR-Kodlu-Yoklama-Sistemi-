const __vite__mapDeps=(i,m=__vite__mapDeps,d=(m.f||(m.f=["./quill-tyVkWpih.js","./rolldown-runtime-9C0vUP4u.js"])))=>i.map(i=>d[i]);
import"./main-PaLfPANz.js";import{a as e,n as t,o as n}from"./demo--EQuiN8M.js";import{a as r,c as i,f as a,i as o,l as s,n as c,o as l,p as u,r as d,t as f,u as p}from"./mail-store-BSUkp21t.js";import{l as m}from"./app-BapP95bT.js";function h(){let h=e=>document.querySelector(e),g=s(),_=g.find(e=>e.id===Number(p(`id`)||1));if(!_){location.replace(`inbox.html`);return}_.unread=!1,e(`mail`,g),a(_.folder);let v=h(`.email-body`);if(_.id!==1){h(`.email-header h3`).textContent=_.subject,h(`.email-meta h5`).textContent=_.from,h(`.email-meta img`)?.remove(),h(`.email-meta .flex-grow-1 .small`).textContent=[f(_),_.cc,_.bcc].filter(Boolean).join(` · `),h(`.email-meta .d-flex > .small`).textContent=_.time,_.ops?(m(async()=>{let{default:e}=await import(`./quill-tyVkWpih.js`).then(e=>e.n);return{default:e}},__vite__mapDeps([0,1]),import.meta.url).then(({default:e})=>{let n=t(`div`,``);v.prepend(n),new e(n,{readOnly:!0,modules:{toolbar:!1}}).setContents(_.ops)}),v.replaceChildren()):v.replaceChildren(t(`p`,`text-break`,_.preview));for(let e of _.files||[])v.append(l(e))}for(let e of v.querySelectorAll(`.attachment-item button`)){let r=e.closest(`.attachment-item`).querySelector(`h6`).textContent;e.onclick=()=>{let e=t(`a`,``);e.download=`${r}.txt`,e.href=`data:text/plain;charset=utf-8,${encodeURIComponent(`${r}

${v.innerText}`)}`,e.click()},e.title=n(`Download text summary`,`Descargar resumen`,`تنزيل الملخص`)}let y=h(`.email-labels-inline`);y.replaceChildren();let b=h(`.email-actions`),x=b.querySelector(`.fa-star`).closest(`button`);function S(){y.replaceChildren();for(let e of _.labels)i.includes(e)&&y.append(t(`span`,`badge me-1 bg-${d[i.indexOf(e)]}`,e));x.setAttribute(`aria-pressed`,String(!!_.starred)),x.querySelector(`i`).className=_.starred?`fas fa-star text-warning`:`far fa-star`}S();let C=t(`select`,`form-select form-select-sm w-auto d-inline-block`),w=n(`Labels`,`Etiquetas`,`التصنيفات`);C.setAttribute(`aria-label`,w),C.append(t(`option`,``,w),...i.map(e=>t(`option`,``,e))),C.onchange=()=>{let{value:e}=C;i.includes(e)&&(_.labels=_.labels.includes(e)?_.labels.filter(t=>t!==e):[..._.labels,e],u(_)&&S(),C.selectedIndex=0)},y.append(C);function T(){u(_)&&(S(),a(_.folder)),y.append(C)}C.addEventListener(`change`,()=>y.append(C)),x.onclick=()=>{_.starred=!_.starred,T()},b.querySelector(`.fa-trash`).closest(`button`).onclick=()=>{_.folder===`trash`?_.folder=_.previous||`inbox`:(_.previous=_.folder,_.folder=`trash`),u(_)&&(location.href=`inbox.html?folder=${_.folder}`)},b.querySelector(`.fa-share`).closest(`button`).onclick=()=>location.href=`compose.html?forward=${_.id}`;function E(e){if(!o(e))return;let n=t(`div`,`my-2`);n.dataset.flowMessage=JSON.stringify({kind:`mail`,threadId:String(e.reply||e.id),messageId:String(e.id),title:e.subject,highlight:p(`id`)===String(e.id)}),v.append(n)}E(_);for(let e of g.filter(e=>e.folder===`sent`&&e.reply===_.id).reverse()){v.append(t(`h6`,`mt-3 border-top pt-3`,`${e.from} · ${e.time}`),t(`p`,`text-break`,e.preview));for(let t of e.files||[])v.append(l(t));E(e)}let D=h(`#replyForm`),O=D.querySelector(`textarea`);O.required=!0;let k=g.find(e=>e.reply===_.id&&e.folder===`drafts`)||r({reply:_.id,to:f(_),subject:`Re: ${_.subject}`,labels:[..._.labels]});O.value=k.preview;let A=t(`small`,`text-muted`);A.setAttribute(`role`,`status`),O.after(A);function j(){k.preview=O.value.trim(),u(k)&&(a(_.folder),A.textContent=n(`Draft saved locally`,`Borrador local guardado`,`تم حفظ المسودة محليًا`))}O.oninput=j;let M=c(k,O.parentElement,j);for(let[e,n]of[...D.querySelectorAll(`button[type=button]`)].entries())n.onclick=()=>{if(e===2){u({...k,deleted:!0})&&location.reload();return}let n=t(`input`,``);n.type=`file`,n.multiple=!0,e===1&&(n.accept=`image/*`),n.onchange=()=>M(n.files),n.click()};for(let e of b.querySelectorAll(`button:has(.fa-reply),button:has(.fa-reply-all)`))e.onclick=()=>{k.cc=e.querySelector(`.fa-reply-all`)?_.cc||(_.id===1?`sarah@example.org,michael@example.org`:``):``,A.textContent=[k.to,k.cc].filter(Boolean).join(`, `),O.focus()};D.onsubmit=e=>{e.preventDefault(),O.value.trim()&&(k.folder=`sent`,k.time=new Date().toLocaleString(),k.preview=O.value.trim(),u(k)&&(location.href=`inbox.html?folder=sent`))}}var g=document.createElement(`style`);g.textContent=`
    .attachment-item {
        transition: all 0.2s ease;
    }
    
    .attachment-item:hover {
        background-color: #f8f9fa;
        transform: translateY(-2px);
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }
    
    .email-actions button {
        transition: all 0.2s ease;
    }
    
    .email-actions button:hover {
        transform: translateY(-1px);
    }
    
    .reply-message {
        animation: slideIn 0.3s ease;
    }
    
    @keyframes slideIn {
        from {
            opacity: 0;
            transform: translateY(10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
`,document.head.appendChild(g),document.readyState===`loading`?document.addEventListener(`DOMContentLoaded`,h):h();