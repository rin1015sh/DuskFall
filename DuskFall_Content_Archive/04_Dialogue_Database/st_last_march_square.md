# st_last_march_square — 등을 든 사람

| 항목 | 내용 |
|---|---|
| 화자 | 등을 든 사람 / Lantern-Bearer |
| 인물 | [등을 든 사람](../03_NPC_Database/calledan__march_0.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 6(조건 3, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/st_last_march_square.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) 그 자리의 사람에게 말 걸기(칸 68,63) | `march_lamp_1` | `data/maps/calledan.json:3868` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) 그 자리의 사람에게 말 걸기(칸 71,62) | `march_lamp_2` | `data/maps/calledan.json:3869` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) 그 자리의 사람에게 말 걸기(칸 80,62) | `march_lamp_3` | `data/maps/calledan.json:3870` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) 그 자리의 사람에게 말 걸기(칸 83,63) | `march_lamp_4` | `data/maps/calledan.json:3871` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) 그 자리의 사람에게 말 걸기(칸 70,65) | `march_lamp_5` | `data/maps/calledan.json:3872` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) 그 자리의 사람에게 말 걸기(칸 81,65) | `march_lamp_6` | `data/maps/calledan.json:3873` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_last_march_square.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>발코니 아래에 등이 놓여 있습니다. 등을…"]
  n1["all<br/>「여섯이오.」 그 사람은 다시 셉니다. …"]
  n2["some<br/>그 사람은 꺼진 등이 있을 자리를 비워 …"]
  n0 -->|"🔒1. 몇이나 왔습니까?"| n1
  n0 -->|"🔒2. 몇이나 왔습니까?"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_last_march_square.json:12` · 화자 등을 든 사람

> 발코니 아래에 등이 놓여 있습니다. 등을 들고 온 사람은 두 손을 모으고 빈 난간을 올려다봅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 몇이나 왔습니까? | `march_lamp_6` | → [all](#node-all) | 구현 완료 — 엔진 실행 | `19` |
| 2 | 몇이나 왔습니까? | 꺼짐(`march_lamp_6`) | → [some](#node-some) | 구현 완료 — 엔진 실행 | `29` |
| 3 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `39` |

### node all

`data/dialogues/st_last_march_square.json:52` · 화자 등을 든 사람

> 「여섯이오.」 그 사람은 다시 셉니다. 「…여섯. 다 왔소.」 품에서 납작한 병을 꺼내 당신 손에 쥐여 줍니다. 「끝나고 마시려던 거요. 이제 우린 기다리기만 하면 되니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (병을 받는다) | 꺼짐(`march_gift`) | 아이템 얻음: [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×2 / 깃발 켬: [`march_gift`](../10_World_State_and_Flags/flags_klmn.md#march_gift) / 대화 끝 | 구현 완료 — 엔진 실행 | `59` |
| 2 | 가지고 계세요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `82` |

### node some

`data/dialogues/st_last_march_square.json:95` · 화자 등을 든 사람

> 그 사람은 꺼진 등이 있을 자리를 비워 두고 섰습니다. 「보면 알잖소. 빈 데가 다 우리 자리요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `102` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`march_gift`](../10_World_State_and_Flags/flags_klmn.md#march_gift) | 이 대화 안에서만 쓰임 |
