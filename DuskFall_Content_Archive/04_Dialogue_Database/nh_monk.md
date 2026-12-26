# nh_monk — 한낮의 수사

| 항목 | 내용 |
|---|---|
| 화자 | 한낮의 수사 / Brother of the Noon |
| 인물 | [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md), [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md), [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md), [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md), [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | indifferent |
| 규모 | 노드 7 · 선택지 9(조건 2, 판정 1) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 3/7 방문 |
| 원본 | `data/dialogues/nh_monk.json` |
| 기획 메모(원본 note_ko) | 수사들. 명부와 재를 보여 주면 창을 내린다(nh_monks_told — 문이 열리고 하룬의 호위가 사라진다). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)에게 말 걸기(칸 35,50) | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | `data/maps/noonhold.json:183` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)에게 말 걸기(칸 41,50) | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | `data/maps/noonhold.json:193` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md)에게 말 걸기(칸 36,48) | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | `data/maps/noonhold.json:203` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md)에게 말 걸기(칸 42,47) | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | `data/maps/noonhold.json:213` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)에게 말 걸기(칸 35,17) | 꺼짐(`nh_mirror_broken`) | `data/maps/noonhold.json:223` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md)에게 말 걸기(칸 47,19) | 꺼짐(`nh_mirror_broken`) | `data/maps/noonhold.json:235` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md)에게 말 걸기(칸 172,7) | 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`) | `data/maps/noonhold.json:247` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)에게 말 걸기(칸 41,43) | (`nh_mirrors_dark` 또는 `nh_mirror_broken`) | `data/maps/noonhold.json:275` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md)에게 말 걸기(칸 37,41) | (`nh_mirrors_dark` 또는 `nh_mirror_broken`) | `data/maps/noonhold.json:287` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`nh_mirrors_dark` 또는 `nh_mirror_broken`) | [dusk](#node-dusk) | `data/dialogues/nh_monk.json:8` |
| 2 | `nh_mirrors_bright` | [bright](#node-bright) | `data/dialogues/nh_monk.json:8` |
| 3 | `nh_monks_told` | [after](#node-after) | `data/dialogues/nh_monk.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_monk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( nh_mirrors_dark  또는  nh_mirror_broken …"| n5
  S -->|" nh_mirrors_bright "| n6
  S -->|" nh_monks_told "| n4
  n0["greet<br/>수사가 눈을 가늘게 뜨고 당신을 봅니다.…"]
  n1["where<br/>수사가 손가락으로 천장을 가리킵니다. 「…"]
  n2(["silent<br/>「원장님께 여쭤 보겠습니다.」 그런데 수…"])
  class n2 fin
  n3["told<br/>수사가 재 묻은 단추를 받아 듭니다. 처…"]
  n4["after<br/>「원장님은 아직 위에 계십니다. 우리는……"]
  n5["dusk<br/>수사가 뜰 끝에 서서 하늘을 봅니다. 거…"]
  n6["bright<br/>수사의 눈가가 짓물렀습니다. 눈을 붙인 …"]
  n0 -->|"🔒1. 성공: 명부에 나간 날이 하나도 없던데요…  설득 매력 DC 12 "| n3
  n0 -.->|"🔒1. 실패: 명부에 나간 날이 하나도 없던데요…"| n2
  n0 -->|"🔒2. (재 속의 단추를 손에 쥐여 준다…"| n3
  n0 -->|"3. 올라간 순례자들은 어디로 가요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_monk.json:10` · 화자 한낮의 수사

> 수사가 눈을 가늘게 뜨고 당신을 봅니다. 이곳 사람들은 다들 저런 눈을 하고 있습니다. 「한낮의 평화를. 눈이 아프면 익숙해집니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 명부에 나간 날이 하나도 없던데요. 재 속에는 단추가 있었고요. | `nh_register` 그리고 `nh_ash_seen`<br>🎲 설득(매력) DC 12 | 성공 → [told](#node-told)<br>실패 → [silent](#node-silent) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (재 속의 단추를 손에 쥐여 준다) | `nh_register` 그리고 `nh_ash_seen` 그리고 `nh_altar_hands` | → [told](#node-told) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 올라간 순례자들은 어디로 가요? | — | → [where](#node-where) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 4 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node where

`data/dialogues/nh_monk.json:11` · 화자 한낮의 수사

> 수사가 손가락으로 천장을 가리킵니다. 「정오로요. 내려오는 걸 못 봤으니, 산 너머로 갔겠지요.」 그렇게 말해 놓고는 스스로도 이상한지 고개를 갸웃합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node silent

`data/dialogues/nh_monk.json:12` · 화자 한낮의 수사 · **대화 끝**

> 「[wary]원장님께 여쭤 보겠습니다.[/wary]」 그런데 수사는 여쭤 보러 가지 않습니다. 당신에게 등을 돌리고, 이미 깨끗한 바닥을 자꾸 쓸기만 합니다.

도착 효과: 대화 끝

### node told

`data/dialogues/nh_monk.json:13` · 화자 한낮의 수사

> 수사가 재 묻은 단추를 받아 듭니다. 처마에서 누구나 사는 나무 단추인데, 그의 옷에도 똑같은 것이 달려 있습니다. 그가 빗자루를 놓자 회중석에서 한 사람이 더 일어섭니다. 아무도 소리치지 않습니다. 그런데 위층에서 [slow]창을 내려놓는 소리가 하나씩, 하나씩[/slow] 들려옵니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 문을 열어 주세요. 아직 갇힌 사람이 있어요. | — | 깃발 켬: [`nh_monks_told`](../10_World_State_and_Flags/flags_klmn.md#nh_monks_told) / 깃발 켬: [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node after

`data/dialogues/nh_monk.json:14` · 화자 한낮의 수사

> 「원장님은 아직 위에 계십니다. 우리는… 올라갈 수가 없어요. [tremble]올라가면 그분이 옳다고 할까 봐요.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우리가 갈게요. 여기 계세요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node dusk

`data/dialogues/nh_monk.json:15` · 화자 한낮의 수사

> 수사가 뜰 끝에 서서 하늘을 봅니다. 거울이 꺼지고 나니 하늘은 붉습니다. 「[surprise]저게 [gold]저녁[/gold]입니까?[/surprise]」 다 큰 어른이 꼭 아이처럼 묻습니다. 늘 가늘게 뜨고 있던 눈도 이제는 활짝 뜨여 있습니다. 「[smile]…생각보다 안 무섭네요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (함께 본다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node bright

`data/dialogues/nh_monk.json:16` · 화자 한낮의 수사

> 수사의 눈가가 짓물렀습니다. 눈을 붙인 지 며칠은 된 것 같습니다. 「[tired]원장님께서 거울을 더 닦으라 하셨습니다. 밤에도요. [slow]밤이 없으니까요.[/slow][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [silent](#node-silent) | greet「명부에 나간 날이 하나도 없던데요. 재 속에는 …」(실패) | 대화 끝 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_monks_told`](../10_World_State_and_Flags/flags_klmn.md#nh_monks_told) | 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 1 — 선택지 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md)(`dorm_monk`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_2)(`abbot_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_monks_told` — 맵 변화: unlock<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 told |
| [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) | 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 대화 뒤 한마디 조건(isern)<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 truth |
