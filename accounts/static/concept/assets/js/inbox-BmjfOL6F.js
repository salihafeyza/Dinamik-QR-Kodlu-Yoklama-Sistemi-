import"./main-PaLfPANz.js";import{a as e,n as t,o as n}from"./demo--EQuiN8M.js";import{c as r,d as i,f as a,l as o,s,u as c}from"./mail-store-BSUkp21t.js";import"./app-BapP95bT.js";function l(e){let i=e=>t(`span`,``,e).innerHTML;return{...e,from:i(e.from),to:i(e.to),time:i(e.time),initials:i(e.initials),subject:i(e.subject||n(`(No subject)`,`(Sin asunto)`,`(بلا عنوان)`)),preview:i(e.preview),labels:e.labels.filter(e=>r.includes(e)),color:/^[a-z]+$/.test(e.color)?e.color:`secondary`,attachments:e.files?.length||e.attachments}}function u(){let u=c(`folder`),d=[...s,...r].includes(u)?u:`inbox`,f=document.getElementById(`emailItems`),p=document.getElementById(`selectAll`),m=[...document.querySelectorAll(`.email-toolbar button`)],h=t(`input`,`form-check-input me-2`);h.type=`checkbox`;let g=t(`label`,`p-2`);g.append(h,n(`Unread only`,`Solo sin leer`,`غير المقروءة فقط`)),h.onchange=()=>C();let _=t(`button`,`btn btn-sm btn-outline-primary`,n(`Undo`,`Deshacer`,`تراجع`));_.type=`button`,_.hidden=!0,f.before(g,_);let v=()=>[...f.querySelectorAll(`.email-checkbox:checked`)].map(e=>Number(e.value));function y(){let e=v().length;p.checked=e>0&&e===f.querySelectorAll(`.email-checkbox`).length,p.indeterminate=e>0&&!p.checked,m.forEach(t=>t.disabled=!e)}function b(t,n){let r=o();r.filter(e=>t.includes(e.id)).forEach(n),e(`mail`,r)&&(n===x&&d===`inbox`&&(_.hidden=!1,_.onclick=()=>{_.hidden=!0,b(t,e=>{e.folder===`archive`&&x(e)})}),C())}p.onchange=()=>{f.querySelectorAll(`.email-checkbox`).forEach(e=>e.checked=p.checked),y()},f.onchange=y;let x=e=>{e.folder===`drafts`&&(e.unsent=!0),[`trash`,`archive`].includes(e.folder)?e.folder=e.previous||`inbox`:(e.previous=e.folder,e.folder=`archive`)};[`trash`,`archive`].includes(d)&&(m[0].querySelector(`i`).className=`fas fa-undo`,m[0].setAttribute(`aria-label`,n(`Restore`,`Restaurar`,`استعادة`)),m[0].title=m[0].getAttribute(`aria-label`)),m[1].hidden=d===`trash`;let S=[x,e=>{e.previous=e.folder,e.folder=`trash`},e=>e.unread=!1,e=>e.unread=!0,e=>e.starred=!e.starred];m.forEach((e,t)=>e.onclick=()=>b(v(),S[t])),f.onclick=e=>{let t=e.target.closest(`.email-item`);if(!t||e.target.closest(`.email-checkbox`))return;let n=Number(t.dataset.emailId);if(e.target.closest(`.star-toggle`)){b([n],S[4]);return}let r=o().find(e=>e.id===n);r.folder===`drafts`?location.href=r.reply?`details.html?id=${r.reply}`:`compose.html?id=${n}`:location.href=`details.html?id=${n}`},f.onkeydown=e=>{e.key===`Enter`&&e.target.matches(`.email-item`)&&e.target.click()};function C(){let e=o().filter(e=>i(e,d)&&(!h.checked||e.unread));a(d),p.disabled=!e.length,e.length?(w(e),y(),f.querySelectorAll(`.star-toggle`).forEach((t,r)=>{t.setAttribute(`aria-label`,n(`Star`,`Destacar`,`تمييز`)),t.setAttribute(`aria-pressed`,String(!!e[r].starred))})):(f.replaceChildren(t(`p`,`text-center text-muted py-5`,n(`No emails`,`Sin correos`,`لا رسائل`))),y())}C(),window.addEventListener(`pageshow`,C);function w(e){f.innerHTML=e.map(l).map(e=>`
            <div tabindex="0" class="email-item border-bottom p-3 hover-bg-light ${e.unread?`fw-bold`:``}" data-email-id="${e.id}">
                <div class="d-flex align-items-center">
                    <div class="form-check me-3">
                        <input class="form-check-input email-checkbox" type="checkbox" value="${e.id}">
                    </div>
                    <div class="avatar bg-${e.color} text-white rounded-circle d-flex align-items-center justify-content-center me-3">
                        <span class="avatar-initial">${e.initials}</span>
                    </div>
                    <div style="min-width:0" class="flex-grow-1 min-width-0">
                        <div class="d-flex flex-wrap text-break align-items-center mb-1">
                            <h6 class="mb-0 me-2">${e.from}</h6>
                            ${e.to?`<small class="text-muted">to ${e.to}</small>`:``}
                            ${e.attachments?`<i class="fa-solid fa-paperclip text-muted ms-2"></i>`:``}
                            <div class="ms-auto text-muted small">${e.time}</div>
                        </div>
                        <div class="text-truncate">${e.subject}</div>
                        <div class="text-muted small text-truncate">${e.preview}</div>
                        ${e.labels.length>0?`
                            <div class="mt-1">
                                ${e.labels.map(e=>`
                                    <span class="badge bg-${T(e)} me-1">${e}</span>
                                `).join(``)}
                            </div>
                        `:``}
                    </div>
                    <button class="star-toggle btn btn-link text-decoration-none ms-2 hover-text-warning" data-email-id="${e.id}">
                        <i class="fa${e.starred?`s`:`r`} fa-star ${e.starred?`text-warning`:`text-muted`}"></i>
                    </button>
                </div>
            </div>
        `).join(``)}function T(e){return{work:`success`,personal:`primary`,important:`warning`,private:`danger`}[e]||`secondary`}}var d=document.createElement(`style`);d.textContent=`
    .avatar {
        width: 40px !important;
        height: 40px !important;
        min-width: 40px !important;
        min-height: 40px !important;
        display: flex;
        align-items: center;
        justify-content: center;
        flex-shrink: 0;
    }
    
    .avatar-initial {
        font-size: 0.875rem;
        font-weight: 600;
        color: white;
        line-height: 1;
    }
    
    .hover-bg-light:hover {
        background-color: #f8f9fa !important;
        cursor: pointer;
    }
    
    .hover-text-warning:hover {
        color: #ffc107 !important;
        cursor: pointer;
    }
    
    .min-width-0 {
        min-width: 0;
    }
    
    .email-item {
        transition: background-color 0.15s ease-in-out;
    }
    
    .email-checkbox {
        cursor: pointer;
    }
    
    .list-group-item-action:hover {
        background-color: #f8f9fa;
    }
    
    .list-group-item-action.active {
        background-color: #e9ecef;
        color: #212529;
        border-color: transparent;
    }
`,document.head.appendChild(d),document.readyState===`loading`?document.addEventListener(`DOMContentLoaded`,u):u();