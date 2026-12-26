# lg_taul_oath — 형리 타울

| 항목 | 내용 |
|---|---|
| 화자 | 형리 타울 / Taul the Headsman |
| 인물 | [형리 타울](../03_NPC_Database/lg_taul.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 1(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 0/1 방문 |
| 원본 | `data/dialogues/lg_taul_oath.json` |
| 기획 메모(원본 note_ko) | 배수로의 타울(맹세). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)에게 말 걸기(칸 54,15) | `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`) | `data/maps/lightless_gaol.json:220` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_taul_oath.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>타울이 도낏자루로 바닥을 드르륵 긁어 금…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_taul_oath.json:9` · 화자 형리 타울

> 타울이 도낏자루로 바닥을 드르륵 긁어 금을 하나 긋습니다. 「[drop]여기까지.[/drop] 이 금을 넘는 건 등불이든 사람이든 내가 맡는다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금 안쪽으로 물러선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
