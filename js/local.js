/* As alterações da demonstração duram até fechar ou recarregar a página. */
async function loadLocalDrafts() {
  try {
    const drafts = await PoyDraftStore.read(user.id);
    state.bookDrafts = drafts.filter(item => item.ownerId === user.id);
  } catch {
    state.bookDrafts = [];
  }
}

async function transaction(change) {
  if (cloudBusy) return false;
  const before = structuredClone(state);
  cloudBusy = true;
  main.inert = true;
  try {
    change();
    if (await save()) return true;
  } catch (error) {
    cloudNotice(error.message);
  } finally {
    cloudBusy = false;
    main.inert = false;
  }
  state = before;
  return false;
}

function cloudNotice(message) {
  document.querySelector('#cloud-message').textContent = message;
  document.querySelector('#cloud-notice').hidden = !message;
}
