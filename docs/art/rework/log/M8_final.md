# 통합 검수 (M8, 2027-01-02)

전 = 커밋 56be10f(진단만 넣은 판), 후 = 지금. 같은 시점·씨앗. 나란히: ![1](../img/m8/views_1.webp) ![2](../img/m8/views_2.webp) ![3](../img/m8/views_3.webp)
갈래별로 끌어 보는 페이지(비공개): https://claude.ai/artifact/FUq6f6kPwrYvRHyABLxpem

| 시점 | 외톨이 % 전→후 | 어긋남 % 전(후는 모두 0.0) |
| --- | --- | --- |
| ashbrook_vale cliff | 15.7→3.1 | 1.8 |
| ashbrook_vale farm | 8.7→3.5 | 7.6 |
| ashbrook_vale ford | 7.5→2.8 | 3.5 |
| ashbrook_vale gate | 13.6→5.0 | 3.2 |
| calledan gate | 1.3→0.9 | 3.5 |
| calledan inn | 1.9→1.3 | 5.5 |
| calledan plaza | 2.7→1.5 | 19.3 |
| calledan roofs | 2.3→1.6 | 5.6 |
| ember_road pass | 6.5→4.1 | 3.9 |
| ember_road stone | 5.5→3.5 | 4.9 |
| forest_ford ford | 12.7→5.3 | 3.2 |
| frozen_ford bank | 3.9→1.6 | 2.3 |
| greyear_warren road | 14.3→4.7 | 2.4 |
| name_library desk | 1.1→1.0 | 4.9 |
| olune_sanctum gate | 5.9→2.6 | 4.2 |
| olune_sanctum start | 8.5→3.6 | 2.6 |
| starwreck camp | 14.9→4.5 | 2.3 |
| starwreck deck | 3.3→1.8 | 3.8 |
| sunless_trial trial | 0.9→0.9 | 3.8 |
| tithe_cells cells | 0.7→0.7 | 3.9 |
| amber_garden isle | 2.4→1.3 | 11.8 |
| charcoal_wood | 11.2→2.8 | 4.0 |
| giant_stair stair | 5.2→2.8 | 6.2 |
| lent_market | 3.3→2.0 | 2.4 |
| noonhold | 6.6→4.1 | 4.6 |
| old_observatory wall | 8.2→3.2 | 4.8 |
| vartan_march edge | 11.9→2.7 | 1.5 |

평균: 외톨이 6.7 → 2.7%, 어긋남 4.7 → 0.0%.

## 기능 점검

- 시험 1,946개 통과, 데이터 오류 0(경고 8은 전부터), 금지어 없음, 파일 크기 실패 0.
- 데이터 변경은 두 맵의 장막 길이(그림)와 짐승 셋의 색뿐. 칸·높이·막힘은 그대로. 지우거나 이름을 바꾼 파일 없음.
- `check_props`·`check_dots`·`check_actors`·`ink_tidy --check` 통과.
- 삼각형: 여관 +14%(목표 5% 넘음), 광장 −1%, 잿개울 −2%·−1%, 별배 +1%. 그리기 호출 수는 거의 같음.
- `build_ink.py --check`: **시트 14장이 저장소와 다르다.** 12장은 리워크 전부터 달랐고(`steady_frames.py`가 굽기 차례 밖), temple 7도트·terrain 163도트는 정리 차례 탓이다. 다시 구워도 외톨이 정리는 유지된다.

## 화면을 보다 찾아 고친 것

- 맵 끝 벼랑 윗변의 점선과 구름 속 실선, 얼음 바위 밑 눈 원반의 선, 바랜 물건·묘비의 점 구멍.
- 나무 상자가 종이처럼 보임(입체로 바꾼 뒤 생김) → 뚜껑과 앞면의 밝기를 가름.
- 겹친 그림자를 뺀 뒤 물건 그림자가 너무 옅음 → `Kit3D.CAST_ALONE` 1.5.
- 전투 시작 카드가 증원 안내를 가림(U1에서 생김) → `notify_feed.wait_big`.

## 남은 것

- 안 잰 것: 아이패드 실기기의 속도와 화면.
- 못 미친 것: 벼랑 윗면·옆면 밝기 차 0.09(목표 0.15), 여관 삼각형.
- 바뀐 것: 가장 멀리 본 화면이 전보다 좁다(아이패드 약 8% 가까움).
- 둔 것: 호박 정원 포장 끝의 칸 계단, 별배 옆 땅의 계단 그늘, 자작나무 줄기 위쪽의 틈, 긴 안내문이 낱말 중간에서 줄바꿈.
