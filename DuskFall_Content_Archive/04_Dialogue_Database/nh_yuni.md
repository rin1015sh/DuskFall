# nh_yuni — 견습 수사 유니

| 항목 | 내용 |
|---|---|
| 화자 | 견습 수사 유니 / Yuni the Novice |
| 인물 | [치유사 유니](../03_NPC_Database/nh_yuni.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | friendly |
| 규모 | 노드 9 · 선택지 12(조건 2, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 6/9 방문 |
| 원본 | `data/dialogues/nh_yuni.json` |
| 기획 메모(원본 note_ko) | 신발을 놓은 견습. '표식만 태우는 법은 없다'(nh_brand_truth). 풀려나면 2막 호박 평원 물방앗간의 치유사. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)에게 말 걸기(칸 35,70) | `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) | `data/maps/noonhold.json:104` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)에게 말 걸기(칸 180,8) | 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`) | `data/maps/noonhold.json:117` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nh_yuni_salve` | [eaves2](#node-eaves2) | `data/dialogues/nh_yuni.json:8` |
| 2 | `nh_yuni_free` | [eaves](#node-eaves) | `data/dialogues/nh_yuni.json:8` |
| 3 | `nh_yuni_met` | [again](#node-again) | `data/dialogues/nh_yuni.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_yuni.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nh_yuni_salve "| n7
  S -->|" nh_yuni_free "| n6
  S -->|" nh_yuni_met "| n3
  n0["greet<br/>좁은 방 안에 두 사람이 갇혀 있습니다.…"]
  n1["shoes<br/>「말로 하면 안 믿으니까요. 다들 낫고 …"]
  n2["noon<br/>「거울 일곱을 손등에 모아요. '표식은 …"]
  n3["again<br/>「갔나요? 숙사 지기요.」"]
  n4(["wait<br/>「'기다림은 한낮의 기도다.' …이건 진…<br/>⚑nh_yuni_met"])
  class n4 fin
  n5["free<br/>「지하에 재 버리는 구멍이 있어요. 협곡…"]
  n6["eaves<br/>유니가 처마 끝에 신발을 한 켤레씩 늘어…"]
  n7["eaves2<br/>「동쪽에 아픈 사람이 많대요. 느려지는 …"]
  n8(["heir<br/>「제가 메고 있어요. 매듭을 풀 줄 몰라…<br/>상점"])
  class n8 fin
  n0 -->|"1. 네가 놓은 거구나."| n1
  n0 -->|"2. 정오의 방에서 무슨 일이 있는 거…"| n2
  n1 -->|"1. 정오의 방에서 무슨 일이 있는 거…"| n2
  n2 -->|"1. 나가자. 문은 열려 있어."| n5
  n2 -->|"2. 조금만 더 숨어 있어. 다시 올게…"| n4
  n3 -->|"1. 갔어. 나가자."| n5
  n3 -->|"2. 아직이야. 조금만 더 기다려."| n4
  n6 -->|"🔒2. 노나 할머니 보따리는?"| n8
  n7 -->|"🔒2. 노나 할머니 보따리는?"| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_yuni.json:11` · 화자 견습 수사 유니

> 좁은 방 안에 두 사람이 갇혀 있습니다. 어린 수사가 당신을 보자마자 입에 손가락을 댑니다. 「[wary][whisper]큰 소리 내면 숙사 지기가 와요.[/whisper] 계단에 신발 보셨어요? 그거 보고도 올라오셨어요?[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 네가 놓은 거구나. | — | → [shoes](#node-shoes) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 정오의 방에서 무슨 일이 있는 거야? | — | → [noon](#node-noon) | 구현 완료 — 엔진 실행 | `11` |

### node shoes

`data/dialogues/nh_yuni.json:12` · 화자 견습 수사 유니

> 「말로 하면 안 믿으니까요. 다들 낫고 싶어서 오는데, 내가 '가지 마세요' 하면 원장님께 일러요. 신발은 이르지 못하잖아요.」 유니가 옆에 앉은 욜을 봅니다. 욜은 못 들은 척 벽만 보고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 정오의 방에서 무슨 일이 있는 거야? | — | → [noon](#node-noon) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node noon

`data/dialogues/nh_yuni.json:13` · 화자 견습 수사 유니

> 「거울 일곱을 손등에 모아요. '표식은 타고 사람은 남는다.' 그렇게 외워요. 표식은 정말 없어져요. [red]근데 빛이 안 멈춰요.[/red] 원장님은 다음엔 멈춘댔어요. 스물두 번을요.」 유니가 소매를 끌어 내리지만, 당신은 팔에 덴 자국을 이미 보았습니다. 「[sad]내가 거울을 잡고 있었어요. [b]표식만 태우는 법은 없어요.[/b] 이제 알아요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나가자. 문은 열려 있어. | — | → [free](#node-free)<br>깃발 켬: [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | 조금만 더 숨어 있어. 다시 올게. | — | → [wait](#node-wait)<br>깃발 켬: [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) | 구현 완료 — 엔진 실행 | `13` |

### node again

`data/dialogues/nh_yuni.json:14` · 화자 견습 수사 유니

> 「[wary][whisper]갔나요? 숙사 지기요.[/whisper][/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 갔어. 나가자. | — | → [free](#node-free) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 아직이야. 조금만 더 기다려. | — | → [wait](#node-wait) | 구현 완료 — 엔진 실행 | `14` |

### node wait

`data/dialogues/nh_yuni.json:15` · 화자 견습 수사 유니 · **대화 끝**

> 「'기다림은 한낮의 기도다.' …이건 진짜로 잘해요. 여기선 시간이 안 가니까.」

도착 효과: 깃발 켬: [`nh_yuni_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_met) / 대화 끝

