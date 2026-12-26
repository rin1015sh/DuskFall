// 층을 나눠 그리는 작은 그래프. nodes: [{id,label:[줄],cls}], edges: [{a,b,cls,title}]
function drawGraph(nodes, edges, start, onPick, current) {
  const W = 178, GX = 26, GY = 58, LH = 16, depth = {}, out = {};
  edges.forEach(e => (out[e.a] = out[e.a] || []).push(e.b));
  const q = [...start]; start.forEach(s => depth[s] = 0);
  while (q.length) { const a = q.shift(); (out[a] || []).forEach(b => { if (depth[b] === undefined) { depth[b] = depth[a] + 1; q.push(b); } }); }
  const max = Math.max(0, ...Object.values(depth));
  nodes.forEach(n => { if (depth[n.id] === undefined) depth[n.id] = max + 1; });
  const rows = [];
  nodes.forEach(n => (rows[depth[n.id]] = rows[depth[n.id]] || []).push(n));
  const pos = {}; let y = 16, width = 0;
  const layers = rows.filter(Boolean).flatMap(r => { const o = []; for (let i = 0; i < r.length; i += 7) o.push(r.slice(i, i + 7)); return o; });
  layers.forEach((r, i) => {
    if (i) { // 위층 가운데로 끌어 엇갈림을 줄인다
      const c = n => { const p = edges.filter(e => e.b === n.id && pos[e.a]).map(e => pos[e.a].x); return p.length ? p.reduce((s, v) => s + v, 0) / p.length : 1e6; };
      r.sort((a, b) => c(a) - c(b));
    }
    const h = Math.max(...r.map(n => n.label.length)) * LH + 14;
    r.forEach((n, k) => { pos[n.id] = { x: 16 + k * (W + GX), y, h: n.label.length * LH + 14 }; });
    width = Math.max(width, 16 + r.length * (W + GX)); y += h + GY;
  });
  const esc = s => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  let s = `<svg width="${width}" height="${y}" role="img" aria-label="분기 그림"><defs><marker id="ar" viewBox="0 0 8 8" refX="7" refY="4" markerWidth="7" markerHeight="7" orient="auto"><path d="M0 0L8 4L0 8z" style="fill:var(--muted);stroke:none"/></marker></defs>`;
  edges.forEach(e => {
    const a = pos[e.a], b = pos[e.b]; if (!a || !b) return;
    const x1 = a.x + W / 2, y1 = a.y + a.h, x2 = b.x + W / 2, y2 = b.y;
    const d = y2 > y1 ? `M${x1} ${y1}C${x1} ${y1 + GY * .6} ${x2} ${y2 - GY * .6} ${x2} ${y2 - 2}` : `M${a.x + W} ${a.y + a.h / 2}C${a.x + W + 40} ${a.y + a.h / 2} ${b.x + W + 40} ${b.y + b.h / 2} ${b.x + W + 2} ${b.y + b.h / 2}`;
    s += `<path class="${e.cls || ''}" d="${d}" marker-end="url(#ar)"><title>${esc(e.title || '')}</title></path>`;
  });
  nodes.forEach(n => {
    const p = pos[n.id];
    s += `<g class="n ${n.cls || ''} ${n.id === current ? 'on' : ''}" data-id="${esc(n.id)}" tabindex="0" role="button"><title>${esc(n.title || '')}</title><rect x="${p.x}" y="${p.y}" width="${W}" height="${p.h}" rx="5"/>` + n.label.map((t, i) => `<text x="${p.x + 8}" y="${p.y + 20 + i * LH}">${esc(t)}</text>`).join('') + '</g>';
  });
  const box = document.createElement('div'); box.className = 'graph'; box.innerHTML = s + '</svg>';
  const go = e => { const g = e.target.closest('.n'); if (g) onPick(g.dataset.id); };
  box.addEventListener('click', go);
  box.addEventListener('keydown', e => { if (e.key === 'Enter') go(e); });
  return box;
}
