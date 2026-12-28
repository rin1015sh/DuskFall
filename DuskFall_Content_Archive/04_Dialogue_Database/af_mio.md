# af_mio — 미오

| 항목 | 내용 |
|---|---|
| 화자 | 미오 / Mio |
| 인물 | [미오의 어머니](../03_NPC_Database/mio_mother.md), [미오](../03_NPC_Database/mio.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 8(조건 2, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 6/7 방문 |
| 원본 | `data/dialogues/af_mio.json` |
| 기획 메모(원본 note_ko) | 종 3 뒤 방앗간의 미오와 어머니 — 열이 내린 아이가 브루나를 찾아 경계를 넘었다. mio_keeps_bell → 브루나 결말 한 장 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)에게 말 걸기(칸 22,114) | `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) | `data/maps/amber_fields.json:1451` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)에게 말 걸기(칸 23,114) | `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) | `data/maps/amber_fields.json:1463` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/af_mio.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>아이는 열이 다 내렸는데도 이마에 젖은 …"]
  n1["why<br/>「열이 안 내릴 때 옆에 있던 사람이 여…"]
  n2["bruna<br/>브루나가 이마에서 손등을 떼는 동안, 아…<br/>⚑mio_met"]
  n3["bell<br/>「브루나 아저씨가 가르쳐 줬어요. 세게 …"]
  n4(["keeper<br/>어머니가 어쩔까 하고 아이를 봅니다. 아…<br/>⚑mio_keeps_bell"])
  class n4 fin
  n5(["grown<br/>아이가 입을 삐죽 내밀자 어머니가 웃음을…<br/>⚑mio_mother_keeps_bell"])
  class n5 fin
  n6(["bye<br/>아이는 이마의 천을 풀었다가 더 단단히 …"])
  class n6 fin
  n0 -->|"🔒1.  브루나  (브루나가 이마에 손등…"| n2
  n0 -->|"2. 엄마랑 여기까지 걸어왔어? 왜?"| n1
  n0 -->|"🔒3. 종 치는 법은 배웠어?"| n3
  n0 -->|"4. 이마 식었네. 다행이다."| n6
  n1 -->|"1. 글쎄. 그건 종 주인한테 물어봐야…"| n0
  n2 -->|"1. 그 차례, 천천히 왔으면 좋겠네요…"| n0
  n3 -->|"1. 미오가 하면 되겠네요. 끝까지 손…"| n4
  n3 -->|"2. 아이한테는 너무 무거운 일이에요.…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/af_mio.json:13` · 화자 미오

