---
name: verify
description: 데이터 검증, 금지어 검사, 헤드리스 테스트를 돌린다. 데이터나 규칙 코드를 바꾼 뒤, 그리고 커밋 직전에 쓴다.
---

# 검증

1. 데이터 검증: `godot --headless --path . -s res://tools/validate_data.gd`
   - 모든 JSON이 `data/schema/`의 스키마를 통과하는지, ID가 겹치지 않는지, 다른 파일을 가리키는 ID(상태·표면·주문·아이템·스크립트)가 실제로 있는지 본다.
   - `"script"`가 달린 항목은 `res://scripts/rules/effects/<id>.gd`가 있어야 한다.
2. 금지어 검사: `data/`, `scenes/`, `scripts/`에서 `tools/banned_names.txt`의 단어를 대소문자 무시·단어 단위로 찾는다. 하나라도 나오면 실패.
3. 테스트: `tools/run_tests.sh`(네 묶음을 동시에 — 한 묶음만은 `godot --headless --path . -s res://tests/run_all.gd -- --filter=<글자>`)
4. 파일 크기: `python3 tools/check_file_size.py` — 800줄 넘으면 주의, 1,200줄 넘거나 `tools/file_size_baseline.json` 기준보다 커지면 실패.
   실패하면 늘어난 기능을 새 파일로 떼어 낸다. 기준 파일을 줄였다면 `--update`로 기준을 낮춘다(기준을 손으로 올리지 않는다).
5. 입체 소품을 건드렸으면(`scenes/kit/`, `scenes/battle/*_mesh.gd`, `mover*.gdshader`, `dot_snap.gdshaderinc`, `pixel_*.gdshader`) 그림 점검: `tools/check_props.sh <저장 폴더>`(약 1분).
   실패면 `_mark.png`의 붉은 자리를 고친다. 통과해도 찍힌 그림을 직접 열어 본다 — 수치는 모양이 나쁜 것을 못 잡는다.
   지형·건물·화면 셰이더(`ruin_terrain`·`floor`·`pixel_*`·`cast_shadow`)를 건드렸으면 `tools/check_dots.sh <저장 폴더>`(약 1분)도.
   인물·몬스터 색이나 `doll.gdshader`·`pixel_light.gdshader`를 건드렸으면 `tools/check_actors.sh <저장 폴더>`(약 1분), 키트 그림(`assets/ink_kit`)을 다시 구웠으면 `python3 tools/art/ink_tidy.py --check`도.
6. 결과를 표로 보고한다(검사, 통과 여부, 실패 위치). 실패가 있으면 고친 뒤 다시 돌린다. 원인이 룰북 해석 문제면 고치기 전에 사용자에게 묻는다.

도구 파일이 아직 없으면 만들고, 만든 사실을 보고한다.
