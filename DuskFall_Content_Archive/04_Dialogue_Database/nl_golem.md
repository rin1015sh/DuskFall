# nl_golem — 사서

| 항목 | 내용 |
|---|---|
| 화자 | 사서 / The Librarian |
| 인물 | [사서](../03_NPC_Database/nl_golem.md) |
| 상태 | **구현 완료** |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 태도 | indifferent |
| 규모 | 노드 14 · 선택지 23(조건 5, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 23/23 실행, 줄거리 시뮬레이션이 노드 10/14 방문 |
| 원본 | `data/dialogues/nl_golem.json` |
| 기획 메모(원본 note_ko) | 이름의 서고 — 규칙대로만 하는 강철 골렘 사서. 책을 훼손한 증거를 보이면 벨리크를 퇴실시킨다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md)의 [사서](../03_NPC_Database/nl_golem.md)에게 말 걸기(칸 23,27) | 꺼짐(`dead_nl_golem`) | `data/maps/name_library.json:16` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nl_bookmark` | [after2](#node-after2) | `data/dialogues/nl_golem.json:5` |
| 2 | `nl_evicted` | [after](#node-after) | `data/dialogues/nl_golem.json:5` |
| 3 | `nl_golem_met` | [again](#node-again) | `data/dialogues/nl_golem.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nl_golem.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nl_bookmark "| n12
  S -->|" nl_evicted "| n11
  S -->|" nl_golem_met "| n8
  n0["greet<br/>쇠로 된 거인이 책 한 권을 두 손가락으…<br/>⚑nl_golem_met"]
  n1["what<br/>「대부계. 임대. 계약서 있음. 조용함.…"]
  n2["names<br/>「규칙에 없음.」 골렘은 벽에 붙은 네 …"]
  n3["book<br/>「제목.」"]
  n4["upstairs<br/>「이름의 책. 왕의 책. 위층. 열람 가…<br/>⚑nl_hint_book"]
  n5["card<br/>골렘이 카드를 들여다봅니다. 「반납일. …"]
  n6["margin<br/>골렘이 『계약법 총론』을 펼칩니다. 한 …"]
  n7(["evict<br/>쇠 발소리가 대부계로 들어갑니다. 「아,…<br/>⚑nl_evicted"])
  class n7 fin
  n8["again<br/>「정숙.」"]
  n9["fire0<br/>불씨를 꺼내기도 전에 골렘이 당신의 손을…"]
  n10(["fire<br/>「규칙 둘째 줄.」 골렘이 들고 있던 책…<br/>⚔ 전투"])
  class n10 fight
  n11(["after<br/>골렘이 『계약법 총론』의 여백을 아주 작…<br/>＋spell_scroll_heroes_feast<br/>⚑nl_bookmark"])
  class n11 fin
  n12(["after2<br/>「정숙.」 오늘은 조금 다정하게 들립니다…"])
  class n12 fin
  n13(["leave<br/>골렘은 다음 책을 집습니다."])
  class n13 fin
  n0 -->|"1. (속삭인다) 여기서 무슨 일이 벌…"| n1
  n0 -->|"2. 책을 찾고 있어요."| n3
  n0 -->|"3. (지나간다)"| n13
  n1 -->|"1. 그자는 사람들 이름을 빼앗고 있어…"| n2
  n1 -->|"2. 책을 찾고 있어요."| n3
  n2 -->|"🔒1. 그가 빌린 책이 연체됐어요."| n5
  n2 -->|"🔒2. 그가 책을 훼손했어요. 서명까지 …"| n6
  n2 -->|"3. (물러난다)"| n13
  n3 -->|"🔒1. 『계약법 총론』."| n5
  n3 -->|"2. 이름에 관한 책이요."| n4
  n3 -->|"3. (고개를 젓는다)"| n13
  n4 -->|"1. (고개를 끄덕인다)"| n13
  n5 -->|"🔒1. 그가 책을 훼손했어요. 서명까지 …"| n6
  n5 -->|"2. (물러난다)"| n13
  n6 -->|"1. 규칙 셋째 줄이요."| n7
  n6 -->|"2. …정숙."| n7
  n8 -->|"1. 책을 찾고 있어요."| n3
  n8 -->|"🔒2. 그가 책을 훼손했어요. 서명까지 …"| n6
  n8 -->|"3. 위에 이름의 책이 있죠?"| n4
  n8 -->|"4. (책장에 불을 붙인다)"| n9
  n8 -->|"5. (물러난다)"| n13
  n9 -->|"1. (정말로 불을 붙인다)"| n10
  n9 -->|"2. …장난이에요."| n13
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nl_golem.json:10` · 화자 사서

> 쇠로 된 거인이 책 한 권을 두 손가락으로 집어 제자리에 꽂습니다. 책장이 구겨지지 않습니다. 눈구멍의 불빛이 당신을 향합니다. 「[whisper]정숙.[/whisper]」

도착 효과: 깃발 켬: [`nl_golem_met`](../10_World_State_and_Flags/flags_klmn.md#nl_golem_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (속삭인다) 여기서 무슨 일이 벌어지는 거죠? | — | → [what](#node-what) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | [whisper]책을 찾고 있어요.[/whisper] | — | → [book](#node-book) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node what

`data/dialogues/nl_golem.json:11` · 화자 사서

> 「[whisper]대부계. 임대. 계약서 있음. 조용함.[/whisper]」 골렘이 잠깐 멈춥니다. 「[whisper]…아주 조용함.[/whisper]」 골렘이 책등을 쓰다듬습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [whisper]그자는 사람들 이름을 빼앗고 있어요.[/whisper] | — | → [names](#node-names) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | [whisper]책을 찾고 있어요.[/whisper] | — | → [book](#node-book) | 구현 완료 — 엔진 실행 | `11` |

### node names

`data/dialogues/nl_golem.json:12` · 화자 사서

> 「[whisper]규칙에 없음.[/whisper]」 골렘은 벽에 붙은 네 줄을 가리킵니다. 정숙. 불. 훼손. 연체. [drop]사람에 대한 규칙은 없습니다.[/drop]

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [whisper]그가 빌린 책이 연체됐어요.[/whisper] | `nl_card` | → [card](#node-card) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | [whisper]그가 책을 훼손했어요. 서명까지 했고요.[/whisper] | `nl_margin` 그리고 꺼짐(`nl_void`) 그리고 꺼짐(`dead_nl_belic`) | → [margin](#node-margin) | 구현 완료 — 엔진 실행 | `12` |
| 3 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node book

`data/dialogues/nl_golem.json:13` · 화자 사서

> 「[whisper]제목.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [whisper]『계약법 총론』.[/whisper] | `nl_card` | → [card](#node-card) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | [whisper]이름에 관한 책이요.[/whisper] | — | → [upstairs](#node-upstairs) | 구현 완료 — 엔진 실행 | `13` |
| 3 | (고개를 젓는다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node upstairs

`data/dialogues/nl_golem.json:14` · 화자 사서

> 「[whisper]이름의 책. 왕의 책. 위층. 열람 가능. 반출 금지.[/whisper]」 골렘이 천장을 가리킵니다. 「[whisper]마지막 장이 비었음. 훼손 아님. 확인함.[/whisper]」

도착 효과: 깃발 켬: [`nl_hint_book`](../10_World_State_and_Flags/flags_klmn.md#nl_hint_book)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node card

`data/dialogues/nl_golem.json:15` · 화자 사서

> 골렘이 카드를 들여다봅니다. 「[whisper]반납일. 큰 해넘이제 다음 날.[/whisper]」 천장을 봅니다. 위의 저녁을 봅니다. 「[whisper]…다음 날. 오지 않음. 연체 [b]아님.[/b][/whisper]」 어딘가에서 악마가 [grin]웃은 것 같습니다.[/grin]

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [whisper]그가 책을 훼손했어요. 서명까지 했고요.[/whisper] | `nl_margin` 그리고 꺼짐(`nl_void`) 그리고 꺼짐(`dead_nl_belic`) | → [margin](#node-margin) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `15` |
| 2 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |

### node margin

`data/dialogues/nl_golem.json:16` · 화자 사서

> 골렘이 『계약법 총론』을 펼칩니다. 한 장. 또 한 장. 붉은 글씨가 지날 때마다 눈의 불빛이 조금씩 밝아집니다. 마지막 장이 있던 자리에서, 손가락이 멎습니다. 「…[b]찢음.[/b]」 속삭임이 아닙니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 규칙 셋째 줄이요. | — | → [evict](#node-evict) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `16` |
| 2 | [whisper]…정숙.[/whisper] | — | → [evict](#node-evict) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `16` |

### node evict

`data/dialogues/nl_golem.json:17` · 화자 사서 · **대화 끝**

> 쇠 발소리가 대부계로 들어갑니다. 「아, 사서님. 무슨 일로—」 그리고 [shake]무언가 큰 것이 계단을 한 칸씩 끌려 올라가는 소리[/shake]가 납니다. 「약정서에 따르면! 제 임차권은! [shout]이건 부당한—[/shout]」 「[b]퇴실.[/b]」 문이 닫힙니다. 골렘이 돌아와 손을 텁니다. 「[whisper]정숙.[/whisper]」

도착 효과: 깃발 켬: [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) / 경험치 +300(맵별 배율 적용) / {"type": "favor", "who": "orso", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 2}"} / {"type": "favor", "who": "tis", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 2}"}

### node again

`data/dialogues/nl_golem.json:18` · 화자 사서

> 「[whisper]정숙.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [whisper]책을 찾고 있어요.[/whisper] | — | → [book](#node-book) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `18` |
| 2 | [whisper]그가 책을 훼손했어요. 서명까지 했고요.[/whisper] | `nl_margin` 그리고 꺼짐(`nl_void`) 그리고 꺼짐(`dead_nl_belic`) | → [margin](#node-margin) | 구현 완료 — 엔진 실행 | `18` |
| 3 | [whisper]위에 이름의 책이 있죠?[/whisper] | — | → [upstairs](#node-upstairs) | 구현 완료 — 엔진 실행 | `18` |
| 4 | (책장에 불을 붙인다) | — | → [fire0](#node-fire0) | 구현 완료 — 엔진 실행 | `18` |
| 5 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `18` |

### node fire0

`data/dialogues/nl_golem.json:19` · 화자 사서

> 불씨를 꺼내기도 전에 골렘이 당신의 손을 봅니다. 열람실이 아주 조용해집니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (정말로 불을 붙인다) | — | → [fire](#node-fire) | 구현 완료 — 엔진 실행 | `19` |
| 2 | [whisper]…장난이에요.[/whisper] | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `19` |

### node fire

`data/dialogues/nl_golem.json:20` · 화자 사서 · **대화 끝**

> 「규칙 둘째 줄.」 골렘이 들고 있던 책을 조심스럽게 내려놓습니다. 그다음에 칼날 팔을 폅니다.

도착 효과: **전투 시작/적대**: 사서와 그 세력

### node after

`data/dialogues/nl_golem.json:21` · 화자 사서 · **대화 끝**

> 골렘이 『계약법 총론』의 여백을 아주 작은 지우개로 문지르고 있습니다. 당신을 보고 멈추더니, 책갈피처럼 접힌 두루마리를 하나 내밉니다. 「[whisper]우수 이용자.[/whisper]」

도착 효과: 아이템 얻음: [주문 두루마리: 영웅의 연회](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_heroes_feast) ×1 / 깃발 켬: [`nl_bookmark`](../10_World_State_and_Flags/flags_klmn.md#nl_bookmark)

### node after2

`data/dialogues/nl_golem.json:22` · 화자 사서 · **대화 끝**

> 「[whisper]정숙.[/whisper]」 오늘은 [smile]조금 다정하게[/smile] 들립니다.

### node leave

`data/dialogues/nl_golem.json:23` · 화자 사서 · **대화 끝**

> 골렘은 다음 책을 집습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [evict](#node-evict) | again「그가 책을 훼손했어요. 서명까지 했고요.」 → margin「규칙 셋째 줄이요.」 | 깃발 켬: [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted)<br>경험치 +300(맵별 배율 적용)<br>{"type": "favor", "who": "orso", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 2}"}<br>{"type": "favor", "who": "tis", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 2}"} |
| [fire](#node-fire) ⚔ | again「(책장에 불을 붙인다)」 → fire0「(정말로 불을 붙인다)」 | **전투 시작/적대**: 사서와 그 세력 |
| [after](#node-after) | 바로 | 아이템 얻음: [주문 두루마리: 영웅의 연회](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_heroes_feast) ×1<br>깃발 켬: [`nl_bookmark`](../10_World_State_and_Flags/flags_klmn.md#nl_bookmark) |
| [after2](#node-after2) | 바로 | 변화 없음 |
| [leave](#node-leave) | again「(물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nl_golem_met`](../10_World_State_and_Flags/flags_klmn.md#nl_golem_met) | 이 대화 안에서만 쓰임 |
| [`nl_hint_book`](../10_World_State_and_Flags/flags_klmn.md#nl_hint_book) | ⚠ 쓰는 곳 없음 |
| [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) | 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 gone<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_evicted (완료)<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_stolen (완료)(꺼져 있어야 함)<br>에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함) |
| [`nl_bookmark`](../10_World_State_and_Flags/flags_klmn.md#nl_bookmark) | 에필로그 `byroads/nl_patron` — 에필로그 장면 |
