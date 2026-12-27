# camp_sayra_act3 — 사이라 벨

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 벨 / Sayra Bell |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 14(조건 6, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 5/12 방문 |
| 원본 | `data/dialogues/camp_sayra_act3.json` |
| 기획 메모(원본 note_ko) | [C-사이라-3] 마지막 야영. 마로크의 마지막 명령 — 해에 손을 뻗는 자를 쏘아라. 지키기(sayra_took_oath) / 망토를 태우기(sayra_cast_cloak). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 30 | `act3_started` | `data/dialogues/camp_sayra_act3.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `sayra_took_oath` | [after_oath](#node-after_oath) | `data/dialogues/camp_sayra_act3.json:9` |
| 2 | `sayra_cast_cloak` | [after_cast](#node-after_cast) | `data/dialogues/camp_sayra_act3.json:9` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_sayra_act3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" sayra_took_oath "| n6
  S -->|" sayra_cast_cloak "| n7
  n0["greet<br/>사이라가 편지 한 통을 쥐고 있습니다. …"]
  n1["spread<br/>사이라가 당신의 손등을 보고, 자기 활을…"]
  n2["letter<br/>당신은 편지를 받아 읽습니다. 마로크의 …"]
  n3["letter_left<br/>「쓰러지기 전에 써 두신 거래. '사이라…"]
  n4(["oath<br/>「…그래. 누군가는 그 활을 들어야 하니…<br/>⚑sayra_took_oath"])
  class n4 fin
  n5(["cast<br/>편지가 불 속에서 타들어 갑니다. 사이라…<br/>⚑sayra_cast_cloak"])
  class n5 fin
  n6["after_oath<br/>「활은 챙겼어. 쏠 일 없으면… 제일 좋…"]
  n7["after_cast<br/>「어깨가 가벼워. 이상하게.」"]
  n8(["bye<br/>「…응. 너도.」"])
  class n8 fin
  n9["close<br/>사이라가 말없이 옆으로 조금 비킵니다. …"]
  n10(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n10 fin
  n11(["close_end<br/>사이라는 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_sayra"])
  class n11 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n9
  n0 -->|"🔒2. 읽어 봐."| n2
  n0 -->|"🔒3. 읽어 봐."| n3
  n0 -->|"🔒4. (꽉 찬 원이 된 손등을 보여 준…"| n1
  n1 -->|"🔒1. 그래도 읽어 봐."| n2
  n1 -->|"🔒2. 그래도 읽어 봐."| n3
  n2 -->|"1. 명령이잖아. 지켜도 돼."| n4
  n2 -->|"2. 태워 버려."| n5
  n3 -->|"1. 명령이잖아. 지켜도 돼."| n4
  n3 -->|"2. 태워 버려."| n5
  n6 -->|"1. 쉬어."| n8
  n7 -->|"1. 쉬어."| n8
  n9 -->|"1. (그대로 조금 더 있는다)"| n10
  n9 -->|"2. …할 말이 있어요. 우리, 그만해…"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_sayra_act3.json:11` · 화자 사이라 벨

> 사이라가 편지 한 통을 쥐고 있습니다. 재망토 인장이 찍혀 있고, 얼마나 꽉 쥐었는지 귀퉁이가 벌써 구겨졌습니다. 「[stern]전령이 왔었어. 마지막 명령이래.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: sayra] | → [close](#node-close) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 읽어 봐. | 꺼짐(`dead_marok`) | → [letter](#node-letter) | 구현 완료 — 줄거리 시뮬레이션(alt, king, min, seat, side, talk, x_rite, x_walk) · 엔진 실행 | `11` |
| 3 | 읽어 봐. | `dead_marok` | → [letter_left](#node-letter_left) | 구현 완료 — 엔진 실행 | `11` |
| 4 | (꽉 찬 원이 된 손등을 보여 준다) | `mark_spread_3` | → [spread](#node-spread) | 구현 완료 — 엔진 실행 | `11` |

### node spread

`data/dialogues/camp_sayra_act3.json:12` · 화자 사이라 벨

> 사이라가 당신의 손등을 보고, 자기 활을 보고, 다시 손등을 봅니다. 「[sad]…그래서 보내셨구나.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래도 읽어 봐. | 꺼짐(`dead_marok`) | → [letter](#node-letter) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 그래도 읽어 봐. | `dead_marok` | → [letter_left](#node-letter_left) | 구현 완료 — 엔진 실행 | `12` |

### node letter

`data/dialogues/camp_sayra_act3.json:13` · 화자 사이라 벨

> 당신은 편지를 받아 읽습니다. 마로크의 편지: 「[letter]사이라. / 꼭대기에서 누군가 해에 손을 뻗으면 — 그게 누구든, 심지를 지닌 그 아이라도 — [red]쏘아라.[/red] 해를 잡는 손이 없어야 해가 진다. 너만 할 수 있다. 미안하다. — 마로크[/letter]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 명령이잖아. 지켜도 돼. | — | → [oath](#node-oath) | 구현 완료 — 줄거리 시뮬레이션(alt, king, min, seat, side, talk, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 태워 버려. | — | → [cast](#node-cast) | 구현 완료 — 엔진 실행 | `13` |

### node letter_left

`data/dialogues/camp_sayra_act3.json:14` · 화자 사이라 벨

> 「쓰러지기 전에 써 두신 거래. '사이라. 꼭대기에서 누군가 해에 손을 뻗으면 — 그게 누구든 — [red]쏘아라.[/red] 해를 잡는 손이 없어야 해가 진다. 너만 할 수 있다. 미안하다. — 마로크'」 여기까지 읽고 사이라의 목소리가 갈라집니다. 「[sad][tremble]시발.[/tremble] …단장님 죽인 사람 옆에서 이걸 읽고 있네, 내가.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 명령이잖아. 지켜도 돼. | — | → [oath](#node-oath) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 태워 버려. | — | → [cast](#node-cast) | 구현 완료 — 엔진 실행 | `14` |

### node oath

`data/dialogues/camp_sayra_act3.json:15` · 화자 사이라 벨 · **대화 끝**

> 「…그래. 누군가는 그 활을 들어야 하니까. 나라서 다행이야. 네가 안 뻗으면 쏠 일도 없어.」 사이라가 당신의 손을 봅니다. 「[sad]그러니까… [slow]뻗지 마.[/slow][/sad]」

도착 효과: 깃발 켬: [`sayra_took_oath`](../10_World_State_and_Flags/flags_stuv.md#sayra_took_oath)

### node cast

`data/dialogues/camp_sayra_act3.json:16` · 화자 사이라 벨 · **대화 끝**

> 편지가 불 속에서 타들어 갑니다. 사이라가 재로 물들인 망토까지 벗어 그 위에 던집니다. 「열다섯 해 동안 쏘는 사람이었어. 내일은 그냥… 옆에 서 있는 사람 할래.」

도착 효과: 깃발 켬: [`sayra_cast_cloak`](../10_World_State_and_Flags/flags_stuv.md#sayra_cast_cloak)

### node after_oath

`data/dialogues/camp_sayra_act3.json:17` · 화자 사이라 벨

> 「활은 챙겼어. 쏠 일 없으면… 제일 좋고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 쉬어. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, king, min, seat, side, talk, x_rite, x_walk) · 엔진 실행 | `17` |

### node after_cast

`data/dialogues/camp_sayra_act3.json:18` · 화자 사이라 벨

> 「어깨가 가벼워. 이상하게.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 쉬어. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `18` |

### node bye

`data/dialogues/camp_sayra_act3.json:19` · 화자 사이라 벨 · **대화 끝**

> 「…응. 너도.」

### node close

`data/dialogues/camp_sayra_act3.json:20` · 화자 사이라 벨

> 사이라가 말없이 옆으로 조금 비킵니다. 엉덩이 반쪽만큼입니다. 「…앉아. [whisper]넓으면 떨어지잖아.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `20` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 엔진 실행 | `20` |

### node close_stay

`data/dialogues/camp_sayra_act3.json:21` · 화자 사이라 벨 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_sayra_act3.json:22` · 화자 사이라 벨 · **대화 끝**

> 사이라는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra) / {"type": "favor", "who": "sayra", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [oath](#node-oath) | greet「읽어 봐.」 → letter「명령이잖아. 지켜도 돼.」 | 깃발 켬: [`sayra_took_oath`](../10_World_State_and_Flags/flags_stuv.md#sayra_took_oath) |
| [cast](#node-cast) | greet「읽어 봐.」 → letter「태워 버려.」 | 깃발 켬: [`sayra_cast_cloak`](../10_World_State_and_Flags/flags_stuv.md#sayra_cast_cloak) |
| [bye](#node-bye) | after_oath「쉬어.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra)<br>{"type": "favor", "who": "sayra", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sayra_took_oath`](../10_World_State_and_Flags/flags_stuv.md#sayra_took_oath) | 대화 [sayra_last](../04_Dialogue_Database/sayra_last.md) — 이어지는 장면 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 oath<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 end_oath_set (완료)<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 end_oath_endless (완료) |
| [`sayra_cast_cloak`](../10_World_State_and_Flags/flags_stuv.md#sayra_cast_cloak) | 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 cloak (완료) |
| [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra) | 에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함) |
