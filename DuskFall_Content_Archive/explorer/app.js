'use strict';
const $ = (s, r = document) => r.querySelector(s), DB = {}, BY = {}, MAPN = {};
const esc = s => String(s ?? '').replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
const ko = o => o == null ? '' : typeof o === 'string' ? o : o.ko ?? '';
const en = o => o && typeof o === 'object' ? o.en ?? '' : '';
const plain = t => ko(t).replace(/\[\/?[a-z_]+(=[^\]]*)?\]/g, '');
const cut = (t, n) => t.length > n ? t.slice(0, n - 1) + '…' : t;
const arr = v => Array.isArray(v) ? v : v == null ? [] : [v];
const uniq = a => [...new Set(a.filter(Boolean))];

const SKILL = { insight: '통찰', arcana: '비전', history: '역사', religion: '종교', nature: '자연', perception: '감지', investigation: '조사', medicine: '의학', survival: '생존', persuasion: '설득', deception: '기만', intimidation: '위협', performance: '공연', animal_handling: '동물 조련', athletics: '운동', acrobatics: '곡예', stealth: '은신', sleight_of_hand: '손재주' };

// ---------- 종류 ----------
const T = {
  dlg: { ko: '대화', title: x => x.title || x.id, sub: x => x.id, maps: x => x.maps, text: x => x.nodes.map(n => ko(n.text) + ' ' + n.options.map(o => ko(o.text)).join(' ')).join(' ') + ' ' + x.flags_set.join(' '), view: vDlg },
  npc: { ko: '인물', title: x => ko(x.name), sub: x => x.id, maps: x => x.maps, text: x => arr(x.names).join(' ') + ' ' + x.dialogues.join(' '), view: vNpc },
  map: { ko: '맵', title: x => ko(x.name), sub: x => `${x.id} · ${x.act}`, maps: x => [x.id], text: x => ko(x.note_ko), view: vMap },
  quest: { ko: '퀘스트', title: x => ko(x.name), sub: x => x.group, maps: x => x.maps, text: x => x.id + ' ' + ko(x.desc) + ' ' + x.steps.map(s => ko(s.text)).join(' '), view: vQuest },
  event: { ko: '이벤트', title: x => x.trigger ? cut(x.trigger, 60) : x.id, sub: x => x.type, maps: x => [x.map], kind: x => x.type, text: x => x.id + ' ' + x.content + ' ' + x.sets.join(' '), view: vEvent },
  opt: { ko: '선택지', title: x => plain(x.o.text), sub: x => `${x.d.title} · ${x.n.id}`, maps: x => x.d.maps, kinds: optKinds, status: x => x.o.status, text: x => x.o.cond + ' ' + x.fx, view: null },
  item: { ko: '아이템', title: x => ko(x.name), sub: x => `${x.category_ko} · ${x.rarity_ko || ''}`, maps: x => uniq(x.sources.map(s => s.map)), kind: x => x.category_ko, text: x => x.id, view: vItem },
  flag: { ko: '월드 상태', title: x => x.id, sub: x => x.category, maps: x => uniq(x.producers.flatMap(p => p.maps || [])), kind: x => x.category, text: x => '', view: vFlag },
  mon: { ko: '몬스터', title: x => ko(x.name), sub: x => `레벨 ${x.level} · HP ${x.hp} · AC ${x.ac}`, maps: x => uniq(arr(x.placed).map(p => p.map || String(p).split('/')[0])), kind: x => TYPE[x.creature_type] || x.creature_type, text: x => x.id, view: (x, el) => vMon(x, el) },
  spell: { ko: '주문', title: x => ko(x.name), sub: x => x.level ? `${x.level}레벨` : '소마법', maps: () => [], kind: x => x.level ? `${x.level}레벨` : '소마법', text: x => x.id + ' ' + arr(x.classes).join(' '), view: vGeneric },
  cls: { ko: '클래스', title: x => ko(x.name), sub: x => x.id, maps: () => [], status: () => '', text: x => arr(x.features).map(f => ko(f.name)).join(' '), view: vGeneric },
  issue: { ko: '문제', title: x => `${x.id} ${x.title}`, sub: x => x.class_ko, maps: () => [], kind: x => x.class_ko, status: () => '', text: x => x.what + ' ' + x.where.join(' '), view: vIssue },
  test: { ko: '시험', title: x => `${x.id} ${x.purpose}`, sub: x => x.type, maps: x => arr(x.refs).filter(r => r.startsWith('map:')).map(r => r.slice(4)), kind: x => x.type, status: () => '', text: x => x.choices.join(' ') + x.state.join(' '), view: vTest },
};
const stat = (t, x) => T[t].status ? T[t].status(x) : x.status || '';
const stCls = s => s === '구현 완료' ? 'ok' : /부분|확인|켜지지만/.test(s) ? 'warn' : /미구현|읽지만/.test(s) ? 'bad' : '';
const badge = s => s ? `<span class="st ${stCls(s)}">${esc(s)}</span>` : '';

