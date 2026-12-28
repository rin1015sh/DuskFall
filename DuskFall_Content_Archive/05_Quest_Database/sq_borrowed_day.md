# 빌린 하루 (sq_borrowed_day)

> 하루를 빌린 빚꾼 다리야가 삼천 하루를 갚으라는 말을 들었다. 동생 유스는 숨 한 번이 점점 길어지고 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Borrowed Day |
| 영어 설명 | Dariya borrowed one day and was told to repay three thousand. Each breath the brother Yus takes is longer than the last. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [다리야](../03_NPC_Database/dariya.md), [여인숙 주인 오르벤](../03_NPC_Database/orven.md) |
| 관련 인물 | [다리야](../03_NPC_Database/dariya.md), [여인숙 주인 오르벤](../03_NPC_Database/orven.md), [조합장 살로메 바인](../03_NPC_Database/salome.md), [투기장 주인 베르게](../03_NPC_Database/berge.md) |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 끝나는 단계 | `paid`, `loophole`, `stolen`, `won`, `voided`, `lost` |
| 실패 단계 | `dead_dariya` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/lent_market_quests.json:5` |

일지는 저장된 진행 번호가 아니라 깃발에서 그때그때 만들어진다. 그래서 단계에는 순서가 없고, 조건이 맞는 단계가 모두 적힌다. 완료 표시가 있는 단계가 하나라도 맞으면 끝난 일이 된다.

## 흐름도

초록은 완료, 빨강은 실패, 노랑은 켜는 곳이 없는 조건이다. 점선은 앞 단계의 깃발이 있어야 열리는 길이다.

```mermaid
flowchart TD
  classDef done fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef fail fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef bad fill:#fff2b8,stroke:#b08a00,stroke-dasharray:4 3,color:#111;
  classDef next fill:#e8def5,stroke:#6a4a9a,color:#111;
  Q(["퀘스트 시작<br/>빌린 하루"])
  p1["다리야<br/>대화 lm_arrive/carry 1번<br/>(여인숙을 눈여겨봐 둔다)"]:::src
  p2["여인숙 주인 오르벤<br/>대화 lm_orven/news 1번<br/>제가 들여다볼게요."]:::src
  p3["다리야<br/>대화 lm_dariya/debt<br/>무슨 일이 있었어요?"]:::src
  p4["다리야<br/>대화 lm_dariya/bye<br/>금방 올게요."]:::src
  p5["하루장터 살펴보기 빚 장부  debt_ledger "]:::src
  p6["하루장터 살펴보기 빚 장부  debt_ledger "]:::src
  s_carry["등에서 등으로 사람을 업고 가는 이를 보았다. 빚꾼 여인숙으로…"]
  s_met["다리야의 빚을 풀 길: 금화 삼백, 회관 위층의 계약서, 지하…"]
  s_loop["계약서에는 「그 하루가 저물 때 갚는다」고 적혀 있다. 이 땅…"]
  p7["하루장터 살펴보기 빌린 하루의 계약서  lent_contrac…"]:::src
  s_ledger["빚 장부를 손에 넣었다. 다리야에게 가져가면 된다."]
  s_paid(["완료<br/>빚을 돈으로 갚았다."]):::done
  p8["조합장 살로메 바인<br/>대화 lm_salome/paid 1번<br/>(등을 받아 다리야에게 보낸다)"]:::src
  s_loophole(["완료<br/>조합장이 제 계약서를 두 번 읽고 빚을 지웠다."]):::done
  p9["조합장 살로메 바인<br/>대화 lm_salome/loophole 1번<br/>(받아들인다)"]:::src
  p10["조합장 살로메 바인<br/>대화 lm_salome/loophole 2번<br/>조용히 있겠다고는 안 했어요."]:::src
  s_stolen(["완료<br/>장부는 여인숙 난로에서 탔다. 빚꾼들의 빚이 함께 탔다."]):::done
  p11["다리야<br/>대화 lm_dariya/burn<br/>(빚 장부를 건넨다)"]:::src
  s_won(["완료<br/>투기장의 상품으로 삼천 하루를 받아 냈다."]):::done
  p12["투기장 주인 베르게<br/>대화 lm_berge/debt 1번<br/>관중석이 다 들었어요. 딴말하기 없기예요."]:::src
  s_voided(["완료<br/>조합이 사라지자 빚도 사라졌다. 다리야는 하루만은 갚겠다고 한…"]):::done
  p13["다리야<br/>대화 lm_dariya/void"]:::src
  s_lost(["완료<br/>유스가 있는 방을 조합에 알려 주었다. 여인숙의 그 방은 비었…"]):::done
  p14["조합장 살로메 바인<br/>대화 lm_salome/sold 1번<br/>(금화를 챙긴다)"]:::src
  s_dead_dariya(["실패<br/>다리야가 죽었다. 빚은 동생 유스에게 넘어갔다."]):::fail
  p15["왕도 칼레단의 다리야( dariya_square )<br/> dariya_square  죽음"]:::src
  p16["왕도 칼레단의 다리야( dariya_gate )<br/> dariya_gate  죽음"]:::src
  p17["하루장터의 다리야( dariya )<br/> dariya  죽음"]:::src
  Q -. "lm_dariya_met" .-> p10
  Q -. "lm_dariya_met" .-> p12
  Q -. "lm_dariya_met" .-> p14
  Q -. "lm_dariya_met" .-> p8
  Q -. "lm_dariya_met" .-> p9
  Q -. "lm_ledger" .-> p11
  Q -.-> p13
  Q -.-> p15
  Q -.-> p16
  Q -.-> p17
  Q -.-> p7
  p1 --> Q
  p1 --> s_carry
  p10 --> s_loophole
  p11 --> s_stolen
  p12 --> s_won
  p13 --> s_voided
  p14 --> s_lost
  p15 --> s_dead_dariya
  p16 --> s_dead_dariya
  p17 --> s_dead_dariya
  p2 --> Q
  p2 --> s_carry
  p3 --> Q
  p3 --> s_met
  p4 --> Q
  p4 --> s_met
  p5 --> Q
  p5 --> s_ledger
  p6 --> Q
  p6 --> s_ledger
  p7 --> s_loop
  p8 --> s_paid
  p9 --> s_loophole
  s_loop -. "lm_loophole" .-> p10
  s_loop -. "lm_loophole" .-> p9
