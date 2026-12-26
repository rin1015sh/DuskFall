# orel_letters — 편지 묶음

| 항목 | 내용 |
|---|---|
| 화자 | 편지 묶음 / A Bundle of Letters |
| 인물 | [오렐 수사](../03_NPC_Database/orel.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 6(조건 2, 판정 2) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/8 방문 |
| 원본 | `data/dialogues/orel_letters.json` |
| 기획 메모(원본 note_ko) | 저녁의 집 원장 책상의 편지 묶음 — 오렐이 우리를 적어 보낸 것(기획서 6-6). orel_letters_read → 여관의 오렐, swapped → 광장의 수사 하나가 빠진다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 `orel_letters` | 꺼짐(`orel_letters_read`) | `data/dialogues/orel_letters.json:166` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/orel_letters.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>책상 위에 편지 다섯 통이 흰 끈으로 묶…"]
  n1(["seen<br/>당신이 빼낸 끈이 책상을 스치며 작은 소…"])
  class n1 fin
  n2["read<br/>「원장님께. 반쪽 해를 지닌 분들은 오늘…<br/>⚑orel_letters_read"]
  n3(["swapped<br/>당신은 다섯 통을 옆에 펴 놓고 한 획씩…<br/>⚑orel_letters_swapped"])
  class n3 fin
  n4(["blot<br/>잉크가 번져서 '친절한'이라는 글자가 뭉…"])
  class n4 fin
  n5(["taken<br/>당신은 편지 다섯 통을 품에 넣습니다. …<br/>⚑orel_letters_taken"])
  class n5 fin
  n6(["leave_read<br/>당신은 끈을 원래대로 묶어 놓습니다. 두…"])
  class n6 fin
  n7(["leave<br/>당신은 편지 묶음을 그대로 둡니다. 끈은…"])
  class n7 fin
  n0 -->|"🔒1. (묶음을 푼다)"| n2
  n0 -->|"🔒2. 성공: (원장이 등을 돌린 사이 맨 위 …  손재주 민첩 DC 13 "| n2
  n0 -.->|"🔒2. 실패: (원장이 등을 돌린 사이 맨 위 …"| n1
  n0 -->|"3. (그대로 둔다)"| n7
  n2 -->|"1. 성공: (오렐의 글씨로 한 통을 더 쓴다…  기만 매력 DC 14 "| n3
  n2 -.->|"1. 실패: (오렐의 글씨로 한 통을 더 쓴다…"| n4
  n2 -->|"2. (편지를 챙긴다)"| n5
  n2 -->|"3. (도로 묶어 둔다)"| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/orel_letters.json:13` · 화자 편지 묶음

> 책상 위에 편지 다섯 통이 흰 끈으로 묶여 있습니다. 맨 위 편지의 글씨가 낯익습니다. 당신이 아는 [b]오렐 수사[/b]의 글씨입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (묶음을 푼다) | (`serei_went_down` 또는 `dead_serei` 또는 `house_seized` 또는 `house_kept_freed` 또는 `house_protected`) | → [read](#node-read) | 구현 완료 — 엔진 실행 | `20` |
| 2 | (원장이 등을 돌린 사이 맨 위 것만 뺀다) | 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`house_seized`) 그리고 꺼짐(`house_kept_freed`) 그리고 꺼짐(`house_protected`)<br>🎲 손재주(민첩) DC 13 | 성공 → [read](#node-read)<br>실패 → [seen](#node-seen) | 구현 완료 — 엔진 실행 | `30` |
| 3 | (그대로 둔다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `50` |

### node seen

`data/dialogues/orel_letters.json:59` · 화자 편지 묶음 · **대화 끝**

> 당신이 빼낸 끈이 책상을 스치며 작은 소리를 냅니다. 원장은 여전히 등을 돌리고 있는데, 아무래도 다 알고 있는 것 같습니다. 원장: 「[smile]그 아이 글씨가 참 예쁘지요? 나중에 보여 드릴게요. [slow]나중에요.[/slow][/smile]」

### node read

`data/dialogues/orel_letters.json:67` · 화자 편지 묶음

> 「원장님께. 반쪽 해를 지닌 분들은 오늘 양초 셋과 마른 빵을 사셨습니다. 한 분은 잠을 못 주무십니다. 서쪽으로 가신답니다. 친절한 분들입니다. 꼭 [b]쉬게 해[/b] 드렸으면 합니다.」 당신들 이야기입니다. 다섯 통에 모두 당신들이 산 물건과 한 말, 가는 길이 적혀 있습니다. 그리고 끝에는 매번 '친절한 분들입니다'라고 되어 있습니다.

도착 효과: 깃발 켬: [`orel_letters_read`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_read)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (오렐의 글씨로 한 통을 더 쓴다) 광장은 비워 두셔도 됩니다. | 🎲 기만(매력) DC 14 | 성공 → [swapped](#node-swapped)<br>실패 → [blot](#node-blot) | 구현 완료 — 엔진 실행 | `80` |
| 2 | (편지를 챙긴다) | — | → [taken](#node-taken) | 구현 완료 — 엔진 실행 | `93` |
| 3 | (도로 묶어 둔다) | — | → [leave_read](#node-leave_read) | 구현 완료 — 엔진 실행 | `100` |

### node swapped

`data/dialogues/orel_letters.json:109` · 화자 편지 묶음 · **대화 끝**

> 당신은 다섯 통을 옆에 펴 놓고 한 획씩 따라 씁니다. 마지막 줄도 똑같이 '친절한 분들입니다'로 맺습니다. 거기서 획이 조금 떨렸지만 괜찮을 겁니다. 오렐의 글씨도 꼭 그 자리에서 떨리니까요.

도착 효과: 깃발 켬: [`orel_letters_swapped`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_swapped) / 경험치 +150(맵별 배율 적용)

### node blot

`data/dialogues/orel_letters.json:127` · 화자 편지 묶음 · **대화 끝**

> 잉크가 번져서 '친절한'이라는 글자가 뭉개집니다. 이래서는 누구도 속지 않을 겁니다. 당신은 여섯 번째 편지를 불쏘시개로 쓰고, 다섯 통은 도로 묶어 둡니다.

### node taken

`data/dialogues/orel_letters.json:135` · 화자 편지 묶음 · **대화 끝**

> 당신은 편지 다섯 통을 품에 넣습니다. 다 합쳐도 마른 빵 한 쪽보다 얇습니다.

도착 효과: 깃발 켬: [`orel_letters_taken`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_taken)

### node leave_read

`data/dialogues/orel_letters.json:149` · 화자 편지 묶음 · **대화 끝**

> 당신은 끈을 원래대로 묶어 놓습니다. 두 번 돌리고 매듭을 한 번 지으니, 손댄 티가 나지 않습니다.

### node leave

`data/dialogues/orel_letters.json:157` · 화자 편지 묶음 · **대화 끝**

> 당신은 편지 묶음을 그대로 둡니다. 끈은 여전히 단단히 묶여 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [seen](#node-seen) | greet「(원장이 등을 돌린 사이 맨 위 것만 뺀다)」(실패) | 변화 없음 |
| [swapped](#node-swapped) | greet「(묶음을 푼다)」 → read「(오렐의 글씨로 한 통을 더 쓴다) 광장은 비워…」(성공) | 깃발 켬: [`orel_letters_swapped`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_swapped)<br>경험치 +150(맵별 배율 적용) |
| [blot](#node-blot) | greet「(묶음을 푼다)」 → read「(오렐의 글씨로 한 통을 더 쓴다) 광장은 비워…」(실패) | 변화 없음 |
| [taken](#node-taken) | greet「(묶음을 푼다)」 → read「(편지를 챙긴다)」 | 깃발 켬: [`orel_letters_taken`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_taken) |
| [leave_read](#node-leave_read) | greet「(묶음을 푼다)」 → read「(도로 묶어 둔다)」 | 변화 없음 |
| [leave](#node-leave) | greet「(그대로 둔다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`orel_letters_read`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_read) | 대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 2 — 선택지 조건 |
| [`orel_letters_swapped`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_swapped) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledansquare_brother_0)(`square_brother_1`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`orel_letters_taken`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_taken) | ⚠ 쓰는 곳 없음 |
