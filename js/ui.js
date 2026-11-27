/* Componentes da biblioteca e do leitor. */
function route() {
  const [view, id] = location.hash.slice(1).split('/');
  return {
    view: view || 'inicio',
    id
  };
}

function bookById(id) {
  return state.books.find(book => book.id === id);
}

function cover(book) {
  const color = /^#[a-f0-9]{6}$/i.test(book.color) ? book.color : '#697658';
  return `<div class="cover" style="--cover:${color};--cover-ink:${book.coverInk || '#fff8e8'}"><small>PAGES OF YOU</small><span class="cover-name">${e(book.name)}</span><span class="cover-symbol" aria-hidden="true">${e(book.symbol || '✳')}</span></div>`;
}

function card(book) {
  return `<article class="shelved-book">
    <div class="shelved-book-cover">${cover(book)}</div>
    <div class="book-list-actions">
      <span class="badge">Público — biblioteca e instalação</span>
      <a class="button" href="#livro/${e(book.id)}" aria-label="Ver livro de ${e(book.name)}">Ver livro</a>
    </div>
    </article>`;
}

function updateResults() {
  const normalized = value => value.normalize('NFD').replace(/[\u0300-\u036f]/g, '').toLowerCase();
  const books = state.books.filter(book => book.visibility === 'public' && (filter === 'Todos' || book
    .category === filter) && normalized(book.name).includes(normalized(query)));
  document.querySelector('#book-results').innerHTML = books.length ?
    '<div class="owned-bookshelves">' + books.map(card).join('') + '</div>' :
    '<div class="empty"><h3>Não encontrámos esse livro.</h3><p>Experimente outro nome ou selecione «Todos».</p><button class="button secondary" data-action="clear-search">Limpar pesquisa e filtros</button></div>';
  document.querySelector('#result-count').textContent =
    `${books.length} livros públicos para descobrir`;
}

function media(memory) {
  if (!memory.media || !
    /^data:(image\/(png|jpeg|webp|gif)|audio\/(mpeg|wav|ogg|mp4)|video\/(mp4|webm));base64,/.test(memory
      .media)) return '';
  const src = e(memory.media);
  if (memory.media.startsWith('data:image/'))
  return `<img class="media" src="${src}" alt="${e(memory.mediaDescription || memory.title)}">`;
  return memory.media.startsWith('data:audio/') ?
    `<audio class="media" controls src="${src}" aria-label="${e(memory.title)}"></audio>` :
    `<video class="media" controls src="${src}" aria-label="${e(memory.title)}"></video>`;
}

function reading(book, memory) {
  return `<div class="reading ${book.layout === 'minimal' ? 'minimal' : ''}"><section class="dedication"><span class="eyebrow">Um livro de memórias</span><h2>${e(book.name)}</h2><p><em>${e(book.subtitle)}</em></p><span aria-hidden="true">✳</span></section><section>${memory ? `<span class="eyebrow">Uma memória partilhada</span><h2>${e(memory.title)}</h2>${media(memory)}<p>${e(memory.text)}</p><small class="muted">Partilhada por ${e(memory.author)}</small>` : '<h2>Uma história por começar</h2><p>As primeiras memórias vão dar vida a estas páginas.</p>'}</section></div>`;
}

function about() {
  main.innerHTML = `<article class="page prose">
    <span class="eyebrow">Sobre o projeto</span>
    <h1>Uma vida nunca cabe numa só história.</h1>
    <p>O Pages of You reúne histórias e memórias sobre pessoas e momentos partilhados. Cada livro pode incluir histórias, fotografias e vozes de quem faz parte da sua vida.</p>
    <h2>Um lugar para voltar, ao seu ritmo</h2>
    <p>Recordar pode trazer emoções diferentes. Pode parar a leitura a qualquer momento e regressar quando desejar. Não há reprodução automática de áudio ou vídeo.</p>
    <h2>Fase 2</h2>
    <p>Esta versão apresenta os livros de demonstração da fase 2 do projeto.</p>
    <a class="button" href="#biblioteca">Explorar a biblioteca →</a>
    </article>`;
}

function missing() {
  main.innerHTML =
    '<div class="page"><h1>Não encontrámos este livro.</h1><p>Pode ter sido removido ou a ligação estar incompleta.</p><a class="button" href="#biblioteca">Voltar à biblioteca</a></div>';
}
