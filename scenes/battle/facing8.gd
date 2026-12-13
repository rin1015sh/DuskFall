extends RefCounted
## 8방향 바라보기(2026-12-13): 인형(doll_rig·beast_rig)은 돌려 찍으니 그림 추가 없이 8방향.
## facing 번호: 0 아래(카메라 쪽)·1 왼·2 오른·3 위(옛 4방향 그대로) + 4 왼아래·5 오른아래·6 왼위·7 오른위.
## 옛 그림(걷기 시트·컷아웃·반전 그림)은 4방향뿐 — to4로 가까운 방향(대각선은 앞·뒤 모습 쪽).

## 몸 방향(도) — 인형 root y 회전
const YAW := [0.0, -90.0, 90.0, 180.0, -45.0, 45.0, -135.0, 135.0]
## 쓰러질 때 돌아 눕는 방향(도) — 화면 가로로 눕게(바라보던 쪽에 가까운 쪽으로)
const FALL_YAW := [90.0, -90.0, 90.0, -90.0, -90.0, 90.0, -90.0, 90.0]
## 돌려 보기 차례(캐릭터 생성·인형 창 — 옛 4방향 차례 아래 → 오른 → 위 → 왼과 같은 쪽으로): 아래 → 오른아래 → 오른 → 오른위 → 위 → 왼위 → 왼 → 왼아래
const ORDER := [0, 5, 2, 7, 3, 6, 1, 4]
## 칸 방향 → facing (x 오른, y 아래)
const _FROM := {
	Vector2i(0, 1): 0, Vector2i(-1, 0): 1, Vector2i(1, 0): 2, Vector2i(0, -1): 3,
	Vector2i(-1, 1): 4, Vector2i(1, 1): 5, Vector2i(-1, -1): 6, Vector2i(1, -1): 7,
}


## 방향 벡터 → 가장 가까운 8방향(45° 부채꼴). ZERO면 -1
static func from_dir(d: Vector2i) -> int:
	if d == Vector2i.ZERO:
		return -1
	return from_vec(Vector2(d), -1)


## 이어지는 이동 벡터(자유 탐험 걷기 — x 오른, y 아래) → 8방향. 지금 방향 cur에서 hold도 넘게 벗어날 때만 바꾼다
## (45° 부채꼴 경계는 22.5° — 그보다 넉넉히 잡아 대각선 경계에서 떨지 않게)
static func from_vec(v: Vector2, cur: int, hold := 30.0) -> int:
	if v.length_squared() < 0.000001:
		return cur
	if cur >= 0 and cur < 8:
		var cd: Vector2i = _FROM.find_key(cur)
		if absf(rad_to_deg(Vector2(cd).angle_to(v))) <= hold:
			return cur
	var k := posmod(roundi(v.angle() / (PI / 4.0)), 8)
	return _FROM[Vector2i(roundi(cos(k * PI / 4.0)), roundi(sin(k * PI / 4.0)))]


## 8방향 → 칸 방향(x 오른, y 아래)
static func dir(f: int) -> Vector2i:
	return _FROM.find_key(clampi(f, 0, 7))


## 8방향 → 4방향(옛 그림용). 대각선은 앞·뒤 모습으로(옛 규칙: 가로·세로가 같으면 세로)
static func to4(f: int) -> int:
	if f < 4:
		return maxi(f, 0)
	return 0 if f < 6 else 3


static func yaw(f: int) -> float:
	return YAW[clampi(f, 0, 7)]


static func fall_yaw(f: int) -> float:
	return FALL_YAW[clampi(f, 0, 7)]
