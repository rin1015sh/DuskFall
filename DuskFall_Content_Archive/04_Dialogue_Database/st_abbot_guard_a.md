# st_abbot_guard_a — 원장의 호위 수사

| 항목 | 내용 |
|---|---|
| 화자 | 원장의 호위 수사 / Abbot's Guard |
| 인물 | [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_abbot_guard_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md)에게 말 걸기(칸 171,32) | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) | `data/maps/noonhold.json:271` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_abbot_guard_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「원장님은 바쁘십니다. 햇빛을 재고 계십…"]
  n1["q0<br/>「…저는 문밖에 서 있어서 모릅니다.」 …"]
  n0 -->|"1. 다르게 나온 적은 없어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_abbot_guard_a.json:12` · 화자 원장의 호위 수사

> 「[stern]원장님은 바쁘십니다.[/stern] 햇빛을 재고 계십니다. 매일 같은 값이 나오는데도 매일 재십니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다르게 나온 적은 없어요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_abbot_guard_a.json:39` · 화자 원장의 호위 수사

> 「…저는 문밖에 서 있어서 모릅니다.」 수사의 눈이 문 쪽으로 갔다가 재빨리 돌아옵니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
