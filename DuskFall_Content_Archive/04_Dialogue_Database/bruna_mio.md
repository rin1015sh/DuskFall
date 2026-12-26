# bruna_mio — 미오의 어머니

| 항목 | 내용 |
|---|---|
| 화자 | 미오의 어머니 / Mio's Mother |
| 인물 | [미오의 어머니](../03_NPC_Database/mio_mother.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 10 · 선택지 6(조건 1, 판정 2) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 7/10 방문 |
| 원본 | `data/dialogues/bruna_mio.json` |
| 기획 메모(원본 note_ko) | [C-브루나-1] 바르탄 캠프, 열병에 걸린 아이 미오. 브루나도 못 고침. 브루나에게만 들리는 '상냥한 목소리'. 어느 갈래든 아이는 산다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)에게 말 걸기(칸 62,87) | 조건 없음(항상) | `data/maps/vartan_march.json:319` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`bruna_voice_answered` 또는 `bruna_voice_refused`) | [mended](#node-mended) | `data/dialogues/bruna_mio.json:12` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bruna_mio.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( bruna_voice_answered  또는  bruna_voice_…"| n9
  n0["greet<br/>천막 안에는 다섯 살쯤 된 아이가 땀에 …"]
  n1["bruna<br/>브루나가 아이의 이마에 손을 얹고 기도합…"]
  n2(["answered<br/>브루나가 눈을 감고 소리 없이 누군가를 …<br/>⚑bruna_voice_answered"])
  class n2 fin
  n3["refused<br/>브루나는 빈 구석에서 겨우 눈을 뗍니다.…"]
  n4(["refused_ok<br/>당신과 브루나는 밤새 번갈아 천을 갈아 …<br/>⚑bruna_voice_refused"])
  class n4 fin
  n5(["refused_long<br/>열은 사흘을 더 갑니다. 브루나는 그동안…<br/>⚑bruna_voice_refused"])
  class n5 fin
  n6(["med_ok<br/>당신은 아이의 겉옷을 벗기고 목과 겨드랑…"])
  class n6 fin
  n7(["med_fail<br/>아이의 이마가 불덩이 같습니다. 그런데 …"])
  class n7 fin
  n8(["leave<br/>「…네.」 어머니는 당신을 돌아보지 않습…"])
  class n8 fin
  n9(["mended<br/>아이는 곤히 자고 있고, 이마도 다 식었…"])
  class n9 fin
  n0 -->|"🔒1.  브루나  (브루나가 아이 이마에…"| n1
  n0 -->|"2. 성공: 이마 좀 짚어 볼게요. 이불부터 …  의학 지혜 DC 14 "| n6
  n0 -.->|"2. 실패: 이마 좀 짚어 볼게요. 이불부터 …"| n7
  n0 -->|"3. 미안해요. 우리가 할 수 있는 게…"| n8
  n1 -->|"1. 불러요, 브루나. 누구든 간에 애…"| n2
  n1 -->|"2. 부르지 마요. 이름도 안 대는 목…"| n3
  n3 -->|"1. 성공: 천은 제가 짤게요. 한숨이라도 자…  의학 지혜 DC 14 "| n4
  n3 -.->|"1. 실패: 천은 제가 짤게요. 한숨이라도 자…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bruna_mio.json:21` · 화자 미오의 어머니

> 천막 안에는 다섯 살쯤 된 아이가 땀에 흠뻑 젖어 누워 있습니다. 젖은 천을 짜던 어머니가 당신을 보고 벌떡 일어섭니다. 「사제님 오신 거죠? [tremble]제발요.[/tremble] 사흘째 열이 안 내려요. 물도 자꾸 게워 내고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [브루나] (브루나가 아이 이마에 손을 얹는다) | [동행: bruna] | → [bruna](#node-bruna) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `28` |
| 2 | 이마 좀 짚어 볼게요. 이불부터 걷고요. | 🎲 의학(지혜) DC 14 | 성공 → [med_ok](#node-med_ok)<br>실패 → [med_fail](#node-med_fail) | 구현 완료 — 줄거리 시뮬레이션(solo, talk) · 엔진 실행 | `38` |
| 3 | 미안해요. 우리가 할 수 있는 게 없어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `51` |

### node bruna

`data/dialogues/bruna_mio.json:60` · 화자 미오의 어머니

> 브루나가 아이의 이마에 손을 얹고 기도합니다. 끝나면 처음부터 다시 하는데, 세 번째가 되어도 아이의 숨은 그대로 가쁩니다. 브루나: 「[surprise]잠깐만요, 제가 한 줄 빼먹었나 봐요. …안 들으시네. 이런 염— 아니, 죄송해요, 어머니.[/surprise]」 그러다 브루나의 고개가 천막의 빈 구석으로 돌아갑니다. 브루나: 「저기서 누가 대답을 해요. 자기를 부르래요. 그럼 애가 안 아플 거래요. [whisper]목소리가, 참 다정해요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 불러요, 브루나. 누구든 간에 애부터 살려야죠. | — | → [answered](#node-answered) | 구현 완료 — 줄거리 시뮬레이션(leave, x_walk) · 엔진 실행 | `67` |
| 2 | 부르지 마요. 이름도 안 대는 목소리잖아요. 다른 방법을 찾아요. | — | → [refused](#node-refused) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, x_erase, x_rite) · 엔진 실행 | `74` |

### node answered

`data/dialogues/bruna_mio.json:83` · 화자 미오의 어머니 · **대화 끝**

> 브루나가 눈을 감고 소리 없이 누군가를 부릅니다. 그러자 손이 호박빛으로 달아오르고, 아이가 깊은 숨을 쉬더니 열이 그 자리에서 내립니다. 어머니는 아이를 끌어안고 웁니다. 브루나는 낯선 물건이라도 보듯 제 손을 뒤집어 봅니다. 브루나: 「…고맙다고 해야 하는데요, 이거. 누구 앞으로 해야 할지를 모르겠네.」

도착 효과: 깃발 켬: [`bruna_voice_answered`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_answered) / 경험치 +50(맵별 배율 적용)

### node refused

`data/dialogues/bruna_mio.json:101` · 화자 미오의 어머니

> 브루나는 빈 구석에서 겨우 눈을 뗍니다. 소매를 걷는 손이 떨리는 걸 보면, 쉬운 일이 아니었던 모양입니다. 브루나: 「그래요. 그래야죠. 자, 물 더 가져와요. 우물 제일 밑에 있는 걸로, 차가운 거. 밤새 갈아 줄 거니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 천은 제가 짤게요. 한숨이라도 자 둬요. | 🎲 의학(지혜) DC 14 | 성공 → [refused_ok](#node-refused_ok)<br>실패 → [refused_long](#node-refused_long) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, x_erase, x_rite) · 엔진 실행 | `101` |

### node refused_ok

`data/dialogues/bruna_mio.json:102` · 화자 미오의 어머니 · **대화 끝**

> 당신과 브루나는 밤새 번갈아 천을 갈아 줍니다. 천막 밖은 똑같은 저녁빛이지만 이쯤을 새벽이라 부르기로 했을 때, 열이 조금씩 내리기 시작합니다. 브루나는 물통에 걸터앉아 젖은 양말을 벗어 짭니다. 브루나: 「[smile]봐요. 신 없이도 되네. 발이 좀 젖을 뿐이지.[/smile]」

도착 효과: 깃발 켬: [`bruna_voice_refused`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_refused) / 경험치 +50(맵별 배율 적용)

### node refused_long

`data/dialogues/bruna_mio.json:120` · 화자 미오의 어머니 · **대화 끝**

> 열은 사흘을 더 갑니다. 브루나는 그동안 자리에 눕지 않고 앉은 채로만 좁니다. 사흘째 되는 날, 아이가 눈을 뜨고 물을 달라고 합니다. 어머니가 알려 주려고 돌아보니, 브루나는 젖은 천을 손에 쥔 채 잠들어 있습니다.

도착 효과: 깃발 켬: [`bruna_voice_refused`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_refused)

### node med_ok

`data/dialogues/bruna_mio.json:134` · 화자 미오의 어머니 · **대화 끝**

> 당신은 아이의 겉옷을 벗기고 목과 겨드랑이에 찬 천을 대 줍니다. 열은 그대로지만 가쁘던 숨이 고르게 잦아듭니다. 어머니도 곁에서 그 숨을 하나하나 세고 있습니다. 「[smile]숨소리가 달라졌어요. 고마워요. …사제님이 오시면, 그때는 열도 내릴까요?[/smile]」

### node med_fail

`data/dialogues/bruna_mio.json:142` · 화자 미오의 어머니 · **대화 끝**

> 아이의 이마가 불덩이 같습니다. 그런데 상처도 물린 자국도 없어서, 당신의 손은 어디를 짚어야 할지 모르고 멈춥니다. 어머니가 그 손을 보고 있습니다. 「[sad]…괜찮아요. 다들 거기서 멈추더라고요. 사제님을 찾아봐야겠어요.[/sad]」

### node leave

`data/dialogues/bruna_mio.json:150` · 화자 미오의 어머니 · **대화 끝**

> 「[sad]…네.[/sad]」 어머니는 당신을 돌아보지 않습니다. 다 짜서 물도 안 나오는 천을 또 짜고 있습니다.

### node mended

`data/dialogues/bruna_mio.json:158` · 화자 미오의 어머니 · **대화 끝**

> 아이는 곤히 자고 있고, 이마도 다 식었습니다. 어머니는 아이가 깰까 봐 입 모양으로만 고맙다고 말합니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [answered](#node-answered) | greet「 브루나  (브루나가 아이 이마에 손을 얹는다)」 → bruna「불러요, 브루나. 누구든 간에 애부터 살려야죠.」 | 깃발 켬: [`bruna_voice_answered`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_answered)<br>경험치 +50(맵별 배율 적용) |
| [refused_ok](#node-refused_ok) | greet「 브루나  (브루나가 아이 이마에 손을 얹는다)」 → bruna「부르지 마요. 이름도 안 대는 목소리잖아요. 다…」 → refused「천은 제가 짤게요. 한숨이라도 자 둬요.」(성공) | 깃발 켬: [`bruna_voice_refused`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_refused)<br>경험치 +50(맵별 배율 적용) |
| [refused_long](#node-refused_long) | greet「 브루나  (브루나가 아이 이마에 손을 얹는다)」 → bruna「부르지 마요. 이름도 안 대는 목소리잖아요. 다…」 → refused「천은 제가 짤게요. 한숨이라도 자 둬요.」(실패) | 깃발 켬: [`bruna_voice_refused`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_refused) |
| [med_ok](#node-med_ok) | greet「이마 좀 짚어 볼게요. 이불부터 걷고요.」(성공) | 변화 없음 |
| [med_fail](#node-med_fail) | greet「이마 좀 짚어 볼게요. 이불부터 걷고요.」(실패) | 변화 없음 |
| [leave](#node-leave) | greet「미안해요. 우리가 할 수 있는 게 없어요.」 | 변화 없음 |
| [mended](#node-mended) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bruna_voice_answered`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_answered) | 대화 [camp_bruna_act1/greet](../04_Dialogue_Database/camp_bruna_act1.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [olune_last/voice](../04_Dialogue_Database/olune_last.md#node-voice) 선택지 3 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`) — 인물·적 등장 조건<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 answered |
| [`bruna_voice_refused`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_refused) | 대화 [camp_bruna_act1/greet](../04_Dialogue_Database/camp_bruna_act1.md#node-greet) 선택지 4 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`) — 인물·적 등장 조건<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 refused |