// ---------- 읽기: 서버로 열면 원본 JSON을, 파일로 열면 같은 내용을 감싼 data/*.js를 읽는다 ----------
const RAW = {}, WEB = !!MANIFEST.web;
window.ARCHIVE = { put: (k, v) => { RAW[k] = v; } };
function script(src) { return new Promise((ok, no) => { const s = document.createElement('script'); s.src = src; s.onload = ok; s.onerror = () => no(new Error(src)); document.head.append(s); }); }
async function grab(k) { // 웹판: 받은 만큼 보여 준다
  const r = await fetch(`data/${k}.json`); if (!r.ok) throw new Error(`data/${k}.json`);
  const rd = r.body.getReader(), dec = new TextDecoder(); let t = '';
  for (;;) { const { done, value } = await rd.read(); if (done) break; t += dec.decode(value, { stream: true }); got += value.length; const p = Math.min(100, Math.round(got / all * 100)), b = $('#prog'); if (b) { b.value = p; $('#progt').textContent = `자료 ${p}%`; } }
  RAW[k] = JSON.parse(t + dec.decode());
}
let got = 0; const all = Object.values(MANIFEST.bytes || {}).reduce((a, b) => a + b, 0);
async function load() {
  if (WEB) { await Promise.all(Object.keys(MANIFEST.files).map(grab)); $('#src').textContent = MANIFEST.date; return; }
  const web = location.protocol.startsWith('http');
  let via = '원본 JSON';
  await Promise.all(Object.entries(MANIFEST.files).map(async ([k, f]) => {
    if (web) { try { const r = await fetch('../' + f); if (r.ok) { RAW[k] = await r.json(); return; } } catch (e) { /* 아래로 */ } }
    via = '같은 내용의 data/*.js';
    await script(`data/${k}.js`);
  }));
  $('#src').textContent = `${via} · ${MANIFEST.date}`;
}
function prepare() {
  for (const k of Object.keys(MANIFEST.files)) DB[k] = Array.isArray(RAW[k]) ? RAW[k] : RAW[k].issues || Object.values(RAW[k]);
  DB.auto = RAW.issue.auto;
  DB.opt = [];
  for (const d of DB.dlg) for (const n of d.nodes) for (const o of n.options) {
    const to = d.nodes.find(m => m.id === (o.goto || o.success));
    DB.opt.push({ id: `${d.id}/${n.id}/${o.i}`, d, n, o, to, fx: [...o.effects, ...(to ? to.effects : [])].map(e => e.ko || e.type).join(' ') });
  }
  for (const k of Object.keys(T)) { BY[k] = new Map(DB[k].map(x => [x.id, x])); }
  DB.map.forEach(m => MAPN[m.id] = ko(m.name));
  for (const k of Object.keys(T)) DB[k].forEach(x => { x._s = (T[k].title(x) + ' ' + x.id + ' ' + T[k].text(x)).toLowerCase(); });
}
function optKinds(x) {
  const e = [...x.o.effects, ...(x.to ? x.to.effects : [])].map(e => e.type), k = [];
  if (x.o.requires.length) k.push('조건 있음');
  if (x.o.check) k.push('판정 있음');
  if (x.o.cost_gold) k.push('금화 듦');
  const m = { hostile: '결과: 전투', pacify: '결과: 평화', set_flag: '결과: 깃발', result_flags: '결과: 전투 뒤 깃발', give_item: '결과: 아이템 얻음', take_item: '결과: 아이템 잃음', recruit: '결과: 동료 합류', leave_party: '결과: 동료 떠남', travel: '결과: 맵 이동', xp: '결과: 경험치', open_shop: '결과: 상점', gold: '결과: 금화' };
  uniq(e).forEach(t => m[t] && k.push(m[t]));
  return k;
}

// ---------- 이어 주기 ----------
const href = (t, id) => `#/${t}/${encodeURIComponent(id)}`;
const A = (t, id, text) => BY[t] && BY[t].has(id) ? `<a href="${href(t, id)}">${esc(text ?? T[t].title(BY[t].get(id)))}</a>` : `<span class="gone" title="아카이브에 없음">${esc(text ?? id)}</span>`;
const flagA = f => BY.flag.has(f) ? A('flag', f) : `<code>${esc(f)}</code>`;
// `깃발`과 [글](주소)가 섞인 글 → 연결
function rich(s) {
  return esc(s).replace(/\[([^\]]+)\]\(([^)]+)\)/g, (m, t, u) => { const l = docLink(u.replace(/&amp;/g, '&')); return l ? `<a href="${l}">${t}</a>` : WEB ? t : `<a href="../11_Playtest_Scenarios/${u}">${t}</a>`; })
    .replace(/`([^`]+)`/g, (m, f) => BY.flag.has(f) ? A('flag', f) : `<code>${f}</code>`).replace(/&lt;br\/?&gt;/g, '<br>');
}
function docLink(u) {
  const m = u.match(/(\d\d)_[^/]+\/(.+?)\.md(?:#(.+))?$/); if (!m) return null;
  const [, n, f, h] = m;
  if (n === '02') return href('map', f);
  if (n === '03') { const i = (h && !f.match(/^[a-z]/) ? h : f).replace(/__/g, '.'); const x = BY.npc.has(i) ? i : DB.npc.find(p => (p.file || '').endsWith(u.split('/').pop()))?.id; return x ? href('npc', x) : null; }
  if (n === '04') return href('dlg', f) + (h && h.startsWith('node-') ? '/' + h.slice(5) : '');
  if (n === '05') return href('quest', f);
  if (n === '07' && h && BY.item.has(h)) return href('item', h);
  if (n === '08' && h && BY.mon.has(h)) return href('mon', h);
  if (n === '10' && h) return href('flag', h);
  return null;
}
function ref(r) {
  const i = r.indexOf(':'), k = r.slice(0, i), v = r.slice(i + 1), p = v.split('/');
  if (k === 'node' || k === 'option') { const d = BY.dlg.get(p[0]); const n = d?.nodes.find(q => q.id === p[1]); return `<a href="${href('dlg', p[0])}/${encodeURIComponent(p[1])}">대화 ${esc(d ? d.title : p[0])} · ${esc(p[1])}${p[2] !== undefined ? ` ${+p[2] + 1}번` : ''}</a>${p[2] !== undefined && n ? ` <span class="muted">${esc(cut(plain(n.options[+p[2]]?.text), 40))}</span>` : ''}`; }
  if (k === 'dialogue') return A('dlg', p[0]);
  if (k === 'quest') return `퀘스트 ${A('quest', p[0])}${p[1] ? ` · <code>${esc(p[1])}</code>` : ''}`;
  if (k === 'spawn') { const m = BY.map.get(p[0]); const s = m && [...m.npcs, ...m.enemies].find(q => q.spawn === p[1]); return `${s && s.person ? A('npc', s.person, s.name) : esc(s ? s.name : p[1])} (${A('map', p[0])})`; }
  if (BY.map.has(p[0])) { const m = BY.map.get(p[0]); const e = k === 'examine' && m.examines.find(q => q.id === p[1]); return `${{ examine: '살펴보기', object: '장치·물체', zone: '구역', figure: '인물상', scenery: '배경' }[k] || k} ${esc(e ? ko(e.name) : p.slice(1).join('/'))} (${A('map', p[0])})`; }
  const E = DB.event.find(e => e.ref === r); if (E) return A('event', E.id);
  const kn = { cutscene: '컷신', epilogue: '에필로그', bell: '종', deed: '소문과 평판', banter: '동행 대화', gossip: '소문', vow: '약속', name_line: '이름의 책', spell: '주문', code: '코드', transition: '맵 이동' };
  return `${kn[k] || k} <code>${esc(v)}</code>`;
}
const table = (h, rows) => rows.length ? `<div class="tw"><table><thead><tr>${h.map(x => `<th>${x}</th>`).join('')}</tr></thead><tbody>${rows.map(r => `<tr>${r.map(c => `<td>${c ?? ''}</td>`).join('')}</tr>`).join('')}</tbody></table></div>` : '<p class="muted">없음</p>';
const dl = o => `<dl>${o.filter(x => x[1]).map(([a, b]) => `<dt>${a}</dt><dd>${b}</dd>`).join('')}</dl>`;
const src = s => s ? `<span class="src">${esc(arr(s).join(', '))}</span>` : '';
const head = (t, x) => `<a class="back" href="#/${t}">목록으로</a><h1>${esc(T[t].title(x))}</h1><p>${badge(stat(t, x))} <span class="muted">${esc(T[t].ko)} · <code>${esc(x.id)}</code></span></p>`;
const cell = c => c ? `${Math.round(c[0])},${Math.round(c[1])}` : '';
const usedBy = (t, id) => { const I = DB.issue.filter(x => x.refs.includes(`${t === 'dlg' ? 'dialogue' : t}:${id}`)), S = DB.test.filter(x => arr(x.refs).includes(`${t}:${id}`)); return (I.length ? `<h2>관련 문제</h2>${I.map(x => `<p>${A('issue', x.id)}</p>`).join('')}` : '') + (S.length ? `<h2>관련 시험</h2>${S.slice(0, 40).map(x => `<p>${A('test', x.id)}</p>`).join('')}` : ''); };

// ---------- 대화: 눌러서 넘어가기 ----------
let play = null;
function vDlg(d, el, nodeId) {
  const starts = [[d.start, '기본 시작'], ...d.starts.map(s => [s.node, s.cond])];
  if (!play || play.d !== d) play = { d, trail: [], graph: false };
  const cur = nodeId && d.nodes.some(n => n.id === nodeId) ? nodeId : d.start;
  if (play.cur !== cur && !play.moving) { play.trail = []; }
  play.cur = cur; play.moving = false;
  const n = d.nodes.find(x => x.id === cur), go = id => { play.moving = true; location.hash = `${href('dlg', d.id)}/${encodeURIComponent(id)}`; };
  const opt = o => {
    const t = `${o.i + 1}. ${esc(plain(o.text))}`;
    const m = [];
    if (o.requires.length) m.push('조건: ' + rich(o.cond));
    if (o.cost_gold) m.push('금화 ' + o.cost_gold);
    if (o.check) m.push('판정: ' + esc(o.check.ko));
    if (o.effects.length) m.push('결과: ' + o.effects.map(e => rich(e.ko || e.type)).join(', '));
    if (o.status !== '구현 완료') m.push(badge(o.status));
    const b = o.check ? `<div>${t}</div><div class="row"><button data-o="${o.i}" data-r="success">성공하면 ${esc(o.success || '끝')}</button><button data-o="${o.i}" data-r="fail">실패하면 ${esc(o.fail || '끝')}</button></div>` : `<button class="t" data-o="${o.i}" data-r="goto">${t}</button>`;
    return `<div class="opt">${b}<div class="meta">${m.join(' · ')} ${src(o.src)}</div>${o.reply ? `<div class="meta">답: ${esc(plain(o.reply))}</div>` : ''}${o.fail_reply ? `<div class="meta">실패 때 답: ${esc(plain(o.fail_reply))}</div>` : ''}</div>`;
  };
  el.innerHTML = head('dlg', d) + dl([['말하는 사람', d.npcs.map(p => A('npc', p)).join(', ')], ['열리는 때', d.triggers.map(t => `${rich(t.ko)} <span class="muted">${rich(t.cond)}</span>`).join('<br>')], ['맵', d.maps.map(m => A('map', m)).join(', ')], ['켜는 깃발', d.flags_set.map(flagA).join(', ')], ['원본', src(d.source)], ['문서', WEB ? '' : `<a href="../04_Dialogue_Database/${d.id}.md">04_Dialogue_Database/${d.id}.md</a>`]]) +
    `<h2>대화 따라가기</h2><div class="row">${starts.map(([s, c]) => `<button data-start="${esc(s)}">${esc(cut(c === '기본 시작' ? c : '시작: ' + c.replace(/`/g, ''), 60))}</button>`).join('')}<button id="undo" ${play.trail.length ? '' : 'disabled'}>한 걸음 뒤로</button><button id="g">${play.graph ? '분기 그림 닫기' : '분기 그림 보기'}</button></div>
    <div class="play"><div class="trail">${[...play.trail.map(t => esc(t.node)), esc(n.id)].join(' → ')}</div>
    <h3>${esc(ko(n.speaker) || '')}</h3><div class="say">${esc(plain(n.text))}</div><div class="en">${esc(en(n.text).replace(/\[\/?[a-z_]+\]/g, ''))}</div>
    ${n.auto.map(a => `<p class="muted">자동 판정 ${esc(SKILL[a.skill] || a.skill)} DC ${a.dc} 성공 때: ${esc(plain(a.line))} (${flagA(a.tag)})</p>`).join('')}
    ${n.effects.length ? `<p class="muted">이 노드에 닿으면</p><ul class="fx">${n.effects.map(e => `<li>${rich(e.ko || e.type)}</li>`).join('')}</ul>` : ''}
    ${n.options.map(opt).join('') || '<p class="muted">대화가 끝난다.</p>'}<p>${src(n.src)} ${n.sim.length ? `<span class="muted">통주행 ${n.sim.length}개가 지나감</span>` : '<span class="muted">통주행에서 지나간 적 없음</span>'}</p></div><div id="gr"></div>` +
    (play.trail.length ? `<h2>지금까지 바뀐 것</h2><ul class="fx">${[...play.trail.flatMap(t => t.fx), ...n.effects].map(e => `<li>${rich(e.ko || e.type)}</li>`).join('') || '<li>없음</li>'}</ul>` : '') +
    `<h2>깃발이 뒤에 바꾸는 것</h2>${table(['깃발', '바뀌는 곳'], d.effects_after.map(a => [flagA(a.flag), a.uses.slice(0, 12).map(u => `${u.neg ? '꺼짐: ' : ''}${ref(u.ref)} <span class="muted">${esc(u.how)}</span>`).join('<br>') || '읽는 곳 없음']))}` + usedBy('dlg', d.id);
  el.querySelectorAll('[data-start]').forEach(b => b.onclick = () => { play.trail = []; go(b.dataset.start); route(); });
  el.querySelectorAll('[data-o]').forEach(b => b.onclick = () => {
    const o = n.options[+b.dataset.o], r = b.dataset.r, to = o[r];
    if (!to) { b.disabled = true; b.textContent += ' (대화 끝)'; return; }
    play.trail.push({ node: n.id, fx: [...n.effects, ...(r === 'fail' ? [] : o.effects)] }); go(to);
    if (to === cur) route();
  });
  $('#undo').onclick = () => { const t = play.trail.pop(); go(t.node); };
  const graph = () => {
    const E = d.nodes.flatMap(m => m.options.flatMap(o => ['goto', 'success', 'fail'].filter(k => o[k]).map(k => ({ a: m.id, b: o[k], cls: k === 'fail' ? 'fail' : '', title: `${o.i + 1}. ${plain(o.text)}${o.check ? ` [${o.check.ko}]` : ''}` }))));
    const N = d.nodes.map(m => ({ id: m.id, label: [m.id, ...wrap(plain(m.text), 2), ...m.effects.filter(e => e.flag || e.type === 'hostile').slice(0, 2).map(e => e.flag ? '⚑ ' + cut(e.flag, 20) : '⚔ 전투')], cls: m.effects.some(e => e.type === 'hostile') ? 'fight' : m.end ? 'end' : m.visible ? '' : 'off', title: plain(m.text) }));
    $('#gr').replaceChildren(drawGraph(N, E, uniq([d.start, ...d.starts.map(s => s.node)]), id => { play.trail = []; go(id); }, cur));
  };
  $('#g').onclick = () => { play.graph = !play.graph; route(); };
  if (play.graph) graph();
}
const wide = c => c.charCodeAt(0) > 0x1100 ? 12 : 6.8;
function wrap(t, max = 3, px = 160) { // 글자 너비로 줄을 나누고 넘치면 줄인다
  const o = ['']; let w = 0;
  for (const c of t.trim()) { if (w + wide(c) > px) { if (o.length === max) { o[max - 1] = o[max - 1].slice(0, -1) + '…'; return o; } o.push(''); w = 0; if (c === ' ') continue; } o[o.length - 1] += c; w += wide(c); }
  return o;
}

function vNpc(p, el) {
  const D = p.dialogues.map(i => BY.dlg.get(i)).filter(Boolean);
  const Q = uniq([...Object.keys(p.quests || {}).filter(k => BY.quest.has(k)), ...DB.quest.filter(q => q.npcs.includes(p.id)).map(q => q.id)]);
  const extra = [['동행 대화', p.banters], ['소문', p.gossips], ['전투 중 말', p.combat_lines], ['경고', p.warn_lines]].filter(x => arr(x[1]).length);
  el.innerHTML = head('npc', p) + dl([['다른 이름', arr(p.names).map(esc).join(', ')], ['맵', p.maps.map(m => A('map', m)).join(', ')], ['세력', arr(p.factions).map(esc).join(', ')], ['문서', WEB ? '' : p.file ? `<a href="../${p.file}">${esc(p.file)}</a>` : ''], ['원본', src(p.source)]]) +
    `<h2>나오는 곳</h2>${table(['맵', '칸', '조건', '전투 데이터', '대화', '원본'], p.spawns.map(s => [A('map', s.map), cell(s.cell), rich(s.cond || '항상'), s.monster ? A('mon', s.monster) : '', s.dialogue ? A('dlg', s.dialogue) : '', src(s.src)]))}
    <h2>대화</h2>${table(['대화', '노드', '선택지', '켜는 깃발', '상태'], D.map(d => [A('dlg', d.id, `${d.title} (${d.id})`), d.stats.nodes, d.stats.options, d.flags_set.map(flagA).join(', '), badge(d.status)]))}
    <h2>관련 퀘스트</h2>${Q.map(q => A('quest', q)).join(', ') || '<p class="muted">없음</p>'}
    <h2>모든 대사</h2>${D.map(d => `<h3>${A('dlg', d.id)}</h3>${d.nodes.map(n => `<p><a href="${href('dlg', d.id)}/${encodeURIComponent(n.id)}"><code>${esc(n.id)}</code></a> ${esc(plain(n.text))}</p>`).join('')}`).join('') || '<p class="muted">대화 없음</p>'}
    ${extra.map(([t, L]) => `<h3>${t}</h3>${arr(L).map(x => `<p>${esc(lines(x))}</p>`).join('')}`).join('')}
    ${p.name_line ? `<h3>이름의 책</h3><p>${esc(ko(p.name_line.text))}</p>` : ''}
    <h2>죽거나 살았을 때 바뀌는 것</h2>${table(['깃발', '바뀌는 곳'], arr(p.death_uses).map(d => [flagA(d.flag), d.uses.map(u => (u.neg ? '사라짐: ' : '') + ref(u.ref)).join('<br>')]))}` + usedBy('npc', p.id);
}
function lines(x) { if (typeof x === 'string') return x; if (x && x.ko) return plain(x); if (Array.isArray(x)) return x.map(lines).filter(Boolean).join(' / '); return x && typeof x === 'object' ? Object.values(x).filter(v => v && typeof v === 'object').map(lines).filter(Boolean).join(' / ') : ''; }

function vMap(m, el) {
  const g = m.image || {}, k = g.cell_px || 6;
  const S = [['인물', m.npcs.map(s => ({ c: s.cell, n: s.name, h: s.person ? A('npc', s.person, s.name) : esc(s.name), r: [rich(s.cond), s.dialogue ? A('dlg', s.dialogue) : ''], src: s.src, p: s.place }))],
    ['적', m.enemies.map(s => ({ c: s.cell, n: s.name, h: s.monster && BY.mon.has(s.monster) ? A('mon', s.monster, s.name) : esc(s.name), r: [rich(s.cond), esc(s.faction || '')], src: s.src, p: s.place }))],
    ['살펴보기', m.examines.map(s => ({ c: s.cell, n: ko(s.name), h: esc(ko(s.name)), r: [rich(s.cond), `성공: ${esc(plain(s.success?.text))}${s.fail?.text ? `<br>실패: ${esc(plain(s.fail.text))}` : ''}`], src: s.src, p: s.place }))],
    ['장치와 물체', m.objects.filter(o => o.interactive).map(s => ({ c: s.cell, n: s.id, h: `${esc(s.kind)} <code>${esc(s.id)}</code>`, r: [s.info.map(rich).join('<br>'), Object.keys(s.loot || {}).map(i => A('item', i)).join(', ')], src: s.src, p: s.place }))],
    ['함정', m.traps.map(s => ({ c: s.cell || (s.cells || [])[0], n: s.id, h: `<code>${esc(s.id)}</code>`, r: [esc(ko(s.name) || ''), ''], src: s.src, p: s.place }))]];
  const E = DB.event.filter(e => e.map === m.id);
  el.innerHTML = head('map', m) + dl([['막', esc(m.act)], ['레벨', m.area_level], ['들어오는 길', m.entries.map(e => `${A('map', e.frm)} <span class="muted">${rich(e.cond)}</span>`).join('<br>') || esc(m.reach)], ['나가는 길', m.exits.map(e => `${A('map', e.to)} <span class="muted">${rich(e.cond)}</span>`).join('<br>')], ['퀘스트', (Array.isArray(m.quests) ? m.quests : Object.keys(m.quests || {})).map(q => A('quest', q.id || q)).join(', ')], ['문서', WEB ? '' : `<a href="../02_World_and_Maps/${m.id}.md">02_World_and_Maps/${m.id}.md</a>`], ['원본', src(m.source)]]) +
    (WEB && ATLAS[m.id] ? '<div id="atlas"></div>' : g.file && !WEB ? `<h2>배치도</h2><p class="muted">표의 칸 번호를 누르면 그 자리를 표시한다.</p><div class="map"><img alt="${esc(ko(m.name))} 배치도" src="../02_World_and_Maps/${g.file}"><span class="dot sel" hidden></span></div>` : '') +
    S.map(([t, L]) => `<h2>${t} ${L.length}</h2>${table(['칸', '이름', '장소', '조건', '내용', '원본'], L.map(x => [x.c ? `<button data-c="${x.c[0]},${x.c[1]}">${cell(x.c)}</button>` : '', x.h, esc(arr(x.p).join(', ')), x.r[0], x.r[1], src(x.src)]))}`).join('') +
    `<h2>이벤트 ${E.length}</h2>${table(['종류', '언제', '켜는 깃발'], E.map(e => [esc(e.type), A('event', e.id, cut(e.trigger || e.id, 70)), e.sets.map(flagA).join(', ')]))}` + usedBy('map', m.id);
  if ($('#atlas', el)) { el.querySelector('h1').after($('#atlas', el)); atlasView(m.id, $('#atlas', el)); }
  el.querySelectorAll('[data-c]').forEach(b => b.onclick = () => { const [x, y] = b.dataset.c.split(',').map(Number), d = $('.map .dot', el), w = $('.map', el); if (!d) return; d.hidden = false; d.style.left = (x + .5) * k + 'px'; d.style.top = (y + .5) * k + 'px'; w.scrollIntoView({ block: 'center' }); w.scrollTo((x + .5) * k - w.clientWidth / 2, (y + .5) * k - w.clientHeight / 2); });
}
const prodRow = p => `${ref(p.ref)} <span class="muted">${esc(p.how)}</span>`;
function vQuest(q, el) {
  el.innerHTML = head('quest', q) + `<p>${esc(plain(q.desc))}</p>` + dl([['맡기는 사람', q.givers.map(p => A('npc', p)).join(', ')], ['관련 인물', q.npcs.map(p => A('npc', p)).join(', ')], ['맵', q.maps.map(m => A('map', m)).join(', ')], ['통주행에서 끝난 경로', arr(q.sim_done).join(', ') || '없음'], ['이어지는 퀘스트', Object.keys(q.related_quests).map(i => A('quest', i)).join(', ')], ['문서', WEB ? '' : `<a href="../05_Quest_Database/${q.id}.md">05_Quest_Database/${q.id}.md</a>`], ['원본', src(q.source)]]) +
    `<h2>시작</h2>${table(['깃발', '켜는 곳'], q.start.map(f => [flagA(f.flag), f.producers.map(prodRow).join('<br>') || '켜는 곳 없음']))}
    <h2>단계 ${q.steps.length}</h2>${table(['단계', '일지 글', '조건', '켜는 곳', '상태'], q.steps.map(s => [`<code>${esc(s.id)}</code> ${s.completes ? '<span class="st ok">완료</span>' : s.fails ? '<span class="st bad">실패</span>' : ''}`, esc(plain(s.text)), rich(s.cond), s.flags.map(f => f.producers.slice(0, 5).map(prodRow).join('<br>')).join('<br>') || '', badge(s.status)]))}
    <h2>서로 막는 결과</h2>${table(['이 결과가 켜지면', '닿을 수 없는 결과'], Object.entries(q.blocked_by || {}).map(([a, b]) => [flagA(a), b.map(flagA).join(', ')]))}
    <h2>끝난 뒤 바뀌는 것</h2>${table(['단계', '깃발', '바뀌는 곳'], arr(q.after).filter(a => a.uses.length).map(a => [`<code>${esc(a.step)}</code>`, flagA(a.flag), a.uses.slice(0, 10).map(u => (u.neg ? '꺼짐: ' : '') + ref(u.ref)).join('<br>')]))}` + usedBy('quest', q.id);
}
function vEvent(e, el) {
  el.innerHTML = head('event', e) + dl([['종류', esc(e.type)], ['맵', e.map ? A('map', e.map) : ''], ['장소', esc(e.place || '')], ['언제', rich(e.trigger || '')], ['조건', rich(e.cond || '')], ['내용', rich(e.content || '')], ['한 번만', esc(e.once === true ? '예' : e.once || '')], ['켜는 깃발', e.sets.map(flagA).join(', ')], ['끄는 깃발', arr(e.clears).map(flagA).join(', ')], ['주는 것', arr(e.gives).map(g => A('item', typeof g === 'string' ? g : g.item || '', typeof g === 'string' ? undefined : g.name)).join(', ')], ['관련 대화', e.extra?.dialogue ? A('dlg', e.extra.dialogue) : ''], ['원본', src(e.src)]]) +
    `<h2>뒤따르는 것</h2>${table(['깃발', '바뀌는 곳', '어떻게'], arr(e.next).map(n => [flagA(n.flag), ref(n.ref), (n.neg ? '꺼짐: ' : '') + esc(n.how)]))}`;
}
function vItem(i, el) {
  el.innerHTML = head('item', i) + dl([['갈래', esc(i.category_ko)], ['희귀도', esc(i.rarity_ko)], ['값', i.price_gp != null ? i.price_gp + ' gp' : ''], ['무게', i.weight_kg != null ? i.weight_kg + ' kg' : ''], ['효과', arr(i.desc_ko).map(esc).join('<br>')], ['설명', esc(ko(i.flavor))], ['바탕 쓰임', arr(i.inherent_use).map(esc).join(', ')], ['수치', `<code>${esc(JSON.stringify(i.stats))}</code>`], ['원본', src(i.src)]]) +
    `<h2>얻는 곳</h2>${table(['방법', '맵', '조건', '원본'], i.sources.map(s => [`${esc(s.how)} ${s.ref ? ref(s.ref) : ''}`, s.map ? A('map', s.map) : '', rich(s.cond || ''), src(s.src)]))}${arr(i.shop_pool).length ? `<p>상점 재고 후보: ${arr(i.shop_pool).map(s => esc(typeof s === 'string' ? s : s.shop || JSON.stringify(s))).join(', ')}</p>` : ''}
    <h2>쓰이는 곳</h2>${table(['방법', '어디', '원본'], i.uses.map(u => [esc(u.how), ref(u.ref), src(u.src)]))}` + usedBy('item', i.id);
}
function vFlag(f, el) {
  const P = f.producers, U = f.uses;
  el.innerHTML = head('flag', f) + dl([['종류', esc(f.category)], ['켜진 통주행', arr(f.sim).join(', ') || '없음'], ['관련 시험', DB.test.filter(t => t.state.some(s => s.includes('`' + f.id + '`'))).slice(0, 12).map(t => A('test', t.id, t.id)).join(', ')]]) +
    `<div id="gr"></div><h2>켜는 행동 ${P.length}</h2>${table(['어디', '고르는 말', '조건', '판정', '원본'], P.map(p => [prodRow(p) + (p.fight ? ' <span class="st bad">전투</span>' : ''), esc(plain(p.text)), arr(p.requires).map(r => rich('`' + r + '`')).join(', '), arr(p.checks).map(c => esc(c.join(' '))).join('<br>'), src(p.at)]))}
    <h2>달라지는 콘텐츠 ${U.length}</h2>${table(['무엇이', '어떻게', '켜지면', '원본'], U.map(u => [ref(u.ref), esc(u.how), u.neg ? '막히거나 사라진다' : '열리거나 나온다', src(u.at)]))}`;
  if (P.length + U.length) {
    const lab = r => { const d = document.createElement('div'); d.innerHTML = ref(r); return wrap(d.textContent, 3); };
    const N = [{ id: 'F', label: wrap(f.id, 2), cls: 'flag' }], E = [];
    P.slice(0, 14).forEach((p, i) => { N.push({ id: 'p' + i, label: lab(p.ref), title: p.how }); E.push({ a: 'p' + i, b: 'F', title: p.how }); });
    U.slice(0, 21).forEach((u, i) => { N.push({ id: 'u' + i, label: lab(u.ref), cls: u.neg ? 'fight' : '', title: u.how }); E.push({ a: 'F', b: 'u' + i, cls: u.neg ? 'fail' : '', title: u.how }); });
    $('#gr').replaceChildren(drawGraph(N, E, P.length ? P.slice(0, 14).map((p, i) => 'p' + i) : ['F'], id => { const r = id[0] === 'p' ? P[+id.slice(1)].ref : id[0] === 'u' ? U[+id.slice(1)].ref : null; if (!r) return; const d = document.createElement('div'); d.innerHTML = ref(r); const a = $('a', d); if (a) location.hash = a.getAttribute('href'); }, 'F'));
  }
}
function vIssue(x, el) {
  const R = { dialogue: 'dlg', monster: 'mon' };
  el.innerHTML = head('issue', x) + (x.fixed ? `<p><b>고침(2026-12-26):</b> ${rich(x.fixed)}</p><p>고치기 전의 기록:</p>` : '') + `<p>${rich(x.what)}</p>` + dl([['분류', `${x.cls}. ${esc(x.class_ko)}`], ['위치', x.where.map(w => `<span class="src">${esc(w)}</span>`).join('<br>')], ['근거', rich(x.evidence)], ['영향', rich(x.effect)], ['확인 방법', esc(x.how)], ['관련', x.refs.map(r => { const [k, v] = r.split(':'); return A(R[k] || k, v); }).join(', ')]]);
}
function vTest(x, el) {
  const li = L => arr(L).map(rich).join('<br>') || '없음';
  el.innerHTML = head('test', x) + dl([['시작 조건', rich(x.start)], ['빠른 시작', x.command ? `<code>${esc(x.command)}</code> <button id="cp">복사</button>` : ''], ['필요한 캐릭터·아이템', li(x.need)], ['행동', li(x.actions)], ['대화 선택지', li(x.choices)], ['예상 결과', li(x.expect)], ['확인할 월드 상태', li(x.state)], ['후속 콘텐츠', li(x.follow)], ['실패 시 확인할 사항', li(x.on_fail)], ['미리 돌려 본 결과', rich(x.engine || '엔진 자동 확인 없음')], ['관련', arr(x.refs).map(r => { const i = r.indexOf(':'); return A(r.slice(0, i), r.slice(i + 1)); }).join(', ')], ['원본', src(uniq(x.source))]]);
  const b = $('#cp'); if (b) b.onclick = async () => { try { await navigator.clipboard.writeText(x.command); b.textContent = '복사됨'; } catch (e) { b.textContent = '복사하지 못함'; } };
}
function vGeneric(x, el) {
  const t = cur.t, skip = new Set(['id', 'name', 'status', '_s', 'schema', 'art', 'data']);
  const show = v => v == null ? '' : typeof v !== 'object' ? rich(String(v)) : v.ko ? esc(plain(v)) : Array.isArray(v) && v.every(q => typeof q !== 'object') ? v.map(q => rich(String(q))).join(', ') : `<code>${esc(cut(JSON.stringify(v), 1500))}</code>`;
  let h = head(t, x);
  if (t === 'cls') h += dl([['생명 주사위', 'd' + x.hit_die], ['원본', src(x.src || `data/classes/${x.id}.json`)], ['문서', WEB ? '' : `<a href="../08_Combat_and_Character_Database/classes/${x.id}.md">08_Combat_and_Character_Database/classes/${x.id}.md</a>`]]) + `<h2>기능</h2>${table(['레벨', '이름', '설명', '상태'], [...arr(x.features).map(f => [f.level, f, '']), ...arr(x.subclasses).flatMap(s => arr(s.features).map(f => [f.level, f, ko(s.name)]))].sort((a, b) => a[0] - b[0]).map(([l, f, s]) => [l, esc(ko(f.name)) + (s ? ` <span class="muted">${esc(s)}</span>` : ''), esc(ko(f.desc) || f.notes_ko || ''), badge(f.status || '')]))}`;
  else h += dl(Object.entries(x).filter(([k]) => !skip.has(k)).map(([k, v]) => [esc(k), show(v)]));
  el.innerHTML = h;
}

// ---------- 화면 ----------
let cur = { t: '', id: '' };
const F = {}; // 종류마다 거르기 상태
let shown = 200;
function tabs() { $('#tabs').innerHTML = Object.entries(T).map(([k, t]) => `<a href="#/${k}" class="${k === cur.t ? 'on' : ''}" ${k === cur.t ? 'aria-current="page"' : ''}>${t.ko}<b>${DB[k].length.toLocaleString()}</b></a>`).join(''); }
const kindsOf = (t, x) => T[t].kinds ? T[t].kinds(x) : T[t].kind ? [T[t].kind(x)] : [];
function filtered(t) {
  const f = F[t] = F[t] || { s: '', m: '', k: '', q: '' }, w = f.q.toLowerCase().split(/\s+/).filter(Boolean);
  return DB[t].filter(x => (!f.s || stat(t, x) === f.s) && (!f.m || arr(T[t].maps(x)).includes(f.m)) && (!f.k || kindsOf(t, x).includes(f.k)) && w.every(q => x._s.includes(q)));
}
function list() {
  const t = cur.t, f = F[t] = F[t] || { s: '', m: '', k: '', q: '' };
  const cnt = g => { const c = new Map(); DB[t].forEach(x => g(x).forEach(v => v && c.set(v, (c.get(v) || 0) + 1))); return [...c].sort((a, b) => b[1] - a[1]); };
  const sel = (id, label, opts, v) => opts.length ? `<label><span class="vh">${label}</span><select id="${id}"><option value="">${label} 전체</option>${opts.map(([o, n]) => `<option value="${esc(o)}" ${o === v ? 'selected' : ''}>${esc(id === 'fm' ? MAPN[o] || o : o)} (${n})</option>`).join('')}</select></label>` : '';
  $('#list').innerHTML = `<div class="filters"><label><span class="vh">이 종류 안에서 찾기</span><input id="fq" type="search" placeholder="${T[t].ko} 안에서 찾기" value="${esc(f.q)}"></label>${sel('fs', '상태', cnt(x => [stat(t, x)]), f.s)}${sel('fk', '갈래', cnt(x => kindsOf(t, x)), f.k)}${sel('fm', '맵', cnt(x => arr(T[t].maps(x)).filter(m => MAPN[m])), f.m)}<span class="muted" id="cnt"></span></div><div class="items" id="items"></div>`;
  const on = (id, k) => { const e = $('#' + id); if (e) e.addEventListener('input', () => { f[k] = e.value; shown = 200; rows(); if (t === 'mon' && !cur.id) $('#main').innerHTML = monGallery(filtered('mon')); }); };
  on('fq', 'q'); on('fs', 's'); on('fk', 'k'); on('fm', 'm'); rows();
}
const itemHref = (t, x) => t === 'opt' ? `${href('dlg', x.d.id)}/${encodeURIComponent(x.n.id)}` : href(t, x.id);
function rows() {
  const t = cur.t, L = filtered(t);
  $('#cnt').textContent = `${L.length.toLocaleString()}개`;
  $('#items').innerHTML = L.slice(0, shown).map(x => `<a href="${itemHref(t, x)}" class="${x.id === cur.id ? 'on' : ''}${t === 'mon' ? ' pic' : ''}">${t === 'mon' ? monThumb(x.id) : ''}${esc(cut(T[t].title(x), 90))}<small>${esc(T[t].sub(x))} ${stat(t, x) && stat(t, x) !== '구현 완료' ? badge(stat(t, x)) : ''}</small></a>`).join('') + (L.length > shown ? '<button id="more">더 보기</button>' : '') || '<p class="muted" style="padding:12px">맞는 것이 없습니다. 거르기를 풀어 보세요.</p>';
  const m = $('#more'); if (m) m.onclick = () => { shown += 400; rows(); };
}
const galleryHead = () => `<h1>맵 전체 보기</h1><p>게임 화면을 그대로 이어 찍은 지도입니다. 하나를 누르면 확대하고 끌어 보며 인물, 출구, 상자 자리를 볼 수 있습니다.</p>`;
function home() {
  const q = $('#q').value.trim();
  if (q) return search(q);
  const st = {}; for (const k of Object.keys(T)) DB[k].forEach(x => { const s = stat(k, x); if (s) (st[s] = st[s] || {})[k] = (st[s][k] || 0) + 1; });
  const ks = Object.keys(T).filter(k => DB[k].some(x => stat(k, x)));
  $('#main').innerHTML = (WEB ? galleryHead() + atlasGallery() : '') + `<h1${WEB ? ' class="next"' : ''}>무엇을 찾나요?</h1><p>위 칸에 이름이나 대사 일부를 넣으면 모든 종류에서 찾습니다. 종류를 고르면 상태, 갈래, 맵으로 거를 수 있습니다.</p>
  <div class="stats">${Object.entries(T).map(([k, t]) => `<a href="#/${k}"><b>${DB[k].length.toLocaleString()}</b>${t.ko}</a>`).join('')}</div>
  <h2>상태별 수</h2>${table(['상태', ...ks.map(k => T[k].ko)], Object.entries(st).map(([s, r]) => [badge(s), ...ks.map(k => r[k] ? `<a href="#/${k}" data-s="${esc(s)}" data-k="${k}">${r[k]}</a>` : '')]))}
  <h2>문제</h2>${DB.issue.map(x => `<p>${A('issue', x.id)}</p>`).join('')}` + (WEB ? '' : `<h2>문서</h2><p><a href="../01_Master_Index.md">전체 색인</a> · <a href="../09_Story_Flowcharts/README.md">흐름도 색인</a> · <a href="../11_Playtest_Scenarios/README.md">플레이테스트 계획</a> · <a href="../12_Issues_and_Validation/README.md">문제와 누락 감사</a></p>`);
  $('#main').querySelectorAll('[data-k]').forEach(a => a.addEventListener('click', () => { F[a.dataset.k] = { s: a.dataset.s, m: '', k: '', q: '' }; }));
}
function search(q) {
  const w = q.toLowerCase().split(/\s+/).filter(Boolean);
  const R = Object.keys(T).map(k => [k, DB[k].filter(x => w.every(v => x._s.includes(v))).sort((a, b) => T[b.k || k].title(b).toLowerCase().includes(w[0]) - T[k].title(a).toLowerCase().includes(w[0]))]).filter(r => r[1].length);
  $('#main').innerHTML = `<h1>「${esc(q)}」 찾은 것 ${R.reduce((s, r) => s + r[1].length, 0).toLocaleString()}개</h1>` + (R.map(([k, L]) => `<h2>${T[k].ko} ${L.length}</h2>${L.slice(0, 12).map(x => `<p><a href="${itemHref(k, x)}">${esc(cut(T[k].title(x), 110))}</a> <span class="muted">${esc(T[k].sub(x))}</span> ${stat(k, x) !== '구현 완료' ? badge(stat(k, x)) : ''}</p>`).join('')}${L.length > 12 ? `<p><a href="#/${k}" data-all="${k}">${T[k].ko} 결과 모두 보기</a></p>` : ''}`).join('') || '<p>맞는 것이 없습니다. 낱말을 줄이거나 id 일부로 찾아 보세요.</p>');
  $('#main').querySelectorAll('[data-all]').forEach(a => a.addEventListener('click', () => { F[a.dataset.all] = { s: '', m: '', k: '', q }; }));
}
function route() {
  const p = location.hash.replace(/^#\/?/, '').split('/').map(decodeURIComponent), t = T[p[0]] ? p[0] : '';
  let id = p.slice(1).join('/'), sub = '';
  if (t === 'dlg') { id = p[1] || ''; sub = p[2] || ''; }
  const same = cur.t === t; if (!same) shown = 200;
  const moved = cur.id !== id || !same;
  cur = { t, id }; tabs();
  $('#body').className = !t ? 'home' : id ? 'detail' : '';
  if (!t) { home(); return; }
  if (same && $('#items')) rows(); else list();
  const x = id && BY[t].get(id), el = $('#main');
  if (x && T[t].view) { T[t].view(x, el, sub); document.title = `${T[t].title(x)} · DuskFall 콘텐츠 탐색기`; if (moved) el.scrollTop = 0; const a = $('#items a.on'); if (a && moved) a.scrollIntoView({ block: 'nearest' }); }
  else el.innerHTML = id ? `<h1>찾을 수 없습니다</h1><p><code>${esc(id)}</code>은(는) ${T[t].ko} 목록에 없습니다.</p>` : t === 'mon' ? monGallery(filtered('mon')) : t === 'issue' ? `<h1>자동 검사</h1>${table(['검사', '본 수', '걸린 수', '걸린 것', '방법'], DB.auto.map(a => [esc(a.check), a.checked, a.found.length, a.found.slice(0, 12).map(rich).join('<br>') || '없음', esc(a.method)]))}` : `<h1>${T[t].ko} ${DB[t].length.toLocaleString()}개</h1><p>왼쪽 목록에서 하나를 고르세요.</p>`;
}
(async () => {
  const early = () => { // 웹판: 자료를 받는 동안에도 맵 그림은 바로 본다
    const id = location.hash.split('/')[2], bar = $('.load') || Object.assign(document.createElement('p'), { className: 'load', innerHTML: '<progress id="prog" max="100" value="0"></progress> <span id="progt">자료 0%</span>' }), m = $('#main');
    $('#body').className = 'home';
    if (location.hash.startsWith('#/map/') && ATLAS[id]) { m.innerHTML = `<p><a href="#/">맵 모음으로</a></p><h1>${esc(ATLAS[id].name)}</h1><div id="atlas"></div>`; m.prepend(bar); atlasView(id, $('#atlas')); }
    else { m.innerHTML = location.hash.length < 3 ? galleryHead() + atlasGallery() : ''; m.prepend(bar); }
    scrollTo(0, 0);
  };
  if (WEB) { early(); addEventListener('hashchange', early); }
  try { await load(); prepare(); } catch (e) { $('#main').innerHTML = `<h1>데이터를 읽지 못했습니다</h1><p>아카이브 폴더 전체가 함께 있는지 확인하세요. 읽지 못한 파일: <code>${esc(e.message)}</code></p>`; return; }
  removeEventListener('hashchange', early); addEventListener('hashchange', route);
  let h; $('#q').addEventListener('input', () => { clearTimeout(h); h = setTimeout(() => { if (location.hash.length > 2) location.hash = '#/'; else home(); }, 200); });
  route();
})();
