# lm_berge — 투기장 주인 베르게

| 항목 | 내용 |
|---|---|
| 화자 | 투기장 주인 베르게 / Berge, Master of the Pit |
| 인물 | [투기장 주인 베르게](../03_NPC_Database/berge.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 18(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 18/18 실행, 줄거리 시뮬레이션이 노드 5/12 방문 |
| 원본 | `data/dialogues/lm_berge.json` |
| 기획 메모(원본 note_ko) | 도전 '모래 투기장 세 판'. 판마다 징 하나. 상품 셋 중 하나 — 또는 다리야의 빚(상품을 포기). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [투기장 주인 베르게](../03_NPC_Database/berge.md)에게 말 걸기(칸 26,52) | 조건 없음(항상) | `data/maps/lent_market.json:93` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_pit_champion` | [champ](#node-champ) | `data/dialogues/lm_berge.json:8` |
| 2 | `lm_bout3_won` | [prize](#node-prize) | `data/dialogues/lm_berge.json:8` |
| 3 | `lm_bout2_won` 그리고 꺼짐(`lm_pit_three`) | [three](#node-three) | `data/dialogues/lm_berge.json:8` |
| 4 | `lm_bout1_won` 그리고 꺼짐(`lm_pit_two`) | [two](#node-two) | `data/dialogues/lm_berge.json:8` |
| 5 | `lm_pit_one` | [wait1](#node-wait1) | `data/dialogues/lm_berge.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lm_berge.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_pit_champion "| n9
  S -->|" lm_bout3_won "| n7
  S -->|" lm_bout2_won  그리고 꺼짐( lm_pit_three )"| n6
  S -->|" lm_bout1_won  그리고 꺼짐( lm_pit_two )"| n5
  S -->|" lm_pit_one "| n3
  n0["greet<br/>베르게가 모래를 한 줌 쥐었다가 손가락 …"]
  n1["rules<br/>「개는 유리야. 큰 소리에 깨져. 둘째 …"]
  n2(["one<br/>「좋아. 내려가서 첫째 징을 쳐. 치면 …<br/>⚑lm_pit_one"])
  class n2 fin
  n3["wait1<br/>「징은 저 아래 있어. 내가 대신 쳐 줄…"]
  n4["rules2<br/>「개는 큰 소리. 시계는 큰 숨 네 번.…"]
  n5["two<br/>베르게가 금화를 세어 당신 손에 쥐여 줍…"]
  n6["three<br/>베르게는 당신이 두 발로 서 있는 것을 …"]
  n7["prize<br/>관중석이 조용합니다. 하단은 모래에 칼을…"]
  n8["debt<br/>베르게가 궤짝 뚜껑을 천천히 닫습니다. …"]
  n9["champ<br/>「챔피언 오셨네! 저 모래 봐. 아직 아…"]
  n10["hadan<br/>「갔어. 남쪽으로. 등도 없이. 처음으로…"]
  n11(["bye<br/>「징은 어디 안 가.」"])
  class n11 fin
  n0 -->|"1. 첫 판, 지금 할게요."| n2
  n0 -->|"2. 잠깐, 규칙부터 더 들을게요."| n1
  n0 -->|"3. 구경만 할게요."| n11
  n1 -->|"1. 첫 판부터 해 보죠."| n2
  n1 -->|"2. 나중에요."| n11
  n3 -->|"1. 규칙이 뭐였죠?"| n4
  n7 -->|"🔒4. 다리야의 빚이요. 아무거나라고 했…"| n8
  n9 -->|"1. 하단은요?"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lm_berge.json:10` · 화자 투기장 주인 베르게

> 베르게가 모래를 한 줌 쥐었다가 손가락 사이로 흘려보냅니다. 「세 판이야. 판마다 규칙이 달라. 첫 판은 개, 둘째 판은 시간, 셋째 판은 어둠. 다 이기면 저 궤짝에서 하나 가져가. 아무거나. 진짜로 [b]아무거나[/b]. 지면? 누워 있으면 끌어내 줘. 나는 장사꾼이지 백정이 아니야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 첫 판, 지금 할게요. | — | → [one](#node-one) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 잠깐, 규칙부터 더 들을게요. | — | → [rules](#node-rules) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 3 | 구경만 할게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node rules

`data/dialogues/lm_berge.json:11` · 화자 투기장 주인 베르게

> 「개는 유리야. 큰 소리에 깨져. 둘째 판은 안 이겨도 돼. 큰 숨 네 번 쉴 동안만 서 있어. 셋째 판은 내가 등을 다 깨. 모래가 발을 잡지. 하단만 빼고. 그 사람 발은 아무것도 못 잡아.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 첫 판부터 해 보죠. | — | → [one](#node-one) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 나중에요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node one

`data/dialogues/lm_berge.json:12` · 화자 투기장 주인 베르게 · **대화 끝**

> 「[grin]좋아. 내려가서 첫째 징을 쳐. 치면 문이 올라간다.[/grin]」

도착 효과: 깃발 켬: [`lm_pit_one`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_one) / 대화 끝

### node wait1

`data/dialogues/lm_berge.json:13` · 화자 투기장 주인 베르게

> 「징은 저 아래 있어. 내가 대신 쳐 줄 수는 없지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 규칙이 뭐였죠? | — | → [rules2](#node-rules2) | 구현 완료 — 엔진 실행 | `13` |
| 2 | (내려간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node rules2

`data/dialogues/lm_berge.json:14` · 화자 투기장 주인 베르게

> 「개는 큰 소리. 시계는 큰 숨 네 번. 어둠은 발밑. 외워 둬.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (내려간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node two

`data/dialogues/lm_berge.json:15` · 화자 투기장 주인 베르게

> 베르게가 금화를 세어 당신 손에 쥐여 줍니다. 「오슬로가 개를 안고 울더라. 잘했어. 육십. 둘째 판은 저울 골렘이야. 부수려고 들지 마. 큰 모래시계가 다 떨어질 때까지만 서 있어. 큰 숨 네 번이야, [b]네 번[/b].」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 서 있기만 하면 된다 이거죠. 할게요. | — | 깃발 켬: [`lm_pit_two`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_two) / 금화 +60 / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node three

`data/dialogues/lm_berge.json:16` · 화자 투기장 주인 베르게

> 베르게는 당신이 두 발로 서 있는 것을 보고 관중석을 한 번 돌아봅니다. 아무래도 반대쪽에 돈을 건 모양입니다. 「[surprise]…서 있네. 염병, 내기에서 졌어. 백이십. 셋째 판은 하단이야. 이 바닥에서 열다섯 해를 살았는데 안 느려졌어. 왜인지는 나도 몰라. 징을 치면 내가 등을 깬다.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 깨요. 하나도 남기지 말고. | — | 깃발 켬: [`lm_pit_three`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_three) / 금화 +120 / 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node prize

`data/dialogues/lm_berge.json:17` · 화자 투기장 주인 베르게

> 관중석이 조용합니다. 하단은 모래에 칼을 꽂아 둔 채 떠났고, 그 자리에는 아무도 발을 들이려 하지 않습니다. 베르게가 당신 앞에서 궤짝을 엽니다. 「약속은 약속이지. 하나. 유리 곡도, 하단이 신던 장화, 오슬로네 두건. 아니면 다른 거라도. 말했잖아, 아무거나라고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (유리 곡도를 고른다) | — | 깃발 켬: [`lm_pit_champion`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_champion) / 깃발 켬: [`lm_prize_blade`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_blade) / 아이템 얻음: [투기장 유리 곡도](../07_Item_and_Equipment_Database/magic_weapons.md#pit_glass_scimitar) ×1 / 경험치 +100(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `17` |
| 2 | (느린 칼의 장화를 고른다) | — | 깃발 켬: [`lm_pit_champion`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_champion) / 깃발 켬: [`lm_prize_boots`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_boots) / 아이템 얻음: [느린 칼의 장화](../07_Item_and_Equipment_Database/magic_accessories.md#slowblade_boots) ×1 / 경험치 +100(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `17` |
| 3 | (개 부리는 이의 두건을 고른다) | — | 깃발 켬: [`lm_pit_champion`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_champion) / 깃발 켬: [`lm_prize_hood`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_hood) / 아이템 얻음: [개 부리는 이의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#houndmasters_hood) ×1 / 경험치 +100(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `17` |
| 4 | 다리야의 빚이요. 아무거나라고 했잖아요. | `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`lm_market_freed`) | → [debt](#node-debt) | 구현 완료 — 엔진 실행 | `17` |

### node debt

`data/dialogues/lm_berge.json:18` · 화자 투기장 주인 베르게

> 베르게가 궤짝 뚜껑을 천천히 닫습니다. 「[tired]아무거나라고 한 내가 바보지.[/tired]」 그러더니 관중석 끝까지 들리도록 크게 웃습니다. 「[grin]들었지? [shout]오늘 상품은 삼천 하루다![/shout] 조합장한테는 내가 간다. 그 사람이 나한테 진 빚이 더 많거든.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 관중석이 다 들었어요. 딴말하기 없기예요. | — | 깃발 켬: [`lm_pit_champion`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_champion) / 깃발 켬: [`lm_prize_debt`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_debt) / 깃발 켬: [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) / 깃발 켬: [`lm_dariya_won`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_won) / 금화 +100 / 경험치 +120(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `18` |

### node champ

`data/dialogues/lm_berge.json:19` · 화자 투기장 주인 베르게

> 「[grin]챔피언 오셨네! 저 모래 봐. 아직 아무도 안 쓸었어. 하단이 쓸지 말라더라고.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하단은요? | — | → [hadan](#node-hadan) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (손을 들어 보인다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `19` |

### node hadan

`data/dialogues/lm_berge.json:20` · 화자 투기장 주인 베르게

> 「갔어. 남쪽으로. 등도 없이. 처음으로 졌으니까 이제 늙어 볼 거래.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 남쪽이면, 우리보다 먼저 밤을 보겠네요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `20` |

### node bye

`data/dialogues/lm_berge.json:21` · 화자 투기장 주인 베르게 · **대화 끝**

> 「징은 어디 안 가.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [one](#node-one) | greet「첫 판, 지금 할게요.」 | 깃발 켬: [`lm_pit_one`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_one)<br>대화 끝 |
| [bye](#node-bye) | greet「구경만 할게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_pit_one`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_one) | [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `gong_one` — 장치 사용 조건 |
| [`lm_pit_two`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_two) | [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `gong_two` — 장치 사용 조건 |
| [`lm_pit_three`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_three) | [하루장터](../02_World_and_Maps/lent_market.md) 물체·장치 `gong_three` — 장치 사용 조건 |
| [`lm_pit_champion`](../10_World_State_and_Flags/flags_klmn.md#lm_pit_champion) | 이 대화 안에서만 쓰임 |
| [`lm_prize_blade`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_blade) | ⚠ 쓰는 곳 없음 |
| [`lm_prize_boots`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_boots) | ⚠ 쓰는 곳 없음 |
| [`lm_prize_hood`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_hood) | ⚠ 쓰는 곳 없음 |
| [`lm_prize_debt`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_debt) | ⚠ 쓰는 곳 없음 |
| [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) | 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(thanks)<br>대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(still)<br>대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(later)<br>대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 대화 뒤 한마디 조건(tis)(꺼져 있어야 함)<br>대화 [lm_dariya/again](../04_Dialogue_Database/lm_dariya.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_slow` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건 |
| [`lm_dariya_won`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_won) | 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 won (완료)<br>사건 장부 `d_lm_dariya_won` — 사건 장부 |
