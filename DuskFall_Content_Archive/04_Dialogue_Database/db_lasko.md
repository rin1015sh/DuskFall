# db_lasko — 인양꾼 라스코 둔

| 항목 | 내용 |
|---|---|
| 화자 | 인양꾼 라스코 둔 / Lasko Dunn, Salvager |
| 인물 | [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | indifferent |
| 규모 | 노드 14 · 선택지 23(조건 5, 판정 3) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 23/23 실행, 줄거리 시뮬레이션이 노드 4/14 방문 |
| 원본 | `data/dialogues/db_lasko.json` |
| 기획 메모(원본 note_ko) | 인양꾼 두목 — 아버지가 누명을 썼다. 협상·증거·돈·위협·싸움(훔치기는 궤짝 조사). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)에게 말 걸기(칸 44,71) | 꺼짐(`dead_lasko_dunn`) | `data/maps/drowned_bells.json:130` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `db_bell_sold` | [sold](#node-sold) | `data/dialogues/db_lasko.json:8` |
| 2 | `db_lasko_cleared` | [friend](#node-friend) | `data/dialogues/db_lasko.json:8` |
| 3 | `db_handle` | [after](#node-after) | `data/dialogues/db_lasko.json:8` |
| 4 | `db_lasko_met` | [again](#node-again) | `data/dialogues/db_lasko.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/db_lasko.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" db_bell_sold "| n9
  S -->|" db_lasko_cleared "| n10
  S -->|" db_handle "| n11
  S -->|" db_lasko_met "| n1
  n0["greet<br/>찢어진 깃발 아래에 한 사내가 갈고리창을…"]
  n1["again<br/>「또 왔냐.」 라스코의 눈이 그물 밑 궤…"]
  n2["when<br/>라스코가 소리도 없이 웃습니다. 「몰라,…"]
  n3["deal<br/>「셋이라. 우리 몫에 종은 넣지 마. 재…"]
  n4(["nodeal<br/>「나누자고? 지랄. 마을 놈들도 그랬어.…<br/>⚑db_lasko_met"])
  class n4 fin
  n5["father<br/>라스코는 한 글자씩 입으로 소리를 만들어…"]
  n6["buy<br/>「육십. 석 달 품삯은 나오네.」 라스코…"]
  n7["scared<br/>당신의 말에 잠수꾼 하나가 뒤로 물러서고…"]
  n8(["fight<br/>「그럼 그렇지. 마을에서 보냈네.」 라스…<br/>⚔ 전투<br/>⚑db_salvage_fight"])
  class n8 fight
  n9["sold<br/>라스코의 배 위에 종이 누워 있습니다. …"]
  n10["friend<br/>깃발이 새것으로 바뀌었습니다. 그래도 거…"]
  n11["after<br/>「손잡이도 없는데 볼일이 남았냐?」 라스…"]
  n12(["father2<br/>라스코는 두 번을 읽고 나서 종이를 접어…<br/>⚑db_lasko_cleared<br/>＋salvagers_gaff"])
  class n12 fin
  n13(["bye<br/>라스코는 당신에게서 눈을 떼고 다시 창끝…<br/>⚑db_lasko_met"])
  class n13 fin
  n0 -->|"1. 그 '때'가 언제인데?"| n2
  n0 -->|"2. 성공: 건진 건 셋으로 나누자. 마을, …  설득 매력 DC 13 "| n3
  n0 -.->|"2. 실패: 건진 건 셋으로 나누자. 마을, …"| n4
  n0 -->|"🔒3. 당신 아버지, 아무것도 안 훔쳤어…"| n5
  n0 -->|"4. 그 손잡이, 60골드에 살게."| n6
  n0 -->|"5. 성공: 내놔. 두 번 말하게 하지 말고.  위협 매력 DC 14 "| n7
  n0 -.->|"5. 실패: 내놔. 두 번 말하게 하지 말고."| n8
  n0 -->|"6. (칼을 뽑는다)"| n8
  n0 -->|"7. (물러난다)"| n13
  n0 -->|"🔒8. 라스코, 물 밑 일은 같이 하자.…"| n3
  n1 -->|"🔒1. 아버지 일로 왔어. 당신이 직접 …"| n5
  n1 -->|"2. 60골드 낼게. 손잡이만 넘겨."| n6
  n1 -->|"3. (칼을 뽑는다)"| n8
  n1 -->|"4. (물러난다)"| n13
  n2 -->|"1. 성공: 그럼 같이 열자. 건진 건 셋으로…  설득 매력 DC 11 "| n3
  n2 -.->|"1. 실패: 그럼 같이 열자. 건진 건 셋으로…"| n4
  n2 -->|"🔒2. 도둑 아니었어. 여기, 읽어 봐."| n5
  n2 -->|"3. (물러난다)"| n13
  n11 -->|"🔒1. 당신 아버지 일이야. (글을 보여…"| n12
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/db_lasko.json:11` · 화자 인양꾼 라스코 둔

> 찢어진 깃발 아래에 한 사내가 갈고리창을 무릎에 올려놓고 앉아 있습니다. 당신을 보고도 일어날 생각은 없는 것 같습니다. 「[stern]마을에서 왔냐? 손잡이 얘기면 꺼져. 저 물은 내가 열어. …때 되면.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 '때'가 언제인데? | — | → [when](#node-when) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 건진 건 셋으로 나누자. 마을, 너희, 우리. | 🎲 설득(매력) DC 13 | 성공 → [deal](#node-deal)<br>실패 → [nodeal](#node-nodeal) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 당신 아버지, 아무것도 안 훔쳤어. 여기 적혀 있어. | (`db_ledger` 또는 `db_letter`) | → [father](#node-father) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 그 손잡이, 60골드에 살게. | 금화 60 필요 | → [buy](#node-buy)<br>금화 -60 | 구현 완료 — 엔진 실행 | `11` |
| 5 | 내놔. 두 번 말하게 하지 말고. | 🎲 위협(매력) DC 14 | 성공 → [scared](#node-scared)<br>실패 → [fight](#node-fight)<br>실패 대답: 「[proud]두 번? 한 번도 안 무서운데.[/proud]」 라스코가 일어서자, 옆에 있던 잠수꾼이 작살을 들고 웃습니다. 잠수꾼: 「[grin]니 애미가 물가에서 뒈지라고 키웠디?[/grin]」 그 말에 얼굴이 굳은 것은 당신보다 라스코입니다. 그는 제 부하를 노려봅니다. 「[shake]부모 얘긴 빼라, 시발.[/shake] 그건 내가 평생 들은 거다.」 그래도 작살은 하나둘 올라갑니다. | 구현 완료 — 엔진 실행 | `11` |
| 6 | (칼을 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `11` |
| 7 | (물러난다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |
| 8 | 라스코, 물 밑 일은 같이 하자. 몫은 셋으로 나누고. | `charmed` | → [deal](#node-deal) | 구현 완료 — 엔진 실행 | `11` |

### node again

`data/dialogues/db_lasko.json:12` · 화자 인양꾼 라스코 둔

> 「[wary]또 왔냐.[/wary]」 라스코의 눈이 그물 밑 [b]궤짝[/b]으로 갔다가 얼른 돌아옵니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아버지 일로 왔어. 당신이 직접 읽어. 안 훔쳤다고 적혀 있으니까. | (`db_ledger` 또는 `db_letter`) | → [father](#node-father) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 60골드 낼게. 손잡이만 넘겨. | 금화 60 필요 | → [buy](#node-buy)<br>금화 -60 | 구현 완료 — 엔진 실행 | `12` |
| 3 | (칼을 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `12` |
| 4 | (물러난다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `12` |

### node when

`data/dialogues/db_lasko.json:13` · 화자 인양꾼 라스코 둔

> 라스코가 소리도 없이 웃습니다. 「[tired]몰라, 염병. 석 달째 이놈의 손잡이만 닦고 있다. 물이 빠지면 다 나올 거 아냐. 우리 아버지가 도둑인지 아닌지. 아니면 좋지. …맞으면? [slow]맞으면 난 뭐가 되냐.[/slow][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 같이 열자. 건진 건 셋으로 나누고. | 🎲 설득(매력) DC 11 | 성공 → [deal](#node-deal)<br>실패 → [nodeal](#node-nodeal)<br>실패 대답: 라스코는 잠깐 솔깃한 얼굴을 하더니, 이내 고개를 젓고 침을 뱉습니다. 「[stern]같이? 내가 방금 뭐라 그랬냐. 뭐가 나올지 [b]무섭다고[/b] 했잖아. 근데 넌 몫부터 나누네. 마을 놈들도 그랬어. 다 같이 나누자, 해 놓고 장부엔 우리 이름만 적더라. 도둑이라고. 가. 다음엔 다른 말로 와.[/stern]」 | 구현 완료 — 엔진 실행 | `13` |
| 2 | 도둑 아니었어. 여기, 읽어 봐. | (`db_ledger` 또는 `db_letter`) | → [father](#node-father) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 3 | (물러난다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `13` |

### node deal

`data/dialogues/db_lasko.json:14` · 화자 인양꾼 라스코 둔

> 「셋이라. 우리 몫에 종은 넣지 마. 재수 없으니까.」 라스코가 그물 밑을 뒤져 [b]쇠 손잡이[/b]를 꺼내더니 당신에게 휙 던집니다. 「열거든 불러. 끌어 올리는 건 너희 같은 뭍것들이 할 일이 아냐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (악수한다) | — | 깃발 켬: [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) / 깃발 켬: [`db_salvage_deal`](../10_World_State_and_Flags/flags_def.md#db_salvage_deal) / 경험치 +45(맵별 배율 적용) / 아이템 얻음: [인양꾼의 갈고리](../07_Item_and_Equipment_Database/magic_weapons.md#salvagers_gaff) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node nodeal

`data/dialogues/db_lasko.json:15` · 화자 인양꾼 라스코 둔 · **대화 끝**

> 「나누자고? 지랄. 마을 놈들도 그랬어. 다 같이 나누자, 해 놓고 장부엔 우리 이름만 적더라. [shake]도둑이라고.[/shake] 가. 다음엔 다른 말로 와.」 라스코는 당신 발치에 침을 뱉고 고개를 돌립니다. 오늘은 더 말해 봐야 소용없을 것 같습니다.

도착 효과: 깃발 켬: [`db_lasko_met`](../10_World_State_and_Flags/flags_def.md#db_lasko_met) / 대화 끝

### node father

`data/dialogues/db_lasko.json:16` · 화자 인양꾼 라스코 둔

> 라스코는 한 글자씩 입으로 소리를 만들어 가며 읽습니다. 다 읽고 나서는 처음부터 다시 읽습니다. 갈고리창이 무릎에서 미끄러져 떨어지는데도 줍지 않고, 잠수꾼들은 못 본 척 고개를 돌립니다. 「[tired]…그냥 돌리면 됐네. 석 달을 닦았는데. [tremble]시발, 그냥 돌리면 됐는데.[/tremble][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손잡이 줘. 같이 열자. | — | 깃발 켬: [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) / 깃발 켬: [`db_lasko_cleared`](../10_World_State_and_Flags/flags_def.md#db_lasko_cleared) / 깃발 켬: [`db_salvage_deal`](../10_World_State_and_Flags/flags_def.md#db_salvage_deal) / 경험치 +60(맵별 배율 적용) / 아이템 얻음: [인양꾼의 갈고리](../07_Item_and_Equipment_Database/magic_weapons.md#salvagers_gaff) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node buy

`data/dialogues/db_lasko.json:17` · 화자 인양꾼 라스코 둔

> 「육십. 석 달 품삯은 나오네.」 라스코는 돈을 세어 보지도 않고, 손잡이를 떠넘기듯 던집니다. 「[sad]가져가. 꼴도 보기 싫어.[/sad]」 말은 그렇게 하면서도, 비어 버린 손을 몇 번이나 쥐었다 폅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손잡이를 받는다) | — | 깃발 켬: [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) / 깃발 켬: [`db_salvage_bought`](../10_World_State_and_Flags/flags_def.md#db_salvage_bought) / 경험치 +30(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `17` |

### node scared

`data/dialogues/db_lasko.json:18` · 화자 인양꾼 라스코 둔

> 당신의 말에 잠수꾼 하나가 뒤로 물러서고, 라스코도 그걸 봅니다. 「[stern]…그래, 가져가라. 대신 저 깃발은 건드리지 마. [shake]거기 손대면 나도 앞뒤 안 가려.[/shake][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손잡이를 챙긴다) | — | 깃발 켬: [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) / 깃발 켬: [`db_salvage_cowed`](../10_World_State_and_Flags/flags_def.md#db_salvage_cowed) / 경험치 +45(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `18` |

### node fight

`data/dialogues/db_lasko.json:19` · 화자 인양꾼 라스코 둔 · **대화 끝**

> 「그럼 그렇지. 마을에서 보냈네.」 라스코가 일어서고, 작살을 든 잠수꾼 하나가 히죽 웃습니다. 잠수꾼: 「[grin]니 애미가 물가에서 뒈지라고 키웠디?[/grin]」 라스코의 얼굴이 굳습니다. 그런데 그가 노려보는 것은 당신이 아니라 제 부하입니다. 「[shake]부모 얘긴 빼라, 시발.[/shake] 그건 내가 평생 들은 거다.」 그래도 작살은 하나둘 올라갑니다.

도착 효과: **전투 시작/적대**: 세력 `salvagers` / 깃발 켬: [`db_salvage_fight`](../10_World_State_and_Flags/flags_def.md#db_salvage_fight) / 대화 끝

### node sold

`data/dialogues/db_lasko.json:20` · 화자 인양꾼 라스코 둔

> 라스코의 배 위에 종이 누워 있습니다. 천을 덮어 두었는데도 이따금 낮게 웁니다. 「[surprise]진짜 가져왔네, 미친. 녹이면 이름도 안 남아. 우린 그걸로 먹고살아.[/surprise]」 큰소리를 치면서도 라스코는 천을 한 번 더 여며 줍니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돌아선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `20` |

### node friend

`data/dialogues/db_lasko.json:21` · 화자 인양꾼 라스코 둔

> 깃발이 새것으로 바뀌었습니다. 그래도 거기 적힌 이름은 그대로 '둔'입니다. 「[sad]오다가 뭐라고 떠들든 알 게 뭐야. 물 빠진 데서 아버지 갈고리를 찾았어. 수문 옆이 아니라, [slow]애들 있던 문간에서.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 좋은 사람이었네. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `21` |

### node after

`data/dialogues/db_lasko.json:22` · 화자 인양꾼 라스코 둔

> 「손잡이도 없는데 볼일이 남았냐?」 라스코가 젖은 그물을 텁니다. 당신에게까지 물이 튀는데, 아무래도 일부러 그러는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신 아버지 일이야. (글을 보여 준다) | (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_lasko_cleared`) | → [father2](#node-father2) | 구현 완료 — 엔진 실행 | `22` |
| 2 | (돌아선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `22` |

### node father2

`data/dialogues/db_lasko.json:23` · 화자 인양꾼 라스코 둔 · **대화 끝**

> 라스코는 두 번을 읽고 나서 종이를 접어 돌려줍니다. 말은 한마디도 없습니다. 대신 깃발을 내려 이름이 적힌 자리를 소매로 닦고는, 다시 높이 올립니다.

도착 효과: 깃발 켬: [`db_lasko_cleared`](../10_World_State_and_Flags/flags_def.md#db_lasko_cleared) / 경험치 +30(맵별 배율 적용) / 아이템 얻음: [인양꾼의 갈고리](../07_Item_and_Equipment_Database/magic_weapons.md#salvagers_gaff) ×1 / 대화 끝

### node bye

`data/dialogues/db_lasko.json:24` · 화자 인양꾼 라스코 둔 · **대화 끝**

> 라스코는 당신에게서 눈을 떼고 다시 창끝을 갈기 시작합니다.

도착 효과: 깃발 켬: [`db_lasko_met`](../10_World_State_and_Flags/flags_def.md#db_lasko_met)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [nodeal](#node-nodeal) | greet「건진 건 셋으로 나누자. 마을, 너희, 우리.」(실패) | 깃발 켬: [`db_lasko_met`](../10_World_State_and_Flags/flags_def.md#db_lasko_met)<br>대화 끝 |
| [fight](#node-fight) ⚔ | again「(칼을 뽑는다)」 | **전투 시작/적대**: 세력 `salvagers`<br>깃발 켬: [`db_salvage_fight`](../10_World_State_and_Flags/flags_def.md#db_salvage_fight)<br>대화 끝 |
| [father2](#node-father2) | after「당신 아버지 일이야. (글을 보여 준다)」 | 깃발 켬: [`db_lasko_cleared`](../10_World_State_and_Flags/flags_def.md#db_lasko_cleared)<br>경험치 +30(맵별 배율 적용)<br>아이템 얻음: [인양꾼의 갈고리](../07_Item_and_Equipment_Database/magic_weapons.md#salvagers_gaff) ×1<br>대화 끝 |
| [bye](#node-bye) | again「(물러난다)」 | 깃발 켬: [`db_lasko_met`](../10_World_State_and_Flags/flags_def.md#db_lasko_met) |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 사이라 벨 | `db_lasko_cleared` | 깃발 하나 붙들고 석 달을… 하. …아니, 알 것 같아. 그거. | `data/dialogues/db_lasko.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) | [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` — 살펴보기 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건<br>퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작<br>퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 handle |
| [`db_salvage_deal`](../10_World_State_and_Flags/flags_def.md#db_salvage_deal) | 대화 [db_diver](../04_Dialogue_Database/db_diver.md) — 시작 노드 갈림(b)<br>대화 [db_pim_bell/greet](../04_Dialogue_Database/db_pim_bell.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 dealt (완료) |
| [`db_lasko_met`](../10_World_State_and_Flags/flags_def.md#db_lasko_met) | 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작 |
| [`db_lasko_cleared`](../10_World_State_and_Flags/flags_def.md#db_lasko_cleared) | 대화 [db_diver](../04_Dialogue_Database/db_diver.md) — 시작 노드 갈림(b)<br>퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 cleared (완료) |
| [`db_salvage_bought`](../10_World_State_and_Flags/flags_def.md#db_salvage_bought) | 대화 [db_pim_bell/greet](../04_Dialogue_Database/db_pim_bell.md#node-greet) 선택지 3 — 선택지 조건 |
| [`db_salvage_cowed`](../10_World_State_and_Flags/flags_def.md#db_salvage_cowed) | 대화 [db_pim_bell/greet](../04_Dialogue_Database/db_pim_bell.md#node-greet) 선택지 3 — 선택지 조건 |
| [`db_salvage_fight`](../10_World_State_and_Flags/flags_def.md#db_salvage_fight) | 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작<br>퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 단계 fought |
