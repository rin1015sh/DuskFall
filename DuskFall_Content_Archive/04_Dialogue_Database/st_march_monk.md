# st_march_monk — 저녁의 집 수사

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 집 수사 / Brother of Evening |
| 인물 | [저녁의 집 수사](../03_NPC_Database/vartan_march__house_monk.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/3 방문 |
| 원본 | `data/dialogues/st_march_monk.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/vartan_march__house_monk.md)에게 말 걸기(칸 28,73) | 조건 없음(항상) | `data/maps/vartan_march.json:170` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_march_monk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「담요 필요하십니까? 두 장 남았습니다.…"]
  n1["q0<br/>「조용합니다. 아픈 분들이 거기 가면 정…"]
  n2["q1<br/>「…아.」 수사가 담요 두 장을 내려다봅…"]
  n0 -->|"1. 저녁의 집은 어떤 곳이에요?"| n1
  n0 -->|"2. 한 장은 반으로 자르면 되잖아요."| n2
  n1 -->|"1. 한 장은 반으로 자르면 되잖아요."| n2
  n2 -->|"1. 저녁의 집은 어떤 곳이에요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_march_monk.json:12` · 화자 저녁의 집 수사

> 「담요 필요하십니까? 두 장 남았습니다. 세 분이 달라고 하셔서 셋 다 못 드리고 들고만 있습니다. 한심하지요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저녁의 집은 어떤 곳이에요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | 한 장은 반으로 자르면 되잖아요. | — | → [q1](#node-q1) | 구현 완료 — 엔진 실행 | `26` |
| 3 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `33` |

### node q0

`data/dialogues/st_march_monk.json:46` · 화자 저녁의 집 수사

> 「조용합니다. 아픈 분들이 거기 가면 정말로 덜 아파요. 제 어머니도 계십니다. 7년째 같은 숟가락을 들고 계세요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 장은 반으로 자르면 되잖아요. | — | → [q1](#node-q1) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `53` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `60` |

### node q1

`data/dialogues/st_march_monk.json:73` · 화자 저녁의 집 수사

> 「…아.」 수사가 담요 두 장을 내려다봅니다. 귀가 빨개집니다. 「가위를 빌려 오겠습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저녁의 집은 어떤 곳이에요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `80` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `87` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
