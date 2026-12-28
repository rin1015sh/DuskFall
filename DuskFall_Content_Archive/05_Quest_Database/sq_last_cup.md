# 마지막 손님 (sq_last_cup)

> 해가 멈춘 날부터 덧문을 닫아 둔 술집이 있다. 손님 넷의 잔이 모두 비어 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Last Customers |
| 영어 설명 | There's a tavern whose shutters have been closed since the day the sun stopped. All four customers' cups are empty. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [눈먼 셀마](../03_NPC_Database/selma.md) |
| 관련 인물 | [눈먼 셀마](../03_NPC_Database/selma.md), [하슬로](../03_NPC_Database/calledan__lc_haslow.md), [페렌](../03_NPC_Database/calledan__lc_feren.md), [코빈](../03_NPC_Database/calledan__lc_corbin.md), [이름 없는 문지기](../03_NPC_Database/calledan__lc_gatekeeper.md) |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 끝나는 단계 | `done` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/quests.json:567` |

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
  Q(["퀘스트 시작<br/>마지막 손님"])
  p1["눈먼 셀마<br/>대화 sq_selma/greet"]:::src
  s_met["칼레단의 술집 '마지막 잔'에 들어갔다. 문은 꼭 닫아야 한다…"]
  s_quest["가슴에 얹힌 이야기를 끝내야 잔이 찬다. 손님은 넷이다."]
  p2["눈먼 셀마<br/>대화 sq_selma/guests<br/>저 손님들은 누구라고 했죠?"]:::src
  s_a["간판장이 하슬로의 잔이 찼다."]
  p3["하슬로<br/>대화 sq_haslow/saw<br/>(잿개울의 빨간 문을 봤다고 말한다)"]:::src
  p4["하슬로<br/>대화 sq_haslow/door<br/>마리엘이 전해 달래요. 문은 아직 빨갛다고."]:::src
  p5["하슬로<br/>대화 sq_haslow/soft<br/>문이 빨가면 아이도 잘 찾을 거예요. 아이한…<br/>판정 설득(매력) DC 15 성공"]:::src
  p6["하슬로<br/>대화 sq_haslow/soft2<br/>저도 몰라요. 직접 보러 가요."]:::src
  s_b["새신랑 페렌의 잔이 찼다."]
  p7["페렌<br/>대화 sq_feren/same<br/>늦은 건 너래요."]:::src
  p8["페렌<br/>대화 sq_feren/cost<br/>오데트는 당신을 기다리면서 자기 하루를 다 …"]:::src
  p9["페렌<br/>대화 sq_feren/watch<br/>(문 쪽 의자에 앉는다) 내가 대신 볼게요.…<br/>판정 통찰(지혜) DC 14 성공"]:::src
  p10["페렌<br/>대화 sq_feren/practice<br/>그 말, 지금 해 봐요. 연습 삼아.<br/>판정 설득(매력) DC 15 성공"]:::src
  m_lc_b["그 밖의 3곳"]:::src
  s_c["노래하던 코빈의 잔이 찼다."]
  p11["코빈<br/>대화 sq_corbin/free<br/>하루장터에서 일해요. 품삯은 받아 줬고, 이…"]:::src
  p12["코빈<br/>대화 sq_corbin/slow<br/>하루장터에서 일해요. 하루치를 못 받아서 느…"]:::src
  p13["코빈<br/>대화 sq_corbin/sing<br/>(류트를 바로 놓고 첫 소절을 뜯는다)<br/>판정 공연(매력) DC 13 성공"]:::src
  p14["코빈<br/>대화 sq_corbin/line<br/>끝은 이렇게 하면 어때요. '일어나면 내가 …<br/>판정 설득(매력) DC 14 성공"]:::src
  s_d["이름 없는 문지기의 잔이 찼다."]
  p15["이름 없는 문지기<br/>대화 sq_gatekeeper/lived<br/>그럼 그 마흔 명은 살았네요. 당신이 문을 …"]:::src
  p16["이름 없는 문지기<br/>대화 sq_gatekeeper/book<br/>여관 숙박부에 당신 이야기가 있어요."]:::src
  s_done(["완료<br/>셀마가 열다섯 해 만에 마감 종을 울렸다."]):::done
  p17["눈먼 셀마<br/>대화 sq_selma/toast<br/>(잔을 든다) 마지막 손님들을 위해."]:::src
  s_lost(["실패<br/>셀마가 죽었다. 마감 종을 울릴 사람이 없다."]):::fail
  p18["왕도 칼레단의 눈먼 셀마( lc_selma )<br/> lc_selma  죽음"]:::src
  z1["이어지는 퀘스트<br/>열어 보지 마시오"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p16
  Q -.-> p17
  Q -.-> p18
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  m_lc_b --> s_b
  p1 --> Q
  p1 --> s_met
  p10 --> s_b
  p11 --> s_c
  p12 --> s_c
  p13 --> s_c
  p14 --> s_c
  p15 --> s_d
  p16 --> s_d
  p17 --> s_done
  p18 --> s_lost
  p2 --> s_quest
  p3 --> s_a
  p4 --> s_a
  p5 --> s_a
  p6 --> s_a
  p7 --> s_b
  p8 --> s_b
  p9 --> s_b
  s_b ==> z1
```

