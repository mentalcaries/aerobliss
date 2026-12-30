document.querySelector('#year').textContent = new Date().getFullYear();

const photos = document.querySelector('.photos');
const slides = [...photos.children];
const filename = document.querySelector('#filename');
const play = document.querySelector('#play');
let current = 0;
let timer;

function advance(step) {
  slides[current].setAttribute('aria-hidden', 'true');
  current = (current + step + slides.length) % slides.length;
  slides[current].removeAttribute('aria-hidden');
  filename.textContent = `${slides[current].dataset.name}.jpg – ${current + 1} / ${slides.length}`;
}

function pause() {
  clearInterval(timer);
  timer = undefined;
  play.setAttribute('aria-pressed', 'false');
  play.title = 'Play slideshow';
  filename.setAttribute('aria-live', 'polite');
}

function browse(step) {
  pause();
  advance(step);
}

play.addEventListener('click', () => {
  if (timer) return pause();
  play.setAttribute('aria-pressed', 'true');
  play.title = 'Pause slideshow';
  filename.setAttribute('aria-live', 'off');
  advance(1);
  timer = setInterval(() => advance(1), 3500);
});
document.querySelector('#prev').addEventListener('click', () => browse(-1));
document.querySelector('#next').addEventListener('click', () => browse(1));
document.addEventListener('visibilitychange', () => {
  if (document.hidden) pause();
});
document.addEventListener('keydown', event => {
  if (event.altKey || event.ctrlKey || event.metaKey || event.shiftKey || event.defaultPrevented) return;
  if (event.key === 'Escape') pause();
  if (event.key !== 'ArrowLeft' && event.key !== 'ArrowRight') return;
  event.preventDefault();
  browse(event.key === 'ArrowLeft' ? -1 : 1);
});

let start;
photos.addEventListener('touchstart', event => {
  start = event.touches.length === 1 ? event.touches[0] : null;
}, {passive: true});
photos.addEventListener('touchend', event => {
  if (!start) return;
  const dx = event.changedTouches[0].clientX - start.clientX;
  const dy = event.changedTouches[0].clientY - start.clientY;
  start = null;
  if (Math.abs(dx) > Math.max(40, Math.abs(dy))) browse(dx < 0 ? 1 : -1);
});
document.querySelector('.controls').hidden = false;
