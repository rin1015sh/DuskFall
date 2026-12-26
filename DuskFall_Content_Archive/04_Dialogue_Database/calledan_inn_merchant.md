# calledan_inn_merchant — 늦게 온 상인

| 항목 | 내용 |
|---|---|
| 화자 | 늦게 온 상인 / The Late Merchant |
| 인물 | [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 8(조건 3, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 0/6 방문 |
| 원본 | `data/dialogues/calledan_inn_merchant.json` |
| 기획 메모(원본 note_ko) | 칼레단 여관 거점 — 할다도 오렐도 없을 때(문이 닫히기 전에 들어온 상인). 상점 shop_calledan. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)에게 말 걸기(칸 13,112) | 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel` | `data/maps/calledan.json:493` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_inn_merchant.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「축제에 물건을 대러 왔는데 15년 늦었…"]
  n1(["shop<br/>「떨이는 아닙니다. 하지만 내일이 온다는…<br/>상점"])
  class n1 fin
  n2["still<br/>「거래처 하나가 통째로 탔습니다. 재망토…"]
  n3["vartan<br/>「반값이 됐습니다. 땅이 반만 남았으니까…"]
  n4["gob<br/>「농가 고블린들이 버섯 한 자루를 보냈습…"]
  n5(["bye<br/>「이기십시오. 외상값 받으러 가야 하니까…"])
  class n5 fin
  n0 -->|"1. 물건 좀 볼게요."| n1
  n0 -->|"🔒2. 고요골 소식은 없어요?"| n2
  n0 -->|"🔒3. 바르탄 영지는 어떻게 됐대요?"| n3
  n0 -->|"🔒4. 농가 고블린들한테서는 뭐 온 거 …"| n4
  n0 -->|"5. 또 올게요."| n5
  n2 -->|"1. …"| n0
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_inn_merchant.json:13` · 화자 늦게 온 상인

> 「축제에 물건을 대러 왔는데 15년 늦었지 뭡니까. 문이 열린 틈에 들어왔더니 손님은 다 굳어 있고. 움직이는 손님은 당신들이 처음입니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 물건 좀 볼게요. | — | → [shop](#node-shop) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 고요골 소식은 없어요? | `tis_mother_exposed` | → [still](#node-still) | 구현 완료 — 엔진 실행 | `27` |
| 3 | 바르탄 영지는 어떻게 됐대요? | `leonic_pact_broken` | → [vartan](#node-vartan) | 구현 완료 — 엔진 실행 | `37` |
| 4 | 농가 고블린들한테서는 뭐 온 거 없어요? | `goblins_resettled` | → [gob](#node-gob) | 구현 완료 — 엔진 실행 | `47` |
| 5 | 또 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `57` |

### node shop

`data/dialogues/calledan_inn_merchant.json:66` · 화자 늦게 온 상인 · **대화 끝**

> 「떨이는 아닙니다. 하지만 내일이 온다는 보장도 없으니, 잘 해 드리지요.」

도착 효과: 상점 열기: 느린 해 여관 물건

### node still

`data/dialogues/calledan_inn_merchant.json:80` · 화자 늦게 온 상인

> 「거래처 하나가 통째로 탔습니다. 재망토 짓이라는 말이 반, 저녁의 집이 스스로 했다는 말이 반이지요. 저는 출처 모르는 물건은 안 삽니다. 살아 나온 분이 몇 안 된다는 것, 그것만 확실합니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `87` |

### node vartan

`data/dialogues/calledan_inn_merchant.json:96` · 화자 늦게 온 상인

> 「반값이 됐습니다. 땅이 반만 남았으니까요. 영주님은 사람들을 데리고 경계 안으로 들어오셨답니다. 왕께 무얼 바치러 간다는데, 그 짐이 뭔지는 말을 안 해요. 그런 거래엔 저는 안 낍니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `103` |

### node gob

`data/dialogues/calledan_inn_merchant.json:112` · 화자 늦게 온 상인

> 「농가 고블린들이 버섯 한 자루를 보냈습니다. 값은 안 적혀 있고, '할매가 그랬다, 먹고 이겨라'랍니다. 공짜가 제일 비싼 법인데, 이건 그냥 드셔도 될 것 같습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `119` |

### node bye

`data/dialogues/calledan_inn_merchant.json:128` · 화자 늦게 온 상인 · **대화 끝**

> 「[smile]이기십시오. 외상값 받으러 가야 하니까.[/smile]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [shop](#node-shop) | greet「물건 좀 볼게요.」 | 상점 열기: 느린 해 여관 물건 |
| [bye](#node-bye) | greet「또 올게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
