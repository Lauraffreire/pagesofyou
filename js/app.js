/* Navegação da estante, pesquisa e leitura. */
function render(focus = true) {
  const { view, id } = route();
  if (view === 'inicio') home();
  else if (view === 'livro') reader(id);
  else if (view === 'sobre') about();
  else library();
  if (focus) main.focus();
}

document.addEventListener('click', event => {
  const button = event.target.closest('button');
  if (!button || button.disabled) return;

  if (button.dataset.filter) {
    filter = button.dataset.filter;
    document.querySelectorAll('[data-filter]').forEach(item => item.setAttribute('aria-pressed', item === button));
    updateResults();
  }
  if (button.dataset.action === 'clear-search') {
    query = '';
    filter = 'Todos';
    library();
    document.querySelector('#search').focus();
  }
  if (button.dataset.action === 'previous' || button.dataset.action === 'next') {
    page += button.dataset.action === 'next' ? 1 : -1;
    reader(route().id);
    main.focus();
  }
});

window.addEventListener('hashchange', () => {
  if (location.hash === '#conteudo') return;
  page = 0;
  render();
});

render(false);
