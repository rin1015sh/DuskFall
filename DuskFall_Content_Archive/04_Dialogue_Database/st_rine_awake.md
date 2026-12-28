# st_rine_awake — 리네

| 항목 | 내용 |
|---|---|
| 화자 | 리네 / Rine |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_rine_awake.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 그 자리의 사람에게 말 걸기(칸 40,59) | `seventh_anchor_cut` 그리고 꺼짐(`torvan_daughter_woken`) | `data/maps/seventh_gate.json:891` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_rine_awake.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>아이가 관문 쪽을 보며 서 있습니다. 손…"]
  n1["q0<br/>「토르방요. 키 이만하고, 목소리 크고,…"]
  n0 -->|"1. 아빠 이름이 뭐야?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_rine_awake.json:12` · 화자 리네

> 아이가 관문 쪽을 보며 서 있습니다. 손에는 다 식은 빵이 들려 있습니다. 「우리 아빠가 문 앞에서 기다리랬어요. 금방 온댔어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아빠 이름이 뭐야? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | 조금만 더 기다려 줘. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_rine_awake.json:39` · 화자 리네

> 「토르방요. 키 이만하고, 목소리 크고, 저 보면 이렇게 웃어요.」 아이가 어깨를 잔뜩 으쓱하고 이를 다 드러내 보입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 조금만 더 기다려 줘. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
