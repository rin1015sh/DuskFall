# calledan_awakened — 쉼터에서 깨어난 이

| 항목 | 내용 |
|---|---|
| 화자 | 쉼터에서 깨어난 이 / One Awakened from the Hospice |
| 인물 | [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md), [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 2(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/3 방문 |
| 원본 | `data/dialogues/calledan_awakened.json` |
| 기획 메모(원본 note_ko) | [3-01] house_kept_freed — 쉼터에서 깨어난 이들의 행렬. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md)에게 말 걸기(칸 26,122) | `house_kept_freed` | `data/maps/calledan.json:1478` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md)에게 말 걸기(칸 27,124) | `house_kept_freed` | `data/maps/calledan.json:1479` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md)에게 말 걸기(칸 25,120) | `house_kept_freed` | `data/maps/calledan.json:1480` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md)에게 말 걸기(칸 19,113) | `house_kept_freed` | `data/maps/calledan.json:504` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_awakened.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「우리도 보러 왔어요. 해가 지는 거. …"]
  n1(["stay<br/>「걱정 마요. 천천히 걸으니까. 넘어지기…"])
  class n1 fin
  n2(["hurt<br/>「알아요. 깨어날 때도 아팠어요. 그래도…"])
  class n2 fin
  n0 -->|"1. 위험해요. 여관에 있어요."| n1
  n0 -->|"2. 해가 지면, 깨어날 때처럼 아플지…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_awakened.json:13` · 화자 쉼터에서 깨어난 이

> 「[smile]우리도 보러 왔어요. 해가 지는 거. 15년 동안 못 봤으니까.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 위험해요. 여관에 있어요. | — | → [stay](#node-stay) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk) · 엔진 실행 | `20` |
| 2 | 해가 지면, 깨어날 때처럼 아플지도 몰라요. | — | → [hurt](#node-hurt) | 구현 완료 — 엔진 실행 | `27` |

### node stay

`data/dialogues/calledan_awakened.json:36` · 화자 쉼터에서 깨어난 이 · **대화 끝**

> 「[smile]걱정 마요. 천천히 걸으니까. 넘어지기 전에 잡아 줄 사람도 많고요.[/smile]」

### node hurt

`data/dialogues/calledan_awakened.json:44` · 화자 쉼터에서 깨어난 이 · **대화 끝**

> 「[smile]알아요. 깨어날 때도 아팠어요. 그래도 그날 아침에 배가 고팠어요. 15년 만에. 그게 얼마나 좋았는지 몰라요.[/smile]」 그러면서 손으로 배를 문지르며 웃습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [stay](#node-stay) | greet「위험해요. 여관에 있어요.」 | 변화 없음 |
| [hurt](#node-hurt) | greet「해가 지면, 깨어날 때처럼 아플지도 몰라요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
