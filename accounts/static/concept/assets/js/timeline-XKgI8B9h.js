import"./main-PaLfPANz.js";import"./app-BapP95bT.js";import{a as e,i as t,n,o as r,t as i}from"./demo--EQuiN8M.js";import{t as a}from"./toast-Ba3aUESP.js";import{n as o,t as s}from"./button-loading-D7DcIxET.js";function c(){let c=new Set([`user`,`system`,`security`,`transaction`,`milestone`]),l=document.getElementById(`dateFilter`),u=document.getElementById(`userSearch`),d=n(`div`,`mt-2`),f=[`From`,`To`].map(e=>{let t=n(`input`,`form-control mb-2`);return t.type=`date`,t.setAttribute(`aria-label`,e),t.onchange=v,d.append(t),t});d.hidden=!0,l.after(d);let p=document.getElementById(`timeline`),m=0;for(let e of p.children)e.matches(`.timeline-date`)?m++:e.matches(`.timeline-item`)&&(e.dataset.days=String(m-1));let h=e=>{let t=new Date;return t.setDate(t.getDate()-e),[t.getFullYear(),String(t.getMonth()+1).padStart(2,`0`),String(t.getDate()).padStart(2,`0`)].join(`-`)};function g(e){let t=Number(e.dataset.days||0);return l.value===`custom`?(!f[0].value||h(t)>=f[0].value)&&(!f[1].value||h(t)<=f[1].value):t<({today:1,week:7,month:31,year:366}[l.value]||366)}l.onchange=()=>{d.hidden=l.value!==`custom`,v()},u.oninput=v;for(let e of p.querySelectorAll(`.dropdown-item, [data-block] + button, [data-type=transaction] button`)){let t=e.closest(`.timeline-item`);e.onclick=a=>{a.preventDefault();let o=[t.querySelector(`.timeline-header`).textContent.trim().replace(/\s+/g,` `),...Array.from(t.querySelectorAll(`.timeline-body p`),e=>e.textContent.trim())].join(`
`),{body:s,footer:c}=i(e.textContent.trim());if(s.append(n(`p`,`text-break`,o)),e.querySelector(`.fa-share`)){let e=n(`textarea`,`form-control`);e.value=o,e.readOnly=!0,e.onfocus=()=>e.select(),s.append(e)}else{let e=n(`a`,`btn btn-primary`,r(`Download`,`Descargar`,`تنزيل`));e.href=`data:text/plain;charset=utf-8,${encodeURIComponent(o)}`,e.download=`activity.txt`,c.append(e)}}}let _=document.querySelectorAll(`.activity-filters input[type="checkbox"]`);_.forEach(e=>{e.addEventListener(`change`,v)});function v(){c.clear(),_.forEach(e=>{e.checked&&c.add(e.value)}),document.querySelectorAll(`.timeline-item`).forEach(e=>{let{type:t}=e.dataset;c.has(t)&&g(e)&&e.textContent.toLowerCase().includes(u.value.trim().toLowerCase())?e.style.display=`flex`:e.style.display=`none`})}document.getElementById(`applyFilters`).addEventListener(`click`,function(){o(this,`Applying...`),setTimeout(()=>{v(),a(`Filters applied successfully!`,`success`),s(this)},500)}),document.getElementById(`resetFilters`).addEventListener(`click`,()=>{_.forEach(e=>{e.checked=!0}),document.getElementById(`dateFilter`).value=`week`,d.hidden=!0,document.getElementById(`userSearch`).value=``,v()}),document.getElementById(`refreshTimeline`).addEventListener(`click`,function(){o(this,`Refreshing...`),setTimeout(()=>{x(),v(),a(`Timeline refreshed!`,`info`),s(this)},1e3)}),document.getElementById(`exportTimeline`).addEventListener(`click`,function(){o(this,`Exporting...`),setTimeout(()=>{w(),s(this,`<i class="fas fa-check me-1"></i>Exported!`)},1500)}),document.getElementById(`loadMore`).addEventListener(`click`,function(){o(this,`Loading...`),setTimeout(()=>{S(),v(),this.hidden=!0,s(this)},1e3)}),document.addEventListener(`click`,e=>{if(e.target.closest(`[data-like]`)){let t=e.target.closest(`button`);t.classList.toggle(`active`);let n=t.querySelector(`i`);t.classList.contains(`active`)?(n.classList.remove(`far`),n.classList.add(`fas`),t.classList.remove(`btn-outline-primary`),t.classList.add(`btn-primary`)):(n.classList.remove(`fas`),n.classList.add(`far`),t.classList.remove(`btn-primary`),t.classList.add(`btn-outline-primary`))}if(e.target.closest(`[data-reply]`)){let t=e.target.closest(`.timeline-body`);t.querySelector(`.reply-input`)||t.insertAdjacentHTML(`beforeend`,`
                    <div class="reply-input mt-3">
                        <div class="input-group">
                            <input type="text" class="form-control" placeholder="Write a reply...">
                            <button class="btn btn-primary" type="button">Send</button>
                        </div>
                    </div>
                `)}}),document.addEventListener(`click`,e=>{if(e.target.matches(`.reply-input button`)){let t=e.target.previousElementSibling.value.trim();if(t){let n=e.target.closest(`.reply-input`);n.insertAdjacentHTML(`beforebegin`,`
                    <div class="card bg-light mt-2">
                        <div class="card-body py-2">
                            <div class="d-flex align-items-center">
                                <img src="https://ui-avatars.com/api/?name=Current+User&background=667eea&color=fff" alt="Avatar" class="rounded-circle me-2" width="24" height="24">
                                <div class="flex-grow-1">
                                    <small class="fw-bold">You</small>
                                    <p class="mb-0 small" data-no-i18n></p>
                                </div>
                                <small class="text-muted">Just now</small>
                            </div>
                        </div>
                    </div>
                `),n.previousElementSibling.querySelector(`p`).textContent=t,n.remove(),a(`Reply posted!`,`success`)}}});let y=document.querySelector(`[data-block]`);function b(){let e=!!t(`timeline.block`)[0];y.textContent=e?r(`Unblock · Demo`,`Desbloquear · Demo`,`إلغاء الحظر · تجربة`):r(`Block IP`,`Bloquear IP`,`حظر العنوان`),y.classList.toggle(`btn-danger`,!e),y.classList.toggle(`btn-success`,e),y.setAttribute(`aria-pressed`,String(e))}y.onclick=()=>{e(`timeline.block`,[!t(`timeline.block`)[0]])&&b()},b();function x(){document.querySelector(`.timeline-date`).insertAdjacentHTML(`afterend`,`
            <div class="timeline-item new-item" data-type="user">
                <div class="timeline-marker bg-primary"></div>
                <div class="timeline-content">
                    <div class="timeline-header">
                        <img src="https://ui-avatars.com/api/?name=New+Activity&background=667eea&color=fff" alt="Avatar" class="rounded-circle me-2" width="32" height="32">
                        <div class="flex-grow-1">
                            <h6 class="mb-0">System <small class="text-muted">new user registered</small></h6>
                            <small class="text-muted"><i class="far fa-clock me-1"></i>Just now</small>
                        </div>
                        <span class="badge bg-info">New</span>
                    </div>
                    <div class="timeline-body">
                        <p class="mb-0">A new user has joined the platform.</p>
                    </div>
                </div>
            </div>
        `),setTimeout(()=>{document.querySelector(`.new-item`).classList.add(`animate-in`)},100)}function S(){let e=[{type:`user`,title:`Sarah Wilson`,action:`uploaded documents`,time:`3 days ago`,body:`Uploaded 5 new documents to the shared folder.`,avatar:`Sarah+Wilson`,bgColor:`9b59b6`},{type:`system`,title:`System Update`,action:`installed successfully`,time:`4 days ago`,body:`Version 2.1.0 has been installed with new features and bug fixes.`,icon:`fas fa-download text-info`},{type:`transaction`,title:`Payment Received`,action:`from client`,time:`5 days ago`,body:`Invoice #INV-2024-0156 has been paid.`,amount:`+$1,250.00`}],t=document.getElementById(`loadMore`).parentElement;e.forEach(e=>{let n=C(e);t.insertAdjacentHTML(`beforebegin`,n),t.previousElementSibling.dataset.days=`3`})}function C(e){let t=``;e.avatar?t=`<img src="https://ui-avatars.com/api/?name=${e.avatar}&background=${e.bgColor||`667eea`}&color=fff" alt="Avatar" class="rounded-circle me-2" width="32" height="32">`:e.icon&&(t=`<i class="${e.icon} me-2"></i>`);let n={user:`bg-primary`,system:`bg-warning`,security:`bg-danger`,transaction:`bg-success`,milestone:`bg-info`}[e.type]||`bg-secondary`;return`
            <div class="timeline-item" data-type="${e.type}">
                <div class="timeline-marker ${n}"></div>
                <div class="timeline-content">
                    <div class="timeline-header">
                        ${t}
                        <div class="flex-grow-1">
                            <h6 class="mb-0">${e.title} <small class="text-muted">${e.action}</small></h6>
                            <small class="text-muted"><i class="far fa-clock me-1"></i>${e.time}</small>
                        </div>
                        ${e.amount?`<span class="fw-bold text-success">${e.amount}</span>`:``}
                    </div>
                    <div class="timeline-body">
                        <p class="mb-0">${e.body}</p>
                    </div>
                </div>
            </div>
        `}function w(){let e=document.querySelectorAll(`.timeline-item:not([style*="display: none"])`),t=[];e.forEach(e=>{let n=e.querySelector(`.timeline-header`),r=e.querySelector(`.timeline-body`),i=n.querySelector(`.flex-grow-1 > small`)?.textContent||``,a=n.querySelector(`h6`).textContent,o=r.querySelector(`p`)?.textContent||``;t.push({time:i,title:a,content:o,type:e.dataset.type})});let n=`Time,Title,Content,Type
${t.map(e=>`"${e.time}","${e.title}","${e.content}","${e.type}"`).join(`
`)}`,r=new Blob([n],{type:`text/csv`}),i=window.URL.createObjectURL(r),a=document.createElement(`a`);a.href=i,a.download=`timeline_export.csv`,a.click(),window.URL.revokeObjectURL(i)}}document.readyState===`loading`?document.addEventListener(`DOMContentLoaded`,c):c();