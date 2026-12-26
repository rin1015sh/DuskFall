# lm_folk_1 — 하루를 사는 노인

| 항목 | 내용 |
|---|---|
| 화자 | 하루를 사는 노인 / Old Man Buying a Day |
| 인물 | [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md) |
| 상태 | **부분 구현** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 0(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/lm_folk_1.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md)에게 말 걸기(칸 22,35) | 모두 꺼짐(`lm_uprising` 또는 `lm_market_freed`) | `data/maps/lent_market.json:120` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_sand_burned` | [dark](#node-dark) | `data/dialogues/lm_folk_1.json:7` |
| 2 | `lm_market_freed` | [freed](#node-freed) | `data/dialogues/lm_folk_1.json:7` |
| 3 | `lm_share` | [share](#node-share) | `data/dialogues/lm_folk_1.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_folk_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_sand_burned "| n2
  S -->|" lm_market_freed "| n1
  S -->|" lm_share "| n3
  n0(["a<br/>노인이 편지 한 장을 쥐고 있습니다. 얼…"])
  class n0 fin
  n1(["freed<br/>노인이 텅 빈 모래 주머니를 만지작거립니…"])
  class n1 fin
  class n1 dead
  n2(["dark<br/>노인은 북문을 바라보고 앉아 있습니다. …"])
  class n2 fin
  n3(["share<br/>「조합에 말 좀 전해 주게. 하루 값이 …"])
  class n3 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_folk_1.json:9` · 화자 하루를 사는 노인 · **대화 끝**

> 노인이 편지 한 장을 쥐고 있습니다. 얼마나 자주 펴 보았는지 접힌 자리가 닳아서 갈라졌습니다. 「[smile]손주가 온다고 했어. 편지에 그랬지. 그래서 하루씩 사 두는 거야. 오는 날 굳어 있으면 안 되잖아.[/smile]」

### node freed

`data/dialogues/lm_folk_1.json:10` · 화자 하루를 사는 노인 · **대화 끝** · ⚠ **어떤 길로도 도달할 수 없음(사용되지 않음)**

> 노인이 텅 빈 모래 주머니를 만지작거립니다. 「[sad]여태 사다 쓴 날들 말이야. 그게 다 누구 거였는지, 이름이라도 알면 좋겠는데.[/sad]」

### node dark

`data/dialogues/lm_folk_1.json:11` · 화자 하루를 사는 노인 · **대화 끝**

> 노인은 북문을 바라보고 앉아 있습니다. 손주가 온다면 그리로 올 겁니다. 당신을 알아보고 아주 천천히 웃습니다. 「[smile][slow]…굳어도… 이쪽을 보고… 굳을 거야.[/slow][/smile]」

### node share

`data/dialogues/lm_folk_1.json:12` · 화자 하루를 사는 노인 · **대화 끝**

> 「조합에 말 좀 전해 주게. 하루 값이 또 올랐어.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [a](#node-a) | 바로 | 변화 없음 |
| [freed](#node-freed) | 도달 불가 | 변화 없음 |
| [dark](#node-dark) | 바로 | 변화 없음 |
| [share](#node-share) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
