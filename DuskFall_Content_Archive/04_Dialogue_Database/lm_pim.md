# lm_pim — 심부름꾼 핌

| 항목 | 내용 |
|---|---|
| 화자 | 심부름꾼 핌 / Pim the Runner |
| 인물 | [뱃사공 핌](../03_NPC_Database/pim.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 9(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 3/6 방문 |
| 원본 | `data/dialogues/lm_pim.json` |
| 기획 메모(원본 note_ko) | 종골의 뱃사공 핌(db_pim_leaves). 수레 이야기(9번 실마리)와 지붕길. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)에게 말 걸기(칸 40,32) | `db_pim_leaves` 그리고 꺼짐(`dead_pim`) | `data/maps/lent_market.json:341` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_sand_burned` | [dark](#node-dark) | `data/dialogues/lm_pim.json:8` |
| 2 | `lm_market_freed` | [freed](#node-freed) | `data/dialogues/lm_pim.json:8` |
| 3 | `lm_share` | [seal](#node-seal) | `data/dialogues/lm_pim.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lm_pim.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_sand_burned "| n4
  S -->|" lm_market_freed "| n3
  S -->|" lm_share "| n5
  n0["greet<br/>「어, 손님들! 저 여기서 심부름해요. …"]
  n1["well<br/>핌이 노를 쥔 것처럼 허공을 두 번 저어…"]
  n2["cart<br/>「야적장에 수레가 들어와요. 북쪽에서요.…"]
  n3["freed<br/>핌이 엎어 놓은 저울 위에 걸터앉아 다리…"]
  n4["dark<br/>핌이 밧줄을 잡고 당신 쪽으로 천천히 걸…"]
  n5["seal<br/>핌은 당신의 인장만 보고 얼굴은 보지 않…"]
  n0 -->|"1. 뭔데?"| n2
  n0 -->|"2. 잘 지내니?"| n1
  n1 -->|"1. 이상한 거라는 건?"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lm_pim.json:11` · 화자 심부름꾼 핌

> 「[grin]어, 손님들! 저 여기서 심부름해요. 하루에 스무 번쯤 뛰어요. 등에서 등까지가 몇 걸음인지 다 셌고요.[/grin]」 신나게 떠들던 핌이 주위를 살피고 목소리를 낮춥니다. 「[wary][whisper]근데 이상한 거 하나 있어요. 셀래요?[/whisper][/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭔데? | — | → [cart](#node-cart) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 잘 지내니? | — | → [well](#node-well) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 나중에 들을게. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node well

`data/dialogues/lm_pim.json:12` · 화자 심부름꾼 핌

> 핌이 노를 쥔 것처럼 허공을 두 번 저어 보입니다. 「네. 노는 두고 왔는데 손이 자꾸 젓고 있어요. 자다가도요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이상한 거라는 건? | — | → [cart](#node-cart) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 몸조심해. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node cart

`data/dialogues/lm_pim.json:13` · 화자 심부름꾼 핌

> 「야적장에 수레가 들어와요. 북쪽에서요. 들어올 때는 바퀴가 이만큼 빠지는데 나갈 때는 안 빠져요. 그럼 [b]안에 뭐가 남은 거잖아요.[/b] 근데 창고는 텅 비었어요. 베른한테 물어보면 손만 봐요.」 핌은 베른 흉내를 내듯 제 손을 뒤집어 보다가, 이번에는 지붕을 가리킵니다. 「그리고 저기로 가면 문서고까지 서른한 걸음이에요. 이건 그냥 셌어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잘 셌어. | — | 깃발 켬: [`lm_pim_told`](../10_World_State_and_Flags/flags_klmn.md#lm_pim_told) / 깃발 켬: [`lm_roof_known`](../10_World_State_and_Flags/flags_klmn.md#lm_roof_known) / 경험치 +20(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node freed

`data/dialogues/lm_pim.json:14` · 화자 심부름꾼 핌

> 핌이 엎어 놓은 저울 위에 걸터앉아 다리를 흔들고 있습니다. 「이제 심부름값 안 받아요. 받을 데가 없거든요. 근데 다들 밥은 줘요.」 그러다 손가락을 펴서 당신에게 보여 줍니다. 「마흔 날 남았대요. 저 마흔까지는 엄청 빨리 세요. 그러니까 빨리 해 주세요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럴게. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/lm_pim.json:15` · 화자 심부름꾼 핌

> 핌이 밧줄을 잡고 당신 쪽으로 천천히 걸어옵니다. 말도 걸음만큼 느려서, 한마디 하고는 숨을 쉬어야 합니다. 「[tired]등이 없으니까… [slow]걸음 수가… 안 바뀌어요.[/slow] 느린 것뿐이에요. 줄은 제가… 묶었어요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (줄을 함께 당겨 본다) 튼튼하네. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node seal

`data/dialogues/lm_pim.json:16` · 화자 심부름꾼 핌

> 핌은 당신의 인장만 보고 얼굴은 보지 않습니다. 「[wary]…저 오늘은 바빠요.[/wary]」 그러고는 뛰어가 버립니다. 종골에서는 가다가도 늘 돌아보던 아이인데, 오늘은 돌아보지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (보낸다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 이렌 콜 | 꺼짐(`lm_share`) | 쉰둘까지 세던 아이였어요. …이제는 걸음을 세네요. | `data/dialogues/lm_pim.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_pim_told`](../10_World_State_and_Flags/flags_klmn.md#lm_pim_told) | 퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 시작<br>퀘스트 [모래의 출처](../05_Quest_Database/sq_sand_source.md) — 퀘스트 단계 carts |
| [`lm_roof_known`](../10_World_State_and_Flags/flags_klmn.md#lm_roof_known) | [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_roof_known` — 맵 변화: mark |
