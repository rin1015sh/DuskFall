# nl_marthe — 이름 없는 여자

| 항목 | 내용 |
|---|---|
| 화자 | 이름 없는 여자 / A Woman with No Name |
| 인물 | [이름 없는 여자](../03_NPC_Database/nl_marthe.md) |
| 상태 | **구현 완료** |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 태도 | indifferent |
| 규모 | 노드 11 · 선택지 12(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 9/11 방문 |
| 원본 | `data/dialogues/nl_marthe.json` |
| 기획 메모(원본 note_ko) | 이름의 서고 — 아들을 깨워 준다는 약속에 이름을 맡긴 여자. 이름을 돌려받으면 마르테다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)에게 말 걸기(칸 5,22) | 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`) | `data/maps/name_library.json:19` |
| [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)에게 말 걸기(칸 25,35) | `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`) | `data/maps/name_library.json:20` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nl_marthe_named` | [done](#node-done) | `data/dialogues/nl_marthe.json:5` |
| 2 | `nl_names_free` | [named](#node-named) | `data/dialogues/nl_marthe.json:5` |
| 3 | `nl_marthe_met` | [again](#node-again) | `data/dialogues/nl_marthe.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nl_marthe.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nl_marthe_named "| n9
  S -->|" nl_names_free "| n6
  S -->|" nl_marthe_met "| n5
  n0["greet<br/>여자가 번호표를 두 손으로 쥐고 앉아 있…<br/>⚑nl_marthe_met"]
  n1["name<br/>여자가 입을 엽니다. 아무 소리도 나오지…"]
  n2["son<br/>「아들이 위에 서 있어요. 광장에. 꽃을…"]
  n3["truth<br/>여자는 한참 번호표를 봅니다. 「…그럼 …"]
  n4(["promise<br/>「그럼 하나만 부탁할게요.」 여자가 당신…<br/>⚑nl_promised"])
  class n4 fin
  n5["again<br/>「번호 불렀어요? …아, 아니구나.」"]
  n6["named<br/>여자가 대출대 앞에 서서 천장을 올려다보…<br/>⚑nl_marthe_met"]
  n7["called<br/>「네.」 마르테가 대답합니다. 그러고는 …<br/>⚑nl_marthe_named"]
  n8(["go<br/>「못 들어도 불러야죠. 나중에 들었다고 …<br/>금화+12"])
  class n8 fin
  n9(["done<br/>마르테가 계단 쪽을 보며 옷매무새를 고칩…"])
  class n9 fin
  n10(["leave<br/>여자는 번호표를 다시 두 손으로 쥡니다."])
  class n10 fin
  n0 -->|"1. 이름이 뭐예요?"| n1
  n0 -->|"2. 뭘 기다려요?"| n2
  n0 -->|"3. (지나간다)"| n10
  n1 -->|"1. 뭘 받고 맡겼어요?"| n2
  n2 -->|"1. 해가 뜨면 누구나 깨어나요. 이름…"| n3
  n2 -->|"2. 이름을 찾아올게요."| n4
  n3 -->|"1. 이름을 찾아올게요."| n4
  n5 -->|"1. 뭘 기다린다고 했죠?"| n2
  n5 -->|"2. 아직이에요."| n10
  n6 -->|"1. 마르테."| n7
  n6 -->|"2. (고개를 끄덕인다)"| n7
  n7 -->|"1. 광장에 가서 불러 주세요."| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nl_marthe.json:10` · 화자 이름 없는 여자

> 여자가 번호표를 두 손으로 쥐고 앉아 있습니다. 「사백열둘 번 부르면 저예요. …이름이 아니라 번호라서 [smile]안 헷갈리고 좋아요.[/smile]」 번호표는 하도 만져서 숫자가 다 지워졌습니다.

도착 효과: 깃발 켬: [`nl_marthe_met`](../10_World_State_and_Flags/flags_klmn.md#nl_marthe_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이름이 뭐예요? | — | → [name](#node-name) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 뭘 기다려요? | — | → [son](#node-son) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node name

`data/dialogues/nl_marthe.json:11` · 화자 이름 없는 여자

> 여자가 입을 엽니다. 아무 소리도 나오지 않습니다. 입 모양은 분명히 무언가를 말했습니다. 「…[surprise]아.[/surprise] 이건 맡겼지, 참.」 그리고 아무렇지 않게 웃습니다. 「찾으면 알려 드릴게요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭘 받고 맡겼어요? | — | → [son](#node-son) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node son

`data/dialogues/nl_marthe.json:12` · 화자 이름 없는 여자

> 「아들이 위에 서 있어요. 광장에. 꽃을 들고.」 여자가 손으로 키를 재 보입니다. 「여기 이름을 맡기면, 다음에 해가 뜰 때 깨워 준대요. [slow]그런데 걔 이름이 뭐였더라.[/slow] 그것도 같이 맡겼나 봐요. 한 집이니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 해가 뜨면 누구나 깨어나요. 이름을 맡길 필요가 없었어요. | — | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 이름을 찾아올게요. | — | → [promise](#node-promise) | 구현 완료 — 엔진 실행 | `12` |

### node truth

`data/dialogues/nl_marthe.json:13` · 화자 이름 없는 여자

> 여자는 한참 번호표를 봅니다. 「…그럼 저는 [drop]뭘 산 거죠?[/drop]」 옆자리의 누군가가 자기 번호표를 뒤집어 봅니다. 그 옆 사람도 뒤집어 봅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이름을 찾아올게요. | — | → [promise](#node-promise) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |

### node promise

`data/dialogues/nl_marthe.json:14` · 화자 이름 없는 여자 · **대화 끝**

> 「그럼 하나만 부탁할게요.」 여자가 당신의 소매를 잡습니다. 「찾으면, [slow]저를 한번 불러 줘요.[/slow] 아무도 안 불러 준 지 오래됐거든요.」

도착 효과: 깃발 켬: [`nl_promised`](../10_World_State_and_Flags/flags_klmn.md#nl_promised)

### node again

`data/dialogues/nl_marthe.json:15` · 화자 이름 없는 여자

> 「번호 불렀어요? …아, 아니구나.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭘 기다린다고 했죠? | — | → [son](#node-son) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 아직이에요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node named

`data/dialogues/nl_marthe.json:16` · 화자 이름 없는 여자

> 여자가 대출대 앞에 서서 천장을 올려다보고 있습니다. 누군가 부른 것처럼요. 「방금 [surprise]들었어요?[/surprise]」

도착 효과: 깃발 켬: [`nl_marthe_met`](../10_World_State_and_Flags/flags_klmn.md#nl_marthe_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 마르테. | — | → [called](#node-called) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `16` |
| 2 | (고개를 끄덕인다) | — | → [called](#node-called) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `16` |

### node called

`data/dialogues/nl_marthe.json:17` · 화자 이름 없는 여자

> 「[tremble]네.[/tremble]」 마르테가 대답합니다. 그러고는 한 번 더, 이번에는 웃으면서 대답합니다. 「네. 저예요. 그리고 걔는 [gold]요한[/gold]이에요. 요한. 요한아, 저녁 먹어라.」 그 말은 열다섯 해째 문밖에 서 있던 말입니다.

도착 효과: 깃발 켬: [`nl_marthe_named`](../10_World_State_and_Flags/flags_klmn.md#nl_marthe_named) / 경험치 +100(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 광장에 가서 불러 주세요. | — | → [go](#node-go) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `17` |

### node go

`data/dialogues/nl_marthe.json:18` · 화자 이름 없는 여자 · **대화 끝**

> 「못 들어도 불러야죠. [smile]나중에 들었다고 할 테니까.[/smile]」 마르테가 번호표를 당신에게 줍니다. 뒷면에 동전 몇 닢이 붙어 있습니다. 「이자 내려고 모아 둔 거예요. 이제 안 내도 되죠?」

도착 효과: 금화 +12

### node done

`data/dialogues/nl_marthe.json:19` · 화자 이름 없는 여자 · **대화 끝**

> 마르테가 계단 쪽을 보며 옷매무새를 고칩니다. 「요한이 저를 보고 [slow]늙었다고 하면[/slow] 어떡하죠? 야단쳐야겠죠?」

### node leave

`data/dialogues/nl_marthe.json:20` · 화자 이름 없는 여자 · **대화 끝**

> 여자는 번호표를 다시 두 손으로 쥡니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [promise](#node-promise) | again「뭘 기다린다고 했죠?」 → son「이름을 찾아올게요.」 | 깃발 켬: [`nl_promised`](../10_World_State_and_Flags/flags_klmn.md#nl_promised) |
| [go](#node-go) | named「마르테.」 → called「광장에 가서 불러 주세요.」 | 금화 +12 |
| [done](#node-done) | 바로 | 변화 없음 |
| [leave](#node-leave) | again「아직이에요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nl_marthe_met`](../10_World_State_and_Flags/flags_klmn.md#nl_marthe_met) | 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 시작<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 marthe |
| [`nl_promised`](../10_World_State_and_Flags/flags_klmn.md#nl_promised) | ⚠ 쓰는 곳 없음 |
| [`nl_marthe_named`](../10_World_State_and_Flags/flags_klmn.md#nl_marthe_named) | 에필로그 `byroads/nl_supper` — 에필로그 장면 |
