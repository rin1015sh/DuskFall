#!/usr/bin/env bash
# 난이도 곡선: 이야기 조우 전부를 '단순 AI 파티'와 '사람 모형 파티'로 재서 나란히 놓는다(2026-12-24).
# 쓰는 법: tools/sim_curve.sh [판 수=6] [난이도=normal] [조우 이름 앞글자 정규식=전부] [--no-gear]
# 표: 조우 | 레벨 | 단순 AI 승률·쓰러짐 | 사람 모형 승률·라운드·쓰러짐·사망·남은 HP%·슬롯
cd "$(dirname "$0")/.." || exit 1
runs=${1:-6}; diff=${2:-normal}; pat=${3:-.}; gear=--gear; [ "$4" = "--no-gear" ] && gear=
tmp=$(mktemp -d)
ids=$( (grep -oP '^\t"\K[a-z0-9_]+(?=": \{"note")' tools/sim_battle.gd; grep -oP '^ "\K[a-z0-9_]+(?=": \{)' tools/sim_regions.json) | grep -vE '^(tier|cult|example|hill)' | grep -E "$pat")
job() { m=$5; [ "$m" = naive ] && f= || f=--player; godot --headless --path . -s res://tools/sim_battle.gd -- --encounter="$1" --runs="$2" --difficulty="$3" --line $4 $f 2>&1 | grep -E '^LINE|SCRIPT ERROR' > "$6/$1.$m"; }
export -f job
for i in $ids; do for m in naive player; do echo "$i $m"; done; done \
	| xargs -P "$(nproc)" -L1 bash -c 'job "$0" '"$runs $diff"' "'"$gear"'" "$1" '"$tmp"
printf '%-20s %3s | %5s %5s | %5s %5s %5s %5s %5s %5s\n' 조우 Lv AI승 쓰러 사람승 라운드 쓰러 사망 HP남 슬롯
for i in $ids; do
	n=$(grep -h '^LINE' "$tmp/$i.naive"); p=$(grep -h '^LINE' "$tmp/$i.player")
	IFS='|' read -r _ _ lv w _ d _ <<<"$n"; IFS='|' read -r _ _ _ pw pr pd px ph ps <<<"$p"
	printf '%-20s %3s | %5s %5s | %5s %5s %5s %5s %5s %5s\n' "$i" "$lv" "$w" "$d" "$pw" "$pr" "$pd" "$px" "$ph" "$ps"
done
grep -h 'SCRIPT ERROR' "$tmp"/* | sort | uniq -c
rm -r "$tmp"
