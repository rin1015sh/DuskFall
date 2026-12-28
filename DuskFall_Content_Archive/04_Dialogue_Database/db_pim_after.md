# db_pim_after — 뱃사공 핌

| 항목 | 내용 |
|---|---|
| 화자 | 뱃사공 핌 / Pim the Ferrier |
| 인물 | [뱃사공 핌](../03_NPC_Database/pim.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/db_pim_after.json` |
| 기획 메모(원본 note_ko) | 핌은 2막 하루장터로 간다(db_pim_leaves). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)에게 말 걸기(칸 27,23) | (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`) | `data/maps/drowned_bells.json:102` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/db_pim_after.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["a<br/>「나 떠나요. 물이 없으니까 뱃사공도 없…"]
  n1["b<br/>「쉰둘까지 셀 줄 알잖아요. 웬만한 건 …"]
  n0 -->|"1. 혼자 괜찮겠어?"| n1
  n0 -->|"2. 시간을 파는 데면 속이는 사람도 …"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/db_pim_after.json:9` · 화자 뱃사공 핌

> 「나 떠나요. 물이 없으니까 뱃사공도 없잖아요. 동쪽에 시간을 파는 장이 있대요. 거긴 심부름꾼이 필요하대요.」 핌이 들고 있던 노를 당신에게 내밀어 보입니다. 「[smile]이건 마을에 두고 갈 거예요. [b]돌아올 거니까.[/b][/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 혼자 괜찮겠어? | — | → [b](#node-b) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `9` |
| 2 | 시간을 파는 데면 속이는 사람도 많을 텐데. | — | → [b](#node-b) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `9` |

### node b

`data/dialogues/db_pim_after.json:10` · 화자 뱃사공 핌

> 「[proud]쉰둘까지 셀 줄 알잖아요. 웬만한 건 다 셀 수 있어요.[/proud]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손을 흔든다) | — | 깃발 켬: [`db_pim_leaves`](../10_World_State_and_Flags/flags_def.md#db_pim_leaves) / 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`db_pim_leaves`](../10_World_State_and_Flags/flags_def.md#db_pim_leaves) | [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) — 인물·적 등장 조건 |
