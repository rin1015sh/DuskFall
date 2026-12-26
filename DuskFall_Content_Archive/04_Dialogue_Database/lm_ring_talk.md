# lm_ring_talk — 받침의 반지

| 항목 | 내용 |
|---|---|
| 화자 | 받침의 반지 / The Ring on the Stand |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 1 · 선택지 1(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 1/1 방문 |
| 원본 | `data/dialogues/lm_ring_talk.json` |
| 기획 메모(원본 note_ko) | 시간 금고의 받침 레버(lm_first_hour)를 당기면 열린다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 이어지는 장면(깃발이 켜지면 자동): [하루장터](../02_World_and_Maps/lent_market.md) · 우선순위 40 | `lm_first_hour` | `data/dialogues/lm_ring_talk.json:8` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [start](#node-start) | `data/dialogues/lm_ring_talk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["start<br/>반지가 따뜻합니다. 아직 끼지도 않았는데…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node start

`data/dialogues/lm_ring_talk.json:10` · 화자 받침의 반지

> 반지가 따뜻합니다. 아직 끼지도 않았는데 당신의 손끝이 생각보다 먼저 움직입니다. 받침 밑에는 글이 새겨져 있습니다. '처음 들어온 사람에게서.' 그렇다면 이 장터의 첫 모래는 누군가의 [gold]첫 한 시간[/gold]이었던 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (챙긴다) | — | 아이템 얻음: [첫 시간](../07_Item_and_Equipment_Database/magic_accessories.md#first_hour) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
