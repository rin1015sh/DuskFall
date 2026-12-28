# gs_golem — 하나 더

| 항목 | 내용 |
|---|---|
| 화자 | 하나 더 / One More |
| 인물 | [하나 더](../03_NPC_Database/gs_golem.md) |
| 상태 | **구현 완료** |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 태도 | indifferent |
| 규모 | 노드 11 · 선택지 19(조건 4, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 19/19 실행, 줄거리 시뮬레이션이 노드 10/11 방문 |
| 원본 | `data/dialogues/gs_golem.json` |
| 기획 메모(원본 note_ko) | 거인의 돌계단 — 들은 말을 글자 그대로만 하는 돌 골렘. '아래부터, 빈자리부터'가 옳은 명령이다. 베스나가 허락해야(또는 없어야) 세 단이 남는다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)에게 말 걸기(칸 23,40) | 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`) | `data/maps/giant_stair.json:98` |
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)에게 말 걸기(칸 37,30) | `gs_laid` 그리고 꺼짐(`dead_gs_golem`) | `data/maps/giant_stair.json:110` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `gs_laid` | [done](#node-done) | `data/dialogues/gs_golem.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gs_golem.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" gs_laid "| n9
  n0["greet<br/>돌로 된 일꾼이 돌을 안고 서 있습니다.…<br/>⚑gs_golem_met"]
  n1["who<br/>「하나 더.」 골렘이 고개를 끄덕입니다.…"]
  n2["order<br/>골렘이 돌을 내려놓고 귀가 있을 자리를 …"]
  n3["top<br/>골렘이 달려가 부서진 단 맨 위에 돌을 …"]
  n4["clear<br/>골렘이 부서진 돌을 나릅니다. 깨진 기둥…"]
  n5["help<br/>골렘이 넷째 단으로 가서 보룬을 번쩍 들…"]
  n6["right<br/>골렘의 눈빛이 환해집니다. 열다섯 해 동…"]
  n7(["laid0<br/>첫 단. 둘째 단. 셋째 단. 돌이 반듯…<br/>⚑gs_hands_seen"])
  class n7 fin
  n8(["laid<br/>첫 단. 둘째 단. 셋째 단. 골렘이 마…<br/>⚑gs_laid"])
  class n8 fin
  n9(["done<br/>골렘이 빈손으로 해를 보고 서 있습니다.…"])
  class n9 fin
  n10(["leave<br/>「하나 더.」 골렘이 돌을 고쳐 안습니다…"])
  class n10 fin
  n0 -->|"1. 보룬이 시킨 일이야?"| n1
  n0 -->|"2. (명령을 내린다)"| n2
  n0 -->|"3. 아니야. 계속해."| n10
  n1 -->|"1. (명령을 내린다)"| n2
  n1 -->|"2. 그래, 하나 더."| n10
  n2 -->|"1. 부서진 단 위에 하나 더 올려."| n3
  n2 -->|"2. 부서진 것을 전부 치워."| n4
  n2 -->|"3. 보룬을 도와줘."| n5
  n2 -->|"🔒4. 아래부터, 빈자리부터 채워."| n6
  n2 -->|"🔒5. 성공: (돌장이라면 뭐라고 할지 생각한다…  조사 지능 DC 15 "| n6
  n2 -.->|"🔒5. 실패: (돌장이라면 뭐라고 할지 생각한다…"| n3
  n2 -->|"6. (그만둔다)"| n10
  n3 -->|"1. 다시 말할게."| n2
  n3 -->|"2. (그만둔다)"| n10
  n4 -->|"1. 안 부서졌어! 다시 말할게."| n2
  n4 -->|"2. (그만둔다)"| n10
  n5 -->|"1. 다시 말할게."| n2
  n5 -->|"2. (그만둔다)"| n10
  n6 -->|"🔒1. (지켜본다)"| n8
  n6 -->|"🔒2. (지켜본다)"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gs_golem.json:10` · 화자 하나 더

> 돌로 된 일꾼이 돌을 안고 서 있습니다. 눈빛이 당신을 향합니다. 「[slow]하나 더?[/slow]」

도착 효과: 깃발 켬: [`gs_golem_met`](../10_World_State_and_Flags/flags_ghij.md#gs_golem_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 보룬이 시킨 일이야? | — | → [who](#node-who) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | (명령을 내린다) | — | → [order](#node-order) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 아니야. 계속해. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node who

`data/dialogues/gs_golem.json:11` · 화자 하나 더

> 「하나 더.」 골렘이 고개를 끄덕입니다. 그러고는 돌을 내려다봅니다. 품에 안은 돌에 작은 얼굴이 새겨져 있습니다. 심심했던 모양입니다. 「…하나 더.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (명령을 내린다) | — | → [order](#node-order) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 그래, 하나 더. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node order

`data/dialogues/gs_golem.json:12` · 화자 하나 더

> 골렘이 돌을 내려놓고 귀가 있을 자리를 당신 쪽으로 기울입니다. 한 마디도 놓치지 않을 기세입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 부서진 단 위에 하나 더 올려. | — | → [top](#node-top) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `12` |
| 2 | 부서진 것을 전부 치워. | — | → [clear](#node-clear) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 3 | 보룬을 도와줘. | — | → [help](#node-help) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 4 | 아래부터, 빈자리부터 채워. | (`gs_order` 또는 `gs_borun_knows`) | → [right](#node-right) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `12` |
| 5 | (돌장이라면 뭐라고 할지 생각한다) | 꺼짐(`gs_order`) 그리고 꺼짐(`gs_borun_knows`)<br>🎲 조사(지능) DC 15 | 성공 → [right](#node-right)<br>실패 → [top](#node-top) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `12` |
| 6 | (그만둔다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node top

`data/dialogues/gs_golem.json:13` · 화자 하나 더

> 골렘이 달려가 부서진 단 [b]맨 위[/b]에 돌을 올립니다. 돌은 삐뚤어진 자리에서 잠깐 버티다가 굴러떨어집니다. 골렘이 그것을 주워 옵니다. 「하나 더?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다시 말할게. | — | → [order](#node-order) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | (그만둔다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node clear

`data/dialogues/gs_golem.json:14` · 화자 하나 더

> 골렘이 부서진 돌을 나릅니다. 깨진 기둥도, 금 간 기둥도 나릅니다. 그러고는 당신 앞에 서서, 당신 파티의 멍든 데를 유심히 봅니다. 「[whisper]하나 더…?[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 부서졌어! 다시 말할게. | — | → [order](#node-order) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |
| 2 | (그만둔다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node help

`data/dialogues/gs_golem.json:15` · 화자 하나 더

> 골렘이 넷째 단으로 가서 보룬을 [b]번쩍 들어 올립니다.[/b] 위에서 거인의 목소리가 들립니다. 「…고맙소. [slow]이제 내려 주겠소?[/slow]」 한참 뒤에 골렘이 뿌듯하게 돌아옵니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다시 말할게. | — | → [order](#node-order) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 2 | (그만둔다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node right

`data/dialogues/gs_golem.json:16` · 화자 하나 더

> 골렘의 눈빛이 [b]환해집니다.[/b] 열다섯 해 동안 처음 들어 보는, 끝이 있는 명령입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지켜본다) | (`gs_vesna_yes` 또는 `dead_gs_vesna`) | → [laid](#node-laid) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |
| 2 | (지켜본다) | 꺼짐(`gs_vesna_yes`) 그리고 꺼짐(`dead_gs_vesna`) | → [laid0](#node-laid0) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |

### node laid0

`data/dialogues/gs_golem.json:17` · 화자 하나 더 · **대화 끝**

> 첫 단. 둘째 단. 셋째 단. 돌이 반듯하게 물립니다. 그리고 큰 손 둘이 위에서 내려와 셋을 한꺼번에 밀어 버립니다. 골렘은 굴러온 돌을 내려다봅니다. 「…하나 더.」

도착 효과: 깃발 켬: [`gs_hands_seen`](../10_World_State_and_Flags/flags_ghij.md#gs_hands_seen)

### node laid

`data/dialogues/gs_golem.json:18` · 화자 하나 더 · **대화 끝**

> 첫 단. 둘째 단. 셋째 단. 골렘이 마지막 돌을 손바닥으로 두드려 앉힙니다. 아무것도 떨어지지 않습니다. 골렘은 빈 두 팔을 내려다보고, 위를 보고, 다시 팔을 봅니다. 「하나….」 그러고는 [b]처음 해 보는 말[/b]을 합니다. 「[proud]끝.[/proud]」

도착 효과: 깃발 켬: [`gs_laid`](../10_World_State_and_Flags/flags_ghij.md#gs_laid) / 경험치 +150(맵별 배율 적용) / {"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"} / {"type": "favor", "who": "orso", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 1}"}

### node done

`data/dialogues/gs_golem.json:19` · 화자 하나 더 · **대화 끝**

> 골렘이 빈손으로 해를 보고 서 있습니다. 손을 어디에 두어야 할지 모르는 것 같습니다. 「[smile]끝.[/smile]」

### node leave

`data/dialogues/gs_golem.json:20` · 화자 하나 더 · **대화 끝**

> 「하나 더.」 골렘이 돌을 고쳐 안습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [laid0](#node-laid0) | greet「(명령을 내린다)」 → order「아래부터, 빈자리부터 채워.」 → right「(지켜본다)」 | 깃발 켬: [`gs_hands_seen`](../10_World_State_and_Flags/flags_ghij.md#gs_hands_seen) |
| [laid](#node-laid) | greet「(명령을 내린다)」 → order「아래부터, 빈자리부터 채워.」 → right「(지켜본다)」 | 깃발 켬: [`gs_laid`](../10_World_State_and_Flags/flags_ghij.md#gs_laid)<br>경험치 +150(맵별 배율 적용)<br>{"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"}<br>{"type": "favor", "who": "orso", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 1}"} |
| [done](#node-done) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「아니야. 계속해.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gs_golem_met`](../10_World_State_and_Flags/flags_ghij.md#gs_golem_met) | ⚠ 쓰는 곳 없음 |
| [`gs_hands_seen`](../10_World_State_and_Flags/flags_ghij.md#gs_hands_seen) | ⚠ 쓰는 곳 없음 |
| [`gs_laid`](../10_World_State_and_Flags/flags_ghij.md#gs_laid) | 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(up_alone)<br>대화 [gs_borun](../04_Dialogue_Database/gs_borun.md) — 시작 노드 갈림(ready)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more_top`) — 인물·적 등장 조건<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 물 `last_three` — 물이 빠지는 조건<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story0` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story1` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story2` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story3` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[거인의 돌계단](../02_World_and_Maps/giant_stair.md) 화면 `story4` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 laid |
