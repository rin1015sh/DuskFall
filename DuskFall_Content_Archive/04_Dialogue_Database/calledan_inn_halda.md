# calledan_inn_halda — 할다

| 항목 | 내용 |
|---|---|
| 화자 | 할다 / Halda |
| 인물 | [할다](../03_NPC_Database/halda.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 10(조건 3, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 5/7 방문 |
| 원본 | `data/dialogues/calledan_inn_halda.json` |
| 기획 메모(원본 note_ko) | [3-S02] 칼레단 여관 거점 — 할다(선 루트). 상점 shop_calledan, 들판 소식. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)에게 말 걸기(칸 13,112) | `act1_refugees_saved` | `data/maps/calledan.json:470` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_inn_halda.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「왔네요. 문이 닫히기 전에 우리도 들어…"]
  n1["why<br/>「방앗간에 있으나 여기 있으나 해가 안 …"]
  n2(["shop<br/>「빈 집들에서 모은 거예요. 주인이 깨어…<br/>상점"])
  class n2 fin
  n3["still<br/>「고요골이 탔대요. 누구는 재망토가 질렀…"]
  n4["vartan<br/>「바르탄 댁 땅이 반이나 먹혔다네요. 영…"]
  n5["gob<br/>「농가 고블린들이 버섯을 한 자루 보냈어…"]
  n6(["bye<br/>「불은 안 꺼뜨릴게요. 꺼지지도 않지만.…"])
  class n6 fin
  n0 -->|"1. 물건 좀 볼게요."| n2
  n0 -->|"🔒2. 고요골 소식은 없어요?"| n3
  n0 -->|"🔒3. 바르탄 영지는 어떻게 됐대요?"| n4
  n0 -->|"🔒4. 농가 고블린들은 잘 있어요?"| n5
  n0 -->|"5. 이 먼 데까지 왜 왔어요?"| n1
  n0 -->|"6. 또 올게요."| n6
  n1 -->|"1. 국자는 내려놓고 있어요, 그럼."| n0
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  n5 -->|"1. 한 그릇 주세요."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_inn_halda.json:13` · 화자 할다

> 「[smile]왔네요. 문이 닫히기 전에 우리도 들어왔어요. 여관이 비어 있길래 불부터 피웠어요. 장작이 줄지를 않네요. 여기선 아무것도 안 줄어요. 그러니까 푹 쉬어요. 끝나기 전에 한 번은.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 물건 좀 볼게요. | — | → [shop](#node-shop) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `20` |
| 2 | 고요골 소식은 없어요? | `tis_mother_exposed` | → [still](#node-still) | 구현 완료 — 엔진 실행 | `27` |
| 3 | 바르탄 영지는 어떻게 됐대요? | `leonic_pact_broken` | → [vartan](#node-vartan) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `37` |
| 4 | 농가 고블린들은 잘 있어요? | `goblins_resettled` | → [gob](#node-gob) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, solo, talk, x_rite) · 엔진 실행 | `47` |
| 5 | 이 먼 데까지 왜 왔어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `57` |
| 6 | 또 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `64` |

### node why

`data/dialogues/calledan_inn_halda.json:73` · 화자 할다

> 「방앗간에 있으나 여기 있으나 해가 안 지긴 마찬가지니까요. 그럴 거면 제일 먼저 지는 걸 볼 데로 오자 했죠. 다들 걸음이 느려졌어요. 해가 계속 저러면 우리도 저 들판 사람들처럼 되겠죠. 국자 든 채로.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 국자는 내려놓고 있어요, 그럼. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `80` |

### node shop

`data/dialogues/calledan_inn_halda.json:89` · 화자 할다 · **대화 끝**

> 「빈 집들에서 모은 거예요. 주인이 깨어나면 돌려줄 거니까, 값은 적어 둬요.」

도착 효과: 상점 열기: 느린 해 여관 물건

### node still

`data/dialogues/calledan_inn_halda.json:103` · 화자 할다

> 「고요골이 탔대요. 누구는 재망토가 질렀다 하고, 누구는 저녁의 집이 제 손으로 놨다 하고. 직접 본 사람은 없어요. 나온 사람이 몇 없다길래 이름을 물어봤는데, 이름까지 아는 사람은 또 없더라고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `110` |

### node vartan

`data/dialogues/calledan_inn_halda.json:119` · 화자 할다

> 「[wary]바르탄 댁 땅이 반이나 먹혔다네요. 영주님은 사람들을 데리고 경계 안으로 들어왔대요. 왕한테 뭘 바치러 간다나. 나는 그 댁에서 '바친다'는 소리만 나오면 목덜미가 서늘해요. 장작을 하나 더 넣어야겠네.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `126` |

### node gob

`data/dialogues/calledan_inn_halda.json:135` · 화자 할다

> 「[smile]농가 고블린들이 버섯을 한 자루 보냈어요. '할매가 그랬다, 먹고 이겨라'래요. 국 끓여 놨으니까 먹고 가요. 내가 먼저 먹어 봤는데, 멀쩡해요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 그릇 주세요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, solo, talk, x_rite) · 엔진 실행 | `142` |

### node bye

`data/dialogues/calledan_inn_halda.json:151` · 화자 할다 · **대화 끝**

> 「불은 안 꺼뜨릴게요. 꺼지지도 않지만.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [shop](#node-shop) | greet「물건 좀 볼게요.」 | 상점 열기: 느린 해 여관 물건 |
| [bye](#node-bye) | greet「또 올게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
