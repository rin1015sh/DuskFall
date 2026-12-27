# nl_cornel — 이름 없는 남자

| 항목 | 내용 |
|---|---|
| 화자 | 이름 없는 남자 / A Man with No Name |
| 인물 | [이름 없는 남자](../03_NPC_Database/nl_cornel.md) |
| 상태 | **구현 완료** |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 태도 | indifferent |
| 규모 | 노드 13 · 선택지 16(조건 2, 판정 3) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 16/16 실행, 줄거리 시뮬레이션이 노드 9/13 방문 |
| 원본 | `data/dialogues/nl_cornel.json` |
| 기획 메모(원본 note_ko) | 이름의 서고 — 죄를 잊으려고 이름을 판 왕의 서기. 되찾을지 말지 고르게 돕는다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 남자](../03_NPC_Database/nl_cornel.md)에게 말 걸기(칸 8,26) | 꺼짐(`dead_nl_cornel`) | `data/maps/name_library.json:21` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nl_cornel_named` | [named2](#node-named2) | `data/dialogues/nl_cornel.json:5` |
| 2 | `nl_cornel_free` | [free2](#node-free2) | `data/dialogues/nl_cornel.json:5` |
| 3 | `nl_names_free` | [choose](#node-choose) | `data/dialogues/nl_cornel.json:5` |
| 4 | `nl_cornel_met` | [again](#node-again) | `data/dialogues/nl_cornel.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nl_cornel.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nl_cornel_named "| n10
  S -->|" nl_cornel_free "| n11
  S -->|" nl_names_free "| n6
  S -->|" nl_cornel_met "| n5
  n0["greet<br/>남자는 번호표가 없습니다. 「나는 기다리…<br/>⚑nl_cornel_met"]
  n1["no<br/>「전혀.」 대답이 너무 빠릅니다. 남자의…"]
  n2["what<br/>「모르오. 그게 이 거래의 좋은 점이지.…"]
  n3["what2<br/>「…종이요. 종이를 태웠소. 그것만 남아…<br/>⚑nl_cornel_told"]
  n4(["verdict<br/>남자는 대답하지 않습니다. 숨소리만 조금…"])
  class n4 fin
  n5["again<br/>「아직 쉬는 중이오.」 남자는 검댕 묻은…"]
  n6["choose<br/>이름들이 모두 천장으로 돌아갔는데 병 하…<br/>⚑nl_cornel_met"]
  n7["own<br/>남자는 오래 봅니다. 「내가 정하는 게 …"]
  n8(["take<br/>「코넬.」 남자가 제 이름을 듣습니다. …<br/>⚑nl_cornel_named"])
  class n8 fin
  n9(["free<br/>「…그래도 된다고.」 남자가 숨을 내쉽니…<br/>⚑nl_cornel_free"])
  class n9 fin
  n10(["named2<br/>코넬이 바닥에 엎드려 쓰고 있습니다. 종…"])
  class n10 fin
  n11(["free2<br/>「혹시 우리 아는 사이요?」 남자가 즐거…"])
  class n11 fin
  n12(["leave<br/>남자는 눈을 감습니다. 자는 것은 아닙니…"])
  class n12 fin
  n0 -->|"1. 이름을 되찾고 싶지 않아요?"| n1
  n0 -->|"2. 무엇에서 쉬는데요?"| n2
  n0 -->|"3. (지나간다)"| n12
  n1 -->|"1. 무엇에서 쉬는데요?"| n2
  n1 -->|"2. 성공: (손끝의 검댕을 본다)  통찰 지혜 DC 14 "| n3
  n1 -.->|"2. 실패: (손끝의 검댕을 본다)"| n12
  n2 -->|"1. 성공: (손끝의 검댕을 본다)  통찰 지혜 DC 14 "| n3
  n2 -.->|"1. 실패: (손끝의 검댕을 본다)"| n12
  n2 -->|"2. 푹 쉬어요."| n12
  n3 -->|"🔒1. 판결문이었을 거예요. 왕이 재판을…"| n4
  n3 -->|"2. 잊고 싶으면 잊어도 돼요."| n12
  n3 -->|"3. 중요한 거였으면 누군가 기억해야죠…"| n4
  n5 -->|"🔒1. 성공: (손끝의 검댕을 본다)  통찰 지혜 DC 14 "| n3
  n5 -.->|"🔒1. 실패: (손끝의 검댕을 본다)"| n12
  n5 -->|"2. 푹 쉬어요."| n12
  n6 -->|"1. 그 이름으로 할 일이 남았어요."| n8
  n6 -->|"2. 두고 가도 돼요."| n9
  n6 -->|"3. 당신이 정해요."| n7
  n7 -->|"1. (기다린다)"| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nl_cornel.json:10` · 화자 이름 없는 남자

> 남자는 번호표가 없습니다. 「나는 기다리는 게 아니라 [slow]쉬는 거요.[/slow] 이름이 없으니까 아무도 나를 안 찾소. 이렇게 편한 걸 왜 진작 몰랐을까.」

도착 효과: 깃발 켬: [`nl_cornel_met`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이름을 되찾고 싶지 않아요? | — | → [no](#node-no) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 무엇에서 쉬는데요? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node no

`data/dialogues/nl_cornel.json:11` · 화자 이름 없는 남자

> 「전혀.」 대답이 너무 빠릅니다. 남자의 손끝에 지워지지 않는 검댕이 묻어 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무엇에서 쉬는데요? | — | → [what](#node-what) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | (손끝의 검댕을 본다) | 🎲 통찰(지혜) DC 14 | 성공 → [what2](#node-what2)<br>실패 → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node what

`data/dialogues/nl_cornel.json:12` · 화자 이름 없는 남자

> 「모르오. 그게 이 거래의 좋은 점이지. [smile]잊었다는 것도 거의 잊었소.[/smile]」 남자는 웃다가, 자기 손을 보고 웃음을 그칩니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손끝의 검댕을 본다) | 🎲 통찰(지혜) DC 14 | 성공 → [what2](#node-what2)<br>실패 → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `12` |
| 2 | 푹 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node what2

`data/dialogues/nl_cornel.json:13` · 화자 이름 없는 남자

> 「…종이요. 종이를 태웠소. 그것만 남아 있소.」 남자가 손을 비빕니다. 「누가 나한테 태우라고 했고, 나는 태웠소. [drop]거기 뭐가 적혀 있었는지는, 이름하고 같이 두고 왔소.[/drop]」

도착 효과: 깃발 켬: [`nl_cornel_told`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_told)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 판결문이었을 거예요. 왕이 재판을 받을 뻔한 적이 있어요. | (`lg_half` 또는 `lg_seal` 또는 `lg_judge_free`) | → [verdict](#node-verdict) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `13` |
| 2 | 잊고 싶으면 잊어도 돼요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 중요한 거였으면 누군가 기억해야죠. | — | → [verdict](#node-verdict) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `13` |

### node verdict

`data/dialogues/nl_cornel.json:14` · 화자 이름 없는 남자 · **대화 끝**

> 남자는 대답하지 않습니다. 숨소리만 조금 달라졌습니다. 「…내 이름을 찾게 되거든, 나한테 먼저 물어보시오. 주기 전에.」

### node again

`data/dialogues/nl_cornel.json:15` · 화자 이름 없는 남자

> 「아직 쉬는 중이오.」 남자는 검댕 묻은 손을 소매 속에 감춥니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손끝의 검댕을 본다) | 꺼짐(`nl_cornel_told`)<br>🎲 통찰(지혜) DC 14 | 성공 → [what2](#node-what2)<br>실패 → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 푹 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node choose

`data/dialogues/nl_cornel.json:16` · 화자 이름 없는 남자

> 이름들이 모두 천장으로 돌아갔는데 병 하나만 남아 남자의 무릎 앞에 떠 있습니다. 남자는 받지도 밀지도 않습니다. 「물어보러 왔소? 그럼 물어보시오.」

도착 효과: 깃발 켬: [`nl_cornel_met`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 이름으로 할 일이 남았어요. | — | → [take](#node-take) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 두고 가도 돼요. | — | → [free](#node-free) | 구현 완료 — 엔진 실행 | `16` |
| 3 | 당신이 정해요. | — | → [own](#node-own) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |

### node own

`data/dialogues/nl_cornel.json:17` · 화자 이름 없는 남자

> 남자는 오래 봅니다. 「[tired]내가 정하는 게 제일 무거운데.[/tired]」 그리고 손을 뻗습니다. 검댕 묻은 쪽입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (기다린다) | — | → [take](#node-take) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `17` |

### node take

`data/dialogues/nl_cornel.json:18` · 화자 이름 없는 남자 · **대화 끝**

> 「[drop]코넬.[/drop]」 남자가 제 이름을 듣습니다. 얼굴이 단번에 열다섯 해를 먹습니다. 「…'왕은 백성의 끝을 세금이라 부를 수 없다.' 그렇게 시작했소. [slow]전부 기억나오.[/slow] 종이 좀 주시오. 태운 만큼 써야겠소.」

도착 효과: 깃발 켬: [`nl_cornel_named`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_named) / 경험치 +125(맵별 배율 적용) / {"type": "favor", "who": "isern", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 2}"}

### node free

`data/dialogues/nl_cornel.json:19` · 화자 이름 없는 남자 · **대화 끝**

> 「…그래도 된다고.」 남자가 숨을 내쉽니다. 이름은 불꽃처럼 한 번 흔들리고 꺼집니다. 남자는 일어나, 어디로 갈지 정하지 않은 사람의 걸음으로 계단을 봅니다. 「처음 뵙겠소.」

도착 효과: 깃발 켬: [`nl_cornel_free`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_free) / 경험치 +75(맵별 배율 적용)

### node named2

`data/dialogues/nl_cornel.json:20` · 화자 이름 없는 남자 · **대화 끝**

> 코넬이 바닥에 엎드려 쓰고 있습니다. 종이가 벌써 무릎 높이입니다. 「말 걸지 마시오. 지금 [b]둘째 문단[/b]이오.」

### node free2

`data/dialogues/nl_cornel.json:21` · 화자 이름 없는 남자 · **대화 끝**

> 「혹시 우리 아는 사이요?」 남자가 [smile]즐거운 듯이[/smile] 묻습니다. 대답은 기다리지 않습니다.

### node leave

`data/dialogues/nl_cornel.json:22` · 화자 이름 없는 남자 · **대화 끝**

> 남자는 눈을 감습니다. 자는 것은 아닙니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [verdict](#node-verdict) | again「(손끝의 검댕을 본다)」(성공) → what2「판결문이었을 거예요. 왕이 재판을 받을 뻔한 적…」 | 변화 없음 |
| [take](#node-take) | choose「그 이름으로 할 일이 남았어요.」 | 깃발 켬: [`nl_cornel_named`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_named)<br>경험치 +125(맵별 배율 적용)<br>{"type": "favor", "who": "isern", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 2}"} |
| [free](#node-free) | choose「두고 가도 돼요.」 | 깃발 켬: [`nl_cornel_free`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_free)<br>경험치 +75(맵별 배율 적용) |
| [named2](#node-named2) | 바로 | 변화 없음 |
| [free2](#node-free2) | 바로 | 변화 없음 |
| [leave](#node-leave) | again「(손끝의 검댕을 본다)」(실패) | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nl_cornel_met`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_met) | 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 시작<br>퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 met |
| [`nl_cornel_told`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_told) | 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 told |
| [`nl_cornel_named`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_named) | 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 named (완료)<br>에필로그 `byroads/nl_verdict` — 에필로그 장면 |
| [`nl_cornel_free`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_free) | 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 unnamed (완료) |
