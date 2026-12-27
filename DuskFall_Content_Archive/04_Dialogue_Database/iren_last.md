# iren_last — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 6(조건 4, 판정 3) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/iren_last.json` |
| 기획 메모(원본 note_ko) | [C-이렌-3] 해시계탑 꼭대기. 해가 지려 할 때 이렌이 검을 뽑음. 끝을 고름(iren_chose_end) / 왕의 기사(iren_kept_by_king) / 주인공에게 애원(iren_begged_player). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 이어지는 장면(깃발이 켜지면 자동): [해시계탑](../02_World_and_Maps/gnomon.md) · 우선순위 40 | (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) 그리고 [동행: iren] | `data/dialogues/iren_last.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/iren_last.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이렌이 검을 뽑아 듭니다. 자루를 쥔 손…"]
  n1(["end<br/>당신을 향하던 검끝이 천천히 내려갑니다.…<br/>⚑iren_chose_end"])
  class n1 fin
  n2(["begged<br/>이렌이 당신 앞에 무릎을 꿇습니다. 그런…<br/>⚑iren_begged_player"])
  class n2 fin
  n3(["king<br/>이렌이 베스페론 곁으로 걸어가 나란히 섭…<br/>⚑iren_kept_by_king"])
  class n3 fin
  n4(["fight<br/>「밤이 오면, 저는 없어요. …미안해요.…<br/>⚑iren_fought_last<br/>－동료<br/>⚔ 전투"])
  class n4 fight
  n0 -->|"1. 성공: 별을 보고 싶다고 했잖아요. 밤이…  설득 매력 DC 18 "| n1
  n0 -.->|"1. 실패: 별을 보고 싶다고 했잖아요. 밤이…"| n4
  n0 -->|"🔒2. 성공: 흰 천을 벗은 날 이미 골랐잖아요…  설득 매력 DC 14 "| n1
  n0 -.->|"🔒2. 실패: 흰 천을 벗은 날 이미 골랐잖아요…"| n4
  n0 -->|"🔒3. 성공: 하스킨 씨는 손녀를 봤을 거예요.…  설득 매력 DC 14 "| n1
  n0 -.->|"🔒3. 실패: 하스킨 씨는 손녀를 봤을 거예요.…"| n4
  n0 -->|"🔒4. 해는 내가 잡아요. 말해 봐요. …"| n2
  n0 -->|"🔒5. 우리도 왕의 편이에요. 왕의 곁에…"| n3
  n0 -->|"6. 검 내려놔. 아니면 여기서 베겠어…"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/iren_last.json:21` · 화자 이렌 콜

