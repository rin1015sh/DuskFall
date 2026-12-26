# lm_folk_2 — 짐꾼

| 항목 | 내용 |
|---|---|
| 화자 | 짐꾼 / Porter |
| 인물 | [짐꾼](../03_NPC_Database/lent_market__folk_2.md) |
| 상태 | **부분 구현** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 0(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 1/4 방문 |
| 원본 | `data/dialogues/lm_folk_2.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [짐꾼](../03_NPC_Database/lent_market__folk_2.md)에게 말 걸기(칸 47,46) | 모두 꺼짐(`lm_uprising` 또는 `lm_market_freed`) | `data/maps/lent_market.json:132` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_sand_burned` | [dark](#node-dark) | `data/dialogues/lm_folk_2.json:7` |
| 2 | `lm_market_freed` | [freed](#node-freed) | `data/dialogues/lm_folk_2.json:7` |
| 3 | `lm_share` | [share](#node-share) | `data/dialogues/lm_folk_2.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_folk_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_sand_burned "| n2
  S -->|" lm_market_freed "| n1
  S -->|" lm_share "| n3
  n0(["a<br/>「야적장 짐은 내가 안 져요. 져 본 적…"])
  class n0 fin
  n1(["freed<br/>「다 옮겼어요. 하나씩, 업어서. 수레는…"])
  class n1 fin
  class n1 dead
  n2(["dark<br/>「업고… 갔어요. 느려서… 하나에 반나절…"])
  class n2 fin
  n3(["share<br/>짐꾼이 당신의 인장을 보더니 짐을 반대쪽…"])
  class n3 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_folk_2.json:9` · 화자 짐꾼 · **대화 끝**

> 「야적장 짐은 내가 안 져요. 져 본 적이 있는데, [whisper]따뜻하더라고.[/whisper]」 짐꾼은 그 말만 하고 입을 다물어 버립니다.

### node freed

`data/dialogues/lm_folk_2.json:10` · 화자 짐꾼 · **대화 끝** · ⚠ **어떤 길로도 도달할 수 없음(사용되지 않음)**

> 「다 옮겼어요. 하나씩, 업어서. 수레는 안 썼어요. 수레 소리 들으면 놀랄까 봐.」

### node dark

`data/dialogues/lm_folk_2.json:11` · 화자 짐꾼 · **대화 끝**

> 「[tired]업고… 갔어요. [slow]느려서… 하나에 반나절.[/slow] 떨어뜨린 사람은… 없어요.[/tired]」

### node share

`data/dialogues/lm_folk_2.json:12` · 화자 짐꾼 · **대화 끝**

> 짐꾼이 당신의 인장을 보더니 짐을 반대쪽 어깨로 옮겨 멥니다. 이제 당신과 짐꾼 사이를 그 짐이 가로막고 있습니다. 아무래도 말을 섞고 싶지 않은 모양입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [a](#node-a) | 바로 | 변화 없음 |
| [freed](#node-freed) | 도달 불가 | 변화 없음 |
| [dark](#node-dark) | 바로 | 변화 없음 |
| [share](#node-share) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
