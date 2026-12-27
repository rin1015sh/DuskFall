# sq_gren — 종지기 그렌

| 항목 | 내용 |
|---|---|
| 화자 | 종지기 그렌 / Gren the Bell Ringer |
| 인물 | [종지기 그렌](../03_NPC_Database/drowned_bells__gren.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 12(조건 0, 판정 1) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 5/12 방문 |
| 원본 | `data/dialogues/sq_gren.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '조용한 종' — 귀먹은 종지기. 물결이 가장 적은 종부터 차례로(qb_right). 마을은 틀렸다고 말해 주지 못했다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [종지기 그렌](../03_NPC_Database/drowned_bells__gren.md)에게 말 걸기(칸 36,19) | 조건 없음(항상) | `data/maps/drowned_bells.json:21` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `qb_done` | [after](#node-after) | `data/dialogues/sq_gren.json:5` |
| 2 | `qb_right` | [done](#node-done) | `data/dialogues/sq_gren.json:5` |
| 3 | `qb_asked` | [wait](#node-wait) | `data/dialogues/sq_gren.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_gren.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" qb_done "| n10
  S -->|" qb_right "| n7
  S -->|" qb_asked "| n6
  n0["greet<br/>노인이 작은 종 넷 앞에 서 있습니다. …"]
  n1["deaf<br/>「손은 들려.」 그가 당신의 손을 잡아 …"]
  n2["what<br/>「저녁 종이야. 넷을 낮은 소리부터 차례…"]
  n3(["bowl<br/>그렌의 눈이 커집니다. 「…물결. 낮은 …<br/>⚑qb_asked<br/>⚑qb_hint"])
  class n3 fin
  n4(["ask<br/>「종마다 앞에 물그릇이 있어. 전에는 거…<br/>⚑qb_asked"])
  class n4 fin
  n5["nice<br/>「그래?」 그렌이 당신의 입을 유심히 봅…"]
  n6(["wait<br/>「물결이 적은 종부터일세. 많은 놈이 높…"])
  class n6 fin
  n7["done<br/>네 번째 종의 물결이 잦아듭니다. 마을 …"]
  n8["told<br/>「말해 줬지. 창문으로.」 그렌이 웃습니…"]
  n9(["gift<br/>그렌이 종 밑의 상자에서 천으로 싼 것을…<br/>⚑qb_done<br/>＋concussion_grenade<br/>금화+30"])
  class n9 fin
  n10(["after<br/>그렌이 물그릇을 보며 종을 칩니다. 창문…"])
  class n10 fin
  n11(["leave<br/>등 뒤에서 종이 울립니다. 듣기에 따라서…"])
  class n11 fin
  n0 -->|"1. 무슨 종이에요?"| n2
  n0 -->|"2. 귀가 안 들리는데 종을 치세요?"| n1
  n0 -->|"3. (손을 흔들고 간다)"| n11
  n1 -->|"1. 무슨 종이에요?"| n2
  n2 -->|"1. 해 볼게요."| n4
  n2 -->|"2. 성공: (종 앞의 물그릇을 가리킨다) 물…  자연 지능 DC 11 "| n3
  n2 -.->|"2. 실패: (종 앞의 물그릇을 가리킨다) 물…"| n4
  n2 -->|"3. 잘 치고 계세요."| n5
  n5 -->|"1. …차례가 틀렸어요. 같이 고쳐 봐…"| n4
  n5 -->|"2. (손을 흔들고 간다)"| n11
  n7 -->|"1. 다들 듣고 있어요."| n9
  n7 -->|"2. 이십 년 동안 아무도 말을 안 해…"| n8
  n8 -->|"1. 이제는 다들 듣고 있어요."| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_gren.json:10` · 화자 종지기 그렌

> 노인이 작은 종 넷 앞에 서 있습니다. 하나를 치고, 고개를 갸웃하고, 다시 칩니다. 당신이 인사를 해도 돌아보지 않습니다. 어깨를 건드리자 그제야 웃습니다. 「미안하네. [smile]귀가 문을 닫아서.[/smile] 천천히 말해 주게. 입 모양은 읽거든.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무슨 종이에요? | — | → [what](#node-what) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 귀가 안 들리는데 종을 치세요? | — | → [deaf](#node-deaf) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (손을 흔들고 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node deaf

`data/dialogues/sq_gren.json:11` · 화자 종지기 그렌

> 「손은 들려.」 그가 당신의 손을 잡아 종에 댑니다. 떨림이 손바닥으로 올라옵니다. 「[slow]…그런데 이놈들이 다 비슷하게 떨어.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무슨 종이에요? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `11` |

### node what

`data/dialogues/sq_gren.json:12` · 화자 종지기 그렌

> 「저녁 종이야. 넷을 [b]낮은 소리부터[/b] 차례로 쳐. 물에 잠긴 사람들한테 저녁 먹으라고.」 그가 마을 쪽을 봅니다. 「다들 잘 들었다고 하지. 그런데 요새는 [sad]내가 치기 시작하면 창문을 닫더라고.[/sad] 맞게 치고 있는지 봐 주겠나.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 해 볼게요. | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (종 앞의 물그릇을 가리킨다) 물결로 보면 되겠네요. | 🎲 자연(지능) DC 11 | 성공 → [bowl](#node-bowl)<br>실패 → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 잘 치고 계세요. | — | → [nice](#node-nice) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node bowl

`data/dialogues/sq_gren.json:13` · 화자 종지기 그렌 · **대화 끝**

> 그렌의 눈이 커집니다. 「[surprise]…물결.[/surprise] 낮은 종은 물을 천천히 흔들지. 그러면 [b]겹이 적겠군.[/b] 이십 년을 물 위에 살면서 그걸 몰랐네.」

도착 효과: 깃발 켬: [`qb_asked`](../10_World_State_and_Flags/flags_opqr.md#qb_asked) / 깃발 켬: [`qb_hint`](../10_World_State_and_Flags/flags_opqr.md#qb_hint)

### node ask

`data/dialogues/sq_gren.json:14` · 화자 종지기 그렌 · **대화 끝**

> 「종마다 앞에 물그릇이 있어. 전에는 거기다 손을 씻었지.」 그가 멋쩍게 웃습니다. 「나는 손으로도 모르겠으니, 자네는 [b]눈으로[/b] 들어 보게.」

도착 효과: 깃발 켬: [`qb_asked`](../10_World_State_and_Flags/flags_opqr.md#qb_asked)

### node nice

`data/dialogues/sq_gren.json:15` · 화자 종지기 그렌

> 「그래?」 그렌이 당신의 입을 유심히 봅니다. 「[slow]…자네도 창문 닫는 얼굴이군.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …차례가 틀렸어요. 같이 고쳐 봐요. | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 2 | (손을 흔들고 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node wait

`data/dialogues/sq_gren.json:16` · 화자 종지기 그렌 · **대화 끝**

> 「[b]물결이 적은 종부터[/b]일세. 많은 놈이 높은 놈이고.」 그렌이 뒷짐을 지고 물그릇을 하나하나 들여다봅니다.

### node done

`data/dialogues/sq_gren.json:17` · 화자 종지기 그렌

> 네 번째 종의 물결이 잦아듭니다. 마을 쪽에서 창문이 하나 열립니다. 그리고 하나 더. 누군가 물가에 나와 서고, 그 옆에 또 한 사람이 섭니다. 그렌은 듣지 못합니다. 대신 다 봅니다. 「[shake]…맞았나 보구먼.[/shake]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다들 듣고 있어요. | — | → [gift](#node-gift) | 구현 완료 — 엔진 실행 | `17` |
| 2 | 이십 년 동안 아무도 말을 안 해 줬어요? | — | → [told](#node-told) | 구현 완료 — 엔진 실행 | `17` |

### node told

`data/dialogues/sq_gren.json:18` · 화자 종지기 그렌

> 「말해 줬지. 창문으로.」 그렌이 웃습니다. 「[slow]내가 못 들었을 뿐이야.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제는 다들 듣고 있어요. | — | → [gift](#node-gift) | 구현 완료 — 엔진 실행 | `18` |

### node gift

`data/dialogues/sq_gren.json:19` · 화자 종지기 그렌 · **대화 끝**

> 그렌이 종 밑의 상자에서 천으로 싼 것을 꺼냅니다. 「물에서 건진 걸세. 터지는 물건이라는데, 나한테는 [grin]아주 조용한 물건이라서.[/grin]」

도착 효과: 깃발 켬: [`qb_done`](../10_World_State_and_Flags/flags_opqr.md#qb_done) / 아이템 얻음: [충격 수류탄](../07_Item_and_Equipment_Database/item_gear.md#concussion_grenade) ×1 / 금화 +30 / 경험치 +150(맵별 배율 적용) / 공동체 평판 +3: 물말뚝 마을 — 저녁 종을 바로잡았다

### node after

`data/dialogues/sq_gren.json:20` · 화자 종지기 그렌 · **대화 끝**

> 그렌이 물그릇을 보며 종을 칩니다. 창문은 모두 열려 있습니다. 그가 당신에게 한쪽 눈을 찡긋합니다.

### node leave

`data/dialogues/sq_gren.json:21` · 화자 종지기 그렌 · **대화 끝**

> 등 뒤에서 종이 울립니다. 듣기에 따라서는, 조금 용감한 소리입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bowl](#node-bowl) | greet「무슨 종이에요?」 → what「(종 앞의 물그릇을 가리킨다) 물결로 보면 되겠…」(성공) | 깃발 켬: [`qb_asked`](../10_World_State_and_Flags/flags_opqr.md#qb_asked)<br>깃발 켬: [`qb_hint`](../10_World_State_and_Flags/flags_opqr.md#qb_hint) |
| [ask](#node-ask) | greet「무슨 종이에요?」 → what「해 볼게요.」 | 깃발 켬: [`qb_asked`](../10_World_State_and_Flags/flags_opqr.md#qb_asked) |
| [wait](#node-wait) | 바로 | 변화 없음 |
| [gift](#node-gift) | done「다들 듣고 있어요.」 | 깃발 켬: [`qb_done`](../10_World_State_and_Flags/flags_opqr.md#qb_done)<br>아이템 얻음: [충격 수류탄](../07_Item_and_Equipment_Database/item_gear.md#concussion_grenade) ×1<br>금화 +30<br>경험치 +150(맵별 배율 적용)<br>공동체 평판 +3: 물말뚝 마을 — 저녁 종을 바로잡았다 |
| [after](#node-after) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(손을 흔들고 간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`qb_asked`](../10_World_State_and_Flags/flags_opqr.md#qb_asked) | 퀘스트 [조용한 종](../05_Quest_Database/sq_quiet_bells.md) — 퀘스트 시작<br>퀘스트 [조용한 종](../05_Quest_Database/sq_quiet_bells.md) — 퀘스트 단계 ask |
| [`qb_hint`](../10_World_State_and_Flags/flags_opqr.md#qb_hint) | 퀘스트 [조용한 종](../05_Quest_Database/sq_quiet_bells.md) — 퀘스트 단계 hint |
| [`qb_done`](../10_World_State_and_Flags/flags_opqr.md#qb_done) | 퀘스트 [조용한 종](../05_Quest_Database/sq_quiet_bells.md) — 퀘스트 단계 done (완료) |
