"""맵 JSON을 자리만 고쳐 쓰기(2026-12-28) — 다른 줄의 모양을 건드리지 않는다. restyle.py와 손으로 고칠 때 쓴다.
  m = Map("gnomon")
  m.get("art", "skin")                    값(없으면 None)
  m.set(값, "art", "skin")                값 갈아 끼우기(없으면 더함)
  m.drop("houses", pred)                   배열에서 pred(항목)이 참인 것 지우기 → 지운 수
  m.add(항목, "layers", at=None)           배열 끝(또는 at번째)에 더하기
  m.swap(항목, "props", pred=…)            pred인 첫 항목을 갈아 끼우기(없으면 더함)
  m.save()
길은 키와 번호를 섞어 쓴다: m.set(3, "houses", 0, "storeys", 1, "level")"""
import json, os
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
DEC = json.JSONDecoder()
WS = " \t\r\n,"


def J(v):
    return json.dumps(v, ensure_ascii=False)


class Map:
    def __init__(self, mid):
        self.id = mid
        self.path = os.path.join(ROOT, "data/maps/%s.json" % mid)
        self.s = self.old = open(self.path, encoding="utf-8").read()

    def _items(self, i):
        """s[i]에서 시작하는 객체·배열의 [(열쇠, 항목 시작, 값 시작, 끝)], 닫는 괄호 자리"""
        s = self.s; obj = s[i] == "{"; close = "}" if obj else "]"; i += 1; out = []; n = 0
        while True:
            while s[i] in WS: i += 1
            if s[i] == close: return out, i
            a = i; k = n
            if obj:
                k, i = DEC.raw_decode(s, i)
                while s[i] in " \t\r\n:": i += 1
            b = i; _, i = DEC.raw_decode(s, i); out.append((k, a, b, i)); n += 1

    def _at(self, keys):
        i = self.s.index("{"); e = None
        for k in keys:
            items, _ = self._items(i)
            if isinstance(k, int) and k < 0: k += len(items)
            hit = [t for t in items if t[0] == k]
            if not hit: return None
            i, e = hit[0][2], hit[0][3]
        return i, e

    def get(self, *keys):
        at = self._at(keys)
        return DEC.raw_decode(self.s, at[0])[0] if at else None

    def set(self, v, *keys):
        at = self._at(keys)
        if at: self.s = self.s[:at[0]] + J(v) + self.s[at[1]:]; return
        up = self._at(keys[:-1]) if len(keys) > 1 else (self.s.index("{"), None)
        if up is None: self.set({}, *keys[:-1]); up = self._at(keys[:-1])
        items, end = self._items(up[0]); i = up[0] + 1
        self.s = self.s[:i] + J(keys[-1]) + ": " + J(v) + (", " if items else "") + self.s[i:].lstrip(" ") if items else self.s[:i] + J(keys[-1]) + ": " + J(v) + self.s[end:]

    def unset(self, *keys):
        items, end = self._items(self._at(keys[:-1])[0] if len(keys) > 1 else self.s.index("{"))
        for n, t in enumerate(items):
            if t[0] == keys[-1]:
                a = t[1]; b = items[n + 1][1] if n + 1 < len(items) else t[3]
                if n + 1 == len(items) and n: a = items[n - 1][3]
                self.s = self.s[:a] + self.s[b:]; return True
        return False

    def drop(self, *a):
        keys, pred = a[:-1], a[-1]; n = 0; at = self._at(keys)
        if not at: return 0
        for i in range(len(self._items(at[0])[0]) - 1, -1, -1):
            if pred(self.get(*keys, i)): self.unset(*keys, i); n += 1
        return n

    def add(self, item, *keys, at=None):
        p = self._at(keys)
        if not p: self.set([item], *keys); return
        items, end = self._items(p[0])
        if not items: self.s = self.s[:p[0]] + "[" + J(item) + "]" + self.s[p[1]:]; return
        if at is not None and at < len(items):
            i = items[at][1]; self.s = self.s[:i] + J(item) + ",\n  " + self.s[i:]
        else:
            i = items[-1][3]; self.s = self.s[:i] + ",\n  " + J(item) + self.s[i:]

    def swap(self, item, *keys, pred):
        for i, v in enumerate(self.get(*keys) or []):
            if pred(v): self.set(item, *keys, i); return
        self.add(item, *keys)

    def save(self):
        json.loads(self.s)
        if self.s != self.old: open(self.path, "w", encoding="utf-8").write(self.s); self.old = self.s; return True
        return False
