"""조리법 하나 → SVG. 조리법 = "문양[@x,y][*배율][~각도][:계열] ..." — 첫 문양이 큰 그림, 다음 것은 그 위에 검은 테를 두르고 얹는다."""
import re
from motifs import M

# 계열 색: [밝은 심, 본색, 깊은 색]. 피해 종류·학파·역할이 색만으로 갈리게(어두운 바탕에서 서로 색상환 25° 이상)
FAM = {
    'fire': ('#fff0b0', '#ff7a1e', '#b52a06'), 'cold': ('#f2fdff', '#7fd4ff', '#2a6fc0'), 'lightning': ('#ffffff', '#6f9dff', '#2b3fd0'),
    'thunder': ('#f6e8ff', '#a585ff', '#5530b0'), 'acid': ('#fbffc0', '#b4e01e', '#5a8206'), 'poison': ('#e6ffc2', '#58c43a', '#1c6a2a'),
    'necrotic': ('#d8ffe6', '#2fb58a', '#0c4f4c'), 'radiant': ('#fffbe0', '#ffcf4a', '#b8770c'), 'force': ('#ffe6f6', '#e0509e', '#7a1a6a'),
    'psychic': ('#ffe2fb', '#d668f0', '#7c22a0'), 'heal': ('#f0fff4', '#6fe6a8', '#1d8a6a'), 'holy': ('#ffffff', '#ffe49a', '#c08a2c'),
    'arcane': ('#eef0ff', '#8f7dff', '#4428b8'), 'ward': ('#eefaff', '#5cb8f0', '#1c5a98'), 'illusion': ('#f4e6ff', '#b06cf0', '#5a2a9c'),
    'charm': ('#ffe8f0', '#ff6f9c', '#a81c58'), 'nature': ('#f2ffd8', '#8cc63c', '#3f7418'), 'shadow': ('#d8d4ea', '#7a70a0', '#34305a'),
    'divine': ('#f2fbff', '#9adcf0', '#3a86b0'), 'air': ('#ffffff', '#c4dce6', '#64879a'), 'curse': ('#f0d8ff', '#8c4cc8', '#431a78'),
    'steel': ('#ffffff', '#c2ccd8', '#67748a'), 'blood': ('#ffd8c8', '#e23a34', '#7e0f1c'), 'common': ('#fff6dc', '#e8c078', '#8f6428'),
    'cunning': ('#f2e6ff', '#b58cff', '#6238b8'), 'item': ('#ffe6d8', '#f06a5a', '#96241e'), 'gray': ('#f4f4f4', '#a8adb4', '#565c66'),
    'time': ('#fff0d0', '#e0a860', '#7a4a20'), 'earth': ('#ffeccc', '#c08a50', '#6a4420'), 'gold': ('#fffbe0', '#ffc83c', '#a86a08'),
    'white': ('#ffffff', '#d8d8d8', '#8a8a8a'),
    # 클래스
    'barbarian': ('#ffe0cc', '#e8643c', '#8e2412'), 'bard': ('#ffe6ff', '#d884ea', '#7c2f96'), 'cleric': ('#fffbe0', '#ffd866', '#ac7a1c'),
    'druid': ('#f0ffd4', '#8ccc50', '#3c7020'), 'fighter': ('#fff0d8', '#f0945a', '#93401c'), 'monk': ('#e6fcff', '#52c4dc', '#1a6484'),
    'paladin': ('#fff6d0', '#f0c858', '#946218'), 'ranger': ('#e4ffe0', '#5cc472', '#1c6a40'), 'rogue': ('#f2e6ff', '#b58cff', '#6238b8'),
    'sorcerer': ('#ffe2cc', '#f07048', '#94281c'), 'warlock': ('#eedcff', '#9c68e8', '#482090'), 'wizard': ('#e4f2ff', '#6cb0ff', '#2450a8'),
}
LAYER = re.compile(r'^([a-z0-9_]+)(?:@(-?[\d.]+),(-?[\d.]+))?(?:\*([\d.]+))?(?:~(-?[\d.]+))?(?::([a-z]+))?$')
CORNER = [(15, 14, .5), (-16, 15, .42), (-15, -16, .4)]  # 자리를 안 적은 둘째·셋째·넷째 문양


