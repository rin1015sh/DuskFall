# st_giant_child — 거인 아이

| 항목 | 내용 |
|---|---|
| 화자 | 거인 아이 / Giant Child |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_giant_child.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 그 자리의 사람에게 말 걸기(칸 39,17) | `ff_thaw` | `data/maps/frozen_ford.json:253` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_giant_child.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>거인 아이가 두 손으로 자기 귀를 감싸고…"]
  n1["q0<br/>「나 녹았어?」 아이가 발가락을 하나씩 …"]
  n0 -->|"1. 얼음 녹는 소리야."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_giant_child.json:12` · 화자 거인 아이

> 거인 아이가 두 손으로 자기 귀를 감싸고 있습니다. 귀에서 물이 뚝뚝 떨어집니다. 「귀 안에서 소리 나. 똑, 똑. 이거 뭐야?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 얼음 녹는 소리야. | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_giant_child.json:39` · 화자 거인 아이

> 「[smile]나 녹았어?[/smile]」 아이가 발가락을 하나씩 움직여 봅니다. 열까지 가는 데 꽤 걸립니다. 「다 있어!」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
