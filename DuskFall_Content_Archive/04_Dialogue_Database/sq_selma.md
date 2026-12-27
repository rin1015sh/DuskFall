# sq_selma — 눈먼 셀마

| 항목 | 내용 |
|---|---|
| 화자 | 눈먼 셀마 / Blind Selma |
| 인물 | [눈먼 셀마](../03_NPC_Database/calledan__lc_selma.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 14 · 선택지 21(조건 1, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 0/14 방문 |
| 원본 | `data/dialogues/sq_selma.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '마지막 손님' — 해가 멈춘 날 덧문을 닫아 둔 술집 '마지막 잔'. 손님 넷(하슬로·페렌·코빈·문지기)의 잔을 채운다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [눈먼 셀마](../03_NPC_Database/calledan__lc_selma.md)에게 말 걸기(칸 46,102) | 조건 없음(항상) | `data/maps/calledan.json:617` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lc_done` | [closed](#node-closed) | `data/dialogues/sq_selma.json:5` |
| 2 | `lc_a` 그리고 `lc_b` 그리고 `lc_c` 그리고 `lc_d` | [last](#node-last) | `data/dialogues/sq_selma.json:5` |
| 3 | `lc_met` | [again](#node-again) | `data/dialogues/sq_selma.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_selma.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lc_done "| n13
  S -->|" lc_a  그리고  lc_b  그리고  lc_c  그리고  lc_d "| n10
  S -->|" lc_met "| n8
  n0["greet<br/>덧문이 모두 닫힌 술집에 촛불이 켜져 있…<br/>⚑lc_met"]
  n1["why<br/>「그날 오후에 술 취한 양반 하나가 눈부…"]
  n2["cask<br/>셀마가 술통을 두드립니다. 텅 빈 소리가…"]
  n3["guests<br/>「넷이에요. 간판장이는 창가에서 손톱의 …<br/>⚑lc_quest"]
  n4(["ok<br/>「앉아서 들어요. 서서 들으면 다들 금방…"])
  class n4 fin
  n5["drink<br/>셀마가 빈 잔을 당신 앞에 놓습니다. 「…"]
  n6(["ok2<br/>「그래요. 여기는 늘 지금이니까.」"])
  class n6 fin
  n7(["dice<br/>셀마가 주사위 셋을 바 위에 굴립니다. …"])
  class n7 fin
  n8["again<br/>「어서 와요. 문 닫고.」 셀마가 닦던 …"]
  n9["gate<br/>「그날 성문을 닫은 사람이거든. 밖에서 …<br/>⚑lc_hint_gate"]
  n10["last<br/>술집이 달라졌습니다. 네 사람의 잔에서 …"]
  n11["selma<br/>셀마가 잔을 닦던 손을 멈춥니다. 「나?…<br/>⚑lc_selma"]
  n12(["toast<br/>여섯 개의 잔이 부딪칩니다. 술에서는 늦…<br/>＋elixir_of_universal_resistance<br/>＋elixir_of_viciousness<br/>⚑lc_done"])
  class n12 fin
  n13["closed<br/>의자가 식탁 위에 올라가 있습니다. 네 …"]
  n0 -->|"1. 왜 여기만 굳지 않았죠?"| n1
  n0 -->|"2. 저 손님들은 누구예요?"| n3
  n0 -->|"3. 한 잔 줘요."| n5
  n1 -->|"1. 저 손님들은 누구예요?"| n3
  n1 -->|"2. 술은 안 떨어져요?"| n2
  n2 -->|"1. 그럼 다들 잔이 비어 있는 건가요…"| n3
  n3 -->|"1. 이야기를 들어 볼게요."| n4
  n3 -->|"2. 한 잔 줘요."| n5
  n5 -->|"1. 한 판 해요."| n7
  n5 -->|"2. 저 손님들은 누구예요?"| n3
  n5 -->|"3. 다음에요."| n6
  n8 -->|"1. 한 판 해요."| n7
  n8 -->|"2. 저 손님들은 누구라고 했죠?"| n3
  n8 -->|"🔒3. 구석의 문지기는 왜 이름을 안 말…"| n9
  n8 -->|"4. 이만 갈게요."| n6
  n9 -->|"1. 이야기를 들어 볼게요."| n4
  n10 -->|"1. (잔을 든다) 마지막 손님들을 위…"| n12
  n10 -->|"2. 당신 얘기도 들려줘요, 셀마."| n11
  n11 -->|"1. (잔을 든다) 조카를 위해."| n12
  n13 -->|"1. 한 판만 해요."| n7
  n13 -->|"2. 곧 져요. 약속해요."| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_selma.json:10` · 화자 눈먼 셀마

> 덧문이 모두 닫힌 술집에 촛불이 켜져 있습니다. 바 뒤의 여자는 눈을 감은 채 잔을 닦다가, 당신이 [b]문을 닫는 소리[/b]를 듣고서야 고개를 듭니다. 「[smile]문 닫아 줘서 고마워요.[/smile] 빛이 들어오면 큰일이거든. 발소리를 들으니… 처음 오는 손님이네. 열다섯 해 만에.」

도착 효과: 깃발 켬: [`lc_met`](../10_World_State_and_Flags/flags_klmn.md#lc_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 여기만 굳지 않았죠? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 저 손님들은 누구예요? | — | → [guests](#node-guests) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 한 잔 줘요. | — | → [drink](#node-drink) | 구현 완료 — 엔진 실행 | `10` |

### node why

`data/dialogues/sq_selma.json:11` · 화자 눈먼 셀마

> 「그날 오후에 술 취한 양반 하나가 눈부시다고 난리를 쳐서, 덧문을 다 닫았어요. [slow]그랬더니 밖이 조용해지더라고.[/slow] 그 뒤로 나간 사람은 다 문 앞에 서 있어요. 만져 보면 따뜻하고 딱딱해. 그래서 이제 아무도 안 나가요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저 손님들은 누구예요? | — | → [guests](#node-guests) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 술은 안 떨어져요? | — | → [cask](#node-cask) | 구현 완료 — 엔진 실행 | `11` |

### node cask

`data/dialogues/sq_selma.json:12` · 화자 눈먼 셀마

> 셀마가 술통을 두드립니다. 텅 빈 소리가 납니다. 「[b]진작에[/b] 떨어졌지. 잔이 비면 채울 게 없어요. 그런데 이상하지. 누가 [slow]가슴에 얹힌 얘기를 다 하고 나면[/slow], 그 사람 잔이 차 있어요. 나도 몰라. 눈이 안 보이니 소리로만 알아요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 다들 잔이 비어 있는 건가요? | — | → [guests](#node-guests) | 구현 완료 — 엔진 실행 | `12` |

### node guests

`data/dialogues/sq_selma.json:13` · 화자 눈먼 셀마

> 「넷이에요. [b]간판장이[/b]는 창가에서 손톱의 페인트를 파고, [b]새신랑[/b]은 문만 봐요. [b]노래하던 이[/b]는 노래를 안 하고, 구석의 [b]문지기[/b]는 이름도 안 가르쳐 줘요.」 셀마가 잔 네 개를 나란히 놓습니다. 「네 잔이 다 차면 나도 문을 닫을 거예요. 열다섯 해 동안 [slow]마감[/slow]을 못 했거든.」

도착 효과: 깃발 켬: [`lc_quest`](../10_World_State_and_Flags/flags_klmn.md#lc_quest)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이야기를 들어 볼게요. | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 한 잔 줘요. | — | → [drink](#node-drink) | 구현 완료 — 엔진 실행 | `13` |

### node ok

`data/dialogues/sq_selma.json:14` · 화자 눈먼 셀마 · **대화 끝**

> 「[smile]앉아서 들어요.[/smile] 서서 들으면 다들 금방 끝내려고 하니까.」

### node drink

`data/dialogues/sq_selma.json:15` · 화자 눈먼 셀마

> 셀마가 빈 잔을 당신 앞에 놓습니다. 「[grin]보다시피. 아니, 난 안 보이지만.[/grin] 술 대신 주사위라면 있어요. 심심하면 말해요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 판 해요. | — | → [dice](#node-dice) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 저 손님들은 누구예요? | — | → [guests](#node-guests) | 구현 완료 — 엔진 실행 | `15` |
| 3 | 다음에요. | — | → [ok2](#node-ok2) | 구현 완료 — 엔진 실행 | `15` |

### node ok2

`data/dialogues/sq_selma.json:16` · 화자 눈먼 셀마 · **대화 끝**

> 「그래요. 여기는 늘 [b]지금[/b]이니까.」

### node dice

`data/dialogues/sq_selma.json:17` · 화자 눈먼 셀마 · **대화 끝**

> 셀마가 주사위 셋을 바 위에 굴립니다. 구르는 소리에 귀를 기울이는 얼굴이 즐거워 보입니다.

도착 효과: {"type": "play_table", "table": "tavern_eye", "ko": "{\"type\": \"play_table\", \"table\": \"tavern_eye\"}"}

### node again

`data/dialogues/sq_selma.json:18` · 화자 눈먼 셀마

> 「[smile]어서 와요. 문 닫고.[/smile]」 셀마가 닦던 잔을 내려놓습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 판 해요. | — | → [dice](#node-dice) | 구현 완료 — 엔진 실행 | `18` |
| 2 | 저 손님들은 누구라고 했죠? | — | → [guests](#node-guests) | 구현 완료 — 엔진 실행 | `18` |
| 3 | 구석의 문지기는 왜 이름을 안 말해요? | 꺼짐(`lc_gate`) | → [gate](#node-gate) | 구현 완료 — 엔진 실행 | `18` |
| 4 | 이만 갈게요. | — | → [ok2](#node-ok2) | 구현 완료 — 엔진 실행 | `18` |

### node gate

`data/dialogues/sq_selma.json:19` · 화자 눈먼 셀마

> 「[whisper]그날 성문을 닫은 사람이거든.[/whisper] 밖에서 사람들이 두드리는데 명령이라서 닫았대요. 나는 이름을 물었고, 그 사람은 '[slow]그런 놈은 이름이 없어도 된다[/slow]'고 했어요. 저기 여관 숙박부에는 이름 모를 병사를 부르겠다고 적은 손님도 있었다던데.」

도착 효과: 깃발 켬: [`lc_hint_gate`](../10_World_State_and_Flags/flags_klmn.md#lc_hint_gate)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이야기를 들어 볼게요. | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `19` |

### node last

`data/dialogues/sq_selma.json:20` · 화자 눈먼 셀마

> 술집이 달라졌습니다. 네 사람의 잔에서 [gold]호박빛 술[/gold]이 찰랑이고, 누군가 낮게 노래를 흥얼거립니다. 셀마가 술통을 두드리자 이번에는 묵직한 소리가 납니다. 「[surprise]…찼네.[/surprise] 들었어요? [slow]찼어요.[/slow]」 셀마는 다섯 번째 잔을 꺼내 당신 앞에 놓습니다. 「마지막 손님 거예요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (잔을 든다) 마지막 손님들을 위해. | — | → [toast](#node-toast) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 당신 얘기도 들려줘요, 셀마. | — | → [selma](#node-selma) | 구현 완료 — 엔진 실행 | `20` |

### node selma

`data/dialogues/sq_selma.json:21` · 화자 눈먼 셀마

> 셀마가 잔을 닦던 손을 멈춥니다. 「나? 나는 그날 [b]일찍[/b] 닫으려고 했어요. 여동생이 애를 낳는다고 해서. 그런데 취한 양반이 한 잔만 더 달래서.」 셀마가 웃습니다. 「[slow]그 한 잔이 열다섯 해가 됐네.[/slow] 조카가 이제 술 마실 나이겠어요.」 다섯 번째 잔 옆에, 셀마의 잔에도 술이 차 있습니다.

도착 효과: 깃발 켬: [`lc_selma`](../10_World_State_and_Flags/flags_klmn.md#lc_selma)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (잔을 든다) 조카를 위해. | — | → [toast](#node-toast) | 구현 완료 — 엔진 실행 | `21` |

### node toast

`data/dialogues/sq_selma.json:22` · 화자 눈먼 셀마 · **대화 끝**

> 여섯 개의 잔이 부딪칩니다. 술에서는 늦은 여름 저녁의 맛이 납니다. 셀마가 바 밑에서 먼지 쌓인 병 둘을 꺼내 당신에게 밀어 줍니다. 「외상값 대신이에요. 받아요.」 그러고는 열다섯 해 만에 종을 한 번 울립니다. 「[b]마감합니다![/b] 다들 해 지면 집에 가요.」 아무도 일어나지 않습니다. 몇은 외투를 무릎에 올려놓았습니다.

도착 효과: 아이템 얻음: [만능 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_universal_resistance) ×1 / 아이템 얻음: [잔혹함의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_viciousness) ×1 / 깃발 켬: [`lc_done`](../10_World_State_and_Flags/flags_klmn.md#lc_done) / 경험치 +300(맵별 배율 적용)

### node closed

`data/dialogues/sq_selma.json:23` · 화자 눈먼 셀마

> 의자가 식탁 위에 올라가 있습니다. 네 손님은 외투를 입은 채 앉아 있고, 셀마는 열쇠를 손가락에 걸고 돌립니다. 「[smile]영업 끝났어요. 해 지면 나갈 거예요.[/smile] 그러니까 당신들이 [b]잘[/b] 좀 해 봐요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 판만 해요. | — | → [dice](#node-dice) | 구현 완료 — 엔진 실행 | `23` |
| 2 | 곧 져요. 약속해요. | — | → [ok2](#node-ok2) | 구현 완료 — 엔진 실행 | `23` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [ok](#node-ok) | again「저 손님들은 누구라고 했죠?」 → guests「이야기를 들어 볼게요.」 | 변화 없음 |
| [ok2](#node-ok2) | closed「곧 져요. 약속해요.」 | 변화 없음 |
| [dice](#node-dice) | closed「한 판만 해요.」 | {"type": "play_table", "table": "tavern_eye", "ko": "{\"type\": \"play_table\", \"table\": \"tavern_eye\"}"} |
| [toast](#node-toast) | last「(잔을 든다) 마지막 손님들을 위해.」 | 아이템 얻음: [만능 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_universal_resistance) ×1<br>아이템 얻음: [잔혹함의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_viciousness) ×1<br>깃발 켬: [`lc_done`](../10_World_State_and_Flags/flags_klmn.md#lc_done)<br>경험치 +300(맵별 배율 적용) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lc_met`](../10_World_State_and_Flags/flags_klmn.md#lc_met) | 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 시작<br>퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 met |
| [`lc_quest`](../10_World_State_and_Flags/flags_klmn.md#lc_quest) | 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 quest |
| [`lc_hint_gate`](../10_World_State_and_Flags/flags_klmn.md#lc_hint_gate) | 대화 [sq_gatekeeper/name](../04_Dialogue_Database/sq_gatekeeper.md#node-name) 선택지 1 — 선택지 조건<br>대화 [sq_gatekeeper/closed](../04_Dialogue_Database/sq_gatekeeper.md#node-closed) 선택지 3 — 선택지 조건 |
| [`lc_selma`](../10_World_State_and_Flags/flags_klmn.md#lc_selma) | ⚠ 쓰는 곳 없음 |
| [`lc_done`](../10_World_State_and_Flags/flags_klmn.md#lc_done) | 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 done (완료) |
