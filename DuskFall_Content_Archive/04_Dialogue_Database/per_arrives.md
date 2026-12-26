# per_arrives — 이웃 마타

| 항목 | 내용 |
|---|---|
| 화자 | 이웃 마타 / Neighbour Mata |
| 인물 | [이웃 마타](../03_NPC_Database/per_neighbor.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 2(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/3 방문 |
| 원본 | `data/dialogues/per_arrives.json` |
| 기획 메모(원본 note_ko) | [2-S04] 티스의 고향이 경계에 삼켜짐 — 이웃 마타가 아버지 페르를 데려옴(3막 [C-티스-3] 준비). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [이웃 마타](../03_NPC_Database/per_neighbor.md)에게 말 걸기(칸 33,122) | `met_rowena` 그리고 꺼짐(`per_in_camp`) | `data/maps/amber_fields.json:579` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/per_arrives.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>지친 하플링 아주머니가 노인을 등에 업고…"]
  n1(["tis<br/>티스: 「아빠.」 그 소리에 페르가 눈을…<br/>⚑per_in_camp"])
  class n1 fin
  n2(["rest<br/>「고마워요. 정말이지, 허리가 두 동강 …<br/>⚑per_in_camp"])
  class n2 fin
  n0 -->|"🔒1.  티스  (티스가 달려간다)"| n1
  n0 -->|"2. 우선 내려놓으세요. 쉴 곳을 찾아…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/per_arrives.json:13` · 화자 이웃 마타

> 지친 하플링 아주머니가 노인을 등에 업고 서 있습니다. 여기까지 쉬지 않고 걸어온 모양입니다. 「[surprise]티스! 아이고, 티스 여기 있니? [tremble]마을이 먹혔어.[/tremble] 저녁이 그냥 걸어 들어왔어, 대문도 안 두드리고. 너희 아빠는 내가 업고 왔다. 여기 사람들이 길을 알려 줘서.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [티스] (티스가 달려간다) | [동행: tis] | → [tis](#node-tis) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `20` |
| 2 | 우선 내려놓으세요. 쉴 곳을 찾아 드릴게요. | — | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `30` |

### node tis

`data/dialogues/per_arrives.json:39` · 화자 이웃 마타 · **대화 끝**

> 티스: 「[sad]아빠.[/sad]」 그 소리에 페르가 눈을 뜹니다. 그런데 눈앞의 딸을 지나쳐 다른 사람을 찾습니다. 페르: 「[surprise]로웨나? [tremble]로웨나 어딨어?[/tremble][/surprise]」 티스가 숨을 들이쉽니다. 여기에는 뒤에 숨을 커튼이 없어서, 티스는 아버지의 등 뒤로 돌아갑니다. 그리고 엄마의 목소리를 냅니다. 티스: 「[sad][wave]나 여기 있어, 페르. 자.[/wave][/sad]」 페르는 웃으며 다시 잠이 듭니다. 티스는 아버지 등 뒤에서 나오지 않습니다.

도착 효과: 깃발 켬: [`per_in_camp`](../10_World_State_and_Flags/flags_opqr.md#per_in_camp)

### node rest

`data/dialogues/per_arrives.json:53` · 화자 이웃 마타 · **대화 끝**

> 「[tired]고마워요. 정말이지, 허리가 두 동강 나는 줄 알았어요.[/tired]」 그때 등에 업힌 노인이 잠꼬대처럼 중얼거립니다. 노인: 「[calm][fade]로웨나…[/fade][/calm]」 마타는 못 들은 척하며 노인을 고쳐 업습니다.

도착 효과: 깃발 켬: [`per_in_camp`](../10_World_State_and_Flags/flags_opqr.md#per_in_camp)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [tis](#node-tis) | greet「 티스  (티스가 달려간다)」 | 깃발 켬: [`per_in_camp`](../10_World_State_and_Flags/flags_opqr.md#per_in_camp) |
| [rest](#node-rest) | greet「우선 내려놓으세요. 쉴 곳을 찾아 드릴게요.」 | 깃발 켬: [`per_in_camp`](../10_World_State_and_Flags/flags_opqr.md#per_in_camp) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`per_in_camp`](../10_World_State_and_Flags/flags_opqr.md#per_in_camp) | 대화 [camp_tis_act2/greet](../04_Dialogue_Database/camp_tis_act2.md#node-greet) 선택지 2 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [이웃 마타](../03_NPC_Database/per_neighbor.md)(`per_neighbor`) — 인물·적 등장 조건(꺼져 있어야 함) |
