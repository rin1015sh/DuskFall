# calledan_halda — 할다

| 항목 | 내용 |
|---|---|
| 화자 | 할다 / Halda |
| 인물 | [할다](../03_NPC_Database/halda.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 9(조건 2, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 6/6 방문 |
| 원본 | `data/dialogues/calledan_halda.json` |
| 기획 메모(원본 note_ko) | 종 5 뒤 칼레단에 온 할다 — 방앗간 곡식이 떨어졌다. 광장 사람들의 마음(refugees)이 여기서 이어진다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)에게 말 걸기(칸 58,78) | `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`) | `data/maps/calledan.json:1495` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_halda.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>빈 자루 셋을 깔고 앉아 있던 할다가 당…"]
  n1["mill<br/>「일흔 그대로. 하나도 안 줄었어요. 이…"]
  n2["why<br/>「곡식 얻으러요. 안 늙고 안 아픈데 배…"]
  n3["fed<br/>할다는 보급품을 자루에 넣지 않고 두 손…<br/>⚑halda_fed"]
  n4["square<br/>「알아요. 헌납의 밤도 광장이었어요. 그…<br/>⚑halda_square"]
  n5(["bye<br/>「살아서 봐요. 그게 제일 싼 거예요.」"])
  class n5 fin
  n0 -->|"1. 방앗간 사람들은 어때요?"| n1
  n0 -->|"2. 여긴 왜 왔어요?"| n2
  n0 -->|"🔒3. (가진 보급품을 나눈다)"| n3
  n0 -->|"🔒4. 광장이 위험해질지도 몰라요. 사람…"| n4
  n0 -->|"5. 또 봐요."| n5
  n1 -->|"1. 그 둘째 절, 나중에 들으러 갈게…"| n0
  n2 -->|"1. 하루 치라. 꼭 받아 가요."| n0
  n3 -->|"1. 나쁜 얘기도 조금은 해도 돼요."| n0
  n4 -->|"1. 네. 손 놓지 말라고 해 주세요."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_halda.json:13` · 화자 할다

> 빈 자루 셋을 깔고 앉아 있던 할다가 당신을 보고 벌떡 일어섭니다. 「[smile]거기도 살아 있었네! 빵 그냥 줬던 거, 기억해요? 그 빵이 마지막 밀이었어요. 말 안 했죠. 말하면 안 먹을 얼굴이라.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 방앗간 사람들은 어때요? | — | → [mill](#node-mill) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 여긴 왜 왔어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 3 | (가진 보급품을 나눈다) | [소지품: supply_pack] 그리고 꺼짐(`halda_fed`) | → [fed](#node-fed)<br>아이템 잃음: [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1 | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 4 | 광장이 위험해질지도 몰라요. 사람들을 뒤로 물려 두세요. | 꺼짐(`halda_square`) | → [square](#node-square) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 5 | 또 봐요. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |

### node mill

`data/dialogues/calledan_halda.json:14` · 화자 할다

> 「[smile]일흔 그대로. 하나도 안 줄었어요. 이다는 아직 그 노래를 불러요. 요즘은 둘째 절도 불러요. 둘째 절이 있는 노래였더라고.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 둘째 절, 나중에 들으러 갈게요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `21` |

### node why

`data/dialogues/calledan_halda.json:30` · 화자 할다

> 「곡식 얻으러요. 안 늙고 안 아픈데 배는 고프대요, 애들이. 배고픈 건 좋은 거라고 오세가 그러데요. 하루가 돌아오는 중이라고. 그래서 왔죠. 하루 치가 얼만지 물어보러.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하루 치라. 꼭 받아 가요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `37` |

### node fed

`data/dialogues/calledan_halda.json:46` · 화자 할다

> 할다는 보급품을 자루에 넣지 않고 두 손으로 받아 듭니다. 「[smile][slow]…이건 외상 아니에요.[/slow] 저울 없이 받은 건 갚는 법이 달라요. 광장 사람들한테 당신 얘기를 할게요. 나쁜 얘기 빼고.[/smile]」

도착 효과: 깃발 켬: [`halda_fed`](../10_World_State_and_Flags/flags_ghij.md#halda_fed) / 경험치 +100(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나쁜 얘기도 조금은 해도 돼요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `46` |

### node square

`data/dialogues/calledan_halda.json:47` · 화자 할다

> 「알아요. 헌납의 밤도 광장이었어요. 그때는 다들 줄을 섰죠. 이번엔 줄 말고 뒷문 쪽에 서 있으라고 할게요. 서로 손 잡고요. 뛰면 넘어지니까.」

도착 효과: 깃발 켬: [`halda_square`](../10_World_State_and_Flags/flags_ghij.md#halda_square)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 네. 손 놓지 말라고 해 주세요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `60` |

### node bye

`data/dialogues/calledan_halda.json:69` · 화자 할다 · **대화 끝**

> 「[smile]살아서 봐요. 그게 제일 싼 거예요.[/smile]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye](#node-bye) | greet「또 봐요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`halda_fed`](../10_World_State_and_Flags/flags_ghij.md#halda_fed) | 이 대화 안에서만 쓰임 |
| [`halda_square`](../10_World_State_and_Flags/flags_ghij.md#halda_square) | 이 대화 안에서만 쓰임 |
