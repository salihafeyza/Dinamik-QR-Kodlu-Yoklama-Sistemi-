import"./main-PaLfPANz.js";import{t as e}from"./quill-tyVkWpih.js";import{n as t}from"./confirm-dialog-T20Q7T7L.js";import{o as n}from"./demo--EQuiN8M.js";import{a as r,f as i,l as a,n as o,p as s,u as c}from"./mail-store-BSUkp21t.js";import"./app-BapP95bT.js";function l(){let l=new e(`#emailEditor`,{theme:`snow`,placeholder:`Write your message here...`,modules:{toolbar:[[`bold`,`italic`,`underline`,`strike`],[`blockquote`,`code-block`],[{header:1},{header:2}],[{list:`ordered`},{list:`bullet`}],[{script:`sub`},{script:`super`}],[{indent:`-1`},{indent:`+1`}],[{direction:`rtl`}],[{size:[`small`,!1,`large`,`huge`]}],[{header:[1,2,3,4,5,6,!1]}],[{color:[]},{background:[]}],[{font:[]}],[{align:[]}],[`clean`],[`link`]]}}),u=document.getElementById(`composeForm`),d=e=>document.getElementById(e),f=a().find(e=>e.id===Number(c(`forward`))),p=a().find(e=>e.folder===`drafts`&&e.id===Number(c(`id`)))||r(f?{subject:`Fwd: ${f.subject}`,preview:f.preview,files:f.files||[]}:{}),m={to:`toEmail`,cc:`ccEmail`,bcc:`bccEmail`,subject:`emailSubject`};for(let[e,t]of Object.entries(m))d(t).value=p[e]||``,[`cc`,`bcc`].includes(e)&&(d(t).type=`email`,d(t).multiple=!0);d(`toEmail`).required=d(`emailSubject`).required=!0,p.ops?l.setContents(p.ops):l.setText(p.preview),i(`drafts`);function h(e=`drafts`){for(let[e,t]of Object.entries(m))p[e]=d(t).value.trim();p.preview=l.getText().trim(),p.ops=l.getContents().ops,p.folder=e,p.time=new Date().toLocaleString();let t=s(p);return t&&e===`drafts`&&c(`id`)!==String(p.id)&&history.replaceState(history.state,``,`?id=${p.id}`),t&&i(e),t}u.oninput=e=>{e.target.matches(`input.form-control`)&&h()},l.on(`text-change`,()=>h());let g=d(`fileAttachment`),_=u.querySelector(`.attachment-area`);_.querySelector(`.small`).textContent=n(`Local files · 500 KB max`,`Archivos locales · máximo 500 KB`,`ملفات محلية · 500 كيلوبايت كحد أقصى`);let v=o(p,_,()=>h());g.onchange=()=>v(g.files),_.ondragover=e=>{e.preventDefault(),_.classList.add(`drag-over`)},_.ondragleave=()=>_.classList.remove(`drag-over`),_.ondrop=e=>{e.preventDefault(),_.classList.remove(`drag-over`),v(e.dataTransfer.files)},u.onsubmit=e=>{e.preventDefault(),h(`sent`)&&(location.href=`inbox.html?folder=sent`)},u.querySelector(`button:has(.fa-save)`).onclick=()=>{h()&&(location.href=`inbox.html?folder=drafts`)},u.querySelector(`button:has(.fa-trash)`).onclick=async()=>{await t({title:n(`Discard`,`Descartar`,`تجاهل`),message:n(`Delete this draft?`,`¿Eliminar el borrador?`,`حذف المسودة؟`),confirmText:n(`Delete`,`Eliminar`,`حذف`)})&&s({...p,deleted:!0})&&(location.href=`inbox.html`)}}var u=document.createElement(`style`);u.textContent=`
    .attachment-area.drag-over {
        background-color: #e9ecef;
        border-color: #5969ff;
        border-style: dashed;
    }
    
    .attachment-area.drag-over * {
        pointer-events: none;
    }
    
    #emailEditor {
        min-height: 300px;
    }
    
    .ql-toolbar {
        border-top-left-radius: 0.375rem;
        border-top-right-radius: 0.375rem;
    }
    
    .ql-container {
        border-bottom-left-radius: 0.375rem;
        border-bottom-right-radius: 0.375rem;
    }
`,document.head.appendChild(u),document.readyState===`loading`?document.addEventListener(`DOMContentLoaded`,l):l();