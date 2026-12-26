# gw_pib_after — 핍

| 항목 | 내용 |
|---|---|
| 화자 | 핍 / Pib |
| 인물 | [잠든 채 걷는 핍](../03_NPC_Database/pib.md) |
| 상태 | **구현 완료** |
| 맵 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 6(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/gw_pib_after.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)에게 말 걸기(칸 163,11) | `gw_kids_moved` 그리고 꺼짐(`dead_pib`) | `data/maps/greyear_warren.json:66` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gw_pib_after.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>핍이 우물가에 걸터앉아 발을 흔들고 있습…"]
  n1["song<br/>「아니. 대신 배고파. 꿈에서는 배 안 …"]
  n2["names<br/>핍이 진지한 얼굴로 손가락을 꼽습니다. …"]
  n3(["mine<br/>핍이 당신의 이름을 입속에서 몇 번 굴려…<br/>⚑gw_pups_named<br/>⚑gw_pup_has_your_name"])
  class n3 fin
  n4(["three<br/>반쯤 감겨 있던 핍의 눈이 번쩍 뜨입니다…<br/>⚑gw_pups_named"])
  class n4 fin
  n0 -->|"🔒2. 다른 애들 이름은 정했어?"| n2
  n0 -->|"3. 엄마 노래, 아직 들려?"| n1
  n2 -->|"1. 내 이름을 줄게."| n3
  n2 -->|"2. 그럼 버섯 셋이지."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gw_pib_after.json:8` · 화자 핍

> 핍이 우물가에 걸터앉아 발을 흔들고 있습니다. 이제 눈은 반쯤 떴습니다. 「다른 애들은 아직 자. 해가 지면 깰 거래. 두레박 할배가 꿈에서 그랬어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 꼭 깰 거야. 그때까지 네가 술래 해. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `8` |
| 2 | 다른 애들 이름은 정했어? | `bell_4` 그리고 꺼짐(`gw_pups_named`) | → [names](#node-names) | 구현 완료 — 엔진 실행 | `8` |
| 3 | 엄마 노래, 아직 들려? | — | → [song](#node-song) | 구현 완료 — 엔진 실행 | `8` |

### node song

`data/dialogues/gw_pib_after.json:9` · 화자 핍

> 「[grin]아니. 대신 배고파. 꿈에서는 배 안 고팠는데.[/grin]」 핍이 제 배를 통통 두드려 봅니다. 북 같은 소리가 나자 그게 우스운지 깔깔 웃습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (먹을 것을 나눠 준다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node names

`data/dialogues/gw_pib_after.json:10` · 화자 핍

> 핍이 진지한 얼굴로 손가락을 꼽습니다. 「여덟 중에 셋은 이름이 없대. 이름 붙이기 전에 잠들어서. 그루샥 아저씨가 나보고 정하래. 하나는 버섯. 하나는 버섯 둘. 하나는… 키 큰 거로 하고 싶은데. 너희처럼.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내 이름을 줄게. | — | → [mine](#node-mine) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 그럼 버섯 셋이지. | — | → [three](#node-three) | 구현 완료 — 엔진 실행 | `10` |

### node mine

`data/dialogues/gw_pib_after.json:11` · 화자 핍 · **대화 끝**

> 핍이 당신의 이름을 입속에서 몇 번 굴려 봅니다. 「너무 길다. 앞에만 쓸게.」 그러고는 잠든 새끼 하나의 귀에 대고 그 이름을 속삭입니다. 아이의 발가락이 꼼지락거립니다. 들은 모양입니다.

도착 효과: 깃발 켬: [`gw_pups_named`](../10_World_State_and_Flags/flags_ghij.md#gw_pups_named) / 깃발 켬: [`gw_pup_has_your_name`](../10_World_State_and_Flags/flags_ghij.md#gw_pup_has_your_name)

### node three

`data/dialogues/gw_pib_after.json:12` · 화자 핍 · **대화 끝**

> 반쯤 감겨 있던 핍의 눈이 번쩍 뜨입니다. 「[grin][b]그치![/b] 나도 그 생각 했어. 근데 어른이 말해야 진짜가 되는 거래.[/grin]」

도착 효과: 깃발 켬: [`gw_pups_named`](../10_World_State_and_Flags/flags_ghij.md#gw_pups_named)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [mine](#node-mine) | greet「다른 애들 이름은 정했어?」 → names「내 이름을 줄게.」 | 깃발 켬: [`gw_pups_named`](../10_World_State_and_Flags/flags_ghij.md#gw_pups_named)<br>깃발 켬: [`gw_pup_has_your_name`](../10_World_State_and_Flags/flags_ghij.md#gw_pup_has_your_name) |
| [three](#node-three) | greet「다른 애들 이름은 정했어?」 → names「그럼 버섯 셋이지.」 | 깃발 켬: [`gw_pups_named`](../10_World_State_and_Flags/flags_ghij.md#gw_pups_named) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gw_pups_named`](../10_World_State_and_Flags/flags_ghij.md#gw_pups_named) | 이 대화 안에서만 쓰임 |
| [`gw_pup_has_your_name`](../10_World_State_and_Flags/flags_ghij.md#gw_pup_has_your_name) | ⚠ 쓰는 곳 없음 |
