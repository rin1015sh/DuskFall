#!/usr/bin/env bash
# 조우 세기 고르기: 사람 모형 파티로 정예 세기 p를 바꿔 가며 재서 목표(남은 HP)에 맞는 p를 찾는다(2026-12-24).
# 쓰는 법: tools/sim_tune.sh <조우 이름 정규식> [판 수=3] [세기들="0 0.5 1 1.5 2"] [난이도=normal]
# 출력: 조우 | p | 승률 | 라운드 | 쓰러짐 | 사망 | 남은 HP% — p의 뜻은 tools/sim_battle.gd elite_for
cd "$(dirname "$0")/.." || exit 1
pat=${1:-.}; runs=${2:-3}; ps=${3:-0 0.5 1 1.5 2}; diff=${4:-normal}
ids=$(grep -oP '^\t"\K[a-z0-9_]+(?=": \{"note")' tools/sim_battle.gd | grep -vE '^(tier|cult|example|hill)' | grep -E "$pat")
job() { timeout 300 godot --headless --path . -s res://tools/sim_battle.gd -- --encounter="$1" --runs="$3" --difficulty="$4" --gear --player --line --elite="$2" 2>/dev/null \
	| grep '^LINE' | awk -F'|' -v p="$2" '{printf "%s|%s|%s|%s|%s|%s|%s\n",$2,p,$4,$5,$6,$7,$8}'; }
export -f job
for i in $ids; do for p in $ps; do echo "$i $p $runs $diff"; done; done | xargs -P "$(nproc)" -L1 bash -c 'job "$@"' _
