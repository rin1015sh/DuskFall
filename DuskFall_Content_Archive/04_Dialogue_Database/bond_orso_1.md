# bond_orso_1 — 오르소

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 / Orso |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/bond_orso_1.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `orso` · 우선순위 8 | [favor: orso_15] 그리고 꺼짐(`bond_orso_1`) | `data/dialogues/bond_orso_1.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 60 | [favor: orso_15] 그리고 꺼짐(`bond_orso_1`) | `data/dialogues/bond_orso_1.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_orso_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>오르소가 류트를 안고 빈 솥을 관객 삼아…"]
  n1["ask<br/>「받지! 한 곡에 금화 둘, 슬픈 건 셋…"]
  n2(["spark<br/>농담이 나올 차례인데 나오지 않습니다. …<br/>⚑bond_orso_1<br/>⚑spark_orso"])
  class n2 fin
  n3(["pal<br/>당신의 박수는 엉뚱한 데서 터집니다. 오…<br/>⚑bond_orso_1"])
  class n3 fin
  n4(["off<br/>「그것도 신청곡이지. 제목, '정적'.」…<br/>⚑bond_orso_1"])
  class n4 fin
  n0 -->|"1. 신청곡 받아요?"| n1
  n0 -->|"2. 끊긴 데서부터 들려줘요. 나머지는…"| n2
  n0 -->|"3. 관객 말고 박수 부대 할게요."| n3
  n0 -->|"4. 조용히 좀 쉬고 싶어요."| n4
  n1 -->|"1. 끊긴 데서부터 들려줘요. 나머지는…"| n2
  n1 -->|"2. 관객 말고 박수 부대 할게요."| n3
  n1 -->|"3. 조용히 좀 쉬고 싶어요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_orso_1.json:11` · 화자 오르소

> 오르소가 류트를 안고 빈 솥을 관객 삼아 앉아 있습니다. 「[grin]어서 와! 오늘 공연은 손님 한 분 한정, 입장료는… 뭐, 네 얼굴로 받을게. 앉아, 앉아.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 신청곡 받아요? | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `11` |
| 2 | 끊긴 데서부터 들려줘요. 나머지는 같이 써요. | — | → [spark](#node-spark) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 관객 말고 박수 부대 할게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 조용히 좀 쉬고 싶어요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `11` |

### node ask

`data/dialogues/bond_orso_1.json:12` · 화자 오르소

> 「받지! 한 곡에 금화 둘, 슬픈 건 셋. 슬픈 게 품이 더 들거든.」 그가 줄을 고르다 멈춥니다. 「…요즘 곡 하나를 못 끝내고 있어. [whisper]너한테서 자꾸 끊겨.[/whisper] 아니, 네 얘기에서. 가사가.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 끊긴 데서부터 들려줘요. 나머지는 같이 써요. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `12` |
| 2 | 관객 말고 박수 부대 할게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 조용히 좀 쉬고 싶어요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node spark

`data/dialogues/bond_orso_1.json:13` · 화자 오르소 · **대화 끝**

> 농담이 나올 차례인데 나오지 않습니다. 오르소가 류트를 고쳐 안고 아주 작게, 네 마디를 칩니다. 다섯째 마디는 없습니다. 「[surprise]…여기까지. 다음은, 음, 다음 공연에. 와야 돼. [whisper]외상이니까.[/whisper][/surprise]」

도착 효과: 깃발 켬: [`bond_orso_1`](../10_World_State_and_Flags/flags_abc.md#bond_orso_1) / 깃발 켬: [`spark_orso`](../10_World_State_and_Flags/flags_stuv.md#spark_orso) / {"type": "favor", "who": "orso", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 4}"}

### node pal

`data/dialogues/bond_orso_1.json:14` · 화자 오르소 · **대화 끝**

> 당신의 박수는 엉뚱한 데서 터집니다. 오르소는 그때마다 노래를 멈추고 일어나 절을 합니다. 한 곡이 끝나는 데 한 시간이 걸립니다.

도착 효과: 깃발 켬: [`bond_orso_1`](../10_World_State_and_Flags/flags_abc.md#bond_orso_1) / {"type": "favor", "who": "orso", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 3}"}

### node off

`data/dialogues/bond_orso_1.json:15` · 화자 오르소 · **대화 끝**

> 「[grin]그것도 신청곡이지. 제목, '정적'.[/grin]」 오르소가 줄 위에 손바닥을 얹습니다. 그리고 놀랍게도 정말로 조용히 있어 줍니다.

도착 효과: 깃발 켬: [`bond_orso_1`](../10_World_State_and_Flags/flags_abc.md#bond_orso_1)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [spark](#node-spark) | greet「끊긴 데서부터 들려줘요. 나머지는 같이 써요.」 | 깃발 켬: [`bond_orso_1`](../10_World_State_and_Flags/flags_abc.md#bond_orso_1)<br>깃발 켬: [`spark_orso`](../10_World_State_and_Flags/flags_stuv.md#spark_orso)<br>{"type": "favor", "who": "orso", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 4}"} |
| [pal](#node-pal) | greet「관객 말고 박수 부대 할게요.」 | 깃발 켬: [`bond_orso_1`](../10_World_State_and_Flags/flags_abc.md#bond_orso_1)<br>{"type": "favor", "who": "orso", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 3}"} |
| [off](#node-off) | greet「조용히 좀 쉬고 싶어요.」 | 깃발 켬: [`bond_orso_1`](../10_World_State_and_Flags/flags_abc.md#bond_orso_1) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_orso_1`](../10_World_State_and_Flags/flags_abc.md#bond_orso_1) | 대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 캠프 대화 조건 |
| [`spark_orso`](../10_World_State_and_Flags/flags_stuv.md#spark_orso) | 대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 시작 노드 갈림(heart) |
