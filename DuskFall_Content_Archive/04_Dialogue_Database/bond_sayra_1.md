# bond_sayra_1 — 사이라

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 / Sayra |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/bond_sayra_1.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `sayra` · 우선순위 8 | [favor: sayra_15] 그리고 꺼짐(`bond_sayra_1`) | `data/dialogues/bond_sayra_1.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 60 | [favor: sayra_15] 그리고 꺼짐(`bond_sayra_1`) | `data/dialogues/bond_sayra_1.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_sayra_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>보초를 서던 사이라가 바위 옆자리를 턱으…"]
  n1["ask<br/>「아니. 가끔.」 사이라가 장갑을 고쳐 …"]
  n2(["spark<br/>사이라가 화살을 한 대 떨어뜨립니다. 줍…<br/>⚑bond_sayra_1<br/>⚑spark_sayra"])
  class n2 fin
  n3(["pal<br/>「…내가 자는 걸?」 사이라가 그 생각을…<br/>⚑bond_sayra_1"])
  class n3 fin
  n4(["off<br/>「알았어.」 사이라가 바로 돌아앉습니다.…<br/>⚑bond_sayra_1"])
  class n4 fin
  n0 -->|"1. 밤마다 나를 보고 있었어요?"| n1
  n0 -->|"2. 오늘은 여기서 같이 지켜요. 가까…"| n2
  n0 -->|"3. 그럼 내일은 내가 당신 모포를 볼…"| n3
  n0 -->|"4. 그건 좀 불편해요."| n4
  n1 -->|"1. 오늘은 여기서 같이 지켜요. 가까…"| n2
  n1 -->|"2. 그럼 내일은 내가 당신 모포를 볼…"| n3
  n1 -->|"3. 그건 좀 불편해요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_sayra_1.json:11` · 화자 사이라

> 보초를 서던 사이라가 바위 옆자리를 턱으로 가리킵니다. 「앉든가. …여기서 보면, 네 모포가 제일 잘 보여.」 잠깐 말이 끊깁니다. 「지키기 좋다고. 그 얘기야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 밤마다 나를 보고 있었어요? | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 오늘은 여기서 같이 지켜요. 가까운 데서 봐도 돼요. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(min, side) · 엔진 실행 | `11` |
| 3 | 그럼 내일은 내가 당신 모포를 볼게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 그건 좀 불편해요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `11` |

### node ask

`data/dialogues/bond_sayra_1.json:12` · 화자 사이라

> 「아니. 가끔.」 사이라가 장갑을 고쳐 낍니다. 「너 잘 때 손을 펴고 자더라. 난 주먹 쥐고 자는데. …부러워서 본 거야. [whisper]처음엔.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오늘은 여기서 같이 지켜요. 가까운 데서 봐도 돼요. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `12` |
| 2 | 그럼 내일은 내가 당신 모포를 볼게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 그건 좀 불편해요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node spark

`data/dialogues/bond_sayra_1.json:13` · 화자 사이라 · **대화 끝**

> 사이라가 화살을 한 대 떨어뜨립니다. 줍지 않습니다. 「…가까우면, 조준이 안 돼.」 그러면서도 비켜나지는 않습니다. 어깨가 닿은 채로, 두 사람은 아무것도 없는 언덕을 아주 열심히 봅니다.

도착 효과: 깃발 켬: [`bond_sayra_1`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_1) / 깃발 켬: [`spark_sayra`](../10_World_State_and_Flags/flags_stuv.md#spark_sayra) / {"type": "favor", "who": "sayra", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 4}"}

### node pal

`data/dialogues/bond_sayra_1.json:14` · 화자 사이라 · **대화 끝**

> 「…내가 자는 걸?」 사이라가 그 생각을 이리저리 굴려 봅니다. 「[smile]이상하네. 근데 싫진… 않아.[/smile]」

도착 효과: 깃발 켬: [`bond_sayra_1`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_1) / {"type": "favor", "who": "sayra", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 3}"}

### node off

`data/dialogues/bond_sayra_1.json:15` · 화자 사이라 · **대화 끝**

> 「알았어.」 사이라가 바로 돌아앉습니다. 그날부터 그의 바위는 다른 쪽을 향합니다. 변명은 하지 않습니다.

도착 효과: 깃발 켬: [`bond_sayra_1`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_1)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [spark](#node-spark) | greet「오늘은 여기서 같이 지켜요. 가까운 데서 봐도 …」 | 깃발 켬: [`bond_sayra_1`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_1)<br>깃발 켬: [`spark_sayra`](../10_World_State_and_Flags/flags_stuv.md#spark_sayra)<br>{"type": "favor", "who": "sayra", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 4}"} |
| [pal](#node-pal) | greet「그럼 내일은 내가 당신 모포를 볼게요.」 | 깃발 켬: [`bond_sayra_1`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_1)<br>{"type": "favor", "who": "sayra", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 3}"} |
| [off](#node-off) | greet「그건 좀 불편해요.」 | 깃발 켬: [`bond_sayra_1`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_1) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_sayra_1`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_1) | 대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 캠프 대화 조건 |
| [`spark_sayra`](../10_World_State_and_Flags/flags_stuv.md#spark_sayra) | 대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 시작 노드 갈림(heart) |
