#!/usr/bin/env bash
# 맵 화면 도트 점검(2027-01-02): 벼랑·담·건물 벽·창·큰 구조물이 반 도트로 어긋나는지 실제 맵 화면을 찍어 잰다(사람은 본래 반 도트라 빼고). 기준을 넘으면 실패.
# 쓰기: tools/check_dots.sh [저장 폴더]   — 찍은 그림과, 어긋난 자리를 붉게 칠한 _mark.png가 남는다. 약 1분. DOT_UNIFY=0이면 통일 판을 끄고 찍는다(비교).
# 입체 소품 갈래 전부는 tools/check_props.sh.
set -u
cd "$(dirname "$0")/.."
OUT="${1:-/tmp/check_dots}"
mkdir -p "$OUT"
rm -f "$OUT"/dots_*.png
shot() {
	timeout 170 xvfb-run -a godot --path . --rendering-driver opengl3 --fixed-fps 60 --resolution 1920x1080 -s res://tools/visual_shots.gd -- \
		--map="$1" --create=0 --roofs="$2" --seed=1 --shot=/dev/null --frames=999999 --grab="$OUT/dots_$1" --cams="$3" --modes=noactor --dot_unify="${DOT_UNIFY:-1}" \
		2>&1 | grep -E "SCRIPT ERROR|SHADER ERROR|Parse Error"
}
shot calledan closed "spire,62,38;dome,133,44" & shot vartan_march open "cliff,110,60" & shot giant_stair open "stair,30,58" & wait
shot starwreck closed "ship,22,12" & shot house_of_evening open "room,108,81" & shot drowned_bells open "rock,110,40" & wait
n=$(ls "$OUT"/dots_*_noactor.png 2>/dev/null | wc -l)
[ "$n" = 7 ] || { echo "실패: 일곱 시점 가운데 $n 장만 찍혔다"; exit 1; }
python3 tools/visual_measure.py "$OUT"/dots_*_noactor.png --max-off=0.5 --mark="$OUT"
