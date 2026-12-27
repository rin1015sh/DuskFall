# tis_last_night — 티스 마르로우

| 항목 | 내용 |
|---|---|
| 화자 | 티스 마르로우 / Tis Marrow |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 4(조건 2, 판정 2) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/tis_last_night.json` |
| 기획 메모(원본 note_ko) | [C-티스-3] 마지막 야영 천막. 아버지 페르의 마지막 밤. 커튼 뒤 엄마 목소리(tis_last_lie) / 커튼을 걷음(tis_curtain_opened). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 50 | `last_night_seen` 그리고 꺼짐(`tis_last_night_seen`) | `data/dialogues/tis_last_night.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tis_last_night.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>커튼 너머 침상에서 페르가 얕게 숨을 쉬…<br/>⚑tis_last_night_seen"]
  n1(["lie<br/>티스의 입이 '아빠' 하고 부르려는 모양…<br/>⚑tis_last_lie"])
  class n1 fin
  n2(["curtain<br/>티스가 커튼을 걷습니다. 이번에는 제 목…<br/>⚑tis_curtain_opened"])
  class n2 fin
  n3(["mother<br/>로웨나가 천막 안으로 들어섭니다. 커튼 …<br/>⚑tis_curtain_opened<br/>⚑tis_family_together"])
  class n3 fin
  n0 -->|"1. (말없이 곁에 선다)"| n1
  n0 -->|"2. 성공: 엄마 말고 네가 대답해, 티스. …  설득 매력 DC 16 "| n2
  n0 -.->|"2. 실패: 엄마 말고 네가 대답해, 티스. …"| n1
  n0 -->|"🔒3. 성공: 그날 밤 '티스' 하고 불렀던 그…  설득 매력 DC 13 "| n2
  n0 -.->|"🔒3. 실패: 그날 밤 '티스' 하고 불렀던 그…"| n1
  n0 -->|"🔒4. (밖에서 서성이는 로웨나를 들여보…"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tis_last_night.json:21` · 화자 티스 마르로우

> 커튼 너머 침상에서 페르가 얕게 숨을 쉬고 있습니다. 해가 지려 하자, 멈춰 있던 병도 다시 흐르기 시작한 겁니다. 페르: 「[fade]로웨나? 거기 있어?[/fade]」 티스는 대답하지 못합니다. 대신 당신의 소매 끝을 잡고 놓지 않습니다.

도착 효과: 깃발 켬: [`tis_last_night_seen`](../10_World_State_and_Flags/flags_stuv.md#tis_last_night_seen)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (말없이 곁에 선다) | — | → [lie](#node-lie) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, seat, side, side_fight, x_rite, x_walk)* · 엔진 실행 | `34` |
| 2 | 엄마 말고 네가 대답해, 티스. 네 목소리로. | 🎲 설득(매력) DC 16 | 성공 → [curtain](#node-curtain)<br>실패 → [lie](#node-lie)<br>실패 대답: 「[sad][whisper]내 목소리로 하면… 아빠가 엄마는 어디 갔냐고 물을 거야. 오늘은 그거 대답 못 해.[/whisper][/sad]」 티스가 커튼 뒤에 섭니다. 그리고 거기서 나온 것은 엄마 목소리입니다. 「'[wave]나 여기 있어, 페르. 자.[/wave]'」 페르가 그 목소리를 듣고 웃습니다. 페르: 「[smile]…응. 거기 있구나. 다행이다.[/smile]」 페르는 곧 잠이 듭니다. 아침이 오지 않는 밤 내내, 티스는 커튼 뒤에서 같은 말을 되풀이합니다. | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, seat, side, side_fight, x_rite, x_walk)* · 엔진 실행 | `42` |
| 3 | 그날 밤 '티스' 하고 불렀던 그 목소리 있잖아. 아빠한테도 들려줘. | `tis_own_voice`<br>🎲 설득(매력) DC 13 | 성공 → [curtain](#node-curtain)<br>실패 → [lie](#node-lie)<br>실패 대답: 티스가 '아빠' 하고 입 모양만 만들어 봅니다. 소리는 나오지 않습니다. 「[sad][whisper]…안 나와. 그날은 나왔는데. 엄마 목소리는 나와. 8년을 했으니까.[/whisper][/sad]」 커튼 뒤로 들어간 티스가 엄마 목소리를 냅니다. 「'[wave]나 여기 있어, 페르. 자.[/wave]'」 페르: 「[smile]…응. 거기 있구나. 다행이다.[/smile]」 페르는 웃으면서 잠이 듭니다. 아침이 오지 않는 밤 내내, 티스는 커튼 뒤에서 같은 말을 되풀이합니다. | 구현 완료 — 줄거리 시뮬레이션(dead, fight, king, seat, side, side_fight, x_rite, x_walk)* · 엔진 실행 | `56` |
| 4 | (밖에서 서성이는 로웨나를 들여보낸다) | `tis_mother_tricked` | → [mother](#node-mother) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `73` |

### node lie

`data/dialogues/tis_last_night.json:87` · 화자 티스 마르로우 · **대화 끝**

> 티스의 입이 '아빠' 하고 부르려는 모양으로 벌어졌다가 닫힙니다. 결국 커튼 뒤에서 나온 것은 엄마 목소리입니다. 「'[wave]나 여기 있어, 페르. 자.[/wave]'」 페르가 그 목소리를 듣고 웃습니다. 페르: 「[smile]…응. 거기 있구나. [fade]다행이다.[/fade][/smile]」 페르는 곧 잠이 듭니다. 아침이 오지 않는 밤 내내, 티스는 커튼 뒤에서 같은 말을 되풀이합니다.

도착 효과: 깃발 켬: [`tis_last_lie`](../10_World_State_and_Flags/flags_stuv.md#tis_last_lie)

### node curtain

`data/dialogues/tis_last_night.json:101` · 화자 티스 마르로우 · **대화 끝**

> 티스가 커튼을 걷습니다. 이번에는 제 목소리입니다. 「아빠. 나야. [drop]티스.[/drop]」 페르가 눈을 깜박이며 티스를 봅니다. 페르: 「[surprise]…티스? 많이 컸네. 엄마는?[/surprise]」 「[smile]엄마는… 잘 있어. 아빠, 나 이제 거짓말 안 해. 그래서 이 말만 할게. [slow]사랑해.[/slow] …까먹어도 돼. 또 말해 줄게.[/smile]」 페르는 웃으면서 잠이 듭니다. 티스는 커튼을 도로 치지 않습니다.

도착 효과: 깃발 켬: [`tis_curtain_opened`](../10_World_State_and_Flags/flags_stuv.md#tis_curtain_opened)

### node mother

`data/dialogues/tis_last_night.json:115` · 화자 티스 마르로우 · **대화 끝**

> 로웨나가 천막 안으로 들어섭니다. 커튼 앞에서 잠깐 멈추더니, 제 손으로 걷습니다. 로웨나: 「[sad]페르. 나 왔어. 늦었지.[/sad]」 페르가 눈을 뜹니다. 페르: 「[smile]…로웨나. 목소리가 좀 변했네.[/smile]」 티스가 두 손으로 제 입을 틀어막습니다. 8년 동안 흉내 낸 목소리의 진짜 주인이 바로 앞에 있습니다. 막은 손 사이로 웃음이 새더니, 곧 울음이 따라 나옵니다.

도착 효과: 깃발 켬: [`tis_curtain_opened`](../10_World_State_and_Flags/flags_stuv.md#tis_curtain_opened) / 깃발 켬: [`tis_family_together`](../10_World_State_and_Flags/flags_stuv.md#tis_family_together)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [lie](#node-lie) | greet「(말없이 곁에 선다)」 | 깃발 켬: [`tis_last_lie`](../10_World_State_and_Flags/flags_stuv.md#tis_last_lie) |
| [curtain](#node-curtain) | greet「엄마 말고 네가 대답해, 티스. 네 목소리로.」(성공) | 깃발 켬: [`tis_curtain_opened`](../10_World_State_and_Flags/flags_stuv.md#tis_curtain_opened) |
| [mother](#node-mother) | greet「(밖에서 서성이는 로웨나를 들여보낸다)」 | 깃발 켬: [`tis_curtain_opened`](../10_World_State_and_Flags/flags_stuv.md#tis_curtain_opened)<br>깃발 켬: [`tis_family_together`](../10_World_State_and_Flags/flags_stuv.md#tis_family_together) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tis_last_night_seen`](../10_World_State_and_Flags/flags_stuv.md#tis_last_night_seen) | 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 night |
| [`tis_last_lie`](../10_World_State_and_Flags/flags_stuv.md#tis_last_lie) | 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 last_lie (완료)<br>에필로그 `tis/tis_2` — 에필로그 장면<br>에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함) |
| [`tis_curtain_opened`](../10_World_State_and_Flags/flags_stuv.md#tis_curtain_opened) | 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 curtain (완료)<br>에필로그 `tis/tis_4` — 에필로그 장면<br>에필로그 `tis/tis_5` — 에필로그 장면<br>에필로그 `tis/tis_6` — 에필로그 장면 |
| [`tis_family_together`](../10_World_State_and_Flags/flags_stuv.md#tis_family_together) | 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 family<br>에필로그 `tis/tis_4` — 에필로그 장면 |
