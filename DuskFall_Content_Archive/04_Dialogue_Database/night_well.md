# night_well — 잠결

| 항목 | 내용 |
|---|---|
| 화자 | 잠결 / Half Asleep |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 2(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/night_well.json` |
| 기획 메모(원본 note_ko) | 우는 우물 — 노래를 듣고도 아이를 올리지 않은 채 긴 휴식을 하면 노래가 멎는다(wl_gone). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 20 | `wl_heard` 그리고 꺼짐(`wl_done`) 그리고 꺼짐(`wl_out`) 그리고 꺼짐(`wl_gone`) 그리고 꺼짐(`act2_started`) | `data/dialogues/night_well.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/night_well.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>잠결에 우물의 노래가 떠오릅니다. 기억 …<br/>⚑wl_gone"]
  n1(["up<br/>밖은 여전히 노을입니다. 바람 소리뿐입니…"])
  class n1 fin
  n2(["shut<br/>눈을 감아도 노래의 다음 소절이 무엇이었…"])
  class n2 fin
  n0 -->|"1. (일어나 앉는다)"| n1
  n0 -->|"2. (다시 눈을 감는다)"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/night_well.json:10` · 화자 잠결

> 잠결에 우물의 노래가 떠오릅니다. 기억 속에서도 노래는 같은 자리에서 멈춥니다. 귀를 기울여 봅니다. …오늘은 들리지 않습니다.

도착 효과: 깃발 켬: [`wl_gone`](../10_World_State_and_Flags/flags_wxyz.md#wl_gone)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (일어나 앉는다) | — | → [up](#node-up) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (다시 눈을 감는다) | — | → [shut](#node-shut) | 구현 완료 — 엔진 실행 | `10` |

### node up

`data/dialogues/night_well.json:11` · 화자 잠결 · **대화 끝**

> 밖은 여전히 노을입니다. 바람 소리뿐입니다. 멀리서 헌납 행렬의 종이 한 번 울립니다.

### node shut

`data/dialogues/night_well.json:12` · 화자 잠결 · **대화 끝**

> 눈을 감아도 노래의 다음 소절이 무엇이었는지 떠오르지 않습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [up](#node-up) | greet「(일어나 앉는다)」 | 변화 없음 |
| [shut](#node-shut) | greet「(다시 눈을 감는다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`wl_gone`](../10_World_State_and_Flags/flags_wxyz.md#wl_gone) | 대화 [sq_rowan](../04_Dialogue_Database/sq_rowan.md) — 시작 노드 갈림(taken)<br>대화 [sq_well](../04_Dialogue_Database/sq_well.md) — 시작 노드 갈림(silent)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완](../03_NPC_Database/amber_fields__rowan_mill.md)(`rowan_mill`) — 인물·적 등장 조건<br>퀘스트 [우는 우물](../05_Quest_Database/sq_weeping_well.md) — 퀘스트 시작<br>퀘스트 [우는 우물](../05_Quest_Database/sq_weeping_well.md) — 퀘스트 단계 gone |
