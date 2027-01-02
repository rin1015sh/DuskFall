# 시각 검수표 — 2027-01-01

> "좋아졌다"는 말은 전후 화면이 있을 때만 쓴다. 번호는 [에셋 목록](ASSET_REWORK_LIST.md)을 따른다.

## 0. 시작과 끝에 (2027-01-01 — [까닭](log/REVIEW_2027-01-01.md))

- [ ] 사용자가 준 글·지시의 항목을 **빠짐없이 번호로** 옮긴다. 해당 없다고 여긴 것도 이유와 함께 한 줄.
- [ ] 항목마다 잰 값이나 화면을 단다. 못 쟀으면 "안 쟀다"고 적고 보고에도 쓴다.
- [ ] 새 물건은 모든 갈래(부서진 것·넘어진 것까지)를 한 색 바닥에 세워 본다: `tools/prop_gallery.gd --bare`. 무늬 있는 바닥은 옅은 자국을 숨긴다.
- [ ] 입체 소품: `tools/check_props.sh <폴더>` 통과 + 찍힌 그림을 직접 봄.
- [ ] 맵 화면(지형·건물·화면 셰이더): `tools/check_dots.sh <폴더>` 통과 + 찍힌 그림을 직접 봄.
- [ ] 아래 3절의 모든 줄을 실제로 실행한 뒤에만 끝났다고 말한다.

## 1. 같은 조건

| 조건 | 값 |
| --- | --- |
| 해상도 | 1920×1080. C·L 항목은 2360×1640도 |
| 배율 | 1. 바닥과 가구는 2도 |
| 카메라 | 아래 18시점 |
| 씨앗 | `--seed=1` |
| 파티 | 새 게임 기본(`--create=0`) |
| 시간·빛 | 맵 시작 상태 |
| UI | 시점 캡처는 UI 없음. UI 항목은 첨부와 같은 화면 |
| 렌더러 | `opengl3` |

### 18시점

전 화면은 `img/before/<맵>_<이름>.webp`에 있다. 비교용 압축본이라 수치는 새로 찍은 png로 잰다.

| 맵 | `--cams` |
| --- | --- |
| ashbrook_vale | `gate,79,126;farm,52,104;cliff,86,46;ford,20,100` |
| calledan | `gate,31,121;plaza,78,60;roofs,40,98` |
| ember_road | `pass,26,57;stone,104,17` |
| olune_sanctum | `start,40,70;gate,40,57` |
| forest_ford | `ford,12,40` |
| greyear_warren | `road,45,21` |
| starwreck | `camp,33,40` |
| frozen_ford | `bank,33,42` |
| name_library | `desk,25,33` |
| sunless_trial | `trial,23,30` |
| tithe_cells | `cells,10,10` |

### 찍고 재기

```bash
# 한 맵 약 25초. 서로 다른 맵은 셋까지 함께 돌려도 된다
xvfb-run -a godot --path . --rendering-driver opengl3 --fixed-fps 60 --resolution 1920x1080 \
  -s res://tools/visual_shots.gd -- --map=ashbrook_vale --create=0 --seed=1 \
  --shot=/dev/null --frames=999999 --grab=/tmp/shots/ashbrook_vale \
  --cams="gate,79,126;cliff,86,46" --modes=base

python3 tools/visual_measure.py /tmp/shots/*_base.png
python3 tools/visual_measure.py /tmp/shots/ashbrook_vale_gate_base.png --box=826,340,852,435   # 인물 색차
```

`--modes`에 `noline`(외곽선 끔)·`nolight`(빛 판 끔)·`noactor`(인물 숨김)를 더하면 원인을 가를 수 있다.

**알아 둘 것**: 떠다니는 먼지·물·사람은 찍을 때마다 조금 움직인다. 인물 상자는 그림마다 다시 잡는다. 외톨이 비율이 낮아도 바닥이 비어 보이면 실패다.

## 2. 항목마다 남길 것

`docs/art/rework/log/<번호>.md`에 아래 틀로 적는다.

```markdown
# G1 풀 바탕
- 전 / 후 화면: (같은 시점 두 장을 나란히)
- 고친 원본: (재질·시트·도구)
- 바꾼 파일:
- 이유:
- 효과: (수치 전 → 후, 눈으로 본 것)
- 부작용: (없으면 무엇을 보고 없다고 했는지)
- 되돌리는 법: (커밋)
```

## 3. 검증 질문

| 질문 | 보는 법 | 통과 |
| --- | --- | --- |
| 픽셀이 흐려지지 않았나 | 300% 확대, 도트 길이 | 섞인 색·반 픽셀이 늘지 않음 |
| 도트 격자에 맞나 | `visual_measure.py`의 어긋남%, `--mark=<폴더>`로 자리 찾기 | 전보다 늘지 않음. 입체 소품 0.15% 아래 |
| 인물이 더 잘 보이나 | 색차, 320px 축소본 | 색차가 늘고 바로 짚을 수 있음 |
| 노이즈가 줄었나 | 외톨이 %, 배율 1·2 | 수치가 줄고 비어 보이지 않음 |
| 입체감이 나아졌나 | 흑백 그림 | 윗면과 옆면이 갈림 |
| 지역 분위기가 남았나 | 전후 나란히 | 대표색 밝기 차 0.05 안 |
| 다른 에셋과 어울리나 | 유지 목록의 사물과 한 화면 | 새것만 튀지 않음 |
| 기능에 문제가 없나 | 4절 | 모두 통과 |

## 4. 기능 점검

- [ ] `/verify`: 데이터·금지어·전체 테스트·파일 크기
- [ ] 막힘·높이·시야 칸이 전과 같음
- [ ] 누른 칸과 고른 칸이 같음(배율 네 단계)
- [ ] 벼랑 끝·함정·위험한 표면을 여전히 알아봄
- [ ] `tools/frame_profile.gd`: 그리기 호출·삼각형이 5% 넘게 늘지 않음
- [ ] `python3 tools/art/build_ink.py --check`(같은 시트를 읽는 점검과 함께 돌리지 않는다)
- [ ] `python3 tools/art/ink_broad.py`: 활엽수 수관 겹침 0.75 이하
- [ ] 씬·리소스 경로 오류 없음
- [ ] 웹판과 아이패드에서 열림(사용자 확인)

## 5. 유지 에셋 지킴이

고치지 않기로 한 것이 변하지 않았는지 매번 본다.

- [ ] calledan `plaza`·`roofs`: 포석과 기와
- [ ] frozen_ford `bank`: 눈 바닥
- [ ] olune_sanctum `start`: 물과 금빛 나무
- [ ] 직업 인형 시트 12종
- [ ] 초상·아이콘
- [ ] 제목 화면

## 6. 마일스톤 마감

- [ ] 번호마다 기록 파일이 있음
- [ ] 18시점 전후를 한 장으로 묶음
- [ ] 사용자가 화면을 보고 승인함
- [ ] 결정은 ART_DIRECTION 4절, 구현은 `docs/tech/`에 옮김
- [ ] 다음 마일스톤의 전 화면을 새로 찍음
