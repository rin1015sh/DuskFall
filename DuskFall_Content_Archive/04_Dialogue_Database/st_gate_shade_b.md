# st_gate_shade_b — 긴 그림자

| 항목 | 내용 |
|---|---|
| 화자 | 긴 그림자 / Long Shadow |
| 인물 | [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_gate_shade_b.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)에게 말 걸기(칸 138,74) | 꺼짐(`gate_open`) | `data/maps/calledan.json:3546` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md)에게 말 걸기(칸 141,69) | 꺼짐(`gate_open`) | `data/maps/calledan.json:3547` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_gate_shade_b.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>그림자가 벽에 붙은 제 몸을 손끝으로 더…"]
  n1["q0<br/>빛이 옮겨 가자 벽 아래로 두 발의 그림…"]
  n0 -->|"1. (등불을 조금 옆으로 비춘다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_gate_shade_b.json:12` · 화자 긴 그림자

> 그림자가 벽에 붙은 제 몸을 손끝으로 더듬고 있습니다. 「[wave]…내 발… 여기 있었는데…[/wave]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (등불을 조금 옆으로 비춘다) | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (천천히 물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_gate_shade_b.json:39` · 화자 긴 그림자

> 빛이 옮겨 가자 벽 아래로 두 발의 그림자가 길게 생깁니다. 「[wave]…아. 있다.[/wave]」 그림자가 발을 한 번 굴러 봅니다. 소리는 나지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (천천히 물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
