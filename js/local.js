/* Coleção da Fase 2 guardada no navegador. */
async function bootstrapLocal() {
  user = { id: 'phase-two-local', name: 'Perfil local' };
  state.books = structuredClone(phaseTwoBooks);
  try {
    const stored = await PoyDraftStore.readCollection();
    if (stored) state = stored;
    cloudReady = true;
  } catch {
    cloudNotice('Não foi possível abrir o armazenamento local. A coleção de demonstração continua disponível.');
  }
  started = true;
  render(false);
}

async function transaction(change) {
  if (cloudBusy) return false;
  if (!cloudReady) {
    announce('O armazenamento local está indisponível.');
    return false;
  }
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

const localTransaction = transaction;

function cloudNotice(message) {
  document.querySelector('#cloud-message').textContent = message;
  document.querySelector('#cloud-notice').hidden = !message;
}
