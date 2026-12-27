# sq_box_night — 봉한 상자

| 항목 | 내용 |
|---|---|
| 화자 | 봉한 상자 / The Sealed Box |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 4 · 선택지 3(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/4 방문 |
| 원본 | `data/dialogues/sq_box_night.json` |
| 기획 메모(원본 note_ko) | 야영 — 상자에서 소리가 난다(오데트에게 건네기 전 첫 긴 휴식). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 35 | [소지품: sealed_box] 그리고 꺼짐(`bx_night`) | `data/dialogues/sq_box_night.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [sound](#node-sound) | `data/dialogues/sq_box_night.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["sound<br/>당신은 새소리에 잠이 깹니다. 이 땅에는…<br/>⚑bx_night"]
  n1(["open<br/>봉인이 뜯기는 순간 빛이 쏟아집니다. 노…<br/>－sealed_box<br/>＋empty_box<br/>⚑bx_opened"])
  class n1 fin
  n2(["listen<br/>당신은 상자를 베고 눕습니다. 새소리 사…<br/>⚑bx_heard"])
  class n2 fin
  n3(["wrap<br/>옷 세 벌로 싸고 나서야 소리가 잦아듭니…"])
  class n3 fin
  n0 -->|"1. (상자를 연다)"| n1
  n0 -->|"2. (귀를 대고 듣기만 한다)"| n2
  n0 -->|"3. (옷으로 싸서 배낭 깊이 넣는다)"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node sound

`data/dialogues/sq_box_night.json:10` · 화자 봉한 상자

> 당신은 새소리에 잠이 깹니다. 이 땅에는 아침이 오지 않은 지 오래인데, 분명 아침에 우는 새입니다. 소리는 배낭 속 봉한 상자에서 나고 있습니다.

도착 효과: 깃발 켬: [`bx_night`](../10_World_State_and_Flags/flags_abc.md#bx_night)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (상자를 연다) | — | → [open](#node-open) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | (귀를 대고 듣기만 한다) | — | → [listen](#node-listen) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (옷으로 싸서 배낭 깊이 넣는다) | — | → [wrap](#node-wrap) | 구현 완료 — 엔진 실행 | `10` |

### node open

`data/dialogues/sq_box_night.json:11` · 화자 봉한 상자 · **대화 끝**

> 봉인이 뜯기는 순간 빛이 쏟아집니다. 노을빛이 아니라 [gold]흰 아침 빛[/gold]입니다. 풀잎에 이슬이 맺히고, 누군가의 부엌에서 빵 굽는 냄새가 납니다. 새들이 상자에서 날아올라 숲으로 흩어집니다. 다들 일어나 앉아서 아무 말도 하지 않습니다. 아침은 차 한 잔 마실 동안 머물다 갑니다. 상자 바닥에는 쪽지 한 장이 남아 있습니다. 「[letter]페렌에게. 우리가 못 산 아침 가운데 하나. / O.[/letter]」

도착 효과: 아이템 잃음: [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) ×1 / 아이템 얻음: [빈 상자](../07_Item_and_Equipment_Database/item_misc.md#empty_box) ×1 / 깃발 켬: [`bx_opened`](../10_World_State_and_Flags/flags_abc.md#bx_opened) / 경험치 +60(맵별 배율 적용)

### node listen

`data/dialogues/sq_box_night.json:12` · 화자 봉한 상자 · **대화 끝**

> 당신은 상자를 베고 눕습니다. 새소리 사이로 문 여는 소리가 나고, 누군가 '일어났어?' 하고 묻습니다. 대답은 들리지 않습니다. 당신은 그 대답을 기다리다 다시 잠이 듭니다.

도착 효과: 깃발 켬: [`bx_heard`](../10_World_State_and_Flags/flags_abc.md#bx_heard)

### node wrap

`data/dialogues/sq_box_night.json:13` · 화자 봉한 상자 · **대화 끝**

> 옷 세 벌로 싸고 나서야 소리가 잦아듭니다. 맨 바깥의 옷에서는 아침까지, 아니 다음에 눈을 뜰 때까지 희미하게 빵 냄새가 납니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [open](#node-open) | sound「(상자를 연다)」 | 아이템 잃음: [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) ×1<br>아이템 얻음: [빈 상자](../07_Item_and_Equipment_Database/item_misc.md#empty_box) ×1<br>깃발 켬: [`bx_opened`](../10_World_State_and_Flags/flags_abc.md#bx_opened)<br>경험치 +60(맵별 배율 적용) |
| [listen](#node-listen) | sound「(귀를 대고 듣기만 한다)」 | 깃발 켬: [`bx_heard`](../10_World_State_and_Flags/flags_abc.md#bx_heard) |
| [wrap](#node-wrap) | sound「(옷으로 싸서 배낭 깊이 넣는다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bx_night`](../10_World_State_and_Flags/flags_abc.md#bx_night) | 이 대화 안에서만 쓰임 |
| [`bx_opened`](../10_World_State_and_Flags/flags_abc.md#bx_opened) | 대화 [sq_feren/ring](../04_Dialogue_Database/sq_feren.md#node-ring) 선택지 1 — 선택지 조건<br>퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 단계 opened |
| [`bx_heard`](../10_World_State_and_Flags/flags_abc.md#bx_heard) | 대화 [sq_odette/sealed](../04_Dialogue_Database/sq_odette.md#node-sealed) 선택지 1 — 선택지 조건 |
