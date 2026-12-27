# bond_tis_2 — 티스

| 항목 | 내용 |
|---|---|
| 화자 | 티스 / Tis |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 7(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/bond_tis_2.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `tis` · 우선순위 8 | [favor: tis_40] 그리고 `bond_tis_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_tis_2`) | `data/dialogues/bond_tis_2.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 60 | [favor: tis_40] 그리고 `bond_tis_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_tis_2`) | `data/dialogues/bond_tis_2.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `spark_tis` | [heart](#node-heart) | `data/dialogues/bond_tis_2.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_tis_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" spark_tis "| n1
  n0["greet<br/>티스가 당신의 모포 끝에 걸터앉습니다. …"]
  n1["heart<br/>티스가 빈손을 펴 보입니다. 동전도 없고…"]
  n2["yes<br/>티스가 이마를 당신 어깨에 쿵 박습니다.…<br/>⚑love_tis"]
  n3(["dark<br/>「막 내립니다.」 티스가 먼저 불을 붑니…<br/>⚑bond_tis_2"])
  class n3 fin
  n4(["held<br/>티스는 자기 이야기를 합니다. 어느 것도…<br/>⚑bond_tis_2"])
  class n4 fin
  n5(["no<br/>「…응. 괜찮아.」 티스가 잠깐 눈을 감…<br/>⚑bond_tis_2"])
  class n5 fin
  n6(["taken<br/>「알아. 내가 눈치로 먹고사는데.」 티스…<br/>⚑bond_tis_2"])
  class n6 fin
  n7(["pal<br/>거위와 왕관과 세 번 결혼한 방앗간 주인…<br/>⚑bond_tis_2"])
  class n7 fin
  n0 -->|"1. 거짓말 아닌 걸로 할게요. 당신을…"| n1
  n0 -->|"2. (길고 말도 안 되는 이야기를 지…"| n7
  n1 -->|"1. 믿어요. 다른 목소리였어도 알아들…"| n2
  n1 -->|"🔒2. 나한테는 이미 다른 사람이 있어요…"| n6
  n1 -->|"3. 고마워요, 티스. 그런데 나는 친…"| n5
  n2 -->|"1. (촛불을 끈다)"| n3
  n2 -->|"2. 오늘은 이대로 이야기만 해요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_tis_2.json:12` · 화자 티스

> 티스가 당신의 모포 끝에 걸터앉습니다. 「잠 안 와서. 아무 얘기나 해 줘. [smile]거짓말도 괜찮아. 고르는 재미가 있거든.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 거짓말 아닌 걸로 할게요. 당신을 좋아해요. | — | → [heart](#node-heart) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (길고 말도 안 되는 이야기를 지어 준다) | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |

### node heart

`data/dialogues/bond_tis_2.json:13` · 화자 티스

> 티스가 빈손을 펴 보입니다. 동전도 없고, 웃음도 없습니다. 「나 이런 거 백 번 해 봤어. 남의 남편 목소리로, 남의 아내 목소리로. 다 울었고, 다 믿었어.」 목소리가 작아집니다. 「[tremble]근데 내 목소리로 하려니까 대사가 없네.[/tremble] …나 너 좋아해. 이게 다야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 믿어요. 다른 목소리였어도 알아들었을 거예요. | — | → [yes](#node-yes) | 구현 완료 — 줄거리 시뮬레이션(alt, black, side, side_fight, talk) · 엔진 실행 | `13` |
| 2 | 나한테는 이미 다른 사람이 있어요. | [love: any] | → [taken](#node-taken) | 확인 필요 — 엔진 실행 | `13` |
| 3 | 고마워요, 티스. 그런데 나는 친구로 곁에 있고 싶어요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `13` |

### node yes

`data/dialogues/bond_tis_2.json:14` · 화자 티스

> 티스가 이마를 당신 어깨에 쿵 박습니다. 「[smile]아, 창피해. 관객 하나 있는 공연이 제일 떨려.[/smile]」 어깨가 조금 축축해집니다. 티스는 아니라고 우깁니다.

도착 효과: 깃발 켬: [`love_tis`](../10_World_State_and_Flags/flags_klmn.md#love_tis) / {"type": "favor", "who": "tis", "add": 6, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 6}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (촛불을 끈다) | — | → [dark](#node-dark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, side, side_fight, talk) · 엔진 실행 | `14` |
| 2 | 오늘은 이대로 이야기만 해요. | — | → [held](#node-held) | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/bond_tis_2.json:15` · 화자 티스 · **대화 끝**

> 「[whisper]막 내립니다.[/whisper]」 티스가 먼저 불을 붑니다. [fade]그 뒤로는 관객이 없었습니다.[/fade] 아침에 당신의 주머니를 뒤져 보니 동전이 두 개입니다.

도착 효과: 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2)

### node held

`data/dialogues/bond_tis_2.json:16` · 화자 티스 · **대화 끝**

> 티스는 자기 이야기를 합니다. 어느 것도 지어낸 게 아니라서 자꾸 막힙니다. 「…그다음에 뭐라고 하지? 진짜는 끝이 없네.」 이야기보다 티스가 먼저 잠듭니다.

도착 효과: 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2)

### node no

`data/dialogues/bond_tis_2.json:17` · 화자 티스 · **대화 끝**

> 「[smile]…응. 괜찮아.[/smile]」 티스가 잠깐 눈을 감았다 뜹니다. 「방금 건 거짓말. 내일쯤엔 참말일 거야. 나 회복 빨라.」

도착 효과: 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2) / {"type": "favor", "who": "tis", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 1}"}

### node taken

`data/dialogues/bond_tis_2.json:18` · 화자 티스 · **대화 끝**

> 「알아. 내가 눈치로 먹고사는데.」 티스가 웃습니다. 이번에는 성공합니다. 「[smile]그래도 대사는 외워 뒀으니까 한 번은 해 보고 싶었어. 들어 줘서 고마워. 관람료는 됐고.[/smile]」

도착 효과: 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2) / {"type": "favor", "who": "tis", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 1}"}

### node pal

`data/dialogues/bond_tis_2.json:19` · 화자 티스 · **대화 끝**

> 거위와 왕관과 세 번 결혼한 방앗간 주인이 나옵니다. 티스는 배를 잡고 웃다가 진지하게 묻습니다. 「[grin]거위는 진짜지? 거위는 진짜여야 해.[/grin]」

도착 효과: 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2) / {"type": "favor", "who": "tis", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 3}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dark](#node-dark) | heart「믿어요. 다른 목소리였어도 알아들었을 거예요.」 → yes「(촛불을 끈다)」 | 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2) |
| [held](#node-held) | heart「믿어요. 다른 목소리였어도 알아들었을 거예요.」 → yes「오늘은 이대로 이야기만 해요.」 | 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2) |
| [no](#node-no) | heart「고마워요, 티스. 그런데 나는 친구로 곁에 있고…」 | 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2)<br>{"type": "favor", "who": "tis", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 1}"} |
| [taken](#node-taken) | heart「나한테는 이미 다른 사람이 있어요.」 | 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2)<br>{"type": "favor", "who": "tis", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 1}"} |
| [pal](#node-pal) | greet「(길고 말도 안 되는 이야기를 지어 준다)」 | 깃발 켬: [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2)<br>{"type": "favor", "who": "tis", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 3}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`love_tis`](../10_World_State_and_Flags/flags_klmn.md#love_tis) | 에필로그 `love_tis` — 에필로그 묶음 love_tis |
| [`bond_tis_2`](../10_World_State_and_Flags/flags_abc.md#bond_tis_2) | 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건 |