> 아이는 열이 다 내렸는데도 이마에 젖은 천을 두르고 있습니다. 턱은 잔뜩 치켜들었습니다. 「[proud]나 이제 안 뜨거워요. 만져 봐도 돼요. 엄마가 아무나 만지게 하지 말랬는데, 당신은 아무나 아니래요.[/proud]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [브루나] (브루나가 이마에 손등을 댄다) | [동행: bruna] 그리고 꺼짐(`mio_met`) | → [bruna](#node-bruna) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, x_rite, x_walk) · 엔진 실행 | `20` |
| 2 | 엄마랑 여기까지 걸어왔어? 왜? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `32` |
| 3 | 종 치는 법은 배웠어? | `mio_met` 그리고 꺼짐(`mio_keeps_bell`) | → [bell](#node-bell) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, x_rite, x_walk) · 엔진 실행 | `39` |
| 4 | 이마 식었네. 다행이다. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `50` |

### node why

`data/dialogues/af_mio.json:60` · 화자 미오

> 「열이 안 내릴 때 옆에 있던 사람이 여기로 갔대서요. 엄마는 고맙다고 하러 왔고, 나는 그 종 보러 왔어요. 허리에 달린 거. 소리 안 내던데. 고장 났어요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 글쎄. 그건 종 주인한테 물어봐야겠는데. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `67` |

### node bruna

`data/dialogues/af_mio.json:76` · 화자 미오

> 브루나가 이마에서 손등을 떼는 동안, 아이는 벌써 브루나의 허리에 달린 종을 만지작거립니다. 브루나: 「[smile]식었네요. 진짜로. …이거 고장 난 거 아니에요. 차례를 기다리는 거예요. 누가 다 끝냈을 때, 잘 끝냈을 때 치는 거라서.[/smile]」 「못 끝내면요?」 그 말에 종을 쥔 브루나의 손이 멈춥니다. 브루나: 「그때도 쳐요. [slow]그때는 더 크게요.[/slow]」

도착 효과: 깃발 켬: [`mio_met`](../10_World_State_and_Flags/flags_klmn.md#mio_met) / 경험치 +80(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 차례, 천천히 왔으면 좋겠네요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, x_rite, x_walk) · 엔진 실행 | `76` |

### node bell

`data/dialogues/af_mio.json:77` · 화자 미오

> 「[proud]브루나 아저씨가 가르쳐 줬어요. 세게 치는 게 아니래요. 치고 나서 손을 안 떼는 거래요. 끝날 때까지.[/proud]」 옆에 있던 어머니가 아이의 머리를 쓸어 넘겨 줍니다. 미오의 어머니: 「[smile]방앗간에 작은 사당을 하나 놓기로 했어요. 누가 돌볼지는 아직인데… 애가 자꾸 자기래요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 미오가 하면 되겠네요. 끝까지 손을 안 떼니까. | — | → [keeper](#node-keeper) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, x_rite, x_walk) · 엔진 실행 | `84` |
| 2 | 아이한테는 너무 무거운 일이에요. 어른이 하세요. | — | → [grown](#node-grown) | 구현 완료 — 엔진 실행 | `92` |

### node keeper

`data/dialogues/af_mio.json:102` · 화자 미오 · **대화 끝**

> 어머니가 어쩔까 하고 아이를 봅니다. 아이는 벌써 종을 달라고 손을 내밀고 있습니다. 미오의 어머니: 「[smile]그럼 어른 될 때까지는 내가 옆에 있을게요. …종은 하나 더 만들어야겠네요. 작은 걸로.[/smile]」

도착 효과: 깃발 켬: [`mio_keeps_bell`](../10_World_State_and_Flags/flags_klmn.md#mio_keeps_bell)

### node grown

`data/dialogues/af_mio.json:116` · 화자 미오 · **대화 끝**

> 아이가 입을 삐죽 내밀자 어머니가 웃음을 터뜨립니다. 미오의 어머니: 「[smile]그래요. 애는 애 일을 해야죠. 뛰고, 넘어지고. 내가 할게요. 나도 사흘 밤 손을 안 뗐으니까.[/smile]」

도착 효과: 깃발 켬: [`mio_mother_keeps_bell`](../10_World_State_and_Flags/flags_klmn.md#mio_mother_keeps_bell)

### node bye

`data/dialogues/af_mio.json:130` · 화자 미오 · **대화 끝**

> 아이는 이마의 천을 풀었다가 더 단단히 고쳐 묶습니다. 「[proud]이건 안 벗을 거예요. 이겨서 받은 거니까.[/proud]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [keeper](#node-keeper) | greet「종 치는 법은 배웠어?」 → bell「미오가 하면 되겠네요. 끝까지 손을 안 떼니까.」 | 깃발 켬: [`mio_keeps_bell`](../10_World_State_and_Flags/flags_klmn.md#mio_keeps_bell) |
| [grown](#node-grown) | greet「종 치는 법은 배웠어?」 → bell「아이한테는 너무 무거운 일이에요. 어른이 하세요…」 | 깃발 켬: [`mio_mother_keeps_bell`](../10_World_State_and_Flags/flags_klmn.md#mio_mother_keeps_bell) |
| [bye](#node-bye) | greet「이마 식었네. 다행이다.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`mio_met`](../10_World_State_and_Flags/flags_klmn.md#mio_met) | 이 대화 안에서만 쓰임 |
| [`mio_keeps_bell`](../10_World_State_and_Flags/flags_klmn.md#mio_keeps_bell) | 에필로그 `bruna/bruna_mio` — 에필로그 장면 |
| [`mio_mother_keeps_bell`](../10_World_State_and_Flags/flags_klmn.md#mio_mother_keeps_bell) | 에필로그 `byroads/mio_bell` — 에필로그 장면 |