```

## 시작 조건

**`lm_seen_carry`**

- 대화 [lm_arrive/carry](../04_Dialogue_Database/lm_arrive.md#node-carry) 선택지 1 「(여인숙을 눈여겨봐 둔다)」 · `data/dialogues/lm_arrive.json:12`
- 대화 [lm_orven/news](../04_Dialogue_Database/lm_orven.md#node-news) 선택지 1 「제가 들여다볼게요.」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_dariya_met`)) · `data/dialogues/lm_orven.json:11`

**`lm_dariya_met`**

- 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 「무슨 일이 있었어요?」 · `data/dialogues/lm_dariya.json:13`
- 대화 [lm_dariya/bye](../04_Dialogue_Database/lm_dariya.md#node-bye) 「금방 올게요.」 · `data/dialogues/lm_dariya.json:22`

**대화 태그 `lm_ledger`**

- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 빚 장부 `debt_ledger` (살펴보기 성공) · `data/maps/lent_market.json:1905`
- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 빚 장부 `debt_ledger` (살펴보기 실패) · `data/maps/lent_market.json:1905`

## 단계와 풀이 길

### carry

일지 글: 등에서 등으로 사람을 업고 가는 이를 보았다. 빚꾼 여인숙으로 갔다.

영어: We saw someone carrying a grown man from lamp to lamp, toward the Debtors' Inn.

조건: 깃발 `lm_seen_carry`

- 대화 [lm_arrive/carry](../04_Dialogue_Database/lm_arrive.md#node-carry) 선택지 1 「(여인숙을 눈여겨봐 둔다)」 → [`lm_seen_carry`](../10_World_State_and_Flags/flags_klmn.md#lm_seen_carry) · `data/dialogues/lm_arrive.json:12`
- 대화 [lm_orven/news](../04_Dialogue_Database/lm_orven.md#node-news) 선택지 1 「제가 들여다볼게요.」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_dariya_met`)) → [`lm_seen_carry`](../10_World_State_and_Flags/flags_klmn.md#lm_seen_carry) · `data/dialogues/lm_orven.json:11`
- 시뮬레이션에서 켜짐: side, side_fight

### met

일지 글: 다리야의 빚을 풀 길: 금화 삼백, 회관 위층의 계약서, 지하 금고의 장부, 투기장 세 판의 상품.

영어: Ways to clear Dariya's debt: three hundred gold, the contract upstairs in the hall, the ledger in the vault, or the prize for three bouts in the pit.

조건: 깃발 `lm_dariya_met`

- 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 「무슨 일이 있었어요?」 → [`lm_dariya_met`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_met) · `data/dialogues/lm_dariya.json:13`
- 대화 [lm_dariya/bye](../04_Dialogue_Database/lm_dariya.md#node-bye) 「금방 올게요.」 → [`lm_dariya_met`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_met) · `data/dialogues/lm_dariya.json:22`

### loop

일지 글: 계약서에는 「그 하루가 저물 때 갚는다」고 적혀 있다. 이 땅에서는 아무 하루도 저물지 않았다.

영어: The contract says the debt is due "when that day ends." In this land, no day has ended.

조건: 대화 태그 `lm_loophole`

- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 빌린 하루의 계약서 `lent_contract` (살펴보기 성공) → [`lm_loophole`](../10_World_State_and_Flags/flags_klmn.md#lm_loophole) · `data/maps/lent_market.json:1694`

### ledger

일지 글: 빚 장부를 손에 넣었다. 다리야에게 가져가면 된다.

영어: We have the ledger of debts. Dariya should see it.

조건: 대화 태그 `lm_ledger`

- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 빚 장부 `debt_ledger` (살펴보기 성공) → [`lm_ledger`](../10_World_State_and_Flags/flags_klmn.md#lm_ledger) · `data/maps/lent_market.json:1905`
- [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 빚 장부 `debt_ledger` (살펴보기 실패) → [`lm_ledger`](../10_World_State_and_Flags/flags_klmn.md#lm_ledger) · `data/maps/lent_market.json:1905`

### paid — 완료

일지 글: 빚을 돈으로 갚았다.

영어: We paid the debt in coin.

조건: 깃발 `lm_dariya_paid`

- 대화 [lm_salome/paid](../04_Dialogue_Database/lm_salome.md#node-paid) 선택지 1 「(등을 받아 다리야에게 보낸다)」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`)) → [`lm_dariya_paid`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_paid) · `data/dialogues/lm_salome.json:42`

### loophole — 완료

일지 글: 조합장이 제 계약서를 두 번 읽고 빚을 지웠다.

영어: The guildmaster read the contract twice and struck the debt.

조건: 깃발 `lm_dariya_loophole`

- 대화 [lm_salome/loophole](../04_Dialogue_Database/lm_salome.md#node-loophole) 선택지 1 「(받아들인다)」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 `lm_loophole`) → [`lm_dariya_loophole`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_loophole) · `data/dialogues/lm_salome.json:45`
- 대화 [lm_salome/loophole](../04_Dialogue_Database/lm_salome.md#node-loophole) 선택지 2 「조용히 있겠다고는 안 했어요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 `lm_loophole`) → [`lm_dariya_loophole`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_loophole) · `data/dialogues/lm_salome.json:46`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +40(맵별 배율 적용)

### stolen — 완료

일지 글: 장부는 여인숙 난로에서 탔다. 빚꾼들의 빚이 함께 탔다.

영어: The ledger burned in the inn's hearth, and every debtor's debt burned with it.

조건: 깃발 `lm_dariya_stolen`

- 대화 [lm_dariya/burn](../04_Dialogue_Database/lm_dariya.md#node-burn) 「(빚 장부를 건넨다)」 (조건 `lm_ledger` 그리고 꺼짐(`lm_dariya_free`)) → [`lm_dariya_stolen`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_stolen) · `data/dialogues/lm_dariya.json:17`

### won — 완료

일지 글: 투기장의 상품으로 삼천 하루를 받아 냈다.

영어: We took three thousand days as our prize from the pit.

조건: 깃발 `lm_dariya_won`

- 대화 [lm_berge/debt](../04_Dialogue_Database/lm_berge.md#node-debt) 선택지 1 「관중석이 다 들었어요. 딴말하기 없기예요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`lm_market_freed`)) → [`lm_dariya_won`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_won) · `data/dialogues/lm_berge.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 금화 +100

### voided — 완료

일지 글: 조합이 사라지자 빚도 사라졌다. 다리야는 하루만은 갚겠다고 한다.

영어: With the Guild gone, so is the debt. Dariya still means to repay the one day.

조건: 깃발 `lm_dariya_voided`

- 대화 [lm_dariya/void](../04_Dialogue_Database/lm_dariya.md#node-void) → [`lm_dariya_voided`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_voided) · `data/dialogues/lm_dariya.json:18`
- 시뮬레이션에서 켜짐: side, side_fight

### lost — 완료

일지 글: 유스가 있는 방을 조합에 알려 주었다. 여인숙의 그 방은 비었다.

영어: We told the Guild where to find Yus. That room at the inn is empty now.

조건: 깃발 `lm_dariya_lost`

- 대화 [lm_salome/sold](../04_Dialogue_Database/lm_salome.md#node-sold) 선택지 1 「(금화를 챙긴다)」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`)) → [`lm_dariya_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_lost) · `data/dialogues/lm_salome.json:49`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +150

### dead_dariya — 실패

일지 글: 다리야가 죽었다. 빚은 동생 유스에게 넘어갔다.

영어: Dariya is dead. The debt has passed to Yus.

조건: 깃발 `dead_dariya`

- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`); `dariya_square` 죽음) → [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) · `data/maps/calledan.json:3662`
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`); `dariya_gate` 죽음) → [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) · `data/maps/calledan.json:3686`
- [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) (조건 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`); `dariya` 죽음) → [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) · `data/maps/lent_market.json:242`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) | `lm_dariya_met`, `lm_dariya_stolen`, `lm_dariya_voided` |
| [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) | `lm_dariya_loophole`, `lm_dariya_lost`, `lm_dariya_paid`, `lm_dariya_stolen`, `lm_dariya_won` |
| [`lm_dariya_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_lost) | `dead_dariya`, `lm_dariya_loophole`, `lm_dariya_met`, `lm_dariya_paid`, `lm_dariya_stolen`, `lm_dariya_voided`, `lm_dariya_won` |
| [`lm_dariya_met`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_met) | `lm_seen_carry` |
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | `lm_dariya_loophole`, `lm_dariya_lost`, `lm_dariya_paid`, `lm_dariya_won`, `lm_seen_carry` |
| [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | `lm_dariya_loophole`, `lm_dariya_lost`, `lm_dariya_paid` |
| [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) | `lm_dariya_loophole`, `lm_dariya_lost`, `lm_dariya_paid` |

## 결과가 바꾸는 것

**`lm_dariya_met`** (단계 met)

- 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건
- 대화 [lm_dariya](../04_Dialogue_Database/lm_dariya.md) — 시작 노드 갈림(again)
- 대화 [lm_orven/later](../04_Dialogue_Database/lm_orven.md#node-later) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 1 — 선택지 조건
- [하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_dariya_met` — 맵 변화: mark

**`lm_loophole`** (단계 loop)

- 대화 [lm_rally_talk/crowd](../04_Dialogue_Database/lm_rally_talk.md#node-crowd) 선택지 1 — 선택지 조건
- 대화 [lm_salome/debt](../04_Dialogue_Database/lm_salome.md#node-debt) 선택지 2 — 선택지 조건

**`lm_ledger`** (단계 ledger)

- 대화 [lm_dariya/again](../04_Dialogue_Database/lm_dariya.md#node-again) 선택지 1 — 선택지 조건
- 대화 [lm_rally_talk/crowd](../04_Dialogue_Database/lm_rally_talk.md#node-crowd) 선택지 2 — 선택지 조건

**`lm_dariya_paid`** (단계 paid)

- 사건 장부 `d_lm_dariya_paid` — 사건 장부

**`lm_dariya_stolen`** (단계 stolen)

- 사건 장부 `d_lm_dariya_stolen` — 사건 장부

**`lm_dariya_won`** (단계 won)

- 사건 장부 `d_lm_dariya_won` — 사건 장부

**`lm_dariya_lost`** (단계 lost)

- 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_orven](../04_Dialogue_Database/lm_orven.md) — 시작 노드 갈림(lost)
- 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_slow` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `dariya_taken` — 굳은 사람·장면 인물 등장 조건
- 사건 장부 `d_lm_dariya_lost` — 사건 장부

**`dead_dariya`** (단계 dead_dariya)

- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) — 인물·적 등장 조건(꺼져 있어야 함)
- 이름의 책 `dariya` — 이름의 책에 적힘
