# st_bound_e — 묶인 피난민

| 항목 | 내용 |
|---|---|
| 화자 | 묶인 피난민 / Bound Refugee |
| 인물 | [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_bound_e.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md)에게 말 걸기(칸 119,92) | 꺼짐(`act1_refugees_given`) | `data/maps/vartan_march.json:351` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md)에게 말 걸기(칸 120,101) | 꺼짐(`act1_refugees_given`) | `data/maps/vartan_march.json:428` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_bound_e.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「거기 가면 안 늙는다면서요. 우리 딸이…"]
  n1["q0<br/>「몰라요. 모른다고 했어요. 물어본 사람…"]
  n0 -->|"1. 딸은 어디 있어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_bound_e.json:12` · 화자 묶인 피난민

> 「거기 가면 안 늙는다면서요. 우리 딸이 내년에 시집가는데. 가서 보면 내가 더 젊겠네.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 딸은 어디 있어요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지금은 지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_bound_e.json:39` · 화자 묶인 피난민

> 「몰라요. 모른다고 했어요. 물어본 사람마다.」 여자가 당신 눈을 똑바로 봅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지금은 지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
