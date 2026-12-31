document.querySelector('#year').textContent = new Date().getFullYear();

const photos = document.querySelector('.photos');
const slides = [...photos.children];
const filename = document.querySelector('#filename');
const play = document.querySelector('#play');
const zoomButton = document.querySelector('#zoom');
const fitButton = document.querySelector('#fit');
const reducedMotion = matchMedia('(prefers-reduced-motion: reduce)');
let current = 0;
let timer;
let fade;

function finishFade() {
  fade?.cancel();
  fade = undefined;
  photos.querySelector('.outgoing')?.classList.remove('outgoing');
}

function advance(step) {
  const previous = slides[current];
  const crossfade = !fade && !reducedMotion.matches;
  finishFade();
  previous.setAttribute('aria-hidden', 'true');
  current = (current + step + slides.length) % slides.length;
  const slide = slides[current];
  slide.removeAttribute('aria-hidden');
  filename.textContent = slide.dataset.name;
  targetAngle = 0;
  zoom = 0;
  render(false);
  if (crossfade && slide.naturalWidth) {
    previous.classList.add('outgoing');
    fade = slide.animate([{ opacity: 0 }, { opacity: 1 }], 320);
    fade.onfinish = event => {
      if (event.target === fade) finishFade();
    };
  }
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

// Keep the requested destination separate from the last frame on screen.
// Zoom 0 fills the hero; all other zooms are multiples of the complete fit.
let targetAngle = 0;
let zoom = 0;
let angle = 0;
let scale = 1;
let frame;

function ease(t) {
  return t * t * (3 - 2 * t);
}

function magnify(from, to, t) {
  return from * (to / from) ** ease(t);
}

function render(animate) {
  cancelAnimationFrame(frame);
  finishFade();
  zoomButton.disabled = zoom >= 3;
  fitButton.disabled = zoom === 1;
  const slide = slides[current];
  if (!slide.naturalWidth) return;
  const viewport = photos.getBoundingClientRect();
  if (!viewport.width || !viewport.height) return;
  // Work in units of viewer width. The image and its transform origin stay
  // centered as the browser resizes, including between animation frames.
  const height = viewport.height / viewport.width;
  const imageHeight = slide.naturalHeight / slide.naturalWidth;
  slide.classList.add('positioned');

  function fitAt(degrees) {
    const radians = degrees * Math.PI / 180;
    const c = Math.abs(Math.cos(radians));
    const s = Math.abs(Math.sin(radians));
    return Math.min(1 / (c + imageHeight * s), height / (s + imageHeight * c));
  }

  function draw(degrees, size) {
    angle = degrees;
    scale = size;
    slide.style.transform = `rotate(${angle}deg) scale(${scale})`;
  }

  const fit = fitAt(targetAngle);
  const end = zoom ? fit * zoom : Math.max(1, height / imageHeight);
  if (!animate || reducedMotion.matches) return draw(targetAngle, end);

  const start = angle;
  const from = scale;
  const delta = targetAngle - start;
  const before = Math.min(from, fitAt(start));
  const after = Math.min(end, fit);
  // As in turn.blood, fit before spinning, constrain every intermediate
  // bounding box, then restore any zoom requested during the turn.
  const lead = from > before + .00001 ? 100 : 0;
  const tail = end > after + .00001 ? 100 : 0;
  const spin = Math.min(440 - lead - tail, Math.max(120, 240 * Math.abs(delta) / 90));
  const duration = delta ? lead + spin + tail : 150;
  const started = performance.now();
  function tick(now) {
    const elapsed = Math.max(0, now - started);
    if (elapsed >= duration) return draw(targetAngle, end);
    if (!delta) {
      draw(start, magnify(from, end, elapsed / duration));
    } else if (elapsed < lead) {
      draw(start, magnify(from, before, elapsed / lead));
    } else if (elapsed < lead + spin) {
      const t = ease((elapsed - lead) / spin);
      const degrees = start + delta * t;
      draw(degrees, Math.min(fitAt(degrees), before + (after - before) * t));
    } else {
      draw(targetAngle, magnify(after, end, (elapsed - lead - spin) / tail));
    }
    frame = requestAnimationFrame(tick);
  }
  frame = requestAnimationFrame(tick);
}

function changeView(step, value) {
  pause();
  targetAngle += step * 90;
  zoom = value;
  render(true);
}

zoomButton.addEventListener('click', () => changeView(0, Math.min(3, (zoom || 1) + .5)));
fitButton.addEventListener('click', () => changeView(0, 1));
document.querySelector('#left').addEventListener('click', () => changeView(-1, 1));
document.querySelector('#right').addEventListener('click', () => changeView(1, 1));
for (const slide of slides) {
  slide.addEventListener('load', () => {
    if (slide === slides[current]) render(false);
  });
}
reducedMotion.addEventListener('change', () => render(false));
render(false);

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
