'use strict';
// 몬스터: 외형 그림(explorer/monsters.webp 한 장 — 몬스터마다 네 자세가 나란히)과 능력치를 읽기 좋은 말로
const POSE = ['앞', '옆', '뒤', '공격'];
const TYPE = { humanoid: '인간형', undead: '언데드', ooze: '점액', beast: '짐승', fey: '요정', plant: '식물', dragon: '용', construct: '구조체', monstrosity: '괴수', giant: '거인', fiend: '마족', elemental: '원소', celestial: '천상', aberration: '이형' };
const SIZE = { tiny: '아주 작음', small: '작음', medium: '중간', large: '큼(2×2칸)', huge: '거대(3×3칸)', gargantuan: '초대형' };
const RANK = { zero: '비전투', civilian: '민간인', pack: '무리', combatant: '일반', elite: '정예', miniboss: '작은 우두머리', boss: '우두머리' };
const DMG = { slashing: '참격', piercing: '관통', bludgeoning: '타격', fire: '화염', cold: '냉기', lightning: '번개', thunder: '천둥', acid: '산성', poison: '독', necrotic: '사령', radiant: '광휘', psychic: '정신', force: '역장' };
const ABI = { str: '근력', dex: '민첩', con: '건강', int: '지능', wis: '지혜', cha: '매력' };
const SHAPE = { cone: '원뿔', line: '직선', sphere: '원', cube: '정사각형', emanation: '몸 둘레' };
const condKo = c => (MANIFEST.cond || {})[c] || c;
const list2 = (a, m) => arr(a).map(v => esc(typeof v === 'string' ? m[v] || v : m[v.type] ? m[v.type] + (v.note ? ` (${v.note})` : '') : JSON.stringify(v))).join(', ');
const sign = n => (n >= 0 ? '+' : '−') + Math.abs(n);

function monCut(a, x, y, w, h, k, cls) { // 그림판에서 네모 하나를 k배로
  const [W, H] = MANIFEST.mon_art.size;
  return `<span class="mfr ${cls}" style="width:${w * k}px;height:${h * k}px;background-size:${W * k}px ${H * k}px;background-position:${-(a[0] + x) * k}px ${-(a[1] + y) * k}px"></span>`;
}
const monAt = id => (MANIFEST.mon_art && MANIFEST.mon_art.at[id]) || null;
function monPic(id, pose, k) { const a = monAt(id); return a ? monCut(a, a[2] * pose, 0, a[2], a[3], k, '') : ''; } // 네 자세 가운데 한 칸
function monFront(id, k, cls = '') { const a = monAt(id); return a ? monCut(a, a[4], a[5], a[6] - a[4], a[7] - a[5], k, cls) : ''; } // 앞모습만, 빈 둘레를 잘라서
function monThumb(id) { return monFront(id, 1, 'thumb'); }

function fxKo(e) {
  const t = e.turns ? ` ${e.turns}턴` : '';
  if (e.type === 'damage') return `${e.scale ? '절반 피해' : `${e.dice} ${DMG[e.damage_type] || e.damage_type || ''}`}`;
  if (e.type === 'apply_condition') return `${condKo(e.id)}${t}`;
  if (e.type === 'push') return `밀어냄 ${e.tiles || e.distance_tiles || ''}칸`;
  if (e.type === 'pull') return `끌어당김 ${e.tiles || e.distance_tiles || ''}칸`;
  return '';
}
function actKo(a) {
  const p = [];
  if (a.type === 'attack') {
    const r = arr(a.range_tiles);
    p.push(`${a.kind === 'ranged' ? '원거리' : '근접'} 명중 ${sign(a.bonus)}, ${a.kind === 'ranged' ? `사거리 ${r[0]}칸` : `닿는 거리 ${a.reach_tiles || 1}칸`}`);
    p.push(arr(a.damage).map(d => `${d.dice} ${DMG[d.damage_type] || d.damage_type}`).join(' + '));
    const h = arr(a.on_hit).map(fxKo).filter(Boolean); if (h.length) p.push('맞으면 ' + h.join(', '));
  } else {
    const s = a.area; if (s) p.push(`${SHAPE[s.shape] || s.shape} ${s.length_tiles || s.radius_tiles || s.size_tiles || ''}칸`); else if (a.range_tiles) p.push(`${arr(a.range_tiles)[0]}칸 안`);
    if (a.dc) p.push(`${ABI[a.ability] || a.ability} 내성 DC ${a.dc}`);
    const f = arr(a.fail).map(fxKo).filter(Boolean), g = arr(a.success).map(fxKo).filter(Boolean);
    if (f.length) p.push('실패하면 ' + f.join(', ')); if (g.length) p.push('성공하면 ' + g.join(', '));
  }
  if (a.recharge) p.push(`한 번 쓰면 다시 모아야 한다(${esc(a.recharge)})`);
  return p.filter(Boolean).map(esc).join('. ');
}

