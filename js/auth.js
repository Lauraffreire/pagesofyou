/* Navegação protegida, diálogos. */
function back(href = '#area', text = 'Voltar à área pessoal') {
  return '<a class="back-link" href="' + e(href) + '">← ' + e(text) + '</a>';
}

async function navigate(hash, allow = false) {
  if (cloudBusy || draftSaving) return;
  if (dirty && !allow) {
    if (editorCache?.key.startsWith('book/')) {
      if (!await saveBookDraft()) return;
      modalCancel = null;
      if (modal.open) modal.close();
      dirty = false;
      draft = null;
      editorCache = null;
      navigate(hash, true);
      return;
    }
    confirmDialog('Descartar estas alterações?', 'Tem alterações por guardar. Se sair, serão perdidas.',
  () => {
      dirty = false;
      draft = null;
      editorCache = null;
      navigate(hash, true);
    }, 'Sim, descartar', 'Continuar a editar');
    return;
  }
  if (allow) dirty = false;
  if (hash === location.hash) render();
  else location.hash = hash;
}

function confirmDialog(title, text, callback, yes = 'Sim, confirmar', no = 'Não, voltar') {
  const previous = modal.open ? document.querySelector('#modal-content').innerHTML : '';
  openModal('<h2 id="modal-title">' + e(title) +
    '</h2><p>' + e(text) + '</p><div class="panel-actions"><button class="button secondary" data-action="close-modal" autofocus>' +
    e(no) + '</button><button class="button" id="confirm-operation">' + e(yes) + '</button></div>');
  modalCancel = previous ? () => openModal(previous) : null;
  document.querySelector('#confirm-operation').onclick = async () => {
    modalCancel = null;
    modal.close();
    try { await callback(); }
    catch (error) { cloudNotice(error.message); }
  };
}

function closeModal() {
  modal.close();
  const callback = modalCancel;
  modalCancel = null;
  if (callback) callback();
}
