'use strict';
// 맵 전체 보기(웹판 전용 — 실제 게임 그림을 조각으로 불러온다). MANIFEST.atlas가 없으면 쓰지 않는다.
const ATLAS = MANIFEST.atlas || null;
const LAYERS = [['place', '장소 이름', true], ['npc', '인물', true], ['exit', '다른 맵으로', true], ['link', '계단·샛길', true], ['foe', '적', false], ['box', '상자', false], ['look', '살펴보기', false], ['dev', '장치', false], ['trap', '함정', false]];
const TILE = 2048, OVER = 1600; // build_web.py와 같은 값
const atlasState = { on: new Set(LAYERS.filter(l => l[2]).map(l => l[0])), roof: true, light: 100 };

function atlasGallery() {
  const acts = new Map();
  for (const [id, m] of Object.entries(ATLAS)) { if (!acts.has(m.act)) acts.set(m.act, []); acts.get(m.act).push([id, m]); }
  const order = ['1막', '2막', '3막', '곁가지 지역', '공용'];
  const E = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  return [...acts].sort((a, b) => order.indexOf(a[0]) - order.indexOf(b[0])).map(([act, L]) => `<h2>${E(act === '공용' ? '야영지' : act)}</h2><div class="gal">${L.map(([id, m]) => `<a href="#/map/${id}"><img loading="lazy" alt="" src="atlas/${m.areas[0].key}.webp"><b>${E(m.name)}</b><small>${m.size.join('×')}칸${m.areas.length > 1 ? ` · 지하·위층 ${m.areas.length - 1}` : ''}</small></a>`).join('')}</div>`).join('');
}

