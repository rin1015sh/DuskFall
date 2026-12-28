# sq_pepper — 후추

| 항목 | 내용 |
|---|---|
| 화자 | 후추 / Pepper |
| 인물 | [후추](../03_NPC_Database/lent_market__cat_pepper.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 9(조건 3, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 4/10 방문 |
| 원본 | `data/dialogues/sq_pepper.json` |
| 기획 메모(원본 note_ko) | 고양이 회의 — 지붕 위의 대장. 짐승의 말이거나 여섯 마리와 다 친해지면 사정을 알려 준다(ct_truth). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [후추](../03_NPC_Database/lent_market__cat_pepper.md)에게 말 걸기(칸 66,48) | 조건 없음(항상) | `data/maps/lent_market.json:44` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ct_cruel` | [scorn](#node-scorn) | `data/dialogues/sq_pepper.json:5` |
| 2 | `ct_done` | [sleep](#node-sleep) | `data/dialogues/sq_pepper.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_pepper.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ct_cruel "| n8
  S -->|" ct_done "| n7
  n0["greet<br/>지붕 한가운데에 회색 고양이가 앉아 있습…"]
  n1["talk<br/>「앉아라. 회의 중이다. 안건은 하나다.…<br/>⚑ct_truth"]
  n2["circle<br/>당신이 빈자리에 앉자 여섯 마리가 어디선…<br/>⚑ct_truth"]
  n3["debt<br/>후추가 눈을 가늘게 뜹니다. 한참 만에 …"]
  n4["terms<br/>「낮잠을 돌려주면 돌아간다. 못 돌려주면…"]
  n5(["proud<br/>후추가 물고기를 봅니다. 당신을 봅니다.…<br/>－fish"])
  class n5 fin
  n6(["go<br/>후추가 눈을 천천히 감았다가 뜹니다. 고…"])
  class n6 fin
  n7(["sleep<br/>후추가 여섯 마리의 한가운데에서 자고 있…"])
  class n7 fin
  n8(["scorn<br/>후추가 당신에게서 등을 돌리고 앉습니다.…"])
  class n8 fin
  n9(["leave<br/>발자국 하나가 비어 있습니다. 당신 자리…"])
  class n9 fin
  n0 -->|"🔒1. 네가 대장이야?"| n1
  n0 -->|"🔒2. (고양이처럼 둥글게 앉는다)"| n2
  n0 -->|"🔒3. (물고기를 내민다)"| n5
  n0 -->|"4. (내려간다)"| n9
  n1 -->|"1. 밀라도 빚 때문에 못 자는 것 같…"| n3
  n1 -->|"2. 어떻게 하면 돌아갈 거야?"| n4
  n2 -->|"1. (고개를 끄덕인다) 밀라한테 얘기…"| n6
  n3 -->|"1. 그럼 어떻게 하면 돌아갈 거야?"| n4
  n4 -->|"1. 밀라한테 전할게."| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_pepper.json:10` · 화자 후추

> 지붕 한가운데에 회색 고양이가 앉아 있습니다. 둘레의 기왓장에는 발자국이 [b]둥글게[/b] 나 있습니다. 회의라도 하는 자리 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 네가 대장이야? | ([주문 보유: speak_with_animals] 또는 `animals`) | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (고양이처럼 둥글게 앉는다) | `ct_soot` 그리고 `ct_butter` 그리고 `ct_mittens` 그리고 `ct_patch` 그리고 `ct_dozy` 그리고 `ct_granny` | → [circle](#node-circle) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 3 | (물고기를 내민다) | [소지품: fish] | → [proud](#node-proud) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (내려간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node talk

`data/dialogues/sq_pepper.json:11` · 화자 후추

> 「앉아라. 회의 중이다. 안건은 하나다.」 후추의 꼬리가 기와를 탁 칩니다. 「밀라가 우리 낮잠을 팔았다. 한 마리에 은화 하나. [stern]나는 거절했다. 그래서 나만 잔다. 대장이 혼자 자는 것은 옳지 않다.[/stern]」

도착 효과: 깃발 켬: [`ct_truth`](../10_World_State_and_Flags/flags_abc.md#ct_truth)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 밀라도 빚 때문에 못 자는 것 같던데. | — | → [debt](#node-debt) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 어떻게 하면 돌아갈 거야? | — | → [terms](#node-terms) | 구현 완료 — 엔진 실행 | `11` |

### node circle

`data/dialogues/sq_pepper.json:12` · 화자 후추

> 당신이 빈자리에 앉자 여섯 마리가 어디선가 하나씩 나타나 제자리에 앉습니다. 후추가 발밑에서 종이 한 장을 밀어냅니다. [b]낮잠 여섯, 은화 여섯. 파는 이의 자리에는 발도장, 받은 이의 자리에는 밀라.[/b]

도착 효과: 깃발 켬: [`ct_truth`](../10_World_State_and_Flags/flags_abc.md#ct_truth)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) 밀라한테 얘기해 볼게. | — | → [go](#node-go) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node debt

`data/dialogues/sq_pepper.json:13` · 화자 후추

> 후추가 눈을 가늘게 뜹니다. 한참 만에 말합니다. 「…그건 회의에 없던 말이다.」 기와 위의 꼬리가 조금 느려집니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 어떻게 하면 돌아갈 거야? | — | → [terms](#node-terms) | 구현 완료 — 엔진 실행 | `13` |

### node terms

`data/dialogues/sq_pepper.json:14` · 화자 후추

> 「낮잠을 돌려주면 돌아간다. 못 돌려주면 와서 말해라. 여기까지, 제 발로. 거짓말은 필요 없다. [slow]고양이는 냄새를 맡는다.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 밀라한테 전할게. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `14` |

### node proud

`data/dialogues/sq_pepper.json:15` · 화자 후추 · **대화 끝**

> 후추가 물고기를 봅니다. 당신을 봅니다. 앞발로 물고기를 지붕 밖으로 [drop]툭[/drop] 밀어 버립니다. 아래에서 버터의 환호성이 들립니다.

도착 효과: 아이템 잃음: [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) ×1

### node go

`data/dialogues/sq_pepper.json:16` · 화자 후추 · **대화 끝**

> 후추가 눈을 천천히 감았다가 뜹니다. 고양이들 사이에서는 악수 같은 것입니다.

### node sleep

`data/dialogues/sq_pepper.json:17` · 화자 후추 · **대화 끝**

> 후추가 여섯 마리의 한가운데에서 자고 있습니다. 회의는 끝났습니다. 한쪽 눈이 떠지더니 당신을 확인하고 다시 감깁니다.

### node scorn

`data/dialogues/sq_pepper.json:18` · 화자 후추 · **대화 끝**

> 후추가 당신에게서 등을 돌리고 앉습니다. 회의에서 당신의 이름이 나왔습니다.

### node leave

`data/dialogues/sq_pepper.json:19` · 화자 후추 · **대화 끝**

> 발자국 하나가 비어 있습니다. 당신 자리인지도 모릅니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [proud](#node-proud) | greet「(물고기를 내민다)」 | 아이템 잃음: [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) ×1 |
| [go](#node-go) | greet「(고양이처럼 둥글게 앉는다)」 → circle「(고개를 끄덕인다) 밀라한테 얘기해 볼게.」 | 변화 없음 |
| [sleep](#node-sleep) | 바로 | 변화 없음 |
| [scorn](#node-scorn) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(내려간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ct_truth`](../10_World_State_and_Flags/flags_abc.md#ct_truth) | 대화 [sq_mila](../04_Dialogue_Database/sq_mila.md) — 시작 노드 갈림(wait)<br>대화 [sq_mila/wait](../04_Dialogue_Database/sq_mila.md#node-wait) 선택지 1 — 선택지 조건<br>퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md) — 퀘스트 시작<br>퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md) — 퀘스트 단계 truth |
