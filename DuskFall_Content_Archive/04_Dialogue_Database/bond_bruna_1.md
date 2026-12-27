# bond_bruna_1 — 브루나

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 / Bruna |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/bond_bruna_1.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `bruna` · 우선순위 8 | [favor: bruna_15] 그리고 꺼짐(`bond_bruna_1`) | `data/dialogues/bond_bruna_1.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 60 | [favor: bruna_15] 그리고 꺼짐(`bond_bruna_1`) | `data/dialogues/bond_bruna_1.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_bruna_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>브루나가 당신의 신발을 불가에 뒤집어 놓…"]
  n1["ask<br/>브루나가 밑창을 두드려 봅니다. 「뒤축 …"]
  n2(["spark<br/>브루나가 신발을 떨어뜨립니다. 재가 풀썩…<br/>⚑bond_bruna_1<br/>⚑spark_bruna"])
  class n2 fin
  n3(["pal<br/>「어머, 냄새나는데.」 그러면서 브루나는…<br/>⚑bond_bruna_1"])
  class n3 fin
  n4(["off<br/>「그래요, 그럼.」 브루나가 신발을 가지…<br/>⚑bond_bruna_1"])
  class n4 fin
  n0 -->|"1. 내 신발은 어때요? 오래 살 신발…"| n1
  n0 -->|"2. 돌아볼 때마다 당신이 있어서 그래…"| n2
  n0 -->|"3. 당신 신발은 누가 말려 줘요? 이…"| n3
  n0 -->|"4. 신발은 내가 알아서 할게요."| n4
  n1 -->|"1. 돌아볼 때마다 당신이 있어서 그래…"| n2
  n1 -->|"2. 당신 신발은 누가 말려 줘요? 이…"| n3
  n1 -->|"3. 신발은 내가 알아서 할게요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_bruna_1.json:11` · 화자 브루나

> 브루나가 당신의 신발을 불가에 뒤집어 놓고 있습니다. 「[smile]젖었길래요. 산 사람 신발 말리는 거, 내가 제일 좋아하는 일이에요. 죽은 사람 신발은 안 마르거든.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내 신발은 어때요? 오래 살 신발이에요? | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 돌아볼 때마다 당신이 있어서 그래요. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `11` |
| 3 | 당신 신발은 누가 말려 줘요? 이리 줘요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 신발은 내가 알아서 할게요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `11` |

### node ask

`data/dialogues/bond_bruna_1.json:12` · 화자 브루나

> 브루나가 밑창을 두드려 봅니다. 「뒤축 안쪽이 닳았네. 뒤에 오는 사람 자꾸 돌아보는 걸음이에요, 이거. 오래 살겠다. [whisper]아니, 오래 살아요. 부탁이니까.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 돌아볼 때마다 당신이 있어서 그래요. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 2 | 당신 신발은 누가 말려 줘요? 이리 줘요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 신발은 내가 알아서 할게요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node spark

`data/dialogues/bond_bruna_1.json:13` · 화자 브루나 · **대화 끝**

> 브루나가 신발을 떨어뜨립니다. 재가 풀썩 일어납니다. 「아, 이런 젠— 아니, 저, 그. [surprise]연기가 매워서요.[/surprise]」 바람은 반대쪽으로 불고 있습니다. 「…신발 한 짝은 내가 갖고 있을게요. 내일도 와서 찾아가요.」

도착 효과: 깃발 켬: [`bond_bruna_1`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_1) / 깃발 켬: [`spark_bruna`](../10_World_State_and_Flags/flags_stuv.md#spark_bruna) / {"type": "favor", "who": "bruna", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 4}"}

### node pal

`data/dialogues/bond_bruna_1.json:14` · 화자 브루나 · **대화 끝**

> 「어머, 냄새나는데.」 그러면서 브루나는 벌써 한쪽을 벗었습니다. 둘은 맨발로 앉아 불을 쬡니다. 발가락을 쫙 펴니 하루가 끝난 것 같군요.

도착 효과: 깃발 켬: [`bond_bruna_1`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_1) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}

### node off

`data/dialogues/bond_bruna_1.json:15` · 화자 브루나 · **대화 끝**

> 「그래요, 그럼.」 브루나가 신발을 가지런히 돌려놓습니다. 발끝이 불 쪽을 향하게 놓는 것은 잊지 않습니다.

도착 효과: 깃발 켬: [`bond_bruna_1`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_1)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [spark](#node-spark) | greet「돌아볼 때마다 당신이 있어서 그래요.」 | 깃발 켬: [`bond_bruna_1`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_1)<br>깃발 켬: [`spark_bruna`](../10_World_State_and_Flags/flags_stuv.md#spark_bruna)<br>{"type": "favor", "who": "bruna", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 4}"} |
| [pal](#node-pal) | greet「당신 신발은 누가 말려 줘요? 이리 줘요.」 | 깃발 켬: [`bond_bruna_1`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_1)<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} |
| [off](#node-off) | greet「신발은 내가 알아서 할게요.」 | 깃발 켬: [`bond_bruna_1`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_1) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_bruna_1`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_1) | 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건 |
| [`spark_bruna`](../10_World_State_and_Flags/flags_stuv.md#spark_bruna) | 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 시작 노드 갈림(heart) |