function atlasView(id, box) {
  const M = ATLAS[id], E = s => String(s ?? '').replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  let area = 0, P = [], k = 1, ox = 0, oy = 0, sel = null, live = true;
  box.className = 'atlas';
  box.innerHTML = `<div class="abar"><label class="grow"><span class="vh">구역</span><select id="aArea">${M.areas.map((a, i) => `<option value="${i}">${E(a.name)}</option>`).join('')}</select></label>
    <button id="aRoof" aria-pressed="false">지붕 걷기</button><button id="aFit">전체 맞춤</button><button id="aFull">크게 보기</button>
    <label class="lum">밝기 <input id="aLum" type="range" min="80" max="260" step="10" value="${atlasState.light}"></label></div>
    <div class="alay" role="group" aria-label="표시">${LAYERS.map(([l, n]) => `<button data-l="${l}" class="pin-${l}" aria-pressed="${atlasState.on.has(l)}"><i></i>${n} <span></span></button>`).join('')}</div>
    <div class="aview" tabindex="0" aria-label="${E(M.name)} 전체 지도"><div class="aworld"><img class="aover" alt=""><div class="atiles"></div></div><div class="apins"></div><div class="azoom"><button data-z="1.5" aria-label="확대">+</button><button data-z="0.667" aria-label="축소">−</button></div><div class="acard" hidden></div></div>`;
  const $a = s => box.querySelector(s), view = $a('.aview'), world = $a('.aworld'), tl = $a('.atiles'), pinBox = $a('.apins'), card = $a('.acard'), over = $a('.aover');
  const A = () => M.areas[area], key = () => !atlasState.roof && A().open || A().key;
  const min = () => Math.min(view.clientWidth / A().w, view.clientHeight / A().h, 1);
  const have = new Map();
  let raf = 0;
  const draw = () => { if (!raf) raf = requestAnimationFrame(paint); };
  function clampView() {
    k = Math.max(min() * .9, Math.min(4, k));
    const W = view.clientWidth, H = view.clientHeight, w = A().w * k, h = A().h * k;
    ox = w <= W ? (W - w) / 2 : Math.min(0, Math.max(W - w, ox));
    oy = h <= H ? (H - h) / 2 : Math.min(0, Math.max(H - h, oy));
  }
  function paint() {
    raf = 0;
    if (!live || !view.isConnected) return;
    clampView();
    world.style.transform = `translate(${ox}px,${oy}px) scale(${k})`;
    world.classList.toggle('dots', k * (devicePixelRatio || 1) >= 1);
    const need = new Set(), big = Math.max(A().w, A().h) > OVER && k * (devicePixelRatio || 1) > OVER / Math.max(A().w, A().h) * .9;
    if (big) {
      const x0 = Math.max(0, Math.floor(-ox / k / TILE)), y0 = Math.max(0, Math.floor(-oy / k / TILE));
      const x1 = Math.min(Math.ceil(A().w / TILE) - 1, Math.floor((view.clientWidth - ox) / k / TILE)), y1 = Math.min(Math.ceil(A().h / TILE) - 1, Math.floor((view.clientHeight - oy) / k / TILE));
      for (let y = y0; y <= y1; y++) for (let x = x0; x <= x1; x++) need.add(`${key()}_${x}_${y}`);
    }
    for (const n of need) if (!have.has(n)) {
      const i = new Image(), [x, y] = n.split('_').slice(-2).map(Number);
      i.alt = ''; i.draggable = false; i.src = `atlas/${n}.webp`; i.style.left = x * TILE + 'px'; i.style.top = y * TILE + 'px';
      tl.append(i); have.set(n, i);
    }
    if (have.size > 9) for (const [n, i] of have) if (!need.has(n) && have.size > 6) { i.remove(); have.delete(n); }
    for (const p of P) if (p.el) { const e = p.l === 'exit' && p.x * k + ox > -2 && p.x * k + ox < view.clientWidth + 2 ? (p.el.firstChild.offsetWidth || 0) / 2 + 4 : 0, x = e ? Math.max(e, Math.min(view.clientWidth - e, p.x * k + ox)) : p.x * k + ox, y = p.y * k + oy, on = x > -40 && y > -20 && x < view.clientWidth + 40 && y < view.clientHeight + 20; p.el.hidden = !on; if (on) p.el.style.transform = `translate(${x}px,${y}px)`; }
    if (sel) { const x = sel.x * k + ox, y = sel.y * k + oy; card.style.left = Math.max(8, Math.min(view.clientWidth - card.offsetWidth - 8, x - card.offsetWidth / 2)) + 'px'; card.style.top = (y + 18 + card.offsetHeight > view.clientHeight ? Math.max(8, y - card.offsetHeight - 16) : y + 16) + 'px'; }
  }
  function show(p) {
    sel = p; card.hidden = !p;
    if (p) card.innerHTML = `<b>${E(p.n)}</b><small>${LAYERS.find(l => l[0] === p.l)[1]}</small>${p.d ? `<p>${E(p.d)}</p>` : ''}${p.c && !p.c.startsWith('조건 없음') ? `<p class="muted">나오는 조건: ${E(p.c.replace(/`/g, ''))}</p>` : ''}${p.t && p.i ? `<a href="#/${p.t}/${encodeURIComponent(p.i)}">${{ npc: '인물 자료', dlg: '대화 보기', mon: '몬스터 자료', map: '이 맵 열기' }[p.t]}</a>` : ''}`;
    draw();
  }
  function pins() {
    pinBox.textContent = '';
    box.querySelectorAll('[data-l]').forEach(b => { const n = P.filter(p => p.a === area && p.l === b.dataset.l).length; b.querySelector('span').textContent = n; b.hidden = !n; b.setAttribute('aria-pressed', atlasState.on.has(b.dataset.l)); });
    for (const p of P) p.el = null;
    for (const p of [...P].sort((a, b) => (b.l === 'place') - (a.l === 'place'))) { if (p.a !== area || !atlasState.on.has(p.l)) continue; const b = document.createElement('button'); b.className = 'pin pin-' + p.l; b.title = p.n; b.innerHTML = p.l === 'place' || p.l === 'exit' ? `<span>${E(p.n)}</span>` : '<i></i>'; b.setAttribute('aria-label', p.n); b.addEventListener('click', e => { e.stopPropagation(); show(p); }); pinBox.append(b); p.el = b; }
    draw();
  }
  function open() {
    tl.textContent = ''; have.clear(); show(null);
    over.src = `atlas/${key()}.webp`; over.style.width = A().w + 'px'; over.style.height = A().h + 'px';
    $a('#aRoof').hidden = !A().open; $a('#aRoof').setAttribute('aria-pressed', !atlasState.roof);
    pins();
  }
  const zoom = (f, x = view.clientWidth / 2, y = view.clientHeight / 2) => { const o = k; k = Math.max(min() * .9, Math.min(4, k * f)); ox = x - (x - ox) * k / o; oy = y - (y - oy) * k / o; draw(); };
  const fit = () => { k = min(); draw(); };
  const first = () => { k = Math.min(1, Math.max(view.clientWidth / A().w, view.clientHeight / A().h)); ox = (view.clientWidth - A().w * k) / 2; oy = (view.clientHeight - A().h * k) / 2; draw(); }; // 처음에는 칸을 꽉 채운다
  const lum = () => { world.style.filter = atlasState.light === 100 ? '' : `brightness(${atlasState.light}%)`; };
  $a('#aArea').onchange = e => { area = +e.target.value; open(); first(); };
  $a('#aRoof').onclick = () => { atlasState.roof = !atlasState.roof; open(); };
  $a('#aFit').onclick = fit;
  $a('#aFull').onclick = e => { const f = box.classList.toggle('full'); e.target.textContent = f ? '닫기' : '크게 보기'; fit(); };
  $a('#aLum').oninput = e => { atlasState.light = +e.target.value; lum(); };
  box.querySelectorAll('[data-l]').forEach(b => b.onclick = () => { const l = b.dataset.l; atlasState.on.has(l) ? atlasState.on.delete(l) : atlasState.on.add(l); show(null); pins(); });
  box.querySelectorAll('[data-z]').forEach(b => b.onclick = e => { e.stopPropagation(); zoom(+b.dataset.z); });
  view.addEventListener('wheel', e => { e.preventDefault(); const r = view.getBoundingClientRect(); zoom(Math.exp(-e.deltaY * (e.ctrlKey ? .01 : .0018)), e.clientX - r.left, e.clientY - r.top); }, { passive: false });
  view.addEventListener('keydown', e => { const d = { ArrowLeft: [80, 0], ArrowRight: [-80, 0], ArrowUp: [0, 80], ArrowDown: [0, -80] }[e.key]; if (d && e.target === view) { e.preventDefault(); ox += d[0]; oy += d[1]; draw(); } else if (e.key === '+' || e.key === '=') zoom(1.4); else if (e.key === '-') zoom(1 / 1.4); else if (e.key === 'Escape') { if (sel) show(null); else if (box.classList.contains('full')) $a('#aFull').click(); } });
  // 끌기·두 손가락 확대. 끈 뒤의 누름은 표시를 열지 않는다
  const pt = new Map(); let moved = 0;
  view.addEventListener('pointerdown', e => { if (e.target.closest('.acard,.azoom')) return; pt.set(e.pointerId, [e.clientX, e.clientY]); if (pt.size === 1) moved = 0; });
  view.addEventListener('pointermove', e => {
    const a = pt.get(e.pointerId); if (!a) return;
    const b = [e.clientX, e.clientY], q = [...pt].find(([i]) => i !== e.pointerId)?.[1];
    moved += Math.abs(b[0] - a[0]) + Math.abs(b[1] - a[1]);
    if (moved > 6 && !view.hasPointerCapture(e.pointerId)) view.setPointerCapture(e.pointerId);
    if (q) { const r = view.getBoundingClientRect(), d = (u, v) => Math.hypot(u[0] - v[0], u[1] - v[1]); ox += (b[0] - a[0]) / 2; oy += (b[1] - a[1]) / 2; zoom(d(b, q) / Math.max(1, d(a, q)), (b[0] + q[0]) / 2 - r.left, (b[1] + q[1]) / 2 - r.top); }
    else { ox += b[0] - a[0]; oy += b[1] - a[1]; draw(); }
    pt.set(e.pointerId, b);
  });
  for (const t of ['pointerup', 'pointercancel']) view.addEventListener(t, e => pt.delete(e.pointerId));
  view.addEventListener('click', e => { if (moved > 6) { e.stopPropagation(); e.preventDefault(); moved = 0; } else if (!e.target.closest('.acard,.pin')) show(null); }, true);
  view.addEventListener('dblclick', e => { if (e.target.closest('.pin,.acard,.azoom')) return; const r = view.getBoundingClientRect(); zoom(2, e.clientX - r.left, e.clientY - r.top); });
  const size = new ResizeObserver(() => { if (!view.isConnected) { live = false; size.disconnect(); } else draw(); });
  size.observe(view);
  open(); lum(); first();
  (atlasView.pins = atlasView.pins || fetch('data/pins.json').then(r => r.json())).then(d => { P = d[id]; pins(); }).catch(() => { box.querySelector('.alay').textContent = '표시를 불러오지 못했습니다. 지도는 그대로 볼 수 있습니다.'; });
}