### node free

`data/dialogues/nh_yuni.json:16` · 화자 견습 수사 유니

> 「지하에 [b]재 버리는 구멍[/b]이 있어요. 협곡으로 나가요. 재 내리는 게 내 일이었어요.」 방을 나서던 유니가 문간에서 신발장을 돌아봅니다. 주인 없는 신발이 스물두 켤레입니다. 「[sad]…저건 나중에 가지러 올게요. [tremble]꼭요.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 처마에서 보자. | — | 깃발 켬: [`nh_yuni_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_free) / 깃발 켬: [`nh_yuni_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_met) / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node eaves

`data/dialogues/nh_yuni.json:17` · 화자 견습 수사 유니

> 유니가 처마 끝에 신발을 한 켤레씩 늘어놓고 있습니다. 「이름을 외우고 있었어요. 명부는 원장님 거지만 이름은 아니잖아요. 이거 드릴게요. 덴 데 바르는 건데, 내가 만들었어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (연고를 받는다) | — | 깃발 켬: [`nh_yuni_salve`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_salve) / 아이템 얻음: [정오의 연고](../07_Item_and_Equipment_Database/item_potion.md#noon_salve) ×2 / 대화 끝 | 구현 완료 — 엔진 실행 | `17` |
| 2 | 노나 할머니 보따리는? | `dead_nh_nona` | → [heir](#node-heir) | 구현 완료 — 엔진 실행 | `17` |

### node eaves2

`data/dialogues/nh_yuni.json:18` · 화자 견습 수사 유니

> 「동쪽에 아픈 사람이 많대요. 느려지는 병이요. 나는 빛으로 고치는 건 이제 안 해요. 손으로 할 거예요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 조심해서 가. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `18` |
| 2 | 노나 할머니 보따리는? | `dead_nh_nona` | → [heir](#node-heir) | 구현 완료 — 엔진 실행 | `18` |

### node heir

`data/dialogues/nh_yuni.json:19` · 화자 견습 수사 유니 · **대화 끝**

> 「제가 메고 있어요. 매듭을 풀 줄 몰라서 반은 못 꺼내요. 할머니가 다시 묶으러 오실 것 같아서 자르지는 않았어요.」

도착 효과: 상점 열기: 처마 밑 보따리

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [wait](#node-wait) | again「아직이야. 조금만 더 기다려.」 | 깃발 켬: [`nh_yuni_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_met)<br>대화 끝 |
| [heir](#node-heir) | eaves2「노나 할머니 보따리는?」 | 상점 열기: 처마 밑 보따리 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 브루나 오스케 | `nh_yuni_free` | 틀린 걸 틀렸다고 했잖아요, 저 나이에. 나는 아직도 술 핑계를 대는데. …늦긴 뭐가 늦어요. | `data/dialogues/nh_yuni.json:9` |
| 이세른 몰라스 | `nh_brand_truth` | 빛이 표식에서 멈출 이유가 없어요. 정확히는, 표식이 살에 박힌 것이 아니라 사람에게 박힌 것이라서, 빛으로서는 어디까지가 표식인지 알 방법이 없는 거예요. | `data/dialogues/nh_yuni.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) | 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 truth |
| [`nh_yuni_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_met) | 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작 |
| [`nh_yuni_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_free) | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 yuni |
| [`nh_yuni_salve`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_salve) | 이 대화 안에서만 쓰임 |
