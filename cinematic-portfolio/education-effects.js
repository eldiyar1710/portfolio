(() => {
  const cards = [...document.querySelectorAll('#education .profile-card')];
  if (!cards.length) return;
  const reduced = matchMedia('(prefers-reduced-motion: reduce)').matches;
  const labels = ['KATU', 'A−', 'IITU', '✦'];
  const colors = ['#d8dce7', '#d0d9ff', '#b9e8f0', '#f0d8a2'];
  const section = document.getElementById('education');
  section.classList.add('edu-enhanced');

  const reveal = new IntersectionObserver(entries => {
    for (const entry of entries) if (entry.isIntersecting) {
      entry.target.classList.add('edu-revealed');
      reveal.unobserve(entry.target);
    }
  }, { threshold: .15 });

  cards.forEach((card, index) => {
    card.style.setProperty('--pixel-color', colors[index]);
    card.style.setProperty('--edu-delay', `${index * 95}ms`);
    card.appendChild(Object.assign(document.createElement('span'), { className: 'edu-card-index', textContent: `0${index + 1}` }));
    const canvas = document.createElement('canvas');
    canvas.className = 'edu-pixels';
    canvas.setAttribute('aria-hidden', 'true');
    card.prepend(canvas);
    reveal.observe(card);

    const ctx = canvas.getContext('2d', { alpha: true });
    let dots = [], width = 0, height = 0, visible = false, pointer = {x: -999, y: -999, active: false}, last = 0;
    const visibility = new IntersectionObserver(entries => { visible = entries[0].isIntersecting; }, { threshold: 0 });
    visibility.observe(card);

    function setup() {
      const rect = canvas.getBoundingClientRect();
      width = Math.round(rect.width); height = Math.round(rect.height);
      if (!width || !height) return;
      const dpr = Math.min(devicePixelRatio || 1, 2);
      canvas.width = Math.round(width * dpr); canvas.height = Math.round(height * dpr);
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
      const sample = document.createElement('canvas');
      sample.width = Math.ceil(width / 4); sample.height = Math.ceil(height / 4);
      const sc = sample.getContext('2d', { willReadFrequently: true });
      sc.clearRect(0, 0, sample.width, sample.height);
      sc.fillStyle = '#fff'; sc.textAlign = 'center'; sc.textBaseline = 'middle';
      sc.font = `900 ${Math.min(sample.height * .63, sample.width / Math.max(2.3, labels[index].length * .68))}px Arial, sans-serif`;
      sc.fillText(labels[index], sample.width / 2, sample.height / 2 + 1);
      const pixels = sc.getImageData(0, 0, sample.width, sample.height).data;
      dots = [];
      for (let y = 0; y < sample.height; y++) for (let x = 0; x < sample.width; x++) {
        const a = pixels[(y * sample.width + x) * 4 + 3];
        if (a < 90) continue;
        const px = (x + .5) * 4, py = (y + .5) * 4;
        dots.push({ bx: px, by: py, x: px, y: py, vx: 0, vy: 0, alpha: a / 255 });
      }
      draw();
    }
    function draw() {
      ctx.clearRect(0, 0, width, height);
      ctx.fillStyle = colors[index];
      for (const dot of dots) {
        ctx.globalAlpha = dot.alpha * .88;
        ctx.fillRect(dot.x, dot.y, 2.9, 2.9);
      }
      ctx.globalAlpha = 1;
    }
    function frame(t) {
      requestAnimationFrame(frame);
      if (!visible || reduced || t - last < 16) return;
      last = t;
      for (const dot of dots) {
        const dx = dot.x - pointer.x, dy = dot.y - pointer.y, dist = Math.hypot(dx, dy);
        if (pointer.active && dist < 56 && dist > 0) {
          const force = (1 - dist / 56) * 1.25;
          dot.vx += dx / dist * force; dot.vy += dy / dist * force;
        }
        dot.vx += (dot.bx - dot.x) * .065;
        dot.vy += (dot.by - dot.y) * .065;
        dot.vx *= .82; dot.vy *= .82;
        dot.x += dot.vx; dot.y += dot.vy;
      }
      draw();
    }
    const resize = new ResizeObserver(setup); resize.observe(canvas); setup();
    if (!reduced) requestAnimationFrame(frame);
    card.addEventListener('pointermove', event => {
      const r = card.getBoundingClientRect();
      const x = event.clientX - r.left, y = event.clientY - r.top;
      card.style.setProperty('--mx', `${x}px`); card.style.setProperty('--my', `${y}px`);
      card.style.setProperty('--ry', `${((x / r.width) - .5) * 7}deg`);
      card.style.setProperty('--rx', `${(.5 - y / r.height) * 5}deg`);
      const cr = canvas.getBoundingClientRect();
      pointer.x = event.clientX - cr.left; pointer.y = event.clientY - cr.top;
      pointer.active = true;
    });
    card.addEventListener('pointerleave', () => {
      pointer.active = false;
      card.style.setProperty('--ry', '0deg'); card.style.setProperty('--rx', '0deg');
    });
  });
})();
