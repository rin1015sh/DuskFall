# nh_yol — 욜 하른

| 항목 | 내용 |
|---|---|
| 화자 | 욜 하른 / Yol Harn |
| 인물 | [욜 하른](../03_NPC_Database/yol_harn.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 9(조건 4, 판정 1) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 3/6 방문 |
| 원본 | `data/dialogues/nh_yol.json` |
| 기획 메모(원본 note_ko) | 스스로 타러 온 사람. 헤스타의 샌들, 증거, 설득 가운데 하나로 마음을 돌린다. 하룬과 손잡으면 정오에 든다(nh_yol_burned). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)에게 말 걸기(칸 46,67) | `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`) | `data/maps/noonhold.json:91` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)에게 말 걸기(칸 182,9) | 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`) | `data/maps/noonhold.json:130` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nh_yol_free` | [home](#node-home) | `data/dialogues/nh_yol.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_yol.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nh_yol_free "| n5
  n0["greet<br/>남자는 벽을 보고 앉아 있습니다. 문이 …"]
  n1["hesta<br/>그제야 욜이 고개를 돌립니다. 「…끈은 …"]
  n2["proof<br/>욜이 헐어 버린 제 손등을 들여다봅니다.…"]
  n3(["no<br/>「나와서 안 보이는 게 아니라, 나아서 …<br/>⚑nh_yol_met"])
  class n3 fin
  n4(["leave<br/>「고맙소. 말리지 않은 사람은 처음이오.…<br/>⚑nh_yol_met"])
  class n4 fin
  n5["home<br/>욜이 표식이 그대로 남은 손등을 펴 보입…"]
  n0 -->|"🔒1. 헤스타가 샌들을 깁고 있어요. 두…"| n1
  n0 -->|"🔒2. 명부에 나간 사람이 없어요. 재 …"| n2
  n0 -->|"3. 성공: 거기서 나온 사람은 하나도 없어요…  설득 매력 DC 13 "| n2
  n0 -.->|"3. 실패: 거기서 나온 사람은 하나도 없어요…"| n3
  n0 -->|"🔒4. 원장은 이제 없어요. 차례도 없고…"| n2
  n0 -->|"5. 타고 싶으면 타세요. 안 말려요."| n4
  n0 -->|"🔒6. 욜, 일어나요. 내려가서 헤스타한…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_yol.json:10` · 화자 욜 하른

> 남자는 벽을 보고 앉아 있습니다. 문이 열렸는데도 돌아보지 않습니다. 얼마나 문질러 씻었는지 손등이 다 헐었습니다. 「난 갇힌 게 아니오. 차례를 받은 거요. 내일 정오라오. 여긴 늘 정오지만, [slow]내 정오는 내일이오.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 헤스타가 샌들을 깁고 있어요. 두 켤레요. | `nh_hesta_met` | → [hesta](#node-hesta) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 명부에 나간 사람이 없어요. 재 속엔 단추가 있었고요. | `nh_register` 그리고 `nh_ash_seen` | → [proof](#node-proof) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 거기서 나온 사람은 하나도 없어요. 같이 내려가요. | 🎲 설득(매력) DC 13 | 성공 → [proof](#node-proof)<br>실패 → [no](#node-no) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 원장은 이제 없어요. 차례도 없고요. | `nh_harun_down` | → [proof](#node-proof)<br>대답(도착 글 대신): 욜이 천천히 당신을 돌아봅니다. 「[surprise]…그럼 내 정오는 안 오는 거요?[/surprise]」 그는 헐어 버린 손등을 한참 들여다보다가 소매를 내립니다. 「[tired][slow]이대로 사는 수밖에 없겠군.[/slow] 그 사람은 늘 그러라고 했는데. …내려가겠소.[/tired]」 | 구현 완료 — 엔진 실행 | `10` |
| 5 | 타고 싶으면 타세요. 안 말려요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 욜, 일어나요. 내려가서 헤스타한테 얼굴부터 보여 줘요. | `suggested` | → [proof](#node-proof) | 구현 완료 — 엔진 실행 | `10` |

### node hesta

`data/dialogues/nh_yol.json:11` · 화자 욜 하른

> 그제야 욜이 고개를 돌립니다. 「…끈은 달았소?」 당신의 대답을 듣고 그가 일어서는데, 무릎이 한 번에 펴지지 않습니다. 「[sad]그 사람은 끈을 맨 나중에 달아. 내가 온 다음에 길이를 재려고. [tremble]화났겠군. 많이 났겠어.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 많이요. 지하에 재 버리는 구멍이 있어요. 그리로 나가요. | — | 깃발 켬: [`nh_yol_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_free) / 깃발 켬: [`nh_yol_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_met) / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node proof

`data/dialogues/nh_yol.json:12` · 화자 욜 하른

> 욜이 헐어 버린 제 손등을 들여다봅니다. 「[sad]나 하나 타는 건 괜찮다고 믿었소. 이게 없어지기만 하면 되니까. 그런데 [slow]재는 그 사람이 받게 되겠군.[/slow] 그건… 생각을 안 했소.[/sad]」 그러고는 소매를 내려 표식을 덮습니다. 「내려가겠소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 지하에 재 버리는 구멍이 있어요. 그리로 나가면 돼요. | — | 깃발 켬: [`nh_yol_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_free) / 깃발 켬: [`nh_yol_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_met) / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node no

`data/dialogues/nh_yol.json:13` · 화자 욜 하른 · **대화 끝**

> 「[stern]나와서 안 보이는 게 아니라, 나아서 간 거요. [slow]나을 사람은 의심하지 않소.[/slow] 그래서 낫는 거요.[/stern]」 그는 다시 벽을 보고 앉아, 헐어 버린 손등을 다른 손으로 덮습니다.

도착 효과: 깃발 켬: [`nh_yol_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_met) / 대화 끝

### node leave

`data/dialogues/nh_yol.json:14` · 화자 욜 하른 · **대화 끝**

> 「[sad]고맙소. 말리지 않은 사람은 처음이오.[/sad]」 욜은 끝내 돌아보지 않습니다. 그런데 고맙다면서도 어깨는 축 내려앉습니다.

도착 효과: 깃발 켬: [`nh_yol_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_met) / 대화 끝

### node home

`data/dialogues/nh_yol.json:15` · 화자 욜 하른

> 욜이 표식이 그대로 남은 손등을 펴 보입니다. 「[smile]손은 그대로요. 이 사람이 이쪽 손을 잡고 자오. 바꿔 달라고 했더니 싫다는구려.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 손이 좋은가 봐요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [no](#node-no) | greet「거기서 나온 사람은 하나도 없어요. 같이 내려가…」(실패) | 깃발 켬: [`nh_yol_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_met)<br>대화 끝 |
| [leave](#node-leave) | greet「타고 싶으면 타세요. 안 말려요.」 | 깃발 켬: [`nh_yol_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_met)<br>대화 끝 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_yol_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_free) | 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [nh_hesta](../04_Dialogue_Database/nh_hesta.md) — 시작 노드 갈림(home)<br>대화 [nh_hesta/again](../04_Dialogue_Database/nh_hesta.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 yol_free<br>사건 장부 `d_nh_yol_free` — 사건 장부 |
| [`nh_yol_met`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_met) | 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [nh_hesta/again](../04_Dialogue_Database/nh_hesta.md#node-again) 선택지 1 — 선택지 조건<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 시작 |
