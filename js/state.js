/* Estado da biblioteca da fase 2. */
const state = { books: phaseTwoBooks };
let filter = 'Todos';
let query = '';
let page = 0;
const main = document.querySelector('main');
const escapeHTML = value => String(value ?? '').replace(/[&<>"']/g, c => ({
  '&': '&amp;',
  '<': '&lt;',
  '>': '&gt;',
  '"': '&quot;',
  "'": '&#39;'
} [c]));
const e = escapeHTML;
