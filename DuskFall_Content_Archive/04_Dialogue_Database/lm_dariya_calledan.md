# lm_dariya_calledan — 다리야

| 항목 | 내용 |
|---|---|
| 화자 | 다리야 / Dariya |
| 인물 | [다리야](../03_NPC_Database/dariya.md), [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 9(조건 2, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 0/6 방문 |
| 원본 | `data/dialogues/lm_dariya_calledan.json` |
| 기획 메모(원본 note_ko) | 다리야를 도왔으면(lm_dariya_free) 칼레단 광장·정문에 와서 함께 싸운다(allies.gd). 말을 걸지 않아도 돕는다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)에게 말 걸기(칸 70,77) | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) | `data/maps/calledan.json:1481` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)에게 말 걸기(칸 78,78) | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) | `data/maps/calledan.json:1482` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)에게 말 걸기(칸 119,72) | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`) | `data/maps/calledan.json:1483` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)에게 말 걸기(칸 118,74) | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`) | `data/maps/calledan.json:1484` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_dariya_stands` | [after](#node-after) | `data/dialogues/lm_dariya_calledan.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lm_dariya_calledan.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_dariya_stands "| n5
  n0["greet<br/>군중 끝에서 누군가 당신을 향해 손을 듭…"]
  n1["yus<br/>동생 이야기가 나오자 다리야의 얼굴이 풀…"]
  n2["yus_still<br/>다리야가 대답하다 말고 해를 올려다봅니다…"]
  n3["home<br/>다리야는 돌아가라는 말을 듣고도 그 자리…"]
  n4["stand<br/>다리야가 창 자루로 돌바닥을 두드리자, …"]
  n5["after<br/>다리야가 창끝으로 하늘의 해를 가리킵니다…"]
  n0 -->|"🔒1. 유스는요?"| n1
  n0 -->|"🔒2. 유스는… 좀 어때요?"| n2
  n0 -->|"3. 돌아가요. 여긴 위험해요."| n3
  n0 -->|"4. 잘 왔어요. 같이 서 줘요."| n4
  n1 -->|"1. 유스가 뛰어다닐 데는 있어야죠. …"| n4
  n2 -->|"1. 오늘 지게 해요. 같이."| n4
  n3 -->|"1. …알았어요. 그럼 같이 서 줘요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lm_dariya_calledan.json:11` · 화자 다리야

> 군중 끝에서 누군가 당신을 향해 손을 듭니다. 하루장터의 다리야입니다. 오늘은 등에 업은 사람이 없고, 그 대신 손에 창을 들었습니다. 「[smile]제가 온다고 했잖아요. 빌린 건 갚는다고요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 유스는요? | 꺼짐(`lm_sand_burned`) | → [yus](#node-yus) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 유스는… 좀 어때요? | `lm_sand_burned` | → [yus_still](#node-yus_still) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 돌아가요. 여긴 위험해요. | — | → [home](#node-home) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 잘 왔어요. 같이 서 줘요. | — | → [stand](#node-stand) | 구현 완료 — 엔진 실행 | `11` |

### node yus

`data/dialogues/lm_dariya_calledan.json:12` · 화자 다리야

> 동생 이야기가 나오자 다리야의 얼굴이 풀립니다. 「[smile]뛰어요. 뛰다가 넘어지고 또 뛰어요. 넘어지는 것도 빨라서 웃겨요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 유스가 뛰어다닐 데는 있어야죠. 같이 서 줘요. | — | → [stand](#node-stand) | 구현 완료 — 엔진 실행 | `12` |

### node yus_still

`data/dialogues/lm_dariya_calledan.json:13` · 화자 다리야

> 다리야가 대답하다 말고 해를 올려다봅니다. 「[sad]아직 물그릇을 들고 있어요. 밀밭이 보이는 창가에 앉혀 놨고요. 그러니까 [b]저건[/b] 져야 해요. 오늘이든 내일이든.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오늘 지게 해요. 같이. | — | → [stand](#node-stand) | 구현 완료 — 엔진 실행 | `13` |

### node home

`data/dialogues/lm_dariya_calledan.json:14` · 화자 다리야

> 다리야는 돌아가라는 말을 듣고도 그 자리에서 움직이지 않습니다. 「[stern]이건 제 하루예요. 어디에 쓸지는 제가 정해요.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …알았어요. 그럼 같이 서 줘요. | — | → [stand](#node-stand) | 구현 완료 — 엔진 실행 | `14` |

### node stand

`data/dialogues/lm_dariya_calledan.json:15` · 화자 다리야

> 다리야가 창 자루로 돌바닥을 두드리자, 뒤에 선 빚꾼도 따라서 두드립니다. 「[stern]하루어치요. 싸움이 나면 우리는 이쪽이에요. 끝나면 정산해요.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이자는 안 받을게요. | — | 깃발 켬: [`lm_dariya_stands`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_stands) / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node after

`data/dialogues/lm_dariya_calledan.json:16` · 화자 다리야

> 다리야가 창끝으로 하늘의 해를 가리킵니다. 「아직 하루가 안 끝났어요. 그러니까 아직 여기 있어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 오르소 케인 | 조건 없음(항상) | 하루 빌려주고 창 두 자루라! 이야, 이런 이자면 나도 그 집하고 동업하지. | `data/dialogues/lm_dariya_calledan.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_dariya_stands`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_stands) | 이 대화 안에서만 쓰임 |
