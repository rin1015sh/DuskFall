# nh_edwin — 옛 원장 에드빈

| 항목 | 내용 |
|---|---|
| 화자 | 옛 원장 에드빈 / Edwin, the Old Abbot |
| 인물 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 6(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 4/4 방문 |
| 원본 | `data/dialogues/nh_edwin.json` |
| 기획 메모(원본 note_ko) | 지하에 갇힌 옛 원장. 하룬의 사정과 거울 둘을 알려 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)에게 말 걸기(칸 182,60) | 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`) | `data/maps/noonhold.json:143` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_edwin.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>늙은 수사가 촛토막 하나를 켜 놓고, 벽…"]
  n1["why<br/>에드빈은 손톱으로 촛농을 떼어 내며 이야…"]
  n2["harun<br/>「황혼 때 애들을 잃었어. 밭에 있다가.…"]
  n3["free<br/>에드빈이 초를 불어 끄더니, 남은 토막을…"]
  n0 -->|"1. 왜 여기 갇히셨어요?"| n1
  n0 -->|"2. 하룬 원장은 어떤 사람이에요?"| n2
  n1 -->|"1. 하룬 원장은 왜 그렇게까지 해요?"| n2
  n2 -->|"1. 같이 나가요. 저녁 드셔야죠."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_edwin.json:9` · 화자 옛 원장 에드빈

> 늙은 수사가 촛토막 하나를 켜 놓고, 벽에 비친 제 그림자를 바라보고 있습니다. 「이리 오게. 앉아. 여기가 이 집에서 그늘이 드는 마지막 방이야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 여기 갇히셨어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `9` |
| 2 | 하룬 원장은 어떤 사람이에요? | — | → [harun](#node-harun) | 구현 완료 — 엔진 실행 | `9` |

### node why

`data/dialogues/nh_edwin.json:10` · 화자 옛 원장 에드빈

> 에드빈은 손톱으로 촛농을 떼어 내며 이야기합니다. 「[sad]해가 흔들린 밤에 거울에 담요를 덮었어. 그냥 추워 보여서. 하룬이 울더군. 브란을 죽이는 거라고. 브란은 농사꾼 신이야. 일 끝나면 밥 먹고 자라는 신이지. 하루가 안 끝나면 그 양반이 제일 힘들어.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하룬 원장은 왜 그렇게까지 해요? | — | → [harun](#node-harun) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |

### node harun

`data/dialogues/nh_edwin.json:11` · 화자 옛 원장 에드빈

> 「[sad]황혼 때 애들을 잃었어. 밭에 있다가. 저녁 먹으러 들어오라고 부른 참이었지. [slow]저녁이라는 말을 그 뒤로 안 써.[/slow][/sad]」 바람도 없는데 촛불이 한 번 누웠다가 일어납니다. 「[tired]나쁜 사람이면 쉬웠을 텐데. 그 방 [gold]거울 둘[/gold]을 벽으로 돌려 놓게. 빛이 줄면 말이 들릴지도 몰라.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 나가요. 저녁 드셔야죠. | — | → [free](#node-free) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 위가 아직 시끄러워요. 조금만 더 계세요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node free

`data/dialogues/nh_edwin.json:12` · 화자 옛 원장 에드빈

> 에드빈이 초를 불어 끄더니, 남은 토막을 소매 속에 잘 챙겨 넣습니다. 「아껴야지. 이제 쓸 데가 생길 텐데. 자네가 앞서게. 나는 거울 앞에서 기다리지. 그 사람이 조용해지면.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 정오의 방에서 봬요. | — | 깃발 켬: [`nh_edwin_free`](../10_World_State_and_Flags/flags_klmn.md#nh_edwin_free) / 깃발 켬: [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) / 경험치 +45(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_edwin_free`](../10_World_State_and_Flags/flags_klmn.md#nh_edwin_free) | 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 2 — 선택지 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 시작<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 edwin |
| [`nh_brand_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_brand_truth) | 대화 [nh_yuni](../04_Dialogue_Database/nh_yuni.md) — 대화 뒤 한마디 조건(isern)<br>퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) — 퀘스트 단계 truth |
