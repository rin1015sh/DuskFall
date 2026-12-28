# 열어 보지 마시오 (sq_do_not_open)

> 다리를 다친 전령이 봉한 상자를 맡겼다. 하루장터의 오데트에게 가는 물건이다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Do Not Open |
| 영어 설명 | A courier with a broken leg asked us to carry a sealed box. It's for someone named Odette at Lent Market. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [다친 전령](../03_NPC_Database/ember_road__rund.md) |
| 관련 인물 | [다친 전령](../03_NPC_Database/ember_road__rund.md), [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md), [오데트](../03_NPC_Database/lent_market__odette.md), [페렌](../03_NPC_Database/calledan__lc_feren.md) |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md), [하루장터](../02_World_and_Maps/lent_market.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 끝나는 단계 | `done` |
| 실패 단계 | `shut` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:564` |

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
  Q(["퀘스트 시작<br/>열어 보지 마시오"])
  p1["다친 전령<br/>대화 sq_rund/ask"]:::src
  s_ask["언덕길 사당 옆의 전령 룬드가 봉한 상자를 부탁했다."]
  s_taken["봉한 상자를 하루장터의 오데트에게 전한다. 열어 보면 안 된다…"]
  p2["다친 전령<br/>대화 sq_rund/take<br/>상자, 내가 맡을게요."]:::src
  s_opened["상자를 열었다. 안에는 아침이 하나 들어 있었다."]
  p3["대화 sq_box_night/open<br/>(상자를 연다)"]:::src
  s_sold["상자를 조합 가게에 팔았다."]
  p4["조합 가게 점원<br/>대화 lm_stall/morning 1번<br/>팔게요."]:::src
  s_sent["오데트의 물건을 칼레단의 술집 '마지막 잔'에 있는 페렌에게 …"]
  p5["오데트<br/>대화 sq_odette/duncan<br/>둔칸이요. 하루치 품삯을 못 받았어요."]:::src
  p6["오데트<br/>대화 sq_odette/yes<br/>전할게요. 이번에도 열지 않고."]:::src
  p7["오데트<br/>대화 sq_odette/own<br/>당신이 써요. 그 아침은 당신 거예요."]:::src
  p8["오데트<br/>대화 sq_odette/told<br/>흰색이요. 새가 스무 마리쯤 날아갔어요. 빵…"]:::src
  m_rw_sent["그 밖의 2곳"]:::src
  s_done(["완료<br/>페렌은 이제 문을 보지 않는다."]):::done
  p9["페렌<br/>대화 sq_feren/same<br/>늦은 건 너래요."]:::src
  p10["페렌<br/>대화 sq_feren/cost<br/>오데트는 당신을 기다리면서 자기 하루를 다 …"]:::src
  p11["페렌<br/>대화 sq_feren/watch<br/>(문 쪽 의자에 앉는다) 내가 대신 볼게요.…<br/>판정 통찰(지혜) DC 14 성공"]:::src
  p12["페렌<br/>대화 sq_feren/practice<br/>그 말, 지금 해 봐요. 연습 삼아.<br/>판정 설득(매력) DC 15 성공"]:::src
  m_lc_b["그 밖의 3곳"]:::src
  s_shut(["실패<br/>오데트는 더 이야기하려 하지 않는다."]):::fail
  p13["오데트<br/>대화 sq_odette/nothing<br/>별거 없었어요."]:::src
  p14["오데트<br/>대화 sq_odette/lost<br/>상자는 길에서 잃어버렸어요."]:::src
  z1["이어지는 퀘스트<br/>마지막 손님"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  m_lc_b --> s_done
  m_rw_sent --> s_sent
  p1 --> Q
  p1 --> s_ask
  p10 --> s_done
  p11 --> s_done
  p12 --> s_done
  p13 --> s_shut
  p14 --> s_shut
  p2 --> s_taken
  p3 --> s_opened
  p4 --> s_sold
  p5 --> s_sent
  p6 --> s_sent
  p7 --> s_sent
  p8 --> s_sent
  p9 --> s_done
  s_done ==> z1
  s_sold -. "bx_sold" .-> p14
```

## 시작 조건

**`bx_met`**

- 대화 [sq_rund/ask](../04_Dialogue_Database/sq_rund.md#node-ask) · `data/dialogues/sq_rund.json:10`

## 단계와 풀이 길

### ask

일지 글: 언덕길 사당 옆의 전령 룬드가 봉한 상자를 부탁했다.

영어: Rund, the courier by the shrine on Ember Road, wants someone to carry a sealed box.

조건: 깃발 `bx_met`

- 대화 [sq_rund/ask](../04_Dialogue_Database/sq_rund.md#node-ask) → [`bx_met`](../10_World_State_and_Flags/flags_abc.md#bx_met) · `data/dialogues/sq_rund.json:10`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### taken

일지 글: 봉한 상자를 하루장터의 오데트에게 전한다. 열어 보면 안 된다.

영어: Take the sealed box to Odette at Lent Market. Don't open it.

조건: 깃발 `bx_taken`

- 대화 [sq_rund/take](../04_Dialogue_Database/sq_rund.md#node-take) 「상자, 내가 맡을게요.」 → [`bx_taken`](../10_World_State_and_Flags/flags_abc.md#bx_taken) · `data/dialogues/sq_rund.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 아이템 얻음: 봉한 상자 ×1
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### opened

일지 글: 상자를 열었다. 안에는 아침이 하나 들어 있었다.

영어: Opened the box. There was a morning inside.

조건: 깃발 `bx_opened`

- 대화 [sq_box_night/open](../04_Dialogue_Database/sq_box_night.md#node-open) 「(상자를 연다)」 → [`bx_opened`](../10_World_State_and_Flags/flags_abc.md#bx_opened) · `data/dialogues/sq_box_night.json:11`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용); 아이템 얻음: 빈 상자 ×1
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### sold

일지 글: 상자를 조합 가게에 팔았다.

영어: Sold the box to the guild shop.

조건: 깃발 `bx_sold`

- 대화 [lm_stall/morning](../04_Dialogue_Database/lm_stall.md#node-morning) 선택지 1 「팔게요.」 (조건 [소지품: sealed_box]) → [`bx_sold`](../10_World_State_and_Flags/flags_abc.md#bx_sold) · `data/dialogues/lm_stall.json:11`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +150

### sent

일지 글: 오데트의 물건을 칼레단의 술집 '마지막 잔'에 있는 페렌에게 전한다.

영어: Take what Odette sent to Feren, at the Last Cup in Calledan.

조건: 깃발 `rw_sent`

- 대화 [sq_odette/duncan](../04_Dialogue_Database/sq_odette.md#node-duncan) 「둔칸이요. 하루치 품삯을 못 받았어요.」 (조건 [소지품: sealed_box] 그리고 `dn_asked`) → [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) · `data/dialogues/sq_odette.json:16`
- 대화 [sq_odette/yes](../04_Dialogue_Database/sq_odette.md#node-yes) 「전할게요. 이번에도 열지 않고.」 (조건 [소지품: sealed_box]) → [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) · `data/dialogues/sq_odette.json:17`
- 대화 [sq_odette/own](../04_Dialogue_Database/sq_odette.md#node-own) 「당신이 써요. 그 아침은 당신 거예요.」 (조건 [소지품: sealed_box]) → [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) · `data/dialogues/sq_odette.json:18`
- 대화 [sq_odette/told](../04_Dialogue_Database/sq_odette.md#node-told) 「흰색이요. 새가 스무 마리쯤 날아갔어요. 빵 냄새가 났고.」 (조건 [소지품: empty_box]) → [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) · `data/dialogues/sq_odette.json:20`
- 대화 [sq_odette/pay](../04_Dialogue_Database/sq_odette.md#node-pay) 「미안해요. 값은 치를게요. (금화 100)」 (조건 [소지품: empty_box]; 금화 100 지불) → [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) · `data/dialogues/sq_odette.json:21`
- 대화 [sq_odette/sold](../04_Dialogue_Database/sq_odette.md#node-sold) 「상자는 팔았어요. 조합에.」 (조건 `bx_sold`) → [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) · `data/dialogues/sq_odette.json:25`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용); 경험치 +60(맵별 배율 적용); 경험치 +80(맵별 배율 적용); 금화 +90; 아이템 얻음: 오데트의 가느다란 반지 ×1

### done — 완료

일지 글: 페렌은 이제 문을 보지 않는다.

영어: Feren has stopped watching the door.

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

### shut — 실패

일지 글: 오데트는 더 이야기하려 하지 않는다.

영어: Odette doesn't want to talk anymore.

조건: 깃발 `rw_shut`

- 대화 [sq_odette/nothing](../04_Dialogue_Database/sq_odette.md#node-nothing) 「별거 없었어요.」 (조건 [소지품: empty_box]) → [`rw_shut`](../10_World_State_and_Flags/flags_opqr.md#rw_shut) · `data/dialogues/sq_odette.json:22`
- 대화 [sq_odette/lost](../04_Dialogue_Database/sq_odette.md#node-lost) 「상자는 길에서 잃어버렸어요.」 (조건 `bx_sold`) → [`rw_shut`](../10_World_State_and_Flags/flags_opqr.md#rw_shut) · `data/dialogues/sq_odette.json:24`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`bx_night`](../10_World_State_and_Flags/flags_abc.md#bx_night) | `bx_opened` |
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | `bx_sold` |
| [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | `bx_sold` |
| [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) | `bx_sold` |

## 결과가 바꾸는 것

**`bx_met`** (단계 ask)

- 대화 [sq_rund](../04_Dialogue_Database/sq_rund.md) — 시작 노드 갈림(again)

**`bx_taken`** (단계 taken)

- 대화 [sq_rund](../04_Dialogue_Database/sq_rund.md) — 시작 노드 갈림(after)

**`bx_opened`** (단계 opened)

- 대화 [sq_feren/ring](../04_Dialogue_Database/sq_feren.md#node-ring) 선택지 1 — 선택지 조건

**`bx_sold`** (단계 sold)

- 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 5 — 선택지 조건

**`rw_sent`** (단계 sent)

- 대화 [sq_feren/say](../04_Dialogue_Database/sq_feren.md#node-say) 선택지 1 — 선택지 조건
- 대화 [sq_odette](../04_Dialogue_Database/sq_odette.md) — 시작 노드 갈림(after)

**`lc_b`** (단계 done)

- 대화 [sq_feren](../04_Dialogue_Database/sq_feren.md) — 시작 노드 갈림(done)
- 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)
- 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 b

**`rw_shut`** (단계 shut)

- 대화 [sq_odette](../04_Dialogue_Database/sq_odette.md) — 시작 노드 갈림(shut)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [마지막 손님](../05_Quest_Database/sq_last_cup.md) | `lc_b` — 퀘스트 단계 b |
