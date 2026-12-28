# nh_gav — 문지기 수사 가브

| 항목 | 내용 |
|---|---|
| 화자 | 문지기 수사 가브 / Brother Gav, Keeper of the Stair |
| 인물 | [문지기 수사 가브](../03_NPC_Database/gav.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 15(조건 3, 판정 2) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 4/8 방문 |
| 원본 | `data/dialogues/nh_gav.json` |
| 기획 메모(원본 note_ko) | 정문의 문지기. 표식을 보이면 '환자'로 들어간다(nh_admitted). 협곡·벼랑으로 돌아가면 만나지 않는다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)에게 말 걸기(칸 38,50) | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | `data/maps/noonhold.json:181` |
| 구역 진입: [한낮 수도원](../02_World_and_Maps/noonhold.md) 구역 「무너진 아랫계단」(`broken_stairs`) · 필요한 인물 `gav` | 꺼짐(`nh_gate_open`) | `data/dialogues/nh_gav.json:9` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nh_gate_open` | [again](#node-again) | `data/dialogues/nh_gav.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_gav.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nh_gate_open "| n7
  n0["greet<br/>계단 끝에 창을 든 수사가 서 있습니다.…"]
  n1["mark<br/>손등의 표식을 보자 가브가 창끝을 내립니…"]
  n2["cured<br/>「묻기를, 표식은 남는가. 답하기를, 하…"]
  n3["shoes<br/>가브가 창을 고쳐 쥡니다. 「견습 유니요…"]
  n4["pass<br/>가브가 옆으로 한 걸음 비켜서서 길을 내…"]
  n5(["stay<br/>창이 내려와 길을 가로로 막습니다. 「볼…"])
  class n5 fin
  n6(["fight<br/>「묻기를, 한낮을 더럽히는 자를 어찌하는…<br/>⚔ 전투"])
  class n6 fight
  n7["again<br/>가브는 계단 아래를 내려다보고 있습니다.…"]
  n0 -->|"1. (손등을 보인다)"| n1
  n0 -->|"2. 성공: 원장님께 볼일이 있어요.  설득 매력 DC 13 "| n4
  n0 -.->|"2. 실패: 원장님께 볼일이 있어요."| n5
  n0 -->|"🔒3. 계단에 신발 놓은 사람, 누군지 …"| n3
  n0 -->|"4. 성공: 비켜. 그 창 부러뜨리기 전에.  위협 매력 DC 14 "| n4
  n0 -.->|"4. 실패: 비켜. 그 창 부러뜨리기 전에."| n6
  n0 -->|"5. (칼을 뽑는다)"| n6
  n0 -->|"🔒7. 가브, 우리 사이에 창은 좀 치우…"| n4
  n0 -->|"🔒8. (수사의 얼굴로 고개를 숙인다) …"| n4
  n1 -->|"1. 그래서, 다 나았어요?"| n2
  n3 -->|"1. 그럼 우리도 못 본 걸로 해 주세…"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_gav.json:11` · 화자 문지기 수사 가브

> 계단 끝에 창을 든 수사가 서 있습니다. 뜰에서 쏟아진 빛이 사방에서 비추는 바람에, 그에게는 그림자가 없습니다. 묻는 말과 답하는 말이 한 숨에 나옵니다. 「멈추시오. 묻겠소. 표식이 있소? 있으면 오르오. 없으면 처마에서 기다리오.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손등을 보인다) | — | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 원장님께 볼일이 있어요. | 🎲 설득(매력) DC 13 | 성공 → [pass](#node-pass)<br>실패 → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 계단에 신발 놓은 사람, 누군지 아시죠? | `nh_shoes_stair` | → [shoes](#node-shoes) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 비켜. 그 창 부러뜨리기 전에. | 🎲 위협(매력) DC 14 | 성공 → [pass](#node-pass)<br>실패 → [fight](#node-fight)<br>대답(도착 글 대신): 가브는 당신을 보고, 제 창을 봅니다. 이런 물음에는 외워 둔 답이 없는 모양인지, 결국 옆으로 한 걸음 비켜섭니다. 「[wary]…본당까지요. 숙사는 안 되오. 나머지는 묻지 마시오. 답을 못 배웠소.[/wary]」<br>실패 대답: 창을 쥔 가브의 손은 떨리는데, 발은 한 치도 물러나지 않습니다. 「[fear]묻기를, 두려운가. 답하기를, [shake]한낮에는 두려움이 없다.[/shake][/fear]」 외운 말에 매달린 채, 그가 [gold]빛이 고인[/gold] 창끝을 당신에게 겨눕니다. | 구현 완료 — 엔진 실행 | `11` |
| 5 | (칼을 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `11` |
| 6 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `11` |
| 7 | 가브, 우리 사이에 창은 좀 치우죠. | `charmed` | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `11` |
| 8 | (수사의 얼굴로 고개를 숙인다) 원장님이 부르셨소. | `disguised` | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `11` |

### node mark

`data/dialogues/nh_gav.json:12` · 화자 문지기 수사 가브

> 손등의 표식을 보자 가브가 창끝을 내립니다. 「잘 오셨소. 원장님은 꼭대기에 계시오. 신은 벗고, 이름은 명부에. 아프냐고 다들 묻는데, 금방이오. [slow]다들 금방이었소.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래서, 다 나았어요? | — | → [cured](#node-cured) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | (안으로 든다) | — | 깃발 켬: [`nh_admitted`](../10_World_State_and_Flags/flags_klmn.md#nh_admitted) / 깃발 켬: [`nh_gate_open`](../10_World_State_and_Flags/flags_klmn.md#nh_gate_open) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node cured

`data/dialogues/nh_gav.json:13` · 화자 문지기 수사 가브

> 「[wary]묻기를, 표식은 남는가. 답하기를, [slow]하나도 남지 않았다.[/slow][/wary]」 그렇게 외우면서도 가브의 눈은 계단 아래로 가 있습니다. 신발들이 놓여 있는 쪽입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (안으로 든다) | — | 깃발 켬: [`nh_admitted`](../10_World_State_and_Flags/flags_klmn.md#nh_admitted) / 깃발 켬: [`nh_gate_open`](../10_World_State_and_Flags/flags_klmn.md#nh_gate_open) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node shoes

`data/dialogues/nh_gav.json:14` · 화자 문지기 수사 가브

> 가브가 창을 고쳐 쥡니다. 「[wary]견습 유니요. 참회방에 있소.[/wary]」 그다음은 외워 둔 말이 없는지 더듬거립니다. 「[sad]…치우라고 하셨소. 그 신들. [tremble]나는, 안 치웠소.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 우리도 못 본 걸로 해 주세요. | — | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `14` |
| 2 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node pass

`data/dialogues/nh_gav.json:15` · 화자 문지기 수사 가브

> 가브가 옆으로 한 걸음 비켜서서 길을 내줍니다. 「[wary]본당까지요. 숙사는 안 되오. …묻지 마시오. 그건 답을 못 배웠소.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 깃발 켬: [`nh_gate_open`](../10_World_State_and_Flags/flags_klmn.md#nh_gate_open) / 경험치 +30(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node stay

`data/dialogues/nh_gav.json:16` · 화자 문지기 수사 가브 · **대화 끝**

> 창이 내려와 길을 가로로 막습니다. 「[stern]볼일이 있으면 부르심을 받소. 원장님은 아무도 부르신 적이 없소.[/stern]」

도착 효과: 대화 끝

### node fight

`data/dialogues/nh_gav.json:17` · 화자 문지기 수사 가브 · **대화 끝**

> 「묻기를, 한낮을 더럽히는 자를 [shout]어찌하는가![/shout]」 이번에는 답을 외우지 않습니다. 대신 그의 창끝에 [gold]빛[/gold]이 고이기 시작합니다.

도착 효과: **전투 시작/적대**: 세력 `noon_gate` / 대화 끝

### node again

`data/dialogues/nh_gav.json:18` · 화자 문지기 수사 가브

> 가브는 계단 아래를 내려다보고 있습니다. 창을 쥔 손을 보니 샌들 끈 한 가닥이 감겨 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `18` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [stay](#node-stay) | greet「원장님께 볼일이 있어요.」(실패) | 대화 끝 |
| [fight](#node-fight) ⚔ | greet「비켜. 그 창 부러뜨리기 전에.」(실패) | **전투 시작/적대**: 세력 `noon_gate`<br>대화 끝 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_admitted`](../10_World_State_and_Flags/flags_klmn.md#nh_admitted) | [한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건 |
| [`nh_gate_open`](../10_World_State_and_Flags/flags_klmn.md#nh_gate_open) | 이 대화 안에서만 쓰임 |
