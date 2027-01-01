# M2 지면 — G1 풀 · G2 흙길 · G3 단차 선 (2027-01-01)

## 전과 후

![가까이](../img/m2/close.webp)

[여덟 시점 전체](../img/m2/before_after.webp). 조건: 1920×1080, 배율 1, `--seed=1`, UI 없음. 진단 때와 같은 시점.

| 시점 | 외톨이 도트 | 밝기 가운데 |
| --- | --- | --- |
| ashbrook_vale cliff | 15.7% → **3.8%** | 0.48 → 0.51 |
| starwreck camp | 14.9% → **4.6%** | 0.50 → 0.54 |
| greyear_warren road | 14.3% → **8.8%** | 0.42 → 0.42 |
| ashbrook_vale gate | 13.5% → **6.8%** | 0.45 → 0.46 |
| forest_ford ford | 12.7% → **8.9%** | 0.49 → 0.50 |
| olune_sanctum start | 8.5% → 3.8% | 0.42 → 0.43 |
| ember_road pass | 6.5% → 4.2% | 0.42 → 0.44 |
| calledan 셋 · name_library · sunless_trial · tithe_cells | 그대로 | 그대로 |

인물 색차: 산적 0.116 → 0.130, 별배 야영지의 파란 옷 0.073 → 0.094. 두 명만 다시 쟀다.

**목표에 못 미친 곳**: forest_ford는 지금의 3분의 2(8.5%)를 조금 넘는다. 화면 대부분이 나무라서이며 M3에서 다시 본다.

## 고친 것

| 번호 | 원본 | 내용 |
| --- | --- | --- |
| G1 | `grass.png` `grass_dry.png` `moss.png` | 잎을 늘 이어 그림. 결은 반 단 차이가 바탕이고 진한 다발은 몇 칸씩 모임. 색표는 그대로(이웃 색 사이 반 단만 더함) |
| G2 | `dirt.png` `gravel_road.png` | 넓은 얼룩 → 쓸린 자국 → 흙덩이 무리(크기 셋). 가장 어두운 색은 뺌 |
| G3 | `soft_bank.gd` `pixel_outline.gdshader` | 둔덕 비탈의 음영을 낮추고, 둔덕 마루에는 외곽선 대신 옅은 그늘 |

바꾼 파일: `tools/art/make_ink_textures.py`, 위 재질 다섯, `scenes/battle/`의 `soft_bank.gd`·`map_light.gd`·`map_view.gd`·`pixel_view.gd`·`pixel_outline.gdshader`, 시험 `tests/test_quiet_ground.gd`.

## 이유

풀과 흙의 점이 인물·길과 같은 세기로 깔려 있었다. 단차 선과 골은 둘 다 한 단 흙둔덕에서 나왔다. 진단서의 짐작(`AO_K`)은 틀렸고 바로잡았다.

## 부작용 확인

- 벼랑·담·돌단·사물의 선은 남아 있다(별배의 벼랑, 시험 `test_cliffs_keep_their_line`).
- **한 단 높이 차이는 전보다 덜 눈에 띈다.** 전투에서 헷갈리는지 사람이 확인할 것.
- 그리기 횟수는 같다(3D 185). 큰 맵(160×140)을 열거나 땅 높이가 바뀔 때 계산이 약 0.15초 는다.
- 규칙 데이터·막힘·높이는 건드리지 않았다.
- 버린 시안: 조용한 자리를 한 색으로 비운 풀은 위장 무늬처럼 보였다.

## 함께 알게 된 것

`build_ink.py`와 `steady_frames.py`를 차례로 돌려도 키트 시트 11장이 저장소 그림과 조금 다르게 나온다(wall 22,286화소가 가장 큼). 이번 변경과 관계없는 시트라 저장소본으로 되돌렸다. M3에서 시트를 굽기 전에 까닭을 찾아야 한다.

## 되돌리는 법

이 기록이 들어 있는 커밋 하나를 되돌린다. 셰이더만 끄려면 맵 `art.banks: false`(둔덕 자체가 바위 면으로 바뀐다).
