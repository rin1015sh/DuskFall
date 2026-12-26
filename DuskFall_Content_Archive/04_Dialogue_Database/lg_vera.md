# lg_vera — 등지기 베라

| 항목 | 내용 |
|---|---|
| 화자 | 등지기 베라 / Vera the Lamp-Keeper |
| 인물 | [등지기 베라](../03_NPC_Database/lg_vera.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 6(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 4/5 방문 |
| 원본 | `data/dialogues/lg_vera.json` |
| 기획 메모(원본 note_ko) | 등을 끈 간수. 파티가 배수로에서 달아나면(lg_fled) 수문 줄을 잡고 남는다 — 미리 말해 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)에게 말 걸기(칸 202,13) | 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`) | `data/maps/lightless_gaol.json:143` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_met_vera` | [again](#node-again) | `data/dialogues/lg_vera.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_vera.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_met_vera "| n4
  n0["greet<br/>물이 빠진 바닥에 늙은 등지기가 서 있습…"]
  n1["why<br/>「등 하나를 껐지. 우물 옆 등. 어린것…"]
  n2["was<br/>베라가 물에 불은 제 손을 가만히 들여다…"]
  n3["go<br/>「일이 틀어지면 달리게. 수문 줄은 내가…"]
  n4["again<br/>「불 낮추지 말게. 여기서만은.」"]
  n0 -->|"1. 왜 여기 갇혔어요?"| n1
  n0 -->|"2. 나가요. 족쇄 풀어 드릴게요."| n3
  n1 -->|"1. 간수였군요."| n2
  n2 -->|"1. 배수로에서 만나요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_vera.json:10` · 화자 등지기 베라

> 물이 빠진 바닥에 늙은 등지기가 서 있습니다. 흠뻑 젖은 옷이 벽에 낀 이끼처럼 몸에 들러붙어 있습니다. 「물을 뺐구먼. 저것들도 같이 일어났을 텐데. 불 있나? 저것들은 [b]불을 싫어해.[/b] 위에 있는 놈들은 불만 좋아하고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 여기 갇혔어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 나가요. 족쇄 풀어 드릴게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `10` |

### node why

`data/dialogues/lg_vera.json:11` · 화자 등지기 베라

> 「등 하나를 껐지. 우물 옆 등. 어린것이 밖으로 두드리러 가는데 훤하잖아. 그래서 껐어. 간수가 등을 끄면 물에 넣는 게 여기 법이야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 간수였군요. | — | → [was](#node-was) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node was

`data/dialogues/lg_vera.json:12` · 화자 등지기 베라

> 베라가 물에 불은 제 손을 가만히 들여다봅니다. 「[smile]마흔 해. 문 잠그는 일을 마흔 해 했는데, 연 건 하나도 없네. [slow]이제 하나 열어 보세.[/slow][/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 배수로에서 만나요. | — | → [go](#node-go) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node go

`data/dialogues/lg_vera.json:13` · 화자 등지기 베라

> 「일이 틀어지면 달리게. 수문 줄은 내가 잡고 있을 테니. 늙으면 달리기보다 버티기를 잘해.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아무도 안 남아요. 베라도요. | — | 깃발 켬: [`lg_met_vera`](../10_World_State_and_Flags/flags_klmn.md#lg_met_vera) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node again

`data/dialogues/lg_vera.json:14` · 화자 등지기 베라

> 「[wary]불 낮추지 말게. 여기서만은.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (불을 돋운다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_met_vera`](../10_World_State_and_Flags/flags_klmn.md#lg_met_vera) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` — 장치 사용 조건 |
