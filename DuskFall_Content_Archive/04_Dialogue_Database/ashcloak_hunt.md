# ashcloak_hunt — 재망토 정찰대

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 정찰대 / Ashcloak Patrol |
| 인물 | [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md), [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 4 · 선택지 3(조건 3, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/ashcloak_hunt.json` |
| 기획 메모(원본 note_ko) | [2-S03] 재망토의 추격 — 협곡. fled: 정찰대 3이 보내 줌(낙인 2단계면 전투). slain: 복수조 5 전투. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)에게 말 걸기(칸 39,18) | `ashcloak_fled` | `data/maps/amber_fields.json:588` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)에게 말 걸기(칸 43,16) | `ashcloak_fled` | `data/maps/amber_fields.json:589` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)에게 말 걸기(칸 41,12) | `ashcloak_fled` | `data/maps/amber_fields.json:590` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)에게 말 걸기(칸 38,20) | `ashcloak_slain` | `data/maps/amber_fields.json:591` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)에게 말 걸기(칸 42,19) | `ashcloak_slain` | `data/maps/amber_fields.json:592` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)에게 말 걸기(칸 40,14) | `ashcloak_slain` | `data/maps/amber_fields.json:593` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)에게 말 걸기(칸 42,10) | `ashcloak_slain` | `data/maps/amber_fields.json:594` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)에게 말 걸기(칸 37,12) | `ashcloak_slain` | `data/maps/amber_fields.json:595` |
| 구역 진입: [호박 평원](../02_World_and_Maps/amber_fields.md) 구역 「ashcloak_hunt」(`ashcloak_hunt`) | (`ashcloak_fled` 또는 `ashcloak_slain`) | `data/dialogues/ashcloak_hunt.json:9` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ashcloak_hunt.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>협곡 위에 재 묻은 망토들이 늘어서서 당…"]
  n1(["pass<br/>「…아직 안 번졌군. 부관님 말이 맞았어…<br/>☮ 평화"])
  class n1 fin
  n2(["spread<br/>「가려도 보인다. 거기까지 번졌잖아. ……<br/>⚔ 전투"])
  class n2 fight
  n3(["vengeance<br/>「언덕길에서 다섯. 전부 내 밥을 나눠 …<br/>⚔ 전투"])
  class n3 fight
  n0 -->|"🔒1. (손등을 들어 보인다)"| n1
  n0 -->|"🔒2. (소매를 내려 손등을 가린다)"| n2
  n0 -->|"🔒3. (망토들의 얼굴을 살핀다)"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ashcloak_hunt.json:20` · 화자 재망토 정찰대

> 협곡 위에 재 묻은 망토들이 늘어서서 당신을 내려다보고 있습니다. 시위는 벌써 당겨져 있습니다. 당신이 이리로 올 줄 알고 기다린 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손등을 들어 보인다) | `ashcloak_fled` 그리고 꺼짐(`mark_spread_2`) | → [pass](#node-pass) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `27` |
| 2 | (소매를 내려 손등을 가린다) | `ashcloak_fled` 그리고 `mark_spread_2` | → [spread](#node-spread) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `38` |
| 3 | (망토들의 얼굴을 살핀다) | `ashcloak_slain` | → [vengeance](#node-vengeance) | 구현 완료 — 엔진 실행 | `49` |

### node pass

`data/dialogues/ashcloak_hunt.json:61` · 화자 재망토 정찰대 · **대화 끝**

> 「…아직 안 번졌군. 부관님 말이 맞았어. 가라. 오늘은 못 본 걸로 한다.」

도착 효과: 평화: 재망토 정찰대이(가) 중립이 됨

### node spread

`data/dialogues/ashcloak_hunt.json:74` · 화자 재망토 정찰대 · **대화 끝**

> 「[sad]가려도 보인다. 거기까지 번졌잖아. …[shake]시발,[/shake] 안 번지길 바랐는데.[/sad]」

도착 효과: **전투 시작/적대**: 재망토 정찰대와 그 세력

### node vengeance

`data/dialogues/ashcloak_hunt.json:87` · 화자 재망토 정찰대 · **대화 끝**

> 「[angry]언덕길에서 다섯. 전부 내 밥을 나눠 먹던 놈들이다. 이름은 하나씩 불러 주지. [red]네놈들이 뒈질 때까지,[/red] [slow]천천히.[/slow][/angry]」

도착 효과: **전투 시작/적대**: 재망토 정찰대와 그 세력

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pass](#node-pass) | greet「(손등을 들어 보인다)」 | 평화: 재망토 정찰대이(가) 중립이 됨 |
| [spread](#node-spread) ⚔ | greet「(소매를 내려 손등을 가린다)」 | **전투 시작/적대**: 재망토 정찰대와 그 세력 |
| [vengeance](#node-vengeance) ⚔ | greet「(망토들의 얼굴을 살핀다)」 | **전투 시작/적대**: 재망토 정찰대와 그 세력 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