## 시작 조건

**`lc_met`**

- 대화 [sq_selma/greet](../04_Dialogue_Database/sq_selma.md#node-greet) · `data/dialogues/sq_selma.json:10`

## 단계와 풀이 길

### met

일지 글: 칼레단의 술집 '마지막 잔'에 들어갔다. 문은 꼭 닫아야 한다.

영어: Went into the Last Cup, a tavern in Calledan. The door has to stay shut.

조건: 깃발 `lc_met`

- 대화 [sq_selma/greet](../04_Dialogue_Database/sq_selma.md#node-greet) → [`lc_met`](../10_World_State_and_Flags/flags_klmn.md#lc_met) · `data/dialogues/sq_selma.json:10`

### quest

일지 글: 가슴에 얹힌 이야기를 끝내야 잔이 찬다. 손님은 넷이다.

영어: A cup fills when someone finally tells what weighs on them. There are four customers.

조건: 깃발 `lc_quest`

- 대화 [sq_selma/guests](../04_Dialogue_Database/sq_selma.md#node-guests) 「저 손님들은 누구라고 했죠?」 → [`lc_quest`](../10_World_State_and_Flags/flags_klmn.md#lc_quest) · `data/dialogues/sq_selma.json:13`

### a

일지 글: 간판장이 하슬로의 잔이 찼다.

영어: Haslow the sign painter's cup is full.

조건: 깃발 `lc_a`

- 대화 [sq_haslow/saw](../04_Dialogue_Database/sq_haslow.md#node-saw) 「(잿개울의 빨간 문을 봤다고 말한다)」 (조건 (`wn_home` 또는 `wn_done`)) → [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a) · `data/dialogues/sq_haslow.json:15`
- 대화 [sq_haslow/door](../04_Dialogue_Database/sq_haslow.md#node-door) 「마리엘이 전해 달래요. 문은 아직 빨갛다고.」 (조건 `wn_grandpa`) → [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a) · `data/dialogues/sq_haslow.json:16`
- 대화 [sq_haslow/soft](../04_Dialogue_Database/sq_haslow.md#node-soft) 「문이 빨가면 아이도 잘 찾을 거예요. 아이한테도 길이니까.」 (설득(매력) DC 15 성공) → [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a) · `data/dialogues/sq_haslow.json:17`
- 대화 [sq_haslow/soft2](../04_Dialogue_Database/sq_haslow.md#node-soft2) 「저도 몰라요. 직접 보러 가요.」 → [`lc_a`](../10_World_State_and_Flags/flags_klmn.md#lc_a) · `data/dialogues/sq_haslow.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +40(맵별 배율 적용); 경험치 +80(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### b

일지 글: 새신랑 페렌의 잔이 찼다.

영어: Feren the bridegroom's cup is full.

조건: 깃발 `lc_b`

- 대화 [sq_feren/same](../04_Dialogue_Database/sq_feren.md#node-same) 「늦은 건 너래요.」 (조건 [소지품: odette_ring] 그리고 꺼짐(`rw_own`)) → [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) · `data/dialogues/sq_feren.json:13`
- 대화 [sq_feren/cost](../04_Dialogue_Database/sq_feren.md#node-cost) 「오데트는 당신을 기다리면서 자기 하루를 다 팔았어요.」 (조건 `rw_met`) → [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) · `data/dialogues/sq_feren.json:15`
- 대화 [sq_feren/watch](../04_Dialogue_Database/sq_feren.md#node-watch) 「(문 쪽 의자에 앉는다) 내가 대신 볼게요. 좀 쉬어요.」 (통찰(지혜) DC 14 성공) → [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) · `data/dialogues/sq_feren.json:16`
- 대화 [sq_feren/practice](../04_Dialogue_Database/sq_feren.md#node-practice) 「그 말, 지금 해 봐요. 연습 삼아.」 (설득(매력) DC 15 성공) → [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) · `data/dialogues/sq_feren.json:17`
- 대화 [sq_feren/box](../04_Dialogue_Database/sq_feren.md#node-box) 「(봉한 상자를 건넨다) 오데트가 보냈어요.」 (조건 [소지품: sealed_box]) → [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) · `data/dialogues/sq_feren.json:18`
- 대화 [sq_feren/story](../04_Dialogue_Database/sq_feren.md#node-story) 「흰 아침이었대요. 새가 스무 마리쯤, 빵 냄새가 나는.」 (조건 [소지품: odette_ring] 그리고 (`rw_told` 또는 `bx_opened`)) → [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) · `data/dialogues/sq_feren.json:20`
- 대화 [sq_feren/dont](../04_Dialogue_Database/sq_feren.md#node-dont) 「기다리지 말래요.」 (조건 [소지품: odette_ring] 그리고 `rw_own`) → [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) · `data/dialogues/sq_feren.json:21`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +60(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### c

일지 글: 노래하던 코빈의 잔이 찼다.

영어: Corbin the singer's cup is full.

조건: 깃발 `lc_c`

- 대화 [sq_corbin/free](../04_Dialogue_Database/sq_corbin.md#node-free) 「하루장터에서 일해요. 품삯은 받아 줬고, 이제 당신한테 온대요.」 (조건 `dn_bro` 그리고 `dn_done`) → [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c) · `data/dialogues/sq_corbin.json:13`
- 대화 [sq_corbin/slow](../04_Dialogue_Database/sq_corbin.md#node-slow) 「하루장터에서 일해요. 하루치를 못 받아서 느려졌어요.」 (조건 `dn_bro` 그리고 꺼짐(`dn_done`)) → [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c) · `data/dialogues/sq_corbin.json:14`
- 대화 [sq_corbin/sing](../04_Dialogue_Database/sq_corbin.md#node-sing) 「(류트를 바로 놓고 첫 소절을 뜯는다)」 (공연(매력) DC 13 성공) → [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c) · `data/dialogues/sq_corbin.json:16`
- 대화 [sq_corbin/line](../04_Dialogue_Database/sq_corbin.md#node-line) 「끝은 이렇게 하면 어때요. '일어나면 내가 있을게.'」 (설득(매력) DC 14 성공) → [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c) · `data/dialogues/sq_corbin.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용); 경험치 +60(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### d

일지 글: 이름 없는 문지기의 잔이 찼다.

영어: The nameless gatekeeper's cup is full.

조건: 깃발 `lc_d`

- 대화 [sq_gatekeeper/lived](../04_Dialogue_Database/sq_gatekeeper.md#node-lived) 「그럼 그 마흔 명은 살았네요. 당신이 문을 닫아서.」 → [`lc_d`](../10_World_State_and_Flags/flags_klmn.md#lc_d) · `data/dialogues/sq_gatekeeper.json:13`
- 대화 [sq_gatekeeper/book](../04_Dialogue_Database/sq_gatekeeper.md#node-book) 「여관 숙박부에 당신 이야기가 있어요.」 (조건 (`lc_hint_gate` 또는 `lc_book`)) → [`lc_d`](../10_World_State_and_Flags/flags_klmn.md#lc_d) · `data/dialogues/sq_gatekeeper.json:15`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +80(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### done — 완료

일지 글: 셀마가 열다섯 해 만에 마감 종을 울렸다.

영어: Selma rang last orders for the first time in fifteen years.

조건: 깃발 `lc_done`

- 대화 [sq_selma/toast](../04_Dialogue_Database/sq_selma.md#node-toast) 「(잔을 든다) 마지막 손님들을 위해.」 → [`lc_done`](../10_World_State_and_Flags/flags_klmn.md#lc_done) · `data/dialogues/sq_selma.json:22`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용); 아이템 얻음: 만능 저항의 영약 ×1; 아이템 얻음: 잔혹함의 영약 ×1

### lost — 실패

일지 글: 셀마가 죽었다. 마감 종을 울릴 사람이 없다.

영어: Selma is dead. No one is left to ring last orders.

조건: 깃발 `dead_selma`

- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [눈먼 셀마](../03_NPC_Database/selma.md)(`lc_selma`) (`lc_selma` 죽음) → [`dead_selma`](../10_World_State_and_Flags/flags_def.md#dead_selma) · `data/maps/calledan.json:617`

## 결과가 바꾸는 것

**`lc_met`** (단계 met)

- 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(again)

**`lc_a`** (단계 a)

- 대화 [sq_haslow](../04_Dialogue_Database/sq_haslow.md) — 시작 노드 갈림(done)
- 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)

**`lc_b`** (단계 b)

- 대화 [sq_feren](../04_Dialogue_Database/sq_feren.md) — 시작 노드 갈림(done)
- 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)
- 퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 단계 done (완료)

**`lc_c`** (단계 c)

- 대화 [sq_corbin](../04_Dialogue_Database/sq_corbin.md) — 시작 노드 갈림(done)
- 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)

**`lc_d`** (단계 d)

- 대화 [sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md) — 시작 노드 갈림(done)
- 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)

**`lc_done`** (단계 done)

- 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(closed)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) | `lc_b` — 퀘스트 단계 done (완료) |
