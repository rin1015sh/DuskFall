# sayra_last — 사이라 벨

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 벨 / Sayra Bell |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 3(조건 1, 판정 2) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/sayra_last.json` |
| 기획 메모(원본 note_ko) | [C-사이라-3] 해시계탑 꼭대기 — sayra_took_oath + act3_claimed_seat일 때 사이라가 활을 겨눔(엔진: 조건부 대화 시작). 내려놓기(sayra_lowered_bow) / 싸움(sayra_fought_last). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 이어지는 장면(깃발이 켜지면 자동): [해시계탑](../02_World_and_Maps/gnomon.md) · 우선순위 20 | `act3_claimed_seat` 그리고 `sayra_took_oath` 그리고 [동행: sayra] | `data/dialogues/sayra_last.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sayra_last.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>사이라가 시위를 당깁니다. 화살촉은 해로…"]
  n1(["lower<br/>시위가 천천히 풀리고, 화살이 사이라의 …<br/>⚑sayra_lowered_bow"])
  class n1 fin
  n2(["fight<br/>당신을 겨눈 화살촉이 내내 떨리고 있었는…<br/>⚑sayra_fought_last<br/>－동료<br/>⚔ 전투"])
  class n2 fight
  n0 -->|"1. 성공: 사이라. 나는 끝을 남길 거야. …  설득 매력 DC 16 "| n1
  n0 -.->|"1. 실패: 사이라. 나는 끝을 남길 거야. …"| n2
  n0 -->|"🔒2. 성공: 이번엔 놓지 마. 쏘지 말고, 내…  설득 매력 DC 12 "| n1
  n0 -.->|"🔒2. 실패: 이번엔 놓지 마. 쏘지 말고, 내…"| n2
  n0 -->|"3. 그럼 쏴. 이 손은 안 거둬."| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sayra_last.json:22` · 화자 사이라 벨

> 사이라가 시위를 당깁니다. 화살촉은 해로 뻗은 당신의 손을 겨누고 있습니다. 열 걸음이니 빗나갈 거리가 아닙니다. 그런데 그 화살촉이 떨리고 있습니다. 「[sad]뻗지 말라고 했잖아. [tremble]말했잖아.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사이라. 나는 끝을 남길 거야. 믿어 줘. | 🎲 설득(매력) DC 16 | 성공 → [lower](#node-lower)<br>실패 → [fight](#node-fight)<br>실패 대답: 「[sad]믿어. 믿는데… 그 자리에 앉으면 다들 그렇게 말했을 거 아냐. 난 맹세했어.[/sad]」 당신을 겨눈 화살촉이 내내 떨리고 있었는데, 이제 떨리지 않습니다. 「[sad]…미안해. [drop]셋, 안 셀게.[/drop][/sad]」 | 구현 완료 — 엔진 실행 | `29` |
| 2 | 이번엔 놓지 마. 쏘지 말고, 내 손을 잡아. | `sayra_let_go_revealed`<br>🎲 설득(매력) DC 12 | 성공 → [lower](#node-lower)<br>실패 → [fight](#node-fight)<br>실패 대답: 사이라의 왼손이 활에서 떨어질 듯하다가, 다시 꽉 쥡니다. 「[sad][tremble]그 손을 잡으면 활을 놓아야 하잖아.[/tremble] 이번엔… 이번엔 내가 할 일을 놓으면 안 돼.[/sad]」 화살촉의 떨림이 멎습니다. 「[sad]…미안해. [drop]셋, 안 셀게.[/drop][/sad]」 | 구현 완료 — 엔진 실행 | `44` |
| 3 | 그럼 쏴. 이 손은 안 거둬. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `61` |

### node lower

`data/dialogues/sayra_last.json:72` · 화자 사이라 벨 · **대화 끝**

> 시위가 천천히 풀리고, 화살이 사이라의 발치에 떨어집니다. 「[tired]…15년 전엔 손을 놨는데. 오늘은 활을 놓네.[/tired]」 사이라가 다가와 당신 옆에 섭니다. 「[stern]끝, 남겨. [slow]약속해.[/slow][/stern]」

도착 효과: 깃발 켬: [`sayra_lowered_bow`](../10_World_State_and_Flags/flags_stuv.md#sayra_lowered_bow)

### node fight

`data/dialogues/sayra_last.json:86` · 화자 사이라 벨 · **대화 끝**

> 당신을 겨눈 화살촉이 내내 떨리고 있었는데, 이제 떨리지 않습니다. 「[sad]…미안해. [drop]셋, 안 셀게.[/drop][/sad]」

도착 효과: 깃발 켬: [`sayra_fought_last`](../10_World_State_and_Flags/flags_stuv.md#sayra_fought_last) / 파티 이탈: 사이라 벨 / **전투 시작/적대**: 세력 `top_sayra`

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [lower](#node-lower) | greet「사이라. 나는 끝을 남길 거야. 믿어 줘.」(성공) | 깃발 켬: [`sayra_lowered_bow`](../10_World_State_and_Flags/flags_stuv.md#sayra_lowered_bow) |
| [fight](#node-fight) ⚔ | greet「사이라. 나는 끝을 남길 거야. 믿어 줘.」(실패) | 깃발 켬: [`sayra_fought_last`](../10_World_State_and_Flags/flags_stuv.md#sayra_fought_last)<br>파티 이탈: 사이라 벨<br>**전투 시작/적대**: 세력 `top_sayra` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sayra_lowered_bow`](../10_World_State_and_Flags/flags_stuv.md#sayra_lowered_bow) | 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 lowered (완료) |
| [`sayra_fought_last`](../10_World_State_and_Flags/flags_stuv.md#sayra_fought_last) | [해시계탑](../02_World_and_Maps/gnomon.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra_foe`) — 인물·적 등장 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 fought (완료)<br>에필로그 `sayra/sayra_1` — 에필로그 장면<br>에필로그 `sayra/sayra_2` — 에필로그 장면<br>에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함) |
