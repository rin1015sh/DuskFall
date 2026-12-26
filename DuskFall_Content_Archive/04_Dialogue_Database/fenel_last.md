# fenel_last — 수금 수사 페넬

| 항목 | 내용 |
|---|---|
| 화자 | 수금 수사 페넬 / Fenel the Collector |
| 인물 | [수금 수사 페넬](../03_NPC_Database/fenel.md) |
| 상태 | **부분 구현** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 9 · 선택지 13(조건 3, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 13/13 실행, 줄거리 시뮬레이션이 노드 6/9 방문 |
| 원본 | `data/dialogues/fenel_last.json` |
| 기획 메모(원본 note_ko) | 칼레단의 페넬(기획서 6-6 세 번째) — 장부의 마지막 줄. fenel_ledger_given → 왕의 둘째 물음, fenel_named → 결말 한 장 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)에게 말 걸기(칸 66,75) | (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 모두 꺼짐(`dead_fenel` 또는 `spared_fenel`) | `data/maps/calledan.json:1496` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/fenel_last.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>길바닥에 장부 여덟 권이 활짝 펼쳐져 있…"]
  n1["spared<br/>「네. 갈비뼈 두 대. 거기서 끝내지 않…"]
  class n1 dead
  n2["line<br/>페넬이 가장 얇은 장부를 집어 마지막 장…"]
  n3(["woke<br/>페넬의 손에서 펜이 떨어지는데, 주울 생…<br/>⚑fenel_named<br/>⚑fenel_mother_woke<br/>⚑fenel_ledger_given<br/>⚑fenel_closed"])
  class n3 fin
  n4(["named<br/>겨우 두 글자를 적는데 페넬은 잉크를 세…<br/>⚑fenel_named<br/>⚑fenel_ledger_given<br/>⚑fenel_closed"])
  class n4 fin
  n5["void<br/>페넬은 당신이 한 말을 장부 귀퉁이에 받…"]
  n6["king<br/>페넬이 펜을 들고 당신을 올려다봅니다. …"]
  n7["king_yes<br/>페넬이 가장 두꺼운 장부를 골라 당신 쪽…<br/>⚑fenel_ledger_given"]
  n8(["leave<br/>몇 걸음 멀어지자 등 뒤에서 종이 누르는…"])
  class n8 fin
  n0 -.->|"🔒1. 들판에서 쓰러뜨렸었죠. 멀쩡하네요…"| n1
  n0 -->|"2. 찾던 줄, 찾았어요?"| n2
  n0 -->|"3. 그 장부, 왕한테 보여 줘야겠어요…"| n6
  n0 -->|"4. (발을 조심해서 지나간다)"| n8
  n1 -.->|"1. 그 칸은 비워 둬요."| n0
  n2 -->|"1. 그 줄에 이름을 적어요. 당신 손…"| n4
  n2 -->|"🔒2. 첫 줄 사람들, 깨어났어요. 장부…"| n3
  n2 -->|"3. 그럼 그 빚은 받을 사람이 없네요…"| n5
  n5 -->|"1. 항목 이름은 당신이 정해요."| n0
  n6 -->|"1. 맞아요. 전부 맞아요. 그게 문제…"| n7
  n6 -->|"🔒2. 숫자가 아니라 이름이라고요. 당신…"| n7
  n6 -->|"3. 사유는 더 생각해 볼게요."| n0
  n7 -->|"1. (표지 위의 손이 떨어지기를 기다…"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/fenel_last.json:13` · 화자 수금 수사 페넬

> 길바닥에 장부 여덟 권이 활짝 펼쳐져 있고, 그 한가운데에 페넬이 앉아 있습니다. 바람이 불 때마다 장이 들썩여서 손으로 눌러 두느라 바쁩니다. 「밟지 마세요. 그쪽은 열두 해 전이에요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 들판에서 쓰러뜨렸었죠. 멀쩡하네요. | `spared_fenel` | → [spared](#node-spared) | 사용되지 않음 — 엔진 실행 | `20` |
| 2 | 찾던 줄, 찾았어요? | — | → [line](#node-line) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `30` |
| 3 | 그 장부, 왕한테 보여 줘야겠어요. | — | → [king](#node-king) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `37` |
| 4 | (발을 조심해서 지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `44` |

### node spared

`data/dialogues/fenel_last.json:53` · 화자 수금 수사 페넬 · ⚠ **어떤 길로도 도달할 수 없음(사용되지 않음)**

> 「네. 갈비뼈 두 대. 거기서 끝내지 않으셨더라고요. 그런 건 어느 칸에 적는지 규정이 없어서 비워 뒀어요. 저는 빈칸을 싫어하는데, 그 칸은 덜 싫네요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 칸은 비워 둬요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 「네. 비워 둘게요.」 페넬은 바람에 들썩이는 장을 손바닥으로 꾹 누릅니다. 비워 둔 칸이 있는 장인 모양입니다. 「더 보실 게 있으세요? 발밑만 조심하시고요.」 | 사용되지 않음 — 엔진 실행 | `60` |

### node line

`data/dialogues/fenel_last.json:69` · 화자 수금 수사 페넬

> 페넬이 가장 얇은 장부를 집어 마지막 장을 폅니다. 「[sad]찾았어요. '여자 하나와 아이 하나. 헌납. 여자는 쉼터 첫 줄. 아이는 문 앞에 둘 것.' [slow]…저도 누가 낸 몫이었네요.[/slow] 평생 남의 빚을 받으러 다녔는데.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 줄에 이름을 적어요. 당신 손으로. | — | → [named](#node-named) | 구현 완료 — 엔진 실행 | `76` |
| 2 | 첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적혔겠지만. | `house_kept_freed` | → [woke](#node-woke) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `83` |
| 3 | 그럼 그 빚은 받을 사람이 없네요. 떼였다고 쳐요. | — | → [void](#node-void) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `93` |

### node woke

`data/dialogues/fenel_last.json:102` · 화자 수금 수사 페넬 · **대화 끝**

> 페넬의 손에서 펜이 떨어지는데, 주울 생각도 하지 않습니다. 「[surprise][tremble]…깨어나셨다고요. 첫 줄이.[/tremble] 저, 가 봐야 해요. 셈은… 셈은 나중에요.[/surprise]」 그렇게 아끼던 장부 여덟 권을 길바닥에 그대로 두고 일어섭니다. 누르는 손이 없으니 바람이 십이 년 치 장을 한꺼번에 넘깁니다.

도착 효과: 깃발 켬: [`fenel_named`](../10_World_State_and_Flags/flags_def.md#fenel_named) / 깃발 켬: [`fenel_mother_woke`](../10_World_State_and_Flags/flags_def.md#fenel_mother_woke) / 깃발 켬: [`fenel_ledger_given`](../10_World_State_and_Flags/flags_def.md#fenel_ledger_given) / 깃발 켬: [`fenel_closed`](../10_World_State_and_Flags/flags_def.md#fenel_closed) / 경험치 +300(맵별 배율 적용)

### node named

`data/dialogues/fenel_last.json:132` · 화자 수금 수사 페넬 · **대화 끝**

> 겨우 두 글자를 적는데 페넬은 잉크를 세 번이나 찍습니다. 「[smile][slow]…페넬.[/slow] 원장님이 지어 주셨지만 지금 제가 적었으니까, 이제 제 자산이에요. 가져가세요. 다 맞은 장부는 저한테 쓸모가 없어요.[/smile]」 그러면서 당신에게 장부를 내밉니다.

도착 효과: 깃발 켬: [`fenel_named`](../10_World_State_and_Flags/flags_def.md#fenel_named) / 깃발 켬: [`fenel_ledger_given`](../10_World_State_and_Flags/flags_def.md#fenel_ledger_given) / 깃발 켬: [`fenel_closed`](../10_World_State_and_Flags/flags_def.md#fenel_closed) / 경험치 +250(맵별 배율 적용)

### node void

`data/dialogues/fenel_last.json:158` · 화자 수금 수사 페넬

> 페넬은 당신이 한 말을 장부 귀퉁이에 받아 적고, 자까지 대어 밑줄을 긋습니다. 「받을 사람이 없는 빚. 그런 항목은 없어요. 만들어야겠네요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 항목 이름은 당신이 정해요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 「[surprise]제가요?[/surprise]」 페넬은 펜을 든 채 잠깐 생각하더니, 항목 이름이 들어갈 자리를 자로 반듯하게 비워 둡니다. 「정하는 건 처음이라서요. 시간이 좀 걸리겠어요. 다른 볼일은요?」 | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `165` |

### node king

`data/dialogues/fenel_last.json:174` · 화자 수금 수사 페넬

> 페넬이 펜을 들고 당신을 올려다봅니다. 「이건 저녁의 집 자산이에요. 반출하려면 사유를 적어야 하고요. 셈이 틀렸다고 보여 드리러 가시는 거예요, 맞다고 보여 드리러 가시는 거예요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 맞아요. 전부 맞아요. 그게 문제예요. | — | → [king_yes](#node-king_yes) | 구현 완료 — 줄거리 시뮬레이션(black)* · 엔진 실행 | `181` |
| 2 | 숫자가 아니라 이름이라고요. 당신도 이름을 찾았잖아요. | (`fenel_shared` 또는 `fenel_beaten` 또는 `fenel_seeks_self`) | → [king_yes](#node-king_yes) | 구현 완료 — 줄거리 시뮬레이션(black)* · 엔진 실행 | `188` |
| 3 | 사유는 더 생각해 볼게요. | — | → [greet](#node-greet)<br>대답(도착 글 대신): 「그러세요. 사유란은 비워 둘게요.」 페넬은 펜을 내려놓고 다시 들썩이는 장을 누릅니다. 「정해지면 말씀하세요. 장부는 어디 안 가요. 바람만 안 불면요.」 | 구현 완료 — 엔진 실행 | `198` |

### node king_yes

`data/dialogues/fenel_last.json:207` · 화자 수금 수사 페넬

> 페넬이 가장 두꺼운 장부를 골라 당신 쪽으로 밀어 줍니다. 그런데 한 손은 아직 표지에서 떨어지지 않습니다. 「[sad]…보여 드리세요. 한 장도 안 빠졌어요. 빠진 게 없으면 가벼울 줄 알았는데, [slow]아니네요.[/slow][/sad]」

도착 효과: 깃발 켬: [`fenel_ledger_given`](../10_World_State_and_Flags/flags_def.md#fenel_ledger_given)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (표지 위의 손이 떨어지기를 기다린다) | — | → [greet](#node-greet)<br>대답(도착 글 대신): 당신이 재촉하지 않고 기다리자, 표지를 덮고 있던 손이 손가락 하나씩 떨어집니다. 「…네. 반출이요. 적어 뒀어요.」 페넬은 빈손이 어색한지 얼른 다른 장부의 장을 누릅니다. | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `220` |

### node leave

`data/dialogues/fenel_last.json:229` · 화자 수금 수사 페넬 · **대화 끝**

> 몇 걸음 멀어지자 등 뒤에서 종이 누르는 소리가 들려옵니다. 탁, 탁. 바람이 또 장을 들추는 모양입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [woke](#node-woke) | greet「찾던 줄, 찾았어요?」 → line「첫 줄 사람들, 깨어났어요. 장부엔 아직 안 적…」 | 깃발 켬: [`fenel_named`](../10_World_State_and_Flags/flags_def.md#fenel_named)<br>깃발 켬: [`fenel_mother_woke`](../10_World_State_and_Flags/flags_def.md#fenel_mother_woke)<br>깃발 켬: [`fenel_ledger_given`](../10_World_State_and_Flags/flags_def.md#fenel_ledger_given)<br>깃발 켬: [`fenel_closed`](../10_World_State_and_Flags/flags_def.md#fenel_closed)<br>경험치 +300(맵별 배율 적용) |
| [named](#node-named) | greet「찾던 줄, 찾았어요?」 → line「그 줄에 이름을 적어요. 당신 손으로.」 | 깃발 켬: [`fenel_named`](../10_World_State_and_Flags/flags_def.md#fenel_named)<br>깃발 켬: [`fenel_ledger_given`](../10_World_State_and_Flags/flags_def.md#fenel_ledger_given)<br>깃발 켬: [`fenel_closed`](../10_World_State_and_Flags/flags_def.md#fenel_closed)<br>경험치 +250(맵별 배율 적용) |
| [leave](#node-leave) | greet「(발을 조심해서 지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`fenel_named`](../10_World_State_and_Flags/flags_def.md#fenel_named) | 에필로그 `byroads/fenel_name` — 에필로그 장면 |
| [`fenel_mother_woke`](../10_World_State_and_Flags/flags_def.md#fenel_mother_woke) | 에필로그 `byroads/fenel_mother` — 에필로그 장면 |
| [`fenel_ledger_given`](../10_World_State_and_Flags/flags_def.md#fenel_ledger_given) | 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 5 — 선택지 조건 |
| [`fenel_closed`](../10_World_State_and_Flags/flags_def.md#fenel_closed) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건(꺼져 있어야 함) |
