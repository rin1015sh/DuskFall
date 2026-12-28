#!/usr/bin/env python3
"""맵 JSON을 이 저장소의 모양으로 쓴다: 맨 위 키 한 줄, 목록은 한 항목 한 줄(2026-12-29).
쓰기: from mapfmt import dump — 또는 python3 tools/maps/mapfmt.py <맵> … (다시 펴기)"""
import json, os, sys

J = lambda v: json.dumps(v, ensure_ascii=False)


def _val(k, v, pad):
    if isinstance(v, list) and v and isinstance(v[0], dict):
        if k in ('houses',):
            return '[\n' + ',\n'.join(pad + ' ' + _obj(x, pad + ' ', ('storeys',)) for x in v) + '\n' + pad + ']'
        if k == 'storeys':
            return '[\n' + ',\n'.join(pad + ' ' + _obj(x, pad + ' ', ('rows', 'props', 'objects', 'examines', 'figures', 'light_sources', 'movers')) for x in v) + '\n' + pad + ']'
        return '[\n' + ',\n'.join(pad + ' ' + J(x) for x in v) + '\n' + pad + ']'
    if k == 'art':
        return '{\n' + ',\n'.join('%s %s: %s' % (pad, J(a), _val(a, b, pad + ' ')) for a, b in v.items()) + '\n' + pad + '}'
    if k in ('rows', 'props') and isinstance(v, list) and v:
        return '[\n' + ',\n'.join(pad + ' ' + J(x) for x in v) + '\n' + pad + ']'
    return J(v)


def _obj(o, pad, deep):
    return '{' + ', '.join('%s: %s' % (J(k), _val(k, v, pad) if k in deep else J(v)) for k, v in o.items()) + '}'


def dump(d, path):
    s = '{\n' + ',\n'.join(' %s: %s' % (J(k), _val(k, v, ' ')) for k, v in d.items()) + '\n}\n'
    assert json.loads(s) == d
    open(path, 'w').write(s)


if __name__ == '__main__':
    for m in sys.argv[1:]:
        p = os.path.join(os.path.dirname(__file__), '..', '..', 'data', 'maps', m + '.json')
        dump(json.load(open(p)), p)
