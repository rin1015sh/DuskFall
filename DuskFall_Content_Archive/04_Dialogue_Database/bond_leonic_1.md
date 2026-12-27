# bond_leonic_1 — 레오닉

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 / Leonic |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/bond_leonic_1.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `leonic` · 우선순위 8 | [favor: leonic_10] 그리고 꺼짐(`bond_leonic_1`) | `data/dialogues/bond_leonic_1.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 60 | [favor: leonic_10] 그리고 꺼짐(`bond_leonic_1`) | `data/dialogues/bond_leonic_1.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_leonic_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>레오닉이 통나무에 손수건을 깔아 놓고 서…"]
  n1["ask<br/>「그, 특정한 분을 염두에 둔 것은 아닙…"]
  n2(["spark<br/>레오닉이 숨을 멈춥니다. 그러고는 귀족이…<br/>⚑bond_leonic_1<br/>⚑spark_leonic"])
  class n2 fin
  n3(["pal<br/>레오닉이 맨 통나무에 앉습니다. 평생 처…<br/>⚑bond_leonic_1"])
  class n3 fin
  n4(["off<br/>「물론입니다. 서 계시는 것도 훌륭합니다…<br/>⚑bond_leonic_1"])
  class n4 fin
  n0 -->|"1. 누구 자리인데요?"| n1
  n0 -->|"2. (앉아서 왼쪽 신발 끈을 묶어 달…"| n2
  n0 -->|"3. 그럼 나란히 앉아요. 손수건은 접…"| n3
  n0 -->|"4. 서 있을게요."| n4
  n1 -->|"1. (앉아서 왼쪽 신발 끈을 묶어 달…"| n2
  n1 -->|"2. 그럼 나란히 앉아요. 손수건은 접…"| n3
  n1 -->|"3. 서 있을게요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_leonic_1.json:11` · 화자 레오닉

> 레오닉이 통나무에 손수건을 깔아 놓고 서 있습니다. 앉지는 않습니다. 「예의상 말씀드리자면, 이 자리는 비어 있습니다. [whisper]아까부터 비워 두었습니다.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누구 자리인데요? | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, x_rite) · 엔진 실행 | `11` |
| 2 | (앉아서 왼쪽 신발 끈을 묶어 달라는 듯 발을 내민다) | — | → [spark](#node-spark) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 그럼 나란히 앉아요. 손수건은 접어 두고요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 서 있을게요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `11` |

### node ask

`data/dialogues/bond_leonic_1.json:12` · 화자 레오닉

> 「그, 특정한 분을 염두에 둔 것은 아닙니다.」 모자챙이 점점 내려옵니다. 「늦게 주무시고, 남의 짐을 먼저 들어 주시고, 왼쪽 신발 끈이 자주 풀리시는… [whisper]일반적인 분입니다.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (앉아서 왼쪽 신발 끈을 묶어 달라는 듯 발을 내민다) | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(alt, x_rite) · 엔진 실행 | `12` |
| 2 | 그럼 나란히 앉아요. 손수건은 접어 두고요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 서 있을게요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node spark

`data/dialogues/bond_leonic_1.json:13` · 화자 레오닉 · **대화 끝**

> 레오닉이 숨을 멈춥니다. 그러고는 귀족이 해서는 안 되는 일을 합니다. 무릎을 꿇고 끈을 묶습니다. 매듭이 지나치게 예쁩니다. 「[surprise]풀리지 않게 묶었습니다. 풀리시면… 다시 오십시오.[/surprise]」 반 박자 늦은 그림자가 그보다 먼저 고개를 끄덕입니다.

도착 효과: 깃발 켬: [`bond_leonic_1`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_1) / 깃발 켬: [`spark_leonic`](../10_World_State_and_Flags/flags_stuv.md#spark_leonic) / {"type": "favor", "who": "leonic", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 4}"}

### node pal

`data/dialogues/bond_leonic_1.json:14` · 화자 레오닉 · **대화 끝**

> 레오닉이 맨 통나무에 앉습니다. 평생 처음인 것 같은 자세입니다. 「…딱딱하군요.」 잠깐 뒤에 그가 다시 말합니다. 「[smile]좋습니다. 딱딱해서요.[/smile]」

도착 효과: 깃발 켬: [`bond_leonic_1`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_1) / {"type": "favor", "who": "leonic", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 3}"}

### node off

`data/dialogues/bond_leonic_1.json:15` · 화자 레오닉 · **대화 끝**

> 「물론입니다. 서 계시는 것도 훌륭합니다.」 레오닉이 손수건을 네 번 접어 넣습니다. 그리고 옆에 같이 섭니다.

도착 효과: 깃발 켬: [`bond_leonic_1`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_1)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [spark](#node-spark) | greet「(앉아서 왼쪽 신발 끈을 묶어 달라는 듯 발을 …」 | 깃발 켬: [`bond_leonic_1`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_1)<br>깃발 켬: [`spark_leonic`](../10_World_State_and_Flags/flags_stuv.md#spark_leonic)<br>{"type": "favor", "who": "leonic", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 4}"} |
| [pal](#node-pal) | greet「그럼 나란히 앉아요. 손수건은 접어 두고요.」 | 깃발 켬: [`bond_leonic_1`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_1)<br>{"type": "favor", "who": "leonic", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 3}"} |
| [off](#node-off) | greet「서 있을게요.」 | 깃발 켬: [`bond_leonic_1`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_1) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_leonic_1`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_1) | 대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건 |
| [`spark_leonic`](../10_World_State_and_Flags/flags_stuv.md#spark_leonic) | 대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 시작 노드 갈림(heart) |
