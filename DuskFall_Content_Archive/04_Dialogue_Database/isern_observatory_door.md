# isern_observatory_door — 이세른 몰라스

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 몰라스 / Isern Molas |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | [옛 천문관](../02_World_and_Maps/old_observatory.md) |
| 태도 | friendly |
| 규모 | 노드 1 · 선택지 0(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 1/1 방문 |
| 원본 | `data/dialogues/isern_observatory_door.json` |
| 기획 메모(원본 note_ko) | [2-09] 천문관 정문. 이세른이 동행하면 그녀의 인장으로 문이 열린다(observatory_sealed_open → 맵 flag_effects unlock). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [옛 천문관](../02_World_and_Maps/old_observatory.md) 구역 「observatory_door」(`observatory_door`) · 필요한 인물 `isern` | [동행: isern] 그리고 꺼짐(`act1_odric_blackmailed`) | `data/dialogues/isern_observatory_door.json:12` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/isern_observatory_door.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0(["greet<br/>이세른이 사슬에 손을 얹자 자물쇠 안에서…<br/>⚑observatory_sealed_open"])
  class n0 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/isern_observatory_door.json:22` · 화자 이세른 몰라스 · **대화 끝**

> 이세른이 사슬에 손을 얹자 자물쇠 안에서 무언가 돌아가는 소리가 납니다. 그러더니 사슬이 저절로 풀려 바닥으로 흘러내립니다. 「나는 이 문을 본 기억이 없는데, 문 쪽에서는 나를 알아보는 모양이네요.」

도착 효과: 깃발 켬: [`observatory_sealed_open`](../10_World_State_and_Flags/flags_opqr.md#observatory_sealed_open)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [greet](#node-greet) | 바로 | 깃발 켬: [`observatory_sealed_open`](../10_World_State_and_Flags/flags_opqr.md#observatory_sealed_open) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`observatory_sealed_open`](../10_World_State_and_Flags/flags_opqr.md#observatory_sealed_open) | [옛 천문관](../02_World_and_Maps/old_observatory.md) 맵 변화 `observatory_sealed_open` — 맵 변화: unlock |
