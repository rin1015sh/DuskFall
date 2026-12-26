# db_arrive — 종골 말뚝마을

| 항목 | 내용 |
|---|---|
| 화자 | 종골 말뚝마을 / Bellhollow |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 2(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/db_arrive.json` |
| 기획 메모(원본 note_ko) | 말뚝마을에 들어서면 한 번 — 의뢰 없이도 퀘스트가 시작된다(발견). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [종골](../02_World_and_Maps/drowned_bells.md) 구역 「말뚝마을」(`stilts`) | 꺼짐(`db_hagen_done`) | `data/dialogues/db_arrive.json:8` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [start](#node-start) | `data/dialogues/db_arrive.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["start<br/>물 위에 말뚝을 박고 그 위에 지은 마을…"]
  n1["bell<br/>그때 물 밑에서 종이 한 번 울리고, 물…"]
  n0 -->|"1. (귀를 기울인다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node start

`data/dialogues/db_arrive.json:11` · 화자 종골 말뚝마을

> 물 위에 말뚝을 박고 그 위에 지은 마을입니다. 집집마다 문을 닫고 등불을 켜 두었습니다. 해는 늘 그렇듯 기운 채 멈춰 있는데, 여기 사람들은 다들 밤인 것처럼 지내는 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (귀를 기울인다) | — | → [bell](#node-bell) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node bell

`data/dialogues/db_arrive.json:12` · 화자 종골 말뚝마을

> 그때 물 밑에서 [gold]종[/gold]이 한 번 울리고, 물결이 부두 쪽으로 밀려옵니다. 빨래를 걷던 사람이 손을 멈추고 나직이 수를 셉니다. 마을 사람: 「[whisper]쉰둘.[/whisper]」 그러고는 아무 일 없었다는 듯 다시 빨래를 걷습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (물 밑을 살펴보기로 한다) | — | 깃발 켬: [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 브루나 오스케 | 조건 없음(항상) | 어머, 저거 하루 닫는 종이에요. 물속에서도 치네. …누가 치는 거래요, 저걸? | `data/dialogues/db_arrive.json:9` |
| 토르방 하르크 | 조건 없음(항상) | 쉰둘. 점호하는 말투다. 누가 빠졌는지 아는 거다. | `data/dialogues/db_arrive.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) | 대화 [db_pim/greet2](../04_Dialogue_Database/db_pim.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_bell_heard` — 맵 변화: mark<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 시작<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 heard |