def layers(recipe, fam):
    out = []
    for i, tok in enumerate(recipe.split()):
        m = LAYER.match(tok)
        assert m, tok
        name, x, y, k, a, f = m.groups()
        assert name in M, name
        assert (f or fam) in FAM, f
        d = (0, 0, 1.0) if i == 0 else CORNER[min(i, 3) - 1]
        out.append((name, float(x or d[0]) if x is None else float(x), d[1] if y is None else float(y), float(k or d[2]), float(a or 0), f or fam))
    return out


def svg(recipe, fam, size=96, bg=True):
    ls, defs, body = layers(recipe, fam), '', ''
    uid = str(abs(hash((recipe, fam))) % 10 ** 9)
    if bg:
        c = FAM[ls[0][5]]
        body += f'<defs><radialGradient id="b{uid}" cx=".5" cy=".46" r=".62"><stop offset="0" stop-color="{c[2]}" stop-opacity=".62"/><stop offset=".55" stop-color="{c[2]}" stop-opacity=".22"/><stop offset="1" stop-color="{c[2]}" stop-opacity="0"/></radialGradient></defs>'
        body += f'<rect x="-44" y="-44" width="88" height="88" rx="13" fill="#07070a"/><rect x="-44" y="-44" width="88" height="88" rx="13" fill="url(#b{uid})"/>'
    for i, (n, x, y, k, a, f) in enumerate(ls):
        c = FAM[f]
        gid = f'g{uid}_{i}'
        style = f'--l:{c[0]};--m:{c[1]};--d:{c[2]};--g:url(#{gid})'
        body += (f'<defs><linearGradient id="{gid}" gradientUnits="userSpaceOnUse" x1="-14" y1="-30" x2="12" y2="32"><stop offset="0" stop-color="{c[0]}"/><stop offset=".42" stop-color="{c[1]}"/><stop offset="1" stop-color="{c[2]}"/></linearGradient></defs>'
                 f'<g transform="translate({x * 1.14:.1f} {y * 1.14:.1f}) rotate({a:g}) scale({k * 1.14:.3f})" style="{style}">')
        if i:
            body += f'<g class="edge">{M[n]}</g>'
        body += f'<g filter="url(#glow)" opacity=".75">{M[n]}</g><g filter="url(#brush)">{M[n]}</g></g>'
    return f'<svg width="{size}" height="{size}" viewBox="-48 -48 96 96">{body}</svg>'


CSS = '''body{margin:0;background:transparent}svg{position:absolute}
.f{fill:var(--g);fill-rule:evenodd}.s{fill:none;stroke:var(--g);stroke-linecap:round;stroke-linejoin:round}.h{fill:var(--l)}.hs{fill:none;stroke:var(--l);stroke-linecap:round}
.k{fill:#0b0a10}.ks{fill:none;stroke:#0b0a10;stroke-linecap:round;stroke-linejoin:round}
.edge .f,.edge .h{fill:#07070a;stroke:#07070a;stroke-width:9;stroke-linejoin:round}.edge .s,.edge .hs{stroke:#07070a;stroke-width:13}'''
FILTERS = '''<svg width="0" height="0"><filter id="glow" x="-60%" y="-60%" width="220%" height="220%"><feGaussianBlur stdDeviation="3.6"/></filter>
<filter id="brush" x="-20%" y="-20%" width="140%" height="140%"><feTurbulence type="fractalNoise" baseFrequency=".09" numOctaves="2" seed="4" result="n"/><feDisplacementMap in="SourceGraphic" in2="n" scale="2.6" xChannelSelector="R" yChannelSelector="G"/></filter></svg>'''


def page(items, cols, cell, bg=True):
    """items = [(조리법, 계열)] → html"""
    o = [f'<!doctype html><meta charset="utf-8"><style>{CSS}</style>{FILTERS}']
    for i, (r, f) in enumerate(items):
        o.append(f'<div style="position:absolute;left:{i % cols * cell}px;top:{i // cols * cell}px">{svg(r, f, cell, bg)}</div>')
    return ''.join(o)
