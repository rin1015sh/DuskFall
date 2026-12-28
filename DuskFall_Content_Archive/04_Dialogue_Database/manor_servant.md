# manor_servant — 넬

| 항목 | 내용 |
|---|---|
| 화자 | 넬 / Nell |
| 인물 | [넬](../03_NPC_Database/vartan_march__manor_nell.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 14(조건 0, 판정 4) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 0/9 방문 |
| 원본 | `data/dialogues/manor_servant.json` |
| 기획 메모(원본 note_ko) | [1-17] 바르탄 장원 하인 문. 말이 통하면 vm_servant_let_in(맵 flag_effects가 servant_door를 연다), 자루를 날라 주면 vm_apron(장원 무단 침입 허락). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [넬](../03_NPC_Database/vartan_march__manor_nell.md)에게 말 걸기(칸 48,35) | 조건 없음(항상) | `data/maps/vartan_march.json:105` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `vm_apron` | [apron_again](#node-apron_again) | `data/dialogues/manor_servant.json:12` |
| 2 | `vm_servant_let_in` | [open_again](#node-open_again) | `data/dialogues/manor_servant.json:18` |
| 3 | `vm_servant_shut` | [shut](#node-shut) | `data/dialogues/manor_servant.json:24` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/manor_servant.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" vm_apron "| n8
  S -->|" vm_servant_let_in "| n7
  S -->|" vm_servant_shut "| n6
  n0["greet<br/>주방 하인이 밀가루 자루 셋을 문 앞에 …"]
  n1["flour<br/>넬이 문 쪽을 한 번 돌아봅니다. 「사흘…"]
  n2["let_in<br/>넬이 앞치마에서 열쇠를 꺼내 자물쇠를 풉…<br/>⚑vm_servant_let_in"]
  n3["carried<br/>자루 셋이 한 번에 들립니다. 넬이 입을…<br/>⚑vm_servant_let_in<br/>⚑vm_apron"]
  n4["spilled<br/>자루 귀퉁이가 터져 밀가루가 바지로 쏟아…<br/>⚑vm_servant_shut"]
  n5["no<br/>「그런 손님이 오시면 부엌이 제일 먼저 …<br/>⚑vm_servant_shut"]
  n6["shut<br/>「저 아무 말도 안 할 테니까, 자물쇠에…"]
  n7["open_again<br/>「문 열려 있어요. 빨리요.」"]
  n8["apron_again<br/>「앞치마 끈, 뒤에서 매야죠. 앞에서 매…"]
  n0 -->|"1. 성공: 영주님이 부르셨어. 정문으로 오지…  기만 매력 DC 15 "| n2
  n0 -.->|"1. 실패: 영주님이 부르셨어. 정문으로 오지…"| n5
  n0 -->|"2. 성공: 혼자 셋을 나르라고 했어? 우리가…  운동 근력 DC 10 "| n3
  n0 -.->|"2. 실패: 혼자 셋을 나르라고 했어? 우리가…"| n4
  n0 -->|"3. 이만한 밀가루면 아래 캠프가 이틀…"| n1
  n1 -->|"1. 성공: 밧줄에 묶인 사람들을 풀어 주려고…  설득 매력 DC 10 "| n2
  n1 -.->|"1. 실패: 밧줄에 묶인 사람들을 풀어 주려고…"| n5
  n1 -->|"2. 성공: 그럼 자루부터 나르자.  운동 근력 DC 10 "| n3
  n1 -.->|"2. 실패: 그럼 자루부터 나르자."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/manor_servant.json:32` · 화자 넬

> 주방 하인이 밀가루 자루 셋을 문 앞에 쌓아 놓고 허리를 두드리고 있습니다. 「정문은 저쪽 돌아서요. 여긴 자루만 들어가는 문이에요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 영주님이 부르셨어. 정문으로 오지 말라던데. | 🎲 기만(매력) DC 15 | 성공 → [let_in](#node-let_in)<br>실패 → [no](#node-no) | 구현 완료 — 엔진 실행 | `39` |
| 2 | 혼자 셋을 나르라고 했어? 우리가 들어 줄게. | 🎲 운동(근력) DC 10 | 성공 → [carried](#node-carried)<br>실패 → [spilled](#node-spilled) | 구현 완료 — 엔진 실행 | `52` |
| 3 | 이만한 밀가루면 아래 캠프가 이틀은 먹겠는데. | — | → [flour](#node-flour) | 구현 완료 — 엔진 실행 | `65` |
| 4 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `72` |

### node flour

`data/dialogues/manor_servant.json:85` · 화자 넬

> 넬이 문 쪽을 한 번 돌아봅니다. 「사흘이에요. 제가 세어 봤어요. 위에서는 버리라고 하는 껍질도 제가 밤에 갖다 줘요. 들키면 저도 그 밧줄에 묶이겠죠.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 밧줄에 묶인 사람들을 풀어 주려고 왔어. 안에 볼 게 있어. | 🎲 설득(매력) DC 10 | 성공 → [let_in](#node-let_in)<br>실패 → [no](#node-no) | 구현 완료 — 엔진 실행 | `92` |
| 2 | 그럼 자루부터 나르자. | 🎲 운동(근력) DC 10 | 성공 → [carried](#node-carried)<br>실패 → [spilled](#node-spilled) | 구현 완료 — 엔진 실행 | `105` |
| 3 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `118` |

### node let_in

`data/dialogues/manor_servant.json:131` · 화자 넬

> 넬이 앞치마에서 열쇠를 꺼내 자물쇠를 풉니다. 「복도에서 누가 물으면 저는 못 본 거예요. 서고는 북쪽 끝 방이고요.」

도착 효과: 깃발 켬: [`vm_servant_let_in`](../10_World_State_and_Flags/flags_stuv.md#vm_servant_let_in) / 경험치 +40(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `148` |

### node carried

`data/dialogues/manor_servant.json:161` · 화자 넬

> 자루 셋이 한 번에 들립니다. 넬이 입을 벌리고 보다가, 문을 열고 못에 걸린 앞치마를 던져 줍니다. 「이거 둘러요. 자루 멘 사람 얼굴은 아무도 안 봐요. 제가 삼 년째 그래요.」

도착 효과: 깃발 켬: [`vm_servant_let_in`](../10_World_State_and_Flags/flags_stuv.md#vm_servant_let_in) / 깃발 켬: [`vm_apron`](../10_World_State_and_Flags/flags_stuv.md#vm_apron) / 경험치 +40(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (앞치마를 두른다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `182` |

### node spilled

`data/dialogues/manor_servant.json:195` · 화자 넬

> 자루 귀퉁이가 터져 밀가루가 바지로 쏟아집니다. 넬이 한숨을 쉬고 빗자루를 듭니다. 「마음은 받을게요. 문은 못 열어요. 이거 쓸어 담는 동안 누가 나오면 저 큰일 나요.」

도착 효과: 깃발 켬: [`vm_servant_shut`](../10_World_State_and_Flags/flags_stuv.md#vm_servant_shut)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 미안해. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `208` |

### node no

`data/dialogues/manor_servant.json:221` · 화자 넬

> 「그런 손님이 오시면 부엌이 제일 먼저 알아요. 고기를 꺼내야 하니까.」 넬이 문에 등을 기댑니다.

도착 효과: 깃발 켬: [`vm_servant_shut`](../10_World_State_and_Flags/flags_stuv.md#vm_servant_shut)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `234` |

### node shut

`data/dialogues/manor_servant.json:247` · 화자 넬

> 「저 아무 말도 안 할 테니까, 자물쇠에 무슨 일이 생겨도 저는 몰라요. 지금은 콩을 까야 해서요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `254` |

### node open_again

`data/dialogues/manor_servant.json:267` · 화자 넬

> 「문 열려 있어요. 빨리요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `274` |

### node apron_again

`data/dialogues/manor_servant.json:287` · 화자 넬

> 「앞치마 끈, 뒤에서 매야죠. 앞에서 매면 딱 봐도 손님이에요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (끈을 고쳐 맨다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `294` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`vm_servant_let_in`](../10_World_State_and_Flags/flags_stuv.md#vm_servant_let_in) | [바르탄 영지](../02_World_and_Maps/vartan_march.md) 맵 변화 `vm_servant_let_in` — 맵 변화: mark, unlock |
| [`vm_apron`](../10_World_State_and_Flags/flags_stuv.md#vm_apron) | [바르탄 영지](../02_World_and_Maps/vartan_march.md) 출입 제한 구역 `manor` — 출입 허락 조건 |
| [`vm_servant_shut`](../10_World_State_and_Flags/flags_stuv.md#vm_servant_shut) | 이 대화 안에서만 쓰임 |
