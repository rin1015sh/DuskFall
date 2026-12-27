# orso_toll — 페란

| 항목 | 내용 |
|---|---|
| 화자 | 페란 / Peran |
| 인물 | [페란](../03_NPC_Database/feran.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 6(조건 1, 판정 1) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 5/8 방문 |
| 원본 | `data/dialogues/orso_toll.json` |
| 기획 메모(원본 note_ko) | [C-오르소-2] 호박 평원 동쪽. 3년 전 오르소가 반지를 턴 굳은 여인과, 아내를 찾아 들어온 남편 페란(늘어짐). 고백(orso_confessed)·거짓말(orso_lied)·돈(orso_paid_off). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [페란](../03_NPC_Database/feran.md)에게 말 걸기(칸 129,63) | 조건 없음(항상) | `data/maps/amber_fields.json:1236` |
| 구역 진입: [호박 평원](../02_World_and_Maps/amber_fields.md) 구역 「feran」(`feran`) · 필요한 인물 `feran` | [동행: orso] | `data/dialogues/orso_toll.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`orso_paid_off` 또는 `orso_confessed` 또는 `orso_lied`) | [settled](#node-settled) | `data/dialogues/orso_toll.json:20` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/orso_toll.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( orso_paid_off  또는  orso_confessed  또는 …"| n7
  n0["greet<br/>굳은 여인 곁에 한 남자가 있습니다. 여…"]
  n1["orso<br/>오르소가 당신에게만 들리게 목소리를 낮춥…"]
  n2(["confessed<br/>오르소: 「내가 가져갔어. 칼레단 갈 여…<br/>⚑orso_confessed"])
  class n2 fin
  n3["caught<br/>남자가 고개를 젓습니다. 「반음 낮은 줄…"]
  n4(["lied<br/>페란은 당신이 아니라 오르소의 입을 보고…<br/>⚑orso_lied"])
  class n4 fin
  n5(["paid<br/>페란이 금화를 받아 아내의 굳은 손에 쥐…<br/>⚑orso_paid_off<br/>금화-100"])
  class n5 fin
  n6(["leave<br/>남자는 대답 없이 아내의 손가락을 계속 …"])
  class n6 fin
  n7(["settled<br/>페란은 아내의 손가락을 감싸 쥔 채 당신…"])
  class n7 fin
  n0 -->|"🔒1. (오르소가 숨을 멈춘다)"| n1
  n0 -->|"2. 아내분 일은 유감이에요."| n6
  n1 -->|"1. 사실대로 말해, 오르소."| n2
  n1 -->|"2. 성공: 세상에 가수가 한둘이에요? 다른 …  기만 매력 DC 15 "| n4
  n1 -.->|"2. 실패: 세상에 가수가 한둘이에요? 다른 …"| n3
  n1 -->|"3. 보상할게요. 금화 100닢이에요."| n5
  n3 -->|"1. 사실대로 말해, 오르소."| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/orso_toll.json:29` · 화자 페란

> 굳은 여인 곁에 한 남자가 있습니다. 여인의 맨손가락을 감싸 쥐고 있는데, 움직임이 이상하리만치 느립니다. 그 고개가 천천히 오르소 쪽으로 돕니다. 「[stern][slow]…그 노래.[/slow] 3년 전에 들었소. 아내가 굳은 걸 알고 쫓아 들어왔더니 손에 반지가 없었지. 누가 노래를 부르며 가져갔다고, 들판의 아이가 말해 줬소.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (오르소가 숨을 멈춘다) | [동행: orso] | → [orso](#node-orso) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `36` |
| 2 | 아내분 일은 유감이에요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `46` |

### node orso

`data/dialogues/orso_toll.json:56` · 화자 페란

> 오르소가 당신에게만 들리게 목소리를 낮춥니다. 오르소: 「[sad][whisper]…입장료였어. 내가 그렇게 불렀지. 노래 한 곡에 반지 하나.[/whisper][/sad]」 늘 하던 대로 웃어 보이려는데, 이번에는 입꼬리가 따라 주지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사실대로 말해, 오르소. | — | → [confessed](#node-confessed) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `63` |
| 2 | 세상에 가수가 한둘이에요? 다른 사람이었겠죠. | 🎲 기만(매력) DC 15 | 성공 → [lied](#node-lied)<br>실패 → [caught](#node-caught) | 구현 완료 — 엔진 실행 | `72` |
| 3 | 보상할게요. 금화 100닢이에요. | 금화 100 필요 | → [paid](#node-paid) | 구현 완료 — 엔진 실행 | `87` |

### node confessed

`data/dialogues/orso_toll.json:98` · 화자 페란 · **대화 끝**

> 오르소: 「[sad][drop]내가 가져갔어.[/drop] 칼레단 갈 여비로 팔아서, 이제 없어.[/sad]」 오르소가 목에서 은방울 목걸이를 풀어 내밉니다. 오르소: 「[sad]이건 우리 엄마가 준 거야. 반지값은 못 돼. 그래도 받아.[/sad]」 페란은 방울을 손바닥에 올려놓고 들여다봅니다. 「[tired]…돌려받을 것은 반지가 아니었소. 이 사람이 깨어날 때 누가 곁에 있느냐지. 가시오.[/tired]」

도착 효과: 깃발 켬: [`orso_confessed`](../10_World_State_and_Flags/flags_opqr.md#orso_confessed) / 경험치 +200(맵별 배율 적용)

### node caught

`data/dialogues/orso_toll.json:116` · 화자 페란

> 남자가 고개를 젓습니다. 「[calm]반음 낮은 줄까지, 아이가 흉내 낸 그대로요. 당신 어머니는 아시오? [shake]아들이 산 사람 손에서 반지를 빼 먹고사는 걸.[/shake][/calm]」 어머니 이야기가 나오자 오르소의 얼굴에서 웃음이 사라집니다. 무슨 말이든 농담으로 받던 사람이 이번에는 대꾸를 못 합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사실대로 말해, 오르소. | — | → [confessed](#node-confessed) | 구현 완료 — 엔진 실행 | `116` |

### node lied

`data/dialogues/orso_toll.json:117` · 화자 페란 · **대화 끝**

> 페란은 당신이 아니라 오르소의 입을 보고 있습니다. 「[stern]…그렇소? 그럼 그 가수를 만나거든 전해 주시오. [slow]노래는 좋았다고.[/slow][/stern]」 한마디쯤 받아칠 만한데, 오르소는 대답할 때를 놓치고 맙니다.

도착 효과: 깃발 켬: [`orso_lied`](../10_World_State_and_Flags/flags_opqr.md#orso_lied)

### node paid

`data/dialogues/orso_toll.json:131` · 화자 페란 · **대화 끝**

> 페란이 금화를 받아 아내의 굳은 손에 쥐여 줍니다. 굳은 손가락은 금화를 문 채 그대로 멈춥니다. 「깨어나면 반지를 사 주겠소. …그때까지는 이 사람이 들고 있겠지.」

도착 효과: 깃발 켬: [`orso_paid_off`](../10_World_State_and_Flags/flags_opqr.md#orso_paid_off) / 금화 -100

### node leave

`data/dialogues/orso_toll.json:149` · 화자 페란 · **대화 끝**

> 남자는 대답 없이 아내의 손가락을 계속 감싸 쥐고 있습니다.

### node settled

`data/dialogues/orso_toll.json:157` · 화자 페란 · **대화 끝**

> 페란은 아내의 손가락을 감싸 쥔 채 당신을 돌아보지 않습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [confessed](#node-confessed) | greet「(오르소가 숨을 멈춘다)」 → orso「사실대로 말해, 오르소.」 | 깃발 켬: [`orso_confessed`](../10_World_State_and_Flags/flags_opqr.md#orso_confessed)<br>경험치 +200(맵별 배율 적용) |
| [lied](#node-lied) | greet「(오르소가 숨을 멈춘다)」 → orso「세상에 가수가 한둘이에요? 다른 사람이었겠죠.」(성공) | 깃발 켬: [`orso_lied`](../10_World_State_and_Flags/flags_opqr.md#orso_lied) |
| [paid](#node-paid) | greet「(오르소가 숨을 멈춘다)」 → orso「보상할게요. 금화 100닢이에요.」 | 깃발 켬: [`orso_paid_off`](../10_World_State_and_Flags/flags_opqr.md#orso_paid_off)<br>금화 -100 |
| [leave](#node-leave) | greet「아내분 일은 유감이에요.」 | 변화 없음 |
| [settled](#node-settled) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`orso_confessed`](../10_World_State_and_Flags/flags_opqr.md#orso_confessed) | 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건<br>대화 [camp_orso_act2/greet](../04_Dialogue_Database/camp_orso_act2.md#node-greet) 선택지 2 — 선택지 조건<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 confessed<br>에필로그 `orso/orso_5` — 에필로그 장면<br>동료끼리의 말 `banter_silver_bell` — 동료끼리의 말 |
| [`orso_lied`](../10_World_State_and_Flags/flags_opqr.md#orso_lied) | 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건<br>대화 [camp_orso_act2/greet](../04_Dialogue_Database/camp_orso_act2.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 lied |
| [`orso_paid_off`](../10_World_State_and_Flags/flags_opqr.md#orso_paid_off) | 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건<br>대화 [camp_orso_act2/greet](../04_Dialogue_Database/camp_orso_act2.md#node-greet) 선택지 4 — 선택지 조건<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 paid |