> 이렌이 검을 뽑아 듭니다. 자루를 쥔 손끝 너머로 쇠가 비쳐 보입니다. 「[sad]미안해요. 정말로요. [tremble]저는 죽는 게 무서워요.[/tremble] 당신은 안 무서우세요? 그럼… 당신이 이상한 거예요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 별을 보고 싶다고 했잖아요. 밤이 와야 떠요. | 🎲 설득(매력) DC 18 | 성공 → [end](#node-end)<br>실패 → [fight](#node-fight)<br>실패 대답: 이렌이 하늘을 올려다봅니다. 아직 별은 하나도 없습니다. 「[sad]보고 싶어요. 그런데 별이 뜰 때쯤이면, 볼 눈이 없을 거예요. 저한테는요. …미안해요. 아프지 않게 할게요.[/sad]」 이렌의 숨이 멎습니다. 그리고 검이 움직입니다. | 구현 완료 — 줄거리 시뮬레이션(dead, leave)* · 엔진 실행 | `28` |
| 2 | 흰 천을 벗은 날 이미 골랐잖아요. 깜빡이는 별, 같이 봐요. | `iren_turned`<br>🎲 설득(매력) DC 14 | 성공 → [end](#node-end)<br>실패 → [fight](#node-fight)<br>실패 대답: 이렌의 손이 흰 천이 있던 어깨를 더듬습니다. 「[sad]골랐죠. 그날은 밤이 멀었으니까요. 지금은 바로 저기예요. [tremble]다시 고르라면, 못 고르겠어요.[/tremble] …미안해요. 아프지 않게 할게요.[/sad]」 이렌의 숨이 멎습니다. 그리고 검이 움직입니다. | 구현 완료 — 줄거리 시뮬레이션(dead, leave)* · 엔진 실행 | `42` |
| 3 | 하스킨 씨는 손녀를 봤을 거예요. 당신이 보내 줘서. 당신도 봐야죠. | `iren_let_one_go`<br>🎲 설득(매력) DC 14 | 성공 → [end](#node-end)<br>실패 → [fight](#node-fight)<br>실패 대답: 하스킨의 이름에 이렌이 잠깐 웃습니다. 「[smile]보셨을까요. 그랬으면 좋겠어요. 그분은 보고 싶은 얼굴이 있었으니까, 아파도 괜찮았던 거예요. 저는… 기다려 주는 분이 없어요. 미안해요. 아프지 않게 할게요.[/smile]」 이렌의 숨이 멎습니다. 그리고 검이 움직입니다. | 구현 완료 — 줄거리 시뮬레이션(dead, leave)* · 엔진 실행 | `59` |
| 4 | 해는 내가 잡아요. 말해 봐요. 살고 싶어요? | `act3_claimed_seat` | → [begged](#node-begged) | 구현 완료 — 엔진 실행 | `77` |
| 5 | 우리도 왕의 편이에요. 왕의 곁에 서요. | `act3_sided_with_vesperon` | → [king](#node-king) | 구현 완료 — 엔진 실행 | `87` |
| 6 | 검 내려놔. 아니면 여기서 베겠어. | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(dead)* · 엔진 실행 | `98` |

### node end

`data/dialogues/iren_last.json:109` · 화자 이렌 콜 · **대화 끝**

> 당신을 향하던 검끝이 천천히 내려갑니다. 「[smile]…그러네요. 보고 싶어요. 우리 별. 깜빡이는 거.[/smile]」 이렌은 검을 바닥에 내려놓습니다. 그러고는 숨이 멎어서, 바람 소리만 들립니다. 그러다 이렌이 숨을 들이쉽니다. 다 들리게, 크게 들이쉽니다.

도착 효과: 깃발 켬: [`iren_chose_end`](../10_World_State_and_Flags/flags_ghij.md#iren_chose_end)

### node begged

`data/dialogues/iren_last.json:123` · 화자 이렌 콜 · **대화 끝**

> 이렌이 당신 앞에 무릎을 꿇습니다. 그런데 검은 아직 손에 쥐고 있습니다. 「[tremble]살려 주세요.[/tremble] 당신이 신이 되면… 저를 살려 주세요. 첫 번째로요. 저, 한 번도 첫 번째였던 적이 없어요.」

도착 효과: 깃발 켬: [`iren_begged_player`](../10_World_State_and_Flags/flags_ghij.md#iren_begged_player)

### node king

`data/dialogues/iren_last.json:137` · 화자 이렌 콜 · **대화 끝**

> 이렌이 베스페론 곁으로 걸어가 나란히 섭니다. 검끝은 해 쪽을 향하고 있는데, 무언가를 지키는 사람의 자세입니다. 「첫 번째 기사. …좋은 말이네요.」

도착 효과: 깃발 켬: [`iren_kept_by_king`](../10_World_State_and_Flags/flags_ghij.md#iren_kept_by_king)

### node fight

`data/dialogues/iren_last.json:151` · 화자 이렌 콜 · **대화 끝**

> 「밤이 오면, [fade]저는 없어요.[/fade] …미안해요. 아프지 않게 할게요.」 이렌의 숨이 멎습니다. 그리고 검이 움직입니다.

도착 효과: 깃발 켬: [`iren_fought_last`](../10_World_State_and_Flags/flags_ghij.md#iren_fought_last) / 파티 이탈: 이렌 콜 / **전투 시작/적대**: 세력 `top_iren`

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [end](#node-end) | greet「별을 보고 싶다고 했잖아요. 밤이 와야 떠요.」(성공) | 깃발 켬: [`iren_chose_end`](../10_World_State_and_Flags/flags_ghij.md#iren_chose_end) |
| [begged](#node-begged) | greet「해는 내가 잡아요. 말해 봐요. 살고 싶어요?」 | 깃발 켬: [`iren_begged_player`](../10_World_State_and_Flags/flags_ghij.md#iren_begged_player) |
| [king](#node-king) | greet「우리도 왕의 편이에요. 왕의 곁에 서요.」 | 깃발 켬: [`iren_kept_by_king`](../10_World_State_and_Flags/flags_ghij.md#iren_kept_by_king) |
| [fight](#node-fight) ⚔ | greet「별을 보고 싶다고 했잖아요. 밤이 와야 떠요.」(실패) | 깃발 켬: [`iren_fought_last`](../10_World_State_and_Flags/flags_ghij.md#iren_fought_last)<br>파티 이탈: 이렌 콜<br>**전투 시작/적대**: 세력 `top_iren` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`iren_chose_end`](../10_World_State_and_Flags/flags_ghij.md#iren_chose_end) | 퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 end (완료)<br>에필로그 `iren/iren_6_haskin` — 에필로그 장면<br>에필로그 `iren/iren_6` — 에필로그 장면<br>에필로그 `iren/iren_7` — 에필로그 장면<br>에필로그 `love_iren/love_iren_sun` — 에필로그 장면 |
| [`iren_begged_player`](../10_World_State_and_Flags/flags_ghij.md#iren_begged_player) | 퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 begged (완료)<br>에필로그 `iren/iren_4` — 에필로그 장면<br>에필로그 `iren/iren_5` — 에필로그 장면 |
| [`iren_kept_by_king`](../10_World_State_and_Flags/flags_ghij.md#iren_kept_by_king) | 퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 king (완료)<br>에필로그 `iren/iren_3` — 에필로그 장면<br>에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함) |
| [`iren_fought_last`](../10_World_State_and_Flags/flags_ghij.md#iren_fought_last) | [해시계탑](../02_World_and_Maps/gnomon.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_foe`) — 인물·적 등장 조건<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 fought<br>에필로그 `iren/iren_8` — 에필로그 장면 |
