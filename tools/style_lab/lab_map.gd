extends RefCounted
## 스타일 실험실 시범 맵 — 「협곡 유적」(28×22, 생성: 곡선 경계를 손으로 정한 식 — 뒤 바위벽 8·사당 곶 6·폭포·서쪽 단 3·징검 기둥 2·동쪽 턱 4·남쪽 둑 2·광장 1·언덕 3). 게임 맵처럼 칸마다 높이·재질·절벽 종류·계단을 글자로 둔다.
## 높이 0~9(1단계 = 1유닛). 재질: g 풀·G 짙은 풀·d 흙길·c 박석·s 판석·w 물·b 다듬은 돌(계단).
## 절벽: n 자연 바위·k 따뜻한 바위·m 쌓은 돌(석축). 계단: ^ v < > = 오르는 쪽(낮은 쪽은 반대편).

const W := 28
const H := 22

const HEIGHT := [
	"8888888868888888866888888888",
	"8886666666888888666688888886",
	"8866666666686556666666668866",
	"6666666666666556666666666666",
	"6666666666666556664446544446",
	"6636666636660000004444444444",
	"3336666633530000004444444444",
	"3333333333430000004444444444",
	"3333333333330000004444444444",
	"3333333333330000000444440000",
	"3333300000032000000000000000",
	"0000000000000220024400000000",
	"0000000000000002200000000000",
	"0002222200000000002220000000",
	"2222222222221111122222222222",
	"2222111222111111122222222222",
	"1111111111111111122223333322",
	"1111111111111111122223333322",
	"1111111111111111122223333322",
	"1111111111111111222223333322",
	"1111111111111111122223333322",
	"1111111111111111122222222222",
]

const MAT := [
	"GGGGGGGGgGGGGGGGGGGGGGGGGGGG",
	"GGGgggggggGGGGGGGGGGGGGGGGGG",
	"GGgggggggggGgwwgGGGGGGGGGGGG",
	"gggssssssggggwwgGGGGGGbGGGGG",
	"gggssssssggggwwgGGGGGGbGGGGG",
	"gggsssssggbgwwwwwwGGGGGGGGGG",
	"gggsssssggbgwwwwwwGGGGGGGGGG",
	"ggggggggggbgwwwwwwGGGGGGGGGG",
	"ggggggggggggwwwwwwGGGGGGGGGG",
	"ggggggggddddwwwwwwwGGGGGwwww",
	"gggggwwwwwwgbwwwwwwwwwwwwwww",
	"wwwwwwwwwwwwwbbwwbbGwwwwwwww",
	"wwwwwwwwwwwwwwwbbwwwwwwwwwww",
	"wwwssssswwwwwwwwwwgggwwwwwww",
	"sssssbbssssscccccgggddgggggg",
	"sssscccssscccccccgggddgggggg",
	"cccccccccccccccccgggdggggggg",
	"cccccccccccccccccgggdggggggg",
	"cccccccccccccccccgggdggggggg",
	"ccccccccccccccccbddddggggggg",
	"cccccccccccccccccgggdggggggg",
	"cccccccccccccccccgggddgggggg",
]

const CLIFF := [
	"kkkkkkkknkkkkkkkkkkkkkkkkkkk",
	"kkknnnnnnnkkkkkkkkkkkkkkkkkk",
	"kknnnnnnnnnknnnnkkkkkkkkkkkk",
	"nnnnnnnnnnnnnnnnkkkkkkmkkkkk",
	"nnnnnnnnnnnnnnnnkkkkkkmkkkkk",
	"nnnnnnnnnnmnnnnnnnkkkkkkkkkk",
	"nnnnnnnnnnmnnnnnnnkkkkkkkkkk",
	"nnnnnnnnnnmnnnnnnnkkkkkkkkkk",
	"nnnnnnnnnnnnnnnnnnkkkkkkkkkk",
	"nnnnnnnnnnnnnnnnnnnkkkkknnnn",
	"nnnnnnnnnnnnmnnnnnnnnnnnnnnn",
	"nnnnnnnnnnnnnmmnnmmknnnnnnnn",
	"nnnnnnnnnnnnnnnmmnnnnnnnnnnn",
	"nnnmmmmmnnnnnnnnnnnnnnnnnnnn",
	"mmmmmmmmmmmmmmmmmnnnnnnnnnnn",
	"mmmmmmmmmmmmmmmmmnnnnnnnnnnn",
	"mmmmmmmmmmmmmmmmmnnnnnnnnnnn",
	"mmmmmmmmmmmmmmmmmnnnnnnnnnnn",
	"mmmmmmmmmmmmmmmmmnnnnnnnnnnn",
	"mmmmmmmmmmmmmmmmmnnnnnnnnnnn",
	"mmmmmmmmmmmmmmmmmnnnnnnnnnnn",
	"mmmmmmmmmmmmmmmmmnnnnnnnnnnn",
]

const STAIRS := {
	Vector2i(5, 14): "^",
	Vector2i(6, 14): "^",
	Vector2i(10, 5): "^",
	Vector2i(10, 6): "^",
	Vector2i(10, 7): "^",
	Vector2i(16, 19): ">",
	Vector2i(18, 11): ">",
	Vector2i(22, 3): "^",
	Vector2i(22, 4): "^",
}

## 물 높이(바닥 높이 → 수면)
const WATER_LEVEL := {0: 0.45, 5: 5.45}
const FALL_Z := 5.0  # 폭포가 떨어지는 고원 끝(z)



static func h(x: int, z: int) -> int:
	if x < 0 or z < 0 or x >= W or z >= H:
		return -4
	return int(String(HEIGHT[z])[x])


static func mat(x: int, z: int) -> String:
	if x < 0 or z < 0 or x >= W or z >= H:
		return "g"
	return String(MAT[z])[x]


static func cliff(x: int, z: int) -> String:
	if x < 0 or z < 0 or x >= W or z >= H:
		return "n"
	return String(CLIFF[z])[x]
