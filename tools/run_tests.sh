#!/bin/bash
# 전체 테스트를 여러 프로세스로 나눠 돌린다(파일 묶음 — tests/run_all.gd --shard). 사용: tools/run_tests.sh [묶음 수, 기본 4]
cd "$(dirname "$0")/.." || exit 1
n=${1:-4}
tmp=$(mktemp -d)
pids=()
for ((i = 0; i < n; i++)); do
	godot --headless --path . -s res://tests/run_all.gd -- --shard=$i/$n >"$tmp/$i.txt" 2>&1 &
	pids+=($!)
done
rc=0
for p in "${pids[@]}"; do wait "$p" || rc=1; done
grep -h -A4 '^\[실패\]' "$tmp"/*.txt
grep -h '^테스트 ' "$tmp"/*.txt
[ "$(grep -lh '^테스트 ' "$tmp"/*.txt | wc -l)" = "$n" ] || { echo "묶음이 끝까지 돌지 않았다"; rc=1; }
rm -rf "$tmp"
[ $rc = 0 ] && echo "모두 통과" || echo "실패 있음"
exit $rc
