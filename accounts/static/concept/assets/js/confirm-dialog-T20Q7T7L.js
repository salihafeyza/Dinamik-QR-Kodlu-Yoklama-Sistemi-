function e(e={}){let{title:t=`Confirm Action`,message:n=`Are you sure you want to proceed?`,confirmText:r=`Confirm`,cancelText:i=`Cancel`,confirmClass:a=`btn-primary`}=e;return new Promise(e=>{let o=`confirm-modal-${Date.now()}`,s=`
      <div class="modal fade" id="${o}" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
          <div class="modal-content">
            <div class="modal-header">
              <h5 class="modal-title">${t}</h5>
              <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body">
              <p>${n}</p>
            </div>
            <div class="modal-footer">
              <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">${i}</button>
              <button type="button" class="btn ${a}" id="${o}-confirm">${r}</button>
            </div>
          </div>
        </div>
      </div>
    `;document.body.insertAdjacentHTML(`beforeend`,s);let c=document.getElementById(o),l=new bootstrap.Modal(c);document.getElementById(`${o}-confirm`).addEventListener(`click`,()=>{l.hide(),e(!0)}),c.addEventListener(`hidden.bs.modal`,()=>{c.remove(),e(!1)}),l.show()})}function t(t){return e({title:`Delete Confirmation`,message:`Are you sure you want to delete "${t}"? This action cannot be undone.`,confirmText:`Delete`,confirmClass:`btn-danger`})}export{e as n,t};