function vMon(x, el) {
  const d = x.data, w = (monAt(x.id) || [0, 0, 40])[2], k = innerWidth < 800 ? 2 : Math.max(2, Math.min(4, Math.floor(200 / w)));
  const by = new Map(); arr(x.placed).forEach(p => by.set(p.map, (by.get(p.map) || 0) + 1));
  const sp = d.spellcasting, spells = sp ? uniq([...arr(sp.spells), ...arr(sp.at_will), ...arr(sp.list)].map(s => typeof s === 'string' ? s : s.id || s.spell)) : [];
  const multi = d.multiattack;
  el.innerHTML = head('mon', x) + `<div class="mshow">${POSE.map((n, i) => `<figure>${monPic(x.id, i, k)}<figcaption>${n}</figcaption></figure>`).join('')}</div>` +
    dl([['갈래', `${TYPE[x.creature_type] || esc(x.creature_type)} · ${SIZE[x.size] || esc(x.size)} · ${RANK[x.category] || esc(x.category)}`], ['레벨', `${x.level} (도전 지수 ${x.cr}, 경험치 ${x.xp})`], ['HP / AC', `${x.hp} / ${x.ac}`],
      ['이동', `${x.speed}칸${d.fly_tiles ? ` · 비행 ${d.fly_tiles}칸` : ''}`], ['능력치', Object.entries(d.abilities || {}).map(([a, v]) => `${ABI[a] || a} ${v}`).join(' · ')], ['기능', Object.entries(d.skills || {}).map(([a, v]) => `${SKILL[a] || a} ${sign(v)}`).join(' · ')],
      ['면역', list2(d.immunities, DMG)], ['저항', list2(d.resistances, DMG)], ['취약', list2(d.vulnerabilities, DMG)], ['걸리지 않는 상태', arr(d.condition_immunities).map(c => esc(condKo(c))).join(', ')], ['어둠 속 시야', d.senses?.darkvision_tiles ? d.senses.darkvision_tiles + '칸' : ''],
      ['특성', arr(d.traits).map(t => esc(ko(t.name)) + (t.desc ? `: ${esc(ko(t.desc))}` : '')).join('<br>')], ['주문', spells.map(s => A('spell', s)).join(', ')], ['연속 공격', multi ? `한 차례에 ${multi.count}번` : ''], ['불러내는 이', arr(x.summoned_by).map(i => A('mon', i)).join(', ')], ['원본', src(x.src)]]) +
    `<h2>행동</h2>${table(['이름', '내용'], [...arr(d.actions).map(a => [esc(ko(a.name) || a.id), actKo(a)]), ...arr(d.legendary?.moves).map(a => [`${esc(ko(a.name) || a.id)} <span class="muted">남의 차례 끝에</span>`, actKo(a)])])}` +
    (arr(d.phases).length ? `<h2>싸움 도중 바뀌는 때</h2>${table(['남은 HP', '이름', '말'], d.phases.map(p => [Math.round(p.at_hp * 100) + '%', esc(plain(p.name)), esc(plain(p.say))]))}` : '') +
    `<h2>나오는 곳</h2>${by.size ? table(['맵', '수'], [...by].map(([m, n]) => [A('map', m), n])) : `<p class="muted">맵에 미리 놓이지 않고 ${arr(x.summoned_by).length ? '위에 적은 적이 불러냅니다.' : '주문이나 이야기로 나타납니다.'}</p>`}` +
    `<details><summary>데이터 그대로 보기</summary><pre>${esc(JSON.stringify(d, null, 1))}</pre></details>` + usedBy('monster', x.id);
}

function monGallery(L) { // 갈래마다 묶은 외형 모음
  const g = new Map(); L.forEach(x => { const t = TYPE[x.creature_type] || x.creature_type; g.has(t) ? g.get(t).push(x) : g.set(t, [x]); });
  return `<h1>몬스터 ${L.length}</h1><p>게임에 나오는 모습 그대로입니다. 하나를 누르면 네 방향 자세와 능력치, 나오는 맵이 보입니다.</p>` +
    [...g].sort((a, b) => b[1].length - a[1].length).map(([t, M]) => `<h2>${esc(t)} ${M.length}</h2><div class="mgal">${M.sort((a, b) => a.level - b.level || ko(a.name).localeCompare(ko(b.name), 'ko')).map(x => `<a href="${href('mon', x.id)}">${monFront(x.id, 2)}<b>${esc(ko(x.name))}</b><small>레벨 ${x.level}</small></a>`).join('')}</div>`).join('');
}
