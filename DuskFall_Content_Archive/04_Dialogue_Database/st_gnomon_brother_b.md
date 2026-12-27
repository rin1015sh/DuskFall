# st_gnomon_brother_b — 저녁의 수사

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 수사 / Brother of Evening |
| 인물 | [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_1.md) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_gnomon_brother_b.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_1.md)에게 말 걸기(칸 150,9) | `bruna_voice_embraced` | `data/maps/gnomon.json:642` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_gnomon_brother_b.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「제단에서 세 걸음은 떨어져 주십시오. …"]
  n1["q0<br/>「'괜찮으십니까.' 대답은 아직 듣는 중…"]
  n0 -->|"1. 무슨 문장이었는데요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_gnomon_brother_b.json:12` · 화자 저녁의 수사

> 「[wary]제단에서 세 걸음은 떨어져 주십시오.[/wary] 어제 제가 두 걸음까지 갔다가, 한 문장을 말하는 데 반나절이 걸렸습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무슨 문장이었는데요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_gnomon_brother_b.json:39` · 화자 저녁의 수사

> 「'괜찮으십니까.' 대답은 아직 듣는 중입니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
