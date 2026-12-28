# border_threshold — 황혼 경계

| 항목 | 내용 |
|---|---|
| 화자 | 황혼 경계 / The Dusk Border |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 4 · 선택지 5(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 4/4 방문 |
| 원본 | `data/dialogues/border_threshold.json` |
| 기획 메모(원본 note_ko) | [1-20] 황혼 경계 — 막 전환 문턱. 되돌릴 수 없음 경고. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 「황혼 경계」(`border`) · 조건이 맞는 동안 되풀이 | 꺼짐(`act2_started`) 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed`) | `data/dialogues/border_threshold.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/border_threshold.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>눈앞에 빛이 벽처럼 서 있습니다. 안쪽 …"]
  n1["torvan<br/>토르방은 벽을 세 걸음 앞에 두고 멈춰 …"]
  n2(["cross<br/>빛을 지나는 순간 귀가 먹먹해지고, 당신…<br/>⚑act2_started<br/>→맵 이동"])
  class n2 fin
  n3(["wait<br/>당신이 물러서자 손등의 온기가 천천히 식…"])
  class n3 fin
  n0 -->|"🔒1.  토르방  (벽 앞에 멈춰 선 토…"| n1
  n0 -->|"2. 넘는다. 남은 일은 여기 두고 간…"| n2
  n0 -->|"3. 아직이다."| n3
  n1 -->|"1. 같이 넘어가요. 돌아올 길이 없어…"| n2
  n1 -->|"2. 조금만 더 있다 가요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/border_threshold.json:22` · 화자 황혼 경계

> 눈앞에 빛이 벽처럼 서 있습니다. 안쪽 들판은 호박빛으로 굳었고, 바람은 이쪽 풀까지만 불다가 뚝 그칩니다. 흙에 찍힌 발자국은 모두 들어간 것뿐, 나온 발자국은 하나도 없습니다. 당신 손등의 반원이 저절로 따뜻해집니다. [b]여기를 넘으면 변경으로 돌아올 수 없습니다.[/b] 끝내지 못한 부탁도, 만나지 못한 사람도 모두 이쪽에 남습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [토르방] (벽 앞에 멈춰 선 토르방 곁으로 간다) | [동행: torvan] | → [torvan](#node-torvan) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `29` |
| 2 | 넘는다. 남은 일은 여기 두고 간다. | — | → [cross](#node-cross) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, leave, min, min_fight, side, side_fight, solo) · 엔진 실행 | `40` |
| 3 | 아직이다. | — | → [wait](#node-wait) | 구현 완료 — 줄거리 시뮬레이션(dead, solo) · 엔진 실행 | `47` |

### node torvan

`data/dialogues/border_threshold.json:56` · 화자 황혼 경계

> 토르방은 벽을 세 걸음 앞에 두고 멈춰 서서 배낭끈을 당겨 봅니다. 토르방: 「15년 만이군. 이 빛을 등지고 섰던 게. 가자. 이번엔 [b]안쪽[/b]이다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 넘어가요. 돌아올 길이 없어도. | — | → [cross](#node-cross) | 구현 완료 — 줄거리 시뮬레이션(black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `63` |
| 2 | 조금만 더 있다 가요. | — | → [wait](#node-wait) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `72` |

### node cross

`data/dialogues/border_threshold.json:82` · 화자 황혼 경계 · **대화 끝**

> 빛을 지나는 순간 귀가 먹먹해지고, 당신의 그림자가 몸보다 길게 늘어납니다. 뒤를 돌아보니 두고 온 변경의 빛이 물속에서 보는 것처럼 흔들립니다.

도착 효과: 깃발 켬: [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) / 맵 이동: [호박 평원](../02_World_and_Maps/amber_fields.md)

### node wait

`data/dialogues/border_threshold.json:101` · 화자 황혼 경계 · **대화 끝**

> 당신이 물러서자 손등의 온기가 천천히 식습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [cross](#node-cross) | greet「넘는다. 남은 일은 여기 두고 간다.」 | 깃발 켬: [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started)<br>맵 이동: [호박 평원](../02_World_and_Maps/amber_fields.md) |
| [wait](#node-wait) | greet「아직이다.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건<br>대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 캠프 대화 조건<br>대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 캠프 대화 조건<br>대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 캠프 대화 조건<br>대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 긴 휴식 장면 조건<br>대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 캠프 대화 조건<br>대화 [camp_bruna_act1](../04_Dialogue_Database/camp_bruna_act1.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) — 캠프 대화 조건<br>대화 [camp_iren_act1](../04_Dialogue_Database/camp_iren_act1.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) — 캠프 대화 조건<br>대화 [camp_isern_act1](../04_Dialogue_Database/camp_isern_act1.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) — 캠프 대화 조건<br>대화 [camp_leonic_act1](../04_Dialogue_Database/camp_leonic_act1.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) — 캠프 대화 조건<br>대화 [camp_orso_act1](../04_Dialogue_Database/camp_orso_act1.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) — 캠프 대화 조건<br>대화 [camp_sayra_act1](../04_Dialogue_Database/camp_sayra_act1.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) — 캠프 대화 조건<br>대화 [camp_tis_act1](../04_Dialogue_Database/camp_tis_act1.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_tis_act2](../04_Dialogue_Database/camp_tis_act2.md) — 캠프 대화 조건<br>대화 [camp_torvan_act1](../04_Dialogue_Database/camp_torvan_act1.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_torvan_act2](../04_Dialogue_Database/camp_torvan_act2.md) — 캠프 대화 조건<br>대화 [clash_orso_iren](../04_Dialogue_Database/clash_orso_iren.md) — 캠프 대화 조건<br>대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건<br>대화 [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) — 긴 휴식 장면 조건<br>대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건<br>대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>대화 [sq_rowan](../04_Dialogue_Database/sq_rowan.md) — 시작 노드 갈림(taken)<br>대화 [sq_rowan](../04_Dialogue_Database/sq_rowan.md) — 시작 노드 갈림(mill)<br>대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건<br>대화 [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 crossed<br>퀘스트 [경계를 넘어](../05_Quest_Database/mq_crossing.md) — 퀘스트 단계 crossed (완료)<br>종 `bell_2` — 종이 울리는 조건<br>동료끼리의 말 `banter_did_you_ask` — 동료끼리의 말<br>동료끼리의 말 `banter_clipped_sum` — 동료끼리의 말<br>동료끼리의 말 `banter_wheat` — 동료끼리의 말<br>동료끼리의 말 `banter_bell_counts` — 동료끼리의 말 |
