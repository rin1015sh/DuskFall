#!/usr/bin/env bash
# 인물 색차 점검(2027-01-02, C1): 모든 몬스터 인형과 직업 차림을 풀·흙·포석·던전 바닥에 세워 몸과 바닥의 색 거리(Oklab)를 잰다. 약 1분.
# 쓰기: tools/check_actors.sh [저장 폴더] [--ids=a,b] [--all]
cd "$(dirname "$0")/.."
OUT="${1:-/tmp/check_actors}"; shift
mkdir -p "$OUT"
ids=""; rest=()
for a in "$@"; do case "$a" in --ids=*) ids="$a";; *) rest+=("$a");; esac; done
shot() {
	timeout 170 xvfb-run -a -s "-screen 0 1940x1100x24" godot --path . --rendering-driver opengl3 --fixed-fps 60 --resolution 1920x1080 -s res://tools/actor_contrast.gd -- \
		--map="$2" --create=0 --roofs=open --seed=1 --shot=/dev/null --frames=999999 --at="$3" --mat="$4" --grab="$OUT/$1" $ids > "$OUT/$1.txt" 2>&1
	grep -E "SCRIPT ERROR|SHADER ERROR|Parse Error" "$OUT/$1.txt" | sort | uniq -c | head -3
	python3 tools/actor_contrast.py "$OUT/$1.txt" "$OUT/$1" "${rest[@]}"
}
shot grass ashbrook_vale 120,44 grass,moss & shot dirt amber_fields 92,36 dirt & shot stone calledan 112,64 flag & shot dungeon tithe_cells 24,8 paver & wait
