# beast_grove_spiders — 알을 품은 거미

| 항목 | 내용 |
|---|---|
| 화자 | 알을 품은 거미 / Brooding Spider |
| 인물 | [알을 품은 거미](../03_NPC_Database/_voices.md#voicebeast_grove_spiders) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | hostile |
| 규모 | 노드 5 · 선택지 6(조건 1, 판정 1) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/beast_grove_spiders.json` |
| 기획 메모(원본 note_ko) | 숲의 거미 — 짐승의 말이 통하면 거래할 수 있다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 세력 `grove_spiders` | `animals` | `data/dialogues/beast_grove_spiders.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/beast_grove_spiders.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>거미의 눈 여덟 개가 하나씩 차례로 당신…"]
  n1["trapper<br/>「쇠 이빨을 묻는 것. 내 딸 넷이 쇠 …"]
  n2(["deal<br/>「길 하나. 좋아. 나무 사이는 내 것,…<br/>⚑grove_spiders_spared<br/>☮ 평화"])
  class n2 fin
  n3(["paid<br/>「달아. 꿀이야? 여기까지 단 게 온 적…<br/>⚑grove_spiders_spared<br/>☮ 평화"])
  class n3 fin
  n4(["hungry<br/>「정했어.」 그 말과 함께 당신 발밑에 …<br/>⚔ 전투"])
  class n4 fight
  n0 -->|"1. 성공: 숲길만 비워 주면 우리는 줄 하나…  자연 지능 DC 12 "| n2
  n0 -.->|"1. 실패: 숲길만 비워 주면 우리는 줄 하나…"| n4
  n0 -->|"2. 안쪽에 싸 둔 사람은 누구야?"| n1
  n0 -->|"🔒3. (가진 햄을 실 위에 올려놓는다)"| n3
  n0 -->|"4. (무기로 거미줄을 걷어 낸다)"| n4
  n1 -->|"1. 덫은 우리가 치울게. 대신 길을 …"| n2
  n1 -->|"2. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/beast_grove_spiders.json:10` · 화자 알을 품은 거미

> 거미의 눈 여덟 개가 하나씩 차례로 당신을 향해 돌아갑니다. 「무거워. 따뜻해. 실을 건드리기도 전에 말부터 하네. 그런 건 처음이야. 말해. 먹을지는 그다음에 정할게.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숲길만 비워 주면 우리는 줄 하나 안 건드려. | 🎲 자연(지능) DC 12 | 성공 → [deal](#node-deal)<br>실패 → [hungry](#node-hungry)<br>실패 대답: 「[stern]안 건드려? 네 발밑에 벌써 세 줄이야. [slow]거짓말은 떨려. 실이 다 알려 줘.[/slow][/stern]」 내려다보니 정말로 장화가 거미줄을 밟고 있습니다. 다음 순간 바닥에 깔린 줄이 한꺼번에 팽팽해집니다. | 구현 완료 — 엔진 실행 | `11` |
| 2 | 안쪽에 싸 둔 사람은 누구야? | — | → [trapper](#node-trapper) | 구현 완료 — 엔진 실행 | `12` |
| 3 | (가진 햄을 실 위에 올려놓는다) | [소지품: honeyed_ham] | → [paid](#node-paid)<br>아이템 잃음: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×1 | 구현 완료 — 엔진 실행 | `13` |
| 4 | (무기로 거미줄을 걷어 낸다) | — | → [hungry](#node-hungry) | 구현 완료 — 엔진 실행 | `14` |

### node trapper

`data/dialogues/beast_grove_spiders.json:16` · 화자 알을 품은 거미

> 「[stern]쇠 이빨을 묻는 것. 내 딸 넷이 쇠 이빨에 물렸어. 실이 밤새 떨렸지. 그래서 쌌어. 먹지는 않았어. 쇠 맛이 나서.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 덫은 우리가 치울게. 대신 길을 비워 줘. | — | → [deal](#node-deal) | 구현 완료 — 엔진 실행 | `17` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `18` |

### node deal

`data/dialogues/beast_grove_spiders.json:20` · 화자 알을 품은 거미 · **대화 끝**

> 「길 하나. 좋아. 나무 사이는 내 것, 길은 네 것.」 거미들이 나무 위로 올라가고, 길을 막던 줄 하나가 끊어져 바람에 날아갑니다. 「셋째 굴의 자루는 가져가. 무거워서 실이 처져.」

도착 효과: 깃발 켬: [`grove_spiders_spared`](../10_World_State_and_Flags/flags_ghij.md#grove_spiders_spared) / 평화: 알을 품은 거미이(가) 중립이 됨

### node paid

`data/dialogues/beast_grove_spiders.json:21` · 화자 알을 품은 거미 · **대화 끝**

> 「[surprise]달아. 꿀이야? 여기까지 단 게 온 적이 없는데.[/surprise]」 눈 여덟 개가 모두 햄에 가 있습니다. 당신이 거미줄 바로 밑으로 지나가는데도 그중 하나도 따라오지 않습니다.

도착 효과: 깃발 켬: [`grove_spiders_spared`](../10_World_State_and_Flags/flags_ghij.md#grove_spiders_spared) / 평화: 알을 품은 거미이(가) 중립이 됨

### node hungry

`data/dialogues/beast_grove_spiders.json:22` · 화자 알을 품은 거미 · **대화 끝**

> 「[stern][slow]정했어.[/slow][/stern]」 그 말과 함께 당신 발밑에 깔려 있던 줄이 한꺼번에 팽팽해집니다.

도착 효과: **전투 시작/적대**: 알을 품은 거미와 그 세력

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [deal](#node-deal) | greet「숲길만 비워 주면 우리는 줄 하나 안 건드려.」(성공) | 깃발 켬: [`grove_spiders_spared`](../10_World_State_and_Flags/flags_ghij.md#grove_spiders_spared)<br>평화: 알을 품은 거미이(가) 중립이 됨 |
| [paid](#node-paid) | greet「(가진 햄을 실 위에 올려놓는다)」 | 깃발 켬: [`grove_spiders_spared`](../10_World_State_and_Flags/flags_ghij.md#grove_spiders_spared)<br>평화: 알을 품은 거미이(가) 중립이 됨 |
| [hungry](#node-hungry) ⚔ | greet「숲길만 비워 주면 우리는 줄 하나 안 건드려.」(실패) | **전투 시작/적대**: 알을 품은 거미와 그 세력 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`grove_spiders_spared`](../10_World_State_and_Flags/flags_ghij.md#grove_spiders_spared) | 퀘스트 [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) — 퀘스트 단계 grove_spared<br>사건 장부 `d_grove_spiders_spared` — 사건 장부 |
