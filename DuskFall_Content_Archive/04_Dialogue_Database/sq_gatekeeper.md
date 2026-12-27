# sq_gatekeeper — 이름 없는 문지기

| 항목 | 내용 |
|---|---|
| 화자 | 이름 없는 문지기 / The Nameless Gatekeeper |
| 인물 | [이름 없는 문지기](../03_NPC_Database/calledan__lc_gatekeeper.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 12(조건 2, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 5/8 방문 |
| 원본 | `data/dialogues/sq_gatekeeper.json` |
| 기획 메모(원본 note_ko) | 마지막 손님 ④ — 그날 성문을 닫은 병사. 여관 숙박부의 '이름 모를 병사'(inn_ledger)로 풀린다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [이름 없는 문지기](../03_NPC_Database/calledan__lc_gatekeeper.md)에게 말 걸기(칸 48,107) | 조건 없음(항상) | `data/maps/calledan.json:661` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lc_d` | [done](#node-done) | `data/dialogues/sq_gatekeeper.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_gatekeeper.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lc_d "| n6
  n0["greet<br/>구석 자리에 갑옷을 벗지 않은 병사가 앉…"]
  n1["name<br/>「없다.」 대답이 빠릅니다. 여러 번 해…"]
  n2["closed<br/>「명령이었다.」 그가 말합니다. 「해가 …"]
  n3(["lived<br/>병사의 손이 식탁 위에서 움찔합니다. 「…<br/>⚑lc_d"])
  class n3 fin
  n4["blame<br/>「아니. 그래서 여기 앉아 있는 거다.」…"]
  n5(["book<br/>당신은 숙박부의 그 줄을 들려줍니다. 큰…<br/>⚑lc_d<br/>⚑lc_d_true"])
  class n5 fin
  n6(["done<br/>병사는 투구를 의자 위에 올려놓고 잔을 …"])
  class n6 fin
  n7(["leave<br/>그의 손은 식탁 위에 그대로 있습니다."])
  class n7 fin
  n0 -->|"1. 당신이 닫았군요."| n2
  n0 -->|"2. 이름이 뭐예요?"| n1
  n0 -->|"3. (자리를 뜬다)"| n7
  n1 -->|"🔒1. 여관 숙박부에 당신 이야기가 있어…"| n5
  n1 -->|"2. '그런 놈'이 뭘 했는데요?"| n2
  n1 -->|"3. (자리를 뜬다)"| n7
  n2 -->|"1. 그럼 그 마흔 명은 살았네요. 당…"| n3
  n2 -->|"2. 명령이면 다예요?"| n4
  n2 -->|"🔒3. 여관 숙박부에 당신 이야기가 있어…"| n5
  n2 -->|"4. (자리를 뜬다)"| n7
  n4 -->|"1. 그래도 밖의 마흔 명은 굳지 않았…"| n3
  n4 -->|"2. (자리를 뜬다)"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_gatekeeper.json:10` · 화자 이름 없는 문지기

> 구석 자리에 갑옷을 벗지 않은 병사가 앉아 있습니다. 당신이 의자를 당기자 그가 먼저 말합니다. 「[stern]밖에서 왔나. 그럼 저 성문을 봤겠군.[/stern]」 그는 자기 두 손을 식탁 위에 올려놓고 있습니다. 증거라도 되는 것처럼.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신이 닫았군요. | — | → [closed](#node-closed) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 이름이 뭐예요? | — | → [name](#node-name) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node name

`data/dialogues/sq_gatekeeper.json:11` · 화자 이름 없는 문지기

> 「없다.」 대답이 빠릅니다. 여러 번 해 본 대답 같군요. 「그런 놈한테는 필요 없어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여관 숙박부에 당신 이야기가 있어요. | (`lc_hint_gate` 또는 `lc_book`) | → [book](#node-book) | 구현 완료 — 엔진 실행 | `11` |
| 2 | '그런 놈'이 뭘 했는데요? | — | → [closed](#node-closed) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node closed

`data/dialogues/sq_gatekeeper.json:12` · 화자 이름 없는 문지기

> 「명령이었다.」 그가 말합니다. 「해가 이상하니 문을 닫으라고. 밖에 줄이 서 있었어. [slow]마흔 명쯤.[/slow] 두드리더군. 나는 빗장을 걸고 열까지 셌다. 그러고 나니 [b]안이[/b] 조용해졌어. 밖이 아니라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 그 마흔 명은 살았네요. 당신이 문을 닫아서. | — | → [lived](#node-lived) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 명령이면 다예요? | — | → [blame](#node-blame) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 3 | 여관 숙박부에 당신 이야기가 있어요. | (`lc_hint_gate` 또는 `lc_book`) | → [book](#node-book) | 구현 완료 — 엔진 실행 | `12` |
| 4 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node lived

`data/dialogues/sq_gatekeeper.json:13` · 화자 이름 없는 문지기 · **대화 끝**

> 병사의 손이 식탁 위에서 움찔합니다. 「…뭐라고?」 그는 열다섯 해 동안 문 안쪽에서만 생각했습니다. 밖에 남은 사람들은 [b]굳지 않았습니다.[/b] 「[tremble]거기 애도 있었어. 빨간 모자 쓴.[/tremble] …그 애가, 컸겠군.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_d`](../10_World_State_and_Flags/flags_klmn.md#lc_d) / 경험치 +80(맵별 배율 적용)

### node blame

`data/dialogues/sq_gatekeeper.json:14` · 화자 이름 없는 문지기

> 「[slow]아니.[/slow] 그래서 여기 앉아 있는 거다.」 그는 화를 내지 않습니다. 차라리 누가 그 말을 해 주기를 기다린 사람 같습니다. 잔은 비어 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래도 밖의 마흔 명은 굳지 않았어요. | — | → [lived](#node-lived) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |
| 2 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node book

`data/dialogues/sq_gatekeeper.json:15` · 화자 이름 없는 문지기 · **대화 끝**

> 당신은 숙박부의 그 줄을 들려줍니다. 큰 해넘이제 전날, 어느 손님이 '내일 부를 이름' 칸에 적은 것입니다. 이름 모를 병사. 그가 오래 말이 없다가 투구를 벗습니다. 「…비 오는 날에 어떤 노인을 안에 들인 적이 있어. 규칙을 어기고. [slow]이름을 묻기에 안 가르쳐 줬지.[/slow] 혼날까 봐.」 그가 손을 식탁에서 내립니다. 「[b]아렌[/b]이다. 내 이름.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_d`](../10_World_State_and_Flags/flags_klmn.md#lc_d) / 깃발 켬: [`lc_d_true`](../10_World_State_and_Flags/flags_klmn.md#lc_d_true) / 경험치 +120(맵별 배율 적용)

### node done

`data/dialogues/sq_gatekeeper.json:16` · 화자 이름 없는 문지기 · **대화 끝**

> 병사는 투구를 의자 위에 올려놓고 잔을 들고 있습니다. 「[slow]해 지면 문을 열어야지.[/slow] 그건 내가 한다.」

### node leave

`data/dialogues/sq_gatekeeper.json:17` · 화자 이름 없는 문지기 · **대화 끝**

> 그의 손은 식탁 위에 그대로 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [lived](#node-lived) | greet「당신이 닫았군요.」 → closed「그럼 그 마흔 명은 살았네요. 당신이 문을 닫아…」 | 깃발 켬: [`lc_d`](../10_World_State_and_Flags/flags_klmn.md#lc_d)<br>경험치 +80(맵별 배율 적용) |
| [book](#node-book) | greet「당신이 닫았군요.」 → closed「여관 숙박부에 당신 이야기가 있어요.」 | 깃발 켬: [`lc_d`](../10_World_State_and_Flags/flags_klmn.md#lc_d)<br>깃발 켬: [`lc_d_true`](../10_World_State_and_Flags/flags_klmn.md#lc_d_true)<br>경험치 +120(맵별 배율 적용) |
| [done](#node-done) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(자리를 뜬다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lc_d`](../10_World_State_and_Flags/flags_klmn.md#lc_d) | 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)<br>퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 d |
| [`lc_d_true`](../10_World_State_and_Flags/flags_klmn.md#lc_d_true) | ⚠ 쓰는 곳 없음 |
