extends RefCounted
## 유적 실험실 맵 — 「가라앉은 성소 협곡」(32×24). 생성: 호수 거리로 고리 단(물가 2·4·6·8), 뒤 바위벽 12, 양옆 벽 10,
## 북쪽 회랑 단 8(위 못 7 → 폭포 두 번), 가운데 섬 1(제단 고리), 징검 기둥, 남쪽 협곡 출구. 생성 스크립트는 tools/style_lab/ruin/README 참고.
## 높이 글자 0~9·a(10)·b(11)·c(12). 재질: g 풀·G 마른 풀·d 흙·c 박석·s 판석·m 이끼·r 바위 윗면·w 물.
## 절벽: n 쪼개진 바위·m 쌓은 돌. 계단: ^ v < > = 오르는 쪽.

const W := 32
const H := 24

const HEIGHT := [
	"cccccccccccccccccccccccccccccccc",
	"cccccccccccccccccccccccccccccccc",
	"cccccccccccccccccccccccccccccccc",
	"acc888cccc88887777888cc8888cccca",
	"aaa888888888887777888888888888aa",
	"aa8888888888887777888888888888aa",
	"aa888888888888777788888888888aaa",
	"aaa888666664420000244446666888aa",
	"aaa886666644420000244444666688aa",
	"aa8866644442220000222224446668aa",
	"aa8666444422000000000022444666aa",
	"aa866444222000000000000224446aaa",
	"aaa664422000000000000000224466aa",
	"aaa664420000000011000000024466aa",
	"aaa664420000000111100000024466aa",
	"aa866442000000011110000002446aaa",
	"aaa66442000000011110000022446aaa",
	"88866442000000001100000024446688",
	"88866442200000000000000244466688",
	"44444444222000000100002244444444",
	"44444444442222001002222444444444",
	"22222222222222200122222222222222",
	"22222222222222000022222222222222",
	"22222222222222000002222222222222",
]

const MAT := [
	"rggrrrGgrrggrgGgrrggggggrrgGgrrg",
	"ggggrgGgrrggggGgrrGGggggrgGGgrgg",
	"ggGGgGGGggGGGGGGggGGggGGgGGGggGG",
	"ggGsssGgrgmmsswwwwmmsrgmssmGgrGr",
	"gggssssssssssswwwwssssssssssssgr",
	"ggmmssssssmssswwwwmsssmmssssssrr",
	"grmmssmmsmmmsswwwwmmssmmsssmsrrr",
	"ggrgggggggggGcwwwwmgGgcGgdgGgggg",
	"ggrggdgggggGGcwwwwcgGGggddgGgggg",
	"grGgggGcgggmmswwwwssmmsgGgGGgggr",
	"grGggGccggsswwwwwwwwwwssggcGggrr",
	"ggggggggccmwwwwwwwwwwwwmcGggdggr",
	"gggggggccwwwwwwwwwwwwwwwmcggddgr",
	"ggrGggcmwwwwwwwwsswwwwwwwmccggrr",
	"ggrGgggmwwwwwwwsssswwwwwwcggggrr",
	"ggGgdGgcwwwwwwwsssswwwwwwcGggggg",
	"grrgdGgswwwwwwwsssswwwwwccgcgggg",
	"GGGgggcswwwwwwwwsswwwwwwmgccGgGG",
	"gGGgdgcscwwwwwwwwwwwwwwmGGcGgdgG",
	"GGgGGgggccmwwwwwwswwwwccGGggGGGg",
	"GgggggcgGgssmmwwswwsmcmgggccGGgc",
	"cmssmssmcmssmmswwsssmcsssmssmmss",
	"ccsmccmcccsmccwwwwsmccmsmcmmccss",
	"ccsmccmccmsmccwwwwwcccmscccmccms",
]

const CLIFF := [
	"nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn",
	"nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn",
	"nnnnnnnnnnmmmmmmmmmmmmnnnnnnnnnn",
	"nnnmmmnnnnmmmmnnnnmmmnnmmmmnnnnn",
	"nnnmmmmmmmmmmmnnnnmmmmmmmmmmmmnn",
	"nnmmmmmmmmmmmmnnnnmmmmmmmmmmmmnn",
	"nnmmmmmmmmmmmmnnnnmmmmmmmmmmmnnn",
	"nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn",
	"nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn",
	"nnnnnnnnnnnnnmnnnnnnnmmnnnnnnnnn",
	"nnnnnnnnnnmnnnnnnnnnnnmmnnnnnnnn",
	"nnnnnnnnnmnnnnnnnnnnnnnnnnnnnnnn",
	"nnnnnnnnmnnnnnnnnnnnnnnnnnnnnnnn",
	"nnnnnnnmnnnnnnnnmmnnnnnnnnnnnnnn",
	"nnnnnnnmnnnnnnnmmmmnnnnnnnnnnnnn",
	"nnnnnnnmnnnnnnnmmmmnnnnnnnnnnnnn",
	"nnnnnnnnnnnnnnnmmmmnnnnnnnnnnnnn",
	"nnnnnnnnnnnnnnnnmmnnnnnnnnnnnnnn",
	"nnnnnnnnnnnnnnnnnnnnnnnmnnnnnnnn",
	"nnnnnnnnmmnnnnnnnmnnnnmmnnnnnnnn",
	"nnnnnnnnnnnnnnnnmnnnnnmnnnnnnnnn",
	"nnnnnnnnnnnnnnnnnmnnnnmnnnnnnnnn",
	"nnnnnnnnnmnnnnnnnnnnnnmnnnnnnnnn",
	"mmnnnnnmmmmnnnnnnnnnnmmmnnnnnmmm",
]

const STAIRS := {
	Vector2i(5, 7): "<", Vector2i(5, 10): "<", Vector2i(6, 13): "<",
	Vector2i(27, 7): ">", Vector2i(27, 10): ">", Vector2i(26, 13): ">",
	Vector2i(10, 6): "^", Vector2i(23, 6): "^",
	Vector2i(7, 19): "<", Vector2i(24, 19): ">",
}

const WATER_LEVEL := {0: 0.55, 7: 7.6}


static func h(x: int, z: int) -> int:
	if x < 0 or z < 0 or x >= W or z >= H:
		return -6
	return "0123456789abc".find(String(HEIGHT[z])[x])


static func mat(x: int, z: int) -> String:
	if x < 0 or z < 0 or x >= W or z >= H:
		return "g"
	return String(MAT[z])[x]


static func cliff(x: int, z: int) -> String:
	if x < 0 or z < 0 or x >= W or z >= H:
		return "n"
	return String(CLIFF[z])[x]
