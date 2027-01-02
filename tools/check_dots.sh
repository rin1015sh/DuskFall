#!/usr/bin/env bash
# 맵 화면 도트 점검(2027-01-02): 실제 창에 찍힌 최종 화면에서 한 도트 안의 색이 갈리는지 잰다 — 벼랑·건물·인물·몬스터·하늘·바닥 고리까지. 기준을 넘으면 실패.
# 1920×1080(1도트 3px) 여덟 시점 + 2360×1640(아이패드 — 1도트 4px) 한 시점.
# 쓰기: tools/check_dots.sh [저장 폴더]   — 찍은 그림과, 어긋난 자리를 붉게 칠한 _mark.png가 남는다. 약 1분.
# 입체 소품 갈래 전부는 tools/check_props.sh.
set -u
cd "$(dirname "$0")/.."
OUT="${1:-/tmp/check_dots}"
mkdir -p "$OUT"
rm -f "$OUT"/dots*.png
shot() {
	timeout 170 xvfb-run -a -s "-screen 0 2400x1700x24" godot --path . --rendering-driver opengl3 --fixed-fps 60 --resolution "$4" -s res://tools/visual_shots.gd -- \
		--map="$1" --create=0 --roofs="$2" --seed=1 --shot=/dev/null --frames=999999 --grab="$OUT/dots$5_$1" --cams="$3" --modes=base --window \
		2>&1 | grep -E "SCRIPT ERROR|SHADER ERROR|Parse Error"
}
F=1920x1080
shot calledan closed "spire,62,38;folk,79,74" $F "" & shot vartan_march open "cliff,110,60" $F "" & shot high_pass open "sky,41,58" $F "" & shot starwreck closed "ship,22,12" $F "" & wait
shot house_of_evening open "room,108,81" $F "" & shot amber_fields open "beast,48,44" $F "" & shot giant_stair open "stair,30,58" $F "" & shot calledan open "plaza,79,74" 2360x1640 _pad & wait
n=$(ls "$OUT"/dots*_base.png 2>/dev/null | wc -l)
[ "$n" = 9 ] || { echo "실패: 아홉 시점 가운데 $n 장만 찍혔다"; exit 1; }
python3 tools/visual_measure.py $(ls "$OUT"/dots_*_base.png | grep -v dots_pad_) --dot=3 --phase --max-off=0.2 --mark="$OUT" & a=$!
python3 tools/visual_measure.py "$OUT"/dots_pad_*_base.png --dot=4 --phase --max-off=0.2 --mark="$OUT"; b=$?
wait $a; a=$?
exit $((a + b))
