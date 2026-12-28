extends RefCounted
## 굴 바위 지붕(바닥 cave_roof)이 남쪽에서 방바닥을 가리지 않게 낮춘다(2026-12-28).
## 카메라가 남쪽 위에서 내려다보므로 방 남쪽의 높은 지붕은 방바닥을 덮고, 굴 구역 끝에서 가로로 뚝 끊겨 보였다.
## 방 바로 남쪽은 방 높이, 거기서 남으로 갈수록 가리지 않는 만큼만 비스듬히 올라간다. 방 북쪽 벽은 그대로 높다.
## 막힘·시야(impassable·blocks_sight)는 칸 표시로 정해지므로 규칙은 달라지지 않는다.

const RISE := 1.25  # 한 칸 남쪽으로 갈 때 가리지 않는 높이(시점 51.3° — tan)
const REACH := 10
const THIN := 2  # 방과 방 사이 얇은 벽은 이만큼은 남긴다


static func apply(t: Dictionary, map: Dictionary) -> void:
	var w: int = t["w"]
	var h: int = t["h"]
	var floors: PackedStringArray = t["floor"]
	var hs: PackedInt32Array = t["height"]
	var out := hs.duplicate()
	for f: Dictionary in map.get("floors", []):
		if str(f.get("kind", "")) != "cave":
			continue
		var r := Rect2i(int(f["rect"][0]), int(f["rect"][1]), int(f["rect"][2]), int(f["rect"][3])).intersection(Rect2i(0, 0, w, h))
		for y in range(r.position.y, r.end.y):
			for x in range(r.position.x, r.end.x):
				var i := y * w + x
				if floors[i] != "cave_roof":
					continue
				var cap := hs[i]
				for dx: int in [-1, 0, 1]:
					if x + dx < r.position.x or x + dx >= r.end.x:
						continue
					for d in range(1, REACH):
						if y - d < r.position.y:
							break
						var j: int = (y - d) * w + x + dx
						if floors[j] != "cave_roof":
							cap = mini(cap, hs[j] + int(floor((d - 1) * RISE)))
							break
				if cap < hs[i] and y + 1 < r.end.y and floors[i + w] != "cave_roof":
					cap = mini(hs[i], maxi(cap, hs[i + w] + THIN))
				out[i] = cap
	t["height"] = out
