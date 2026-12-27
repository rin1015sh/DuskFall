# gnomon_threshold — 해시계탑 계단

| 항목 | 내용 |
|---|---|
| 화자 | 해시계탑 계단 / The Gnomon Stair |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 2(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 3/3 방문 |
| 원본 | `data/dialogues/gnomon_threshold.json` |
| 기획 메모(원본 note_ko) | [3-10] 해시계탑 계단참 — 마지막 오르기 전 경고 + 등을 돌릴 기회(E6). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [해시계탑](../02_World_and_Maps/gnomon.md) 구역 「last_stair」(`last_stair`) · 조건이 맞는 동안 되풀이 | 꺼짐(`gnomon_climbed`) | `data/dialogues/gnomon_threshold.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gnomon_threshold.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이제 마지막 계단입니다. 위에서는 해의 …"]
  n1(["up<br/>마침내 계단이 끝납니다. 꼭대기에는 바람…<br/>⚑gnomon_climbed"])
  class n1 fin
  n2(["away<br/>당신들은 계단을 내려가 성문을 지나고, …<br/>⚑act3_walked_away<br/>⚑world_endless"])
  class n2 fin
  n0 -->|"1. 올라간다. 여기서부터는 끝까지다."| n1
  n0 -->|"2. (돌아선다. 해는 남의 손에 맡기…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gnomon_threshold.json:21` · 화자 해시계탑 계단

> 이제 마지막 계단입니다. 위에서는 해의 열기가 내려오고, 아래에는 축제가 굳은 채로 서 있습니다. 이 계단 끝에서 모든 것이 정해집니다. [b]지금 돌아서면 당신은 이 일에서 영영 손을 떼게 됩니다.[/b] 그러면 해는 다른 손이 잡을 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 올라간다. 여기서부터는 끝까지다. | — | → [up](#node-up) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite) · 엔진 실행 | `28` |
| 2 | (돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다) | — | → [away](#node-away) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `35` |

### node up

`data/dialogues/gnomon_threshold.json:44` · 화자 해시계탑 계단 · **대화 끝**

> 마침내 계단이 끝납니다. 꼭대기에는 바람이 세게 붑니다.

도착 효과: 깃발 켬: [`gnomon_climbed`](../10_World_State_and_Flags/flags_ghij.md#gnomon_climbed)

### node away

`data/dialogues/gnomon_threshold.json:58` · 화자 해시계탑 계단 · **대화 끝**

> 당신들은 계단을 내려가 성문을 지나고, 들판을 지나, 말없이 걷습니다. 등 뒤에서 [gold]일곱 번째 종[/gold]이 웁니다. 걸음이 빨라집니다. 돌아보는 사람은 없습니다.

도착 효과: 깃발 켬: [`act3_walked_away`](../10_World_State_and_Flags/flags_abc.md#act3_walked_away) / 깃발 켬: [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [up](#node-up) | greet「올라간다. 여기서부터는 끝까지다.」 | 깃발 켬: [`gnomon_climbed`](../10_World_State_and_Flags/flags_ghij.md#gnomon_climbed) |
| [away](#node-away) | greet「(돌아선다. 해는 남의 손에 맡기고, 여기서 영…」 | 깃발 켬: [`act3_walked_away`](../10_World_State_and_Flags/flags_abc.md#act3_walked_away)<br>깃발 켬: [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gnomon_climbed`](../10_World_State_and_Flags/flags_ghij.md#gnomon_climbed) | 컷신 `gnomon_arrive`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함) |
| [`act3_walked_away`](../10_World_State_and_Flags/flags_abc.md#act3_walked_away) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 away (완료)<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 end_away (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_away (완료)<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 end_unvisited (완료)<br>에필로그 `world/walked_freed` — 에필로그 장면<br>에필로그 `world/walked` — 에필로그 장면<br>에필로그 `last/walked` — 에필로그 장면<br>종 `bell_7` — 종이 울리는 조건 |
| [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless) | 컷신 `gnomon_endless`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 end_oath_endless (완료)<br>에필로그 `regions/house_grows` — 에필로그 장면<br>에필로그 `regions/seventh_post` — 에필로그 장면(꺼져 있어야 함)<br>에필로그 `torvan/torvan_5` — 에필로그 장면<br>에필로그 `torvan/torvan_8` — 에필로그 장면<br>에필로그 `tis/tis_2` — 에필로그 장면<br>에필로그 `tis/tis_3` — 에필로그 장면<br>에필로그 `tis/tis_6` — 에필로그 장면<br>에필로그 `isern/isern_5` — 에필로그 장면<br>에필로그 `isern/isern_6` — 에필로그 장면<br>에필로그 `bruna/bruna_3` — 에필로그 장면<br>에필로그 `bruna/bruna_5` — 에필로그 장면<br>에필로그 `leonic/leonic_5` — 에필로그 장면<br>에필로그 `orso/orso_6` — 에필로그 장면<br>에필로그 `love_torvan/love_torvan_endless` — 에필로그 장면<br>에필로그 `love_tis/love_tis_endless` — 에필로그 장면<br>에필로그 `love_isern/love_isern_endless` — 에필로그 장면<br>에필로그 `love_bruna/love_bruna_endless` — 에필로그 장면<br>에필로그 `love_leonic/love_leonic_endless` — 에필로그 장면<br>에필로그 `love_iren/love_iren_endless` — 에필로그 장면<br>에필로그 `love_sayra/love_sayra_endless` — 에필로그 장면<br>에필로그 `love_orso/love_orso_endless` — 에필로그 장면<br>에필로그 `last/endless` — 에필로그 장면<br>코드 `epilogue` — 에필로그 시작(엔진) |
