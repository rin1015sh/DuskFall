# calledan_fence — 이름 없는 가게의 루카

| 항목 | 내용 |
|---|---|
| 화자 | 이름 없는 가게의 루카 / Ruka of the Shop With No Name |
| 인물 | [루카](../03_NPC_Database/fence_ruka.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 9(조건 1, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 6/8 방문 |
| 원본 | `data/dialogues/calledan_fence.json` |
| 기획 메모(원본 note_ko) | 칼레단 골목의 장물아비 루카 — 상점 shop_fence. 티스가 있으면 먼저 알아본다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [루카](../03_NPC_Database/fence_ruka.md)에게 말 걸기(칸 51,72) | 조건 없음(항상) | `data/maps/calledan.json:1494` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_fence.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>한 사람이 벽에 기대서서 사과를 깎고 있…"]
  n1(["shop<br/>「보기만 하는 건 공짜예요. 만지면 만진…<br/>상점"])
  class n1 fin
  n2["tis<br/>사과를 깎던 칼이 멈추고, 여태 이어지던…"]
  n3(["tis2<br/>「'첫 손님 할인'이었대요. 할인은 제가…<br/>상점"])
  class n3 fin
  n4(["hot<br/>「곤란한 물건은 없어요. 곤란한 주인이 …<br/>상점"])
  class n4 fin
  n5["long<br/>「해가 저기 걸린 날부터요. 여기 골목은…"]
  n6["moves<br/>루카가 사과를 반으로 갈라 한쪽을 당신에…"]
  n7(["bye<br/>「누가요? 여기 아무도 안 왔는데.」"])
  class n7 fin
  n0 -->|"1. 물건 좀 볼게요."| n1
  n0 -->|"🔒2. (티스 쪽을 눈짓한다) 둘이 아는…"| n2
  n0 -->|"3. 어디서 났는지 안 물어봐 줬으면 …"| n4
  n0 -->|"4. 가게도 아닌데 여기 얼마나 서 있…"| n5
  n0 -->|"5. 나도 당신 못 봤어요. 갈게요."| n7
  n2 -->|"1. 티스는 뭐래요?"| n3
  n5 -->|"1. 해가 다시 움직이면요?"| n6
  n6 -->|"1. (사과를 받는다) 이사 가기 전에…"| n1
  n6 -->|"2. 이사 가면 어디로 갔는지 써 붙여…"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_fence.json:13` · 화자 이름 없는 가게의 루카

> 한 사람이 벽에 기대서서 사과를 깎고 있습니다. 길게 늘어진 껍질이 한 번도 끊어지지 않았습니다. 「[wary]여긴 가게가 아니에요. 그러니까 살 것도 없고, 팔 것도 없고, 저는 당신을 못 봤어요. …뭐 찾아요?[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 물건 좀 볼게요. | — | → [shop](#node-shop) | 구현 완료 — 엔진 실행 | `20` |
| 2 | (티스 쪽을 눈짓한다) 둘이 아는 사이예요? | [동행: tis] | → [tis](#node-tis) | 구현 완료 — 줄거리 시뮬레이션(alt, black, x_erase) · 엔진 실행 | `27` |
| 3 | 어디서 났는지 안 물어봐 줬으면 하는 물건이 있는데요. | — | → [hot](#node-hot) | 구현 완료 — 엔진 실행 | `37` |
| 4 | 가게도 아닌데 여기 얼마나 서 있었어요? | — | → [long](#node-long) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `44` |
| 5 | 나도 당신 못 봤어요. 갈게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `51` |

### node shop

`data/dialogues/calledan_fence.json:60` · 화자 이름 없는 가게의 루카 · **대화 끝**

> 「보기만 하는 건 공짜예요. 만지면 만진 거고요.」

도착 효과: 상점 열기: 이름 없는 가게

### node tis

`data/dialogues/calledan_fence.json:74` · 화자 이름 없는 가게의 루카

> 사과를 깎던 칼이 멈추고, 여태 이어지던 껍질이 툭 끊어집니다. 「[surprise]아. 저 사람 살아 있었네. 제 첫 손님이에요. 가짜 금반지를 진짜 값에 사 줬어요. 다음 날 진짜 금반지를 가짜 값에 팔아먹고 갔고. 어느 쪽이 손해인지 아직도 계산 중이에요. 다섯 해째.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 티스는 뭐래요? | — | → [tis2](#node-tis2) | 구현 완료 — 줄거리 시뮬레이션(alt, black, x_erase) · 엔진 실행 | `81` |

### node tis2

`data/dialogues/calledan_fence.json:90` · 화자 이름 없는 가게의 루카 · **대화 끝**

> 「'첫 손님 할인'이었대요. 할인은 제가 해 주는 건데. 뒤쪽 물건도 보여 드릴게요. 저 사람 앞에서 아닌 척하면 저만 우스워지니까.」 루카가 혀를 차면서 발치의 상자를 끌어냅니다.

도착 효과: 상점 신뢰 +60: 이름 없는 가게 / 상점 열기: 이름 없는 가게

### node hot

`data/dialogues/calledan_fence.json:109` · 화자 이름 없는 가게의 루카 · **대화 끝**

> 「곤란한 물건은 없어요. 곤란한 주인이 있을 뿐이지. 반값이에요. 나머지 반은 제가 못 본 값이고요.」

도착 효과: 상점 열기: 이름 없는 가게

### node long

`data/dialogues/calledan_fence.json:123` · 화자 이름 없는 가게의 루카

> 「해가 저기 걸린 날부터요. 여기 골목은 하루 종일 그늘이에요. 십오 년 동안 한 번도 자리를 안 옮겼어요. 그늘이 안 옮기니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 해가 다시 움직이면요? | — | → [moves](#node-moves) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `130` |

### node moves

`data/dialogues/calledan_fence.json:139` · 화자 이름 없는 가게의 루카

> 루카가 사과를 반으로 갈라 한쪽을 당신에게 내밉니다. 「그럼 이사해야죠. 생각만 해도 귀찮네.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사과를 받는다) 이사 가기 전에 물건 좀 볼게요. | — | → [shop](#node-shop) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `146` |
| 2 | 이사 가면 어디로 갔는지 써 붙여 놔요. 또 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `153` |

### node bye

`data/dialogues/calledan_fence.json:162` · 화자 이름 없는 가게의 루카 · **대화 끝**

> 「누가요? 여기 아무도 안 왔는데.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [shop](#node-shop) | greet「물건 좀 볼게요.」 | 상점 열기: 이름 없는 가게 |
| [tis2](#node-tis2) | greet「(티스 쪽을 눈짓한다) 둘이 아는 사이예요?」 → tis「티스는 뭐래요?」 | 상점 신뢰 +60: 이름 없는 가게<br>상점 열기: 이름 없는 가게 |
| [hot](#node-hot) | greet「어디서 났는지 안 물어봐 줬으면 하는 물건이 있…」 | 상점 열기: 이름 없는 가게 |
| [bye](#node-bye) | greet「나도 당신 못 봤어요. 갈게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
