# nl_sissera — 감사관 시세라

| 항목 | 내용 |
|---|---|
| 화자 | 감사관 시세라 / Auditor Sissera |
| 인물 | [감사관 시세라](../03_NPC_Database/nl_sissera.md) |
| 상태 | **구현 완료** |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 태도 | indifferent |
| 규모 | 노드 12 · 선택지 19(조건 8, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 19/19 실행, 줄거리 시뮬레이션이 노드 5/12 방문 |
| 원본 | `data/dialogues/nl_sissera.json` |
| 기획 메모(원본 note_ko) | 이름의 서고 — 벨리크의 장부를 열다섯 해째 감사 중인 얼음 악마. 규정을 어긴 약정은 직접 무효로 만든다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md)의 [감사관 시세라](../03_NPC_Database/nl_sissera.md)에게 말 걸기(칸 41,8) | 꺼짐(`dead_nl_sissera`) | `data/maps/name_library.json:18` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nl_void` | [done](#node-done) | `data/dialogues/nl_sissera.json:5` |
| 2 | `nl_names_free` | [closed](#node-closed) | `data/dialogues/nl_sissera.json:5` |
| 3 | `nl_sissera_met` | [again](#node-again) | `data/dialogues/nl_sissera.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nl_sissera.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nl_void "| n9
  S -->|" nl_names_free "| n10
  S -->|" nl_sissera_met "| n6
  n0["greet<br/>방이 얼어 있습니다. 창백한 것이 장부를…<br/>⚑nl_sissera_met"]
  n1["audit<br/>「삼천 건. 만기 도래, 없음. 회수, …"]
  n2["error<br/>「전부 무효. 채권관은 소환.」 감사관이…<br/>⚑nl_audit_hint"]
  n3["bribe<br/>「매수.」 감사관의 펜이 멎습니다. 「증…"]
  n4["void<br/>감사관이 장부를 봅니다. 약정서를 봅니다…"]
  n5(["void2<br/>「벨리크.」 큰 소리는 아닌데, 옆방에서…<br/>＋hellforged_plate<br/>⚑nl_void"])
  class n5 fin
  n6["again<br/>「열 단어.」"]
  n7["war0<br/>손이 장부에 닿기도 전에 손가락 끝이 하…"]
  n8(["war<br/>「기록해 두겠다.」 감사관이 일어섭니다.…<br/>⚔ 전투"])
  class n8 fight
  n9(["done<br/>감사관이 짐을 싸고 있습니다. 짐은 펜 …"])
  class n9 fin
  n10(["closed<br/>「채권관 없음. 담보 없음.」 감사관이 …"])
  class n10 fin
  n11(["leave<br/>펜 소리가 다시 이어집니다."])
  class n11 fin
  n0 -->|"1. 여기서 뭘 하세요?"| n1
  n0 -->|"🔒2. 약정이 전부 무효예요. 이름책이 …"| n4
  n0 -->|"🔒3. 벨리크가 저를 매수하려 했어요."| n3
  n0 -->|"4. (물러난다)"| n11
  n1 -->|"1. 틀린 곳을 찾으면 어떻게 하는데요…"| n2
  n1 -->|"🔒2. 약정이 전부 무효예요. 이름책이 …"| n4
  n2 -->|"🔒1. 약정이 전부 무효예요. 이름책이 …"| n4
  n2 -->|"2. 찾아볼게요."| n11
  n3 -->|"🔒1. 이름책이 끝났으니 약정은 전부 무…"| n4
  n3 -->|"2. 가져올게요."| n11
  n4 -->|"1. 벨리크는요?"| n5
  n4 -->|"2. 축하해요."| n5
  n6 -->|"🔒1. 약정이 전부 무효예요. 이름책이 …"| n4
  n6 -->|"🔒2. 벨리크가 저를 매수하려 했어요."| n3
  n6 -->|"🔒3. 틀린 곳을 찾으면 어떻게 하는데요…"| n2
  n6 -->|"4. (장부를 빼앗는다)"| n7
  n6 -->|"5. (물러난다)"| n11
  n7 -->|"1. (무기를 든다)"| n8
  n7 -->|"2. (손을 거둔다)"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nl_sissera.json:10` · 화자 감사관 시세라

> 방이 얼어 있습니다. 창백한 것이 장부를 넘기며 고개도 들지 않습니다. 「감사 중. 용건은 [b]열 단어 이내.[/b]」

도착 효과: 깃발 켬: [`nl_sissera_met`](../10_World_State_and_Flags/flags_klmn.md#nl_sissera_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기서 뭘 하세요? | — | → [audit](#node-audit) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `10` |
| 2 | 약정이 전부 무효예요. 이름책이 끝났으니까요. | `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`) | → [void](#node-void) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 벨리크가 저를 매수하려 했어요. | `nl_belic_scared` 그리고 꺼짐(`nl_bribed`) 그리고 꺼짐(`nl_names_free`) | → [bribe](#node-bribe) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node audit

`data/dialogues/nl_sissera.json:11` · 화자 감사관 시세라

> 「삼천 건. 만기 도래, 없음. 회수, 없음.」 손톱이 장부를 긁자 서리가 핍니다. 「열다섯 해째 [slow]같은 장부[/slow]를 감사하고 있다. 틀린 곳이 하나라도 있으면 돌아갈 수 있다. [tired]틀린 곳이 없다.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 틀린 곳을 찾으면 어떻게 하는데요? | — | → [error](#node-error) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `11` |
| 2 | 약정이 전부 무효예요. 이름책이 끝났으니까요. | `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`) | → [void](#node-void) | 구현 완료 — 엔진 실행 | `11` |

### node error

`data/dialogues/nl_sissera.json:12` · 화자 감사관 시세라

> 「전부 무효. 채권관은 [slow]소환.[/slow]」 감사관이 고개를 듭니다. 겹눈이 [b]기대에 차[/b] 있습니다. 「담보의 요건을 보라. 거기가 늘 약하다. 나는 위층에 올라갈 수 없다. [whisper]신전 종이 있어서.[/whisper]」

도착 효과: 깃발 켬: [`nl_audit_hint`](../10_World_State_and_Flags/flags_klmn.md#nl_audit_hint)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 약정이 전부 무효예요. 이름책이 끝났으니까요. | `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`) | → [void](#node-void) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 찾아볼게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `12` |

### node bribe

`data/dialogues/nl_sissera.json:13` · 화자 감사관 시세라

> 「매수.」 감사관의 펜이 멎습니다. 「증언인가, 소문인가.」 펜 끝에서 고드름이 자랍니다. 「무엇을 덮으려고 했는지 가져와라. 그것이 있으면 끝난다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이름책이 끝났으니 약정은 전부 무효예요. | `nl_clause` 그리고 `read_book_of_names` | → [void](#node-void) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 가져올게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node void

`data/dialogues/nl_sissera.json:14` · 화자 감사관 시세라

> 감사관이 장부를 봅니다. 약정서를 봅니다. 천장을 봅니다. 아주 오래 아무 말이 없습니다. 「…'오를 수 있는 이름.' 책이 끝났으면 오를 수 없다. 첫 건부터. [b]전부.[/b]」 겹눈에 물기가 어리더니 그대로 업니다. 「집에, [tremble]간다.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 벨리크는요? | — | → [void2](#node-void2) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 축하해요. | — | → [void2](#node-void2) | 구현 완료 — 엔진 실행 | `14` |

### node void2

`data/dialogues/nl_sissera.json:15` · 화자 감사관 시세라 · **대화 끝**

> 「[stern]벨리크.[/stern]」 큰 소리는 아닌데, 옆방에서 무언가가 [shake]우당탕[/shake] 넘어집니다. 「서류 챙겨라. 본사에서 [slow]아주 궁금해한다.[/slow]」 감사관은 얼음 궤짝에서 검은 갑옷을 꺼내 당신 앞에 놓습니다. 「압류품. 장부에 없으니 [whisper]없는 물건이다.[/whisper]」

도착 효과: 아이템 얻음: [지옥 단조 판금 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#hellforged_plate) ×1 / 깃발 켬: [`nl_void`](../10_World_State_and_Flags/flags_klmn.md#nl_void) / 경험치 +350(맵별 배율 적용) / {"type": "favor", "who": "leonic", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 3}"} / {"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"}

### node again

`data/dialogues/nl_sissera.json:16` · 화자 감사관 시세라

> 「열 단어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 약정이 전부 무효예요. 이름책이 끝났으니까요. | `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`) | → [void](#node-void) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 벨리크가 저를 매수하려 했어요. | `nl_belic_scared` 그리고 꺼짐(`nl_bribed`) 그리고 꺼짐(`nl_names_free`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`) | → [bribe](#node-bribe) | 구현 완료 — 엔진 실행 | `16` |
| 3 | 틀린 곳을 찾으면 어떻게 하는데요? | 꺼짐(`nl_audit_hint`) | → [error](#node-error) | 구현 완료 — 엔진 실행 | `16` |
| 4 | (장부를 빼앗는다) | — | → [war0](#node-war0) | 구현 완료 — 엔진 실행 | `16` |
| 5 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `16` |

### node war0

`data/dialogues/nl_sissera.json:17` · 화자 감사관 시세라

> 손이 장부에 닿기도 전에 손가락 끝이 하얗게 됩니다. 「감사 방해.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `17` |
| 2 | (손을 거둔다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `17` |

### node war

`data/dialogues/nl_sissera.json:18` · 화자 감사관 시세라 · **대화 끝**

> 「기록해 두겠다.」 감사관이 [b]일어섭니다.[/b] 천장에 머리가 닿습니다.

도착 효과: **전투 시작/적대**: 감사관 시세라와 그 세력

### node done

`data/dialogues/nl_sissera.json:19` · 화자 감사관 시세라 · **대화 끝**

> 감사관이 짐을 싸고 있습니다. 짐은 펜 하나입니다. 「집은 [slow]춥다.[/slow]」 그 말이 이렇게 [smile]따뜻하게[/smile] 들릴 수도 있군요.

### node closed

`data/dialogues/nl_sissera.json:20` · 화자 감사관 시세라 · **대화 끝**

> 「채권관 없음. 담보 없음.」 감사관이 장부를 덮습니다. 표지에 '[b]종결[/b]' 도장을 찍고, 잠깐 보다가, 한 번 더 찍습니다.

### node leave

`data/dialogues/nl_sissera.json:21` · 화자 감사관 시세라 · **대화 끝**

> 펜 소리가 다시 이어집니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [void2](#node-void2) | again「약정이 전부 무효예요. 이름책이 끝났으니까요.」 → void「벨리크는요?」 | 아이템 얻음: [지옥 단조 판금 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#hellforged_plate) ×1<br>깃발 켬: [`nl_void`](../10_World_State_and_Flags/flags_klmn.md#nl_void)<br>경험치 +350(맵별 배율 적용)<br>{"type": "favor", "who": "leonic", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 3}"}<br>{"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"} |
| [war](#node-war) ⚔ | again「(장부를 빼앗는다)」 → war0「(무기를 든다)」 | **전투 시작/적대**: 감사관 시세라와 그 세력 |
| [done](#node-done) | 바로 | 변화 없음 |
| [closed](#node-closed) | 바로 | 변화 없음 |
| [leave](#node-leave) | again「(물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nl_sissera_met`](../10_World_State_and_Flags/flags_klmn.md#nl_sissera_met) | 이 대화 안에서만 쓰임 |
| [`nl_audit_hint`](../10_World_State_and_Flags/flags_klmn.md#nl_audit_hint) | 이 대화 안에서만 쓰임 |
| [`nl_void`](../10_World_State_and_Flags/flags_klmn.md#nl_void) | 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 gone<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_void (완료)<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_stolen (완료)(꺼져 있어야 함)<br>에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함) |
