#!/usr/bin/env bash
# 입체 소품 그림 점검(2027-01-01 — 둥근 가구의 테두리가 어긋난 것을 사용자가 먼저 찾았다): 모든 입체 소품의 모든 갈래를 빈 화면에 세워 찍고,
# 실제 창 화면(1080p, 1도트 3px)에서 한 도트 안의 색이 갈리는 비율(반 도트 어긋남·겹선·칸 크기 다름)과 바닥의 옅은 헛윤곽을 잰다. 기준을 넘으면 실패.
# 쓰기: tools/check_props.sh [저장 폴더]   — 찍은 그림(눈으로도 본다)과 어긋난 자리를 칠한 _mark.png가 남는다. 약 1분.
# 새 입체 소품(solid_props.gd TABLE)은 아래 묶음에 더한다 — 빠지면 tests/test_solid_art.gd가 실패한다.
set -u
cd "$(dirname "$0")/.."
OUT="${1:-/tmp/check_props}"
mkdir -p "$OUT"
rm -f "$OUT"/props_*.png
A=bench,kitchen_table,armchair,cabinet,barrel,inn_keg
B=chair,stool,tavern_table,round_table,table,long_table,inn_bar
C=bed,bunk_bed,bookshelf,bookshelf_tall,great_mirror,grave,roots,stairs_up,stairs_down
D=great_bell,temple_bell,statue_robed,bars,locked_door,house_door
E=counter,keg_rack,display_cabinet,pew,desk,shop_counter
F=goods_shelf,gear_table,dresser,crate,chest
G=cart,market_stall
shot() {  # 묶음마다 이름:소품들:간격:줄 수 — 맵은 한 번만 부른다
	timeout 150 xvfb-run -a godot --path . --rendering-driver opengl3 --fixed-fps 60 --resolution 1920x1080 -s res://tools/prop_gallery.gd -- \
		--map=calledan --create=0 --roofs=open --seed=1 --shot=/dev/null --frames=999999 --bare --window --at=70,76 --grab="$OUT/props" --sets="$1" \
		2>&1 | grep -E "SCRIPT ERROR|SHADER ERROR|Parse Error"
}
shot "a:$A:2,2.2:7;b:$B:3,2.3:6" & shot "c:$C:2.2,2.9:8;d:$D:2.2,3:8" & shot "e:$E:2.5,3:7;f:$F:2.2,3:7" & shot "g:$G:3.6,3.4:5" & wait
for k in a b c d e f g; do
	[ -s "$OUT/props_$k.png" ] || { echo "실패: props_$k 를 찍지 못했다"; exit 1; }
done
python3 tools/visual_measure.py "$OUT"/props_?.png --dot=3 --phase --max-off=0.15 --max-ghost=0.6 --mark="$OUT"
