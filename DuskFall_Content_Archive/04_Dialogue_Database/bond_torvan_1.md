# bond_torvan_1 — 토르방

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 / Torvan |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/bond_torvan_1.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `torvan` · 우선순위 8 | [favor: torvan_20] 그리고 꺼짐(`bond_torvan_1`) | `data/dialogues/bond_torvan_1.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 60 | [favor: torvan_20] 그리고 꺼짐(`bond_torvan_1`) | `data/dialogues/bond_torvan_1.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_torvan_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>모두 그릇을 비웠는데 솥 옆에 그릇 하나…"]
  n1["ask<br/>「넌 늘 늦게 온다. 남들 먹는 거 다 …"]
  n2(["spark<br/>토르방은 국자를 든 채로 굳습니다. 「……<br/>⚑bond_torvan_1<br/>⚑spark_torvan"])
  class n2 fin
  n3(["pal<br/>「…그래라.」 그 한마디뿐입니다. 그런데…<br/>⚑bond_torvan_1"])
  class n3 fin
  n4(["off<br/>「뚜껑은 돌려놔라.」 등 뒤에서 숫돌 소…<br/>⚑bond_torvan_1"])
  class n4 fin
  n0 -->|"1. 왜 내 것만 덮어 놨어요?"| n1
  n0 -->|"2. 나도 봤어요. 당신은 늘 나보다도…"| n2
  n0 -->|"3. 내일은 내가 당신 것을 덮어 둘게…"| n3
  n0 -->|"4. (그릇만 들고 간다)"| n4
  n1 -->|"1. 나도 봤어요. 당신은 늘 나보다도…"| n2
  n1 -->|"2. 내일은 내가 당신 것을 덮어 둘게…"| n3
  n1 -->|"3. (그릇만 들고 간다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_torvan_1.json:11` · 화자 토르방

> 모두 그릇을 비웠는데 솥 옆에 그릇 하나가 남아 있습니다. 당신 것에만 뚜껑이 덮여 있군요. 토르방은 그쪽을 보지 않고 말합니다. 「먹어라. 식는다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 내 것만 덮어 놨어요? | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 나도 봤어요. 당신은 늘 나보다도 늦게 먹죠. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 3 | 내일은 내가 당신 것을 덮어 둘게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `11` |
| 4 | (그릇만 들고 간다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `11` |

### node ask

`data/dialogues/bond_torvan_1.json:12` · 화자 토르방

> 「넌 늘 늦게 온다. 남들 먹는 거 다 보고 나서.」 토르방이 갑옷 끈을 확인합니다. 한 번, 그리고 또 한 번. 「[whisper]…본 지 좀 됐다.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나도 봤어요. 당신은 늘 나보다도 늦게 먹죠. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 2 | 내일은 내가 당신 것을 덮어 둘게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 3 | (그릇만 들고 간다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node spark

`data/dialogues/bond_torvan_1.json:13` · 화자 토르방 · **대화 끝**

> 토르방은 국자를 든 채로 굳습니다. 「…그런 걸 왜 보나.」 귀 끝이 불빛보다 붉습니다. 그는 당신 그릇에 한 국자를 더 붓고, 비어 있던 제 그릇도 가져옵니다. 「[smile]먹자. 같이.[/smile]」

도착 효과: 깃발 켬: [`bond_torvan_1`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_1) / 깃발 켬: [`spark_torvan`](../10_World_State_and_Flags/flags_stuv.md#spark_torvan) / {"type": "favor", "who": "torvan", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 4}"}

### node pal

`data/dialogues/bond_torvan_1.json:14` · 화자 토르방 · **대화 끝**

> 「…그래라.」 그 한마디뿐입니다. 그런데 토르방은 당신이 다 먹을 때까지 자리를 뜨지 않고, 빈 그릇을 받아 제 것 밑에 포갭니다.

도착 효과: 깃발 켬: [`bond_torvan_1`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_1) / {"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"}

### node off

`data/dialogues/bond_torvan_1.json:15` · 화자 토르방 · **대화 끝**

> 「뚜껑은 돌려놔라.」 등 뒤에서 숫돌 소리가 다시 시작됩니다.

도착 효과: 깃발 켬: [`bond_torvan_1`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_1)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [spark](#node-spark) | greet「나도 봤어요. 당신은 늘 나보다도 늦게 먹죠.」 | 깃발 켬: [`bond_torvan_1`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_1)<br>깃발 켬: [`spark_torvan`](../10_World_State_and_Flags/flags_stuv.md#spark_torvan)<br>{"type": "favor", "who": "torvan", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 4}"} |
| [pal](#node-pal) | greet「내일은 내가 당신 것을 덮어 둘게요.」 | 깃발 켬: [`bond_torvan_1`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_1)<br>{"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"} |
| [off](#node-off) | greet「(그릇만 들고 간다)」 | 깃발 켬: [`bond_torvan_1`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_1) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_torvan_1`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_1) | 대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 긴 휴식 장면 조건<br>대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 캠프 대화 조건 |
| [`spark_torvan`](../10_World_State_and_Flags/flags_stuv.md#spark_torvan) | 대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 시작 노드 갈림(heart) |
