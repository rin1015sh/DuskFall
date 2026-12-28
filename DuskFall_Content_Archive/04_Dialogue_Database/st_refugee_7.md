# st_refugee_7 — 피난민

| 항목 | 내용 |
|---|---|
| 화자 | 피난민 / Refugee |
| 인물 | [피난민](../03_NPC_Database/vartan_march__refugee_7.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 2/5 방문 |
| 원본 | `data/dialogues/st_refugee_7.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [피난민](../03_NPC_Database/vartan_march__refugee_7.md)에게 말 걸기(칸 77,112) | 조건 없음(항상) | `data/maps/vartan_march.json:183` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `vm_night_saved` | [saved](#node-saved) | `data/dialogues/st_refugee_7.json:1` |
| 2 | `vm_night_sung` | [sung](#node-sung) | `data/dialogues/st_refugee_7.json:1` |
| 3 | `vm_night_ignored` | [ignored](#node-ignored) | `data/dialogues/st_refugee_7.json:1` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_refugee_7.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" vm_night_saved "| n2
  S -->|" vm_night_sung "| n3
  S -->|" vm_night_ignored "| n4
  n0["greet<br/>「수사님들 말로는 저녁의 집에 가면 배가…"]
  n1["q0<br/>「우리 엄마는 가재요. 저는 엄마가 먼저…"]
  n2["saved<br/>「엄마가 냄비 바닥이 뚫어지게 두드렸어요…"]
  n3["sung<br/>「그 노래 다시 불러 줄 수 있어요? 엄…"]
  n4["ignored<br/>「옆 천막 할아버지가 없어졌어요. 신발은…"]
  n0 -->|"1. 갈 거예요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_refugee_7.json:1` · 화자 피난민

> 「수사님들 말로는 저녁의 집에 가면 배가 안 고프대요. 배가 안 고픈 게 어떤 건지 생각이 안 나서, 좋은 건지도 모르겠어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 갈 거예요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `1` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `1` |

### node q0

`data/dialogues/st_refugee_7.json:1` · 화자 피난민

> 「우리 엄마는 가재요. 저는 엄마가 먼저 물어봐 주면 좋겠어요. 나한테도.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `1` |

### node saved

`data/dialogues/st_refugee_7.json:1` · 화자 피난민

> 「엄마가 냄비 바닥이 뚫어지게 두드렸어요. 그래도 온 건 언니들뿐이었어요. …구멍은 제가 자랑하고 다녀요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (웃는다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `1` |

### node sung

`data/dialogues/st_refugee_7.json:1` · 화자 피난민

> 「그 노래 다시 불러 줄 수 있어요? 엄마는 둘째 절을 자꾸 까먹어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (한 절 불러 준다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `1` |

### node ignored

`data/dialogues/st_refugee_7.json:1` · 화자 피난민

> 「옆 천막 할아버지가 없어졌어요. 신발은 그대로 있어요. 냄비 소리, 위에서는 안 들렸어요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …들렸어. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `1` |
| 2 | (말없이 지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `1` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
