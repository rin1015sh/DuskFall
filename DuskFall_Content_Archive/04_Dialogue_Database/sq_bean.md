# sq_bean — 콩이

| 항목 | 내용 |
|---|---|
| 화자 | 콩이 / Bean |
| 인물 | [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md), [콩이](../03_NPC_Database/lent_market__bean_market.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 6(조건 3, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 4/6 방문 |
| 원본 | `data/dialogues/sq_bean.json` |
| 기획 메모(원본 note_ko) | 빨간 문 집의 개. 달래면 wn_dog(아이에게 '개를 따라가자'가 열린다). 짐승의 말이면 엄마가 간 곳까지. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md)에게 말 걸기(칸 62,111) | `wn_shrine` | `data/maps/ashbrook_vale.json:598` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md)에게 말 걸기(칸 49,84) | 꺼짐(`wn_shrine`) | `data/maps/ashbrook_vale.json:610` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [콩이](../03_NPC_Database/lent_market__bean_market.md)에게 말 걸기(칸 46,34) | 꺼짐(`wn_mother_left`) | `data/maps/lent_market.json:139` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wn_dog` | [glad](#node-glad) | `data/dialogues/sq_bean.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [bark](#node-bark) | `data/dialogues/sq_bean.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" wn_dog "| n4
  n0["bark<br/>누런 개 한 마리가 말뚝에 묶인 채 당신…"]
  n1(["calm<br/>개가 당신의 손 냄새를 맡더니 갑자기 조…<br/>⚑wn_dog"])
  class n1 fin
  n2(["snap<br/>개가 당신의 소매를 덥석 물었다가, 스스…<br/>⚑wn_dog"])
  class n2 fin
  n3(["talk<br/>「말한다! 사람이 말한다! 작은 사람, …<br/>⚑wn_dog<br/>⚑wn_clue"])
  class n3 fin
  n4["glad<br/>콩이가 짖지 않고 온몸으로 꼬리를 흔듭니…"]
  n5(["leave<br/>개는 당신이 멀어질 때까지 지켜보다가, …"])
  class n5 fin
  n0 -->|"1. 성공: (쪼그려 앉아 손등을 내민다)  동물 조련 지혜 DC 10 "| n1
  n0 -.->|"1. 실패: (쪼그려 앉아 손등을 내민다)"| n2
  n0 -->|"🔒2. 너, 누굴 기다리는 거야?"| n3
  n0 -->|"🔒3. (먹을 것을 하나 던져 준다)"| n1
  n0 -->|"4. (그냥 둔다)"| n5
  n4 -->|"🔒1. 너, 누굴 기다리는 거야?"| n3
  n4 -->|"2. (귀 뒤를 긁어 준다)"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node bark

`data/dialogues/sq_bean.json:10` · 화자 콩이

> 누런 개 한 마리가 말뚝에 묶인 채 당신을 향해 짖습니다. 줄이 팽팽합니다. 그런데 꼬리는 흔들고 있군요. 아무래도 무서워서 짖는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (쪼그려 앉아 손등을 내민다) | 🎲 동물 조련(지혜) DC 10 | 성공 → [calm](#node-calm)<br>실패 → [snap](#node-snap) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `10` |
| 2 | 너, 누굴 기다리는 거야? | [주문 보유: speak_with_animals] | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (먹을 것을 하나 던져 준다) | [소지품: dried_beef_sausage] | → [calm](#node-calm)<br>아이템 잃음: [말린 소고기 소시지](../07_Item_and_Equipment_Database/item_food.md#dried_beef_sausage) ×1 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `10` |
| 4 | (그냥 둔다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node calm

`data/dialogues/sq_bean.json:11` · 화자 콩이 · **대화 끝**

> 개가 당신의 손 냄새를 맡더니 갑자기 조용해집니다. 목에 건 나무 조각에 삐뚤빼뚤한 글씨가 새겨져 있습니다. '콩이. 위니 거.' 개는 남쪽 큰길을 보며 낑낑댑니다.

도착 효과: 깃발 켬: [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog)

### node snap

`data/dialogues/sq_bean.json:12` · 화자 콩이 · **대화 끝**

> 개가 당신의 소매를 덥석 물었다가, 스스로도 놀란 듯 놓습니다. 다치지는 않았습니다. 목에 건 나무 조각이 흔들립니다. '콩이'라고 적혀 있습니다. 어쨌든 이름은 알았군요.

도착 효과: 깃발 켬: [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog)

### node talk

`data/dialogues/sq_bean.json:13` · 화자 콩이 · **대화 끝**

> 「[surprise]말한다! 사람이 말한다![/surprise] 작은 사람, 큰길로 갔다. 큰 사람, 작은 사람 찾으러 갔다. [b]탄 집[/b] 쪽. 늑대 냄새. 큰 사람, [b]땅 밑으로[/b] 숨었다. 콩이는 묶여 있다. [sad]콩이는 착한 개다. 근데 묶여 있다.[/sad]」

도착 효과: 깃발 켬: [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog) / 깃발 켬: [`wn_clue`](../10_World_State_and_Flags/flags_wxyz.md#wn_clue)

### node glad

`data/dialogues/sq_bean.json:14` · 화자 콩이

> 콩이가 짖지 않고 온몸으로 꼬리를 흔듭니다. 줄 끝까지 달려와 당신의 무릎에 앞발을 올려놓는군요.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 너, 누굴 기다리는 거야? | [주문 보유: speak_with_animals] | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `14` |
| 2 | (귀 뒤를 긁어 준다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node leave

`data/dialogues/sq_bean.json:15` · 화자 콩이 · **대화 끝**

> 개는 당신이 멀어질 때까지 지켜보다가, 다시 큰길 쪽으로 돌아앉습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [calm](#node-calm) | bark「(쪼그려 앉아 손등을 내민다)」(성공) | 깃발 켬: [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog) |
| [snap](#node-snap) | bark「(쪼그려 앉아 손등을 내민다)」(실패) | 깃발 켬: [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog) |
| [talk](#node-talk) | glad「너, 누굴 기다리는 거야?」 | 깃발 켬: [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog)<br>깃발 켬: [`wn_clue`](../10_World_State_and_Flags/flags_wxyz.md#wn_clue) |
| [leave](#node-leave) | glad「(귀 뒤를 긁어 준다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog) | 대화 [sq_winny/again](../04_Dialogue_Database/sq_winny.md#node-again) 선택지 3 — 선택지 조건<br>대화 [sq_winny/look](../04_Dialogue_Database/sq_winny.md#node-look) 선택지 3 — 선택지 조건<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 시작<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 dog |
| [`wn_clue`](../10_World_State_and_Flags/flags_wxyz.md#wn_clue) | 퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 clue |
