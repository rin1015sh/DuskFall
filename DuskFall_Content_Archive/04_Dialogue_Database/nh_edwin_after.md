# nh_edwin_after — 원장 에드빈

| 항목 | 내용 |
|---|---|
| 화자 | 원장 에드빈 / Abbot Edwin |
| 인물 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 2(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/nh_edwin_after.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)에게 말 걸기(칸 40,30) | `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`) | `data/maps/noonhold.json:169` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nh_harun_slain` | [b](#node-b) | `data/dialogues/nh_edwin_after.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/nh_edwin_after.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nh_harun_slain "| n1
  n0["a<br/>에드빈이 뜰 계단에 앉아 국을 먹고 있습…"]
  n1["b<br/>에드빈이 뜰 계단에 앉아 국을 먹고 있습…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/nh_edwin_after.json:9` · 화자 원장 에드빈

> 에드빈이 뜰 계단에 앉아 국을 먹고 있습니다. 수사들도 띄엄띄엄 떨어져 앉아 모두 같은 하늘을 올려다봅니다. 「[sad]하룬은 부엌에 있어. 그릇을 씻네. 씻은 걸 또 씻어. 스물두 개는 따로 엎어 두더군. [slow]쓰지 말라고.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (곁에 앉는다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node b

`data/dialogues/nh_edwin_after.json:10` · 화자 원장 에드빈

> 에드빈이 뜰 계단에 앉아 국을 먹고 있습니다. 옆에는 아무도 없는데, 국을 담은 그릇이 하나 더 놓여 있습니다. 「[sad]하룬 거야. 묻기는 저 솔밭에 묻었는데, 저녁은 줘야지.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (곁에 앉는다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
