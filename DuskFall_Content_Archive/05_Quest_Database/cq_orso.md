# 입장료 (cq_orso)

> 오르소 케인. 가수이자 수집가이고, 법으로 따지면 도둑이다. 바르탄 영주의 유물 창고를 털다 갇혀 있었다. 창고 이야기는 나가서 하자고 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Entrance Fee |
| 영어 설명 | Orso Kane: singer, collector, and in the eyes of the law a thief. He was locked up for robbing Lord Vartan's relic store. He'll tell us about the store, he says, once we're out. |
| 갈래 | 동료 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 관련 인물 | [오르소 케인](../03_NPC_Database/orso.md), [수금 수사 페넬](../03_NPC_Database/fenel.md), [페란](../03_NPC_Database/feran.md) |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md), [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md), [해시계탑](../02_World_and_Maps/gnomon.md) |
| 끝나는 단계 | `given`, `ring`, `sang`, `end_unvisited` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 black, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:538` |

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
  Q(["퀘스트 시작<br/>입장료"])
  p1["오르소 케인<br/>대화 recruit_orso_camp/join<br/>그럼 같이 가는 거지?"]:::src
  s_trade["바르탄 영주의 창고에는 헌납된 이들의 물건이 있다. 저녁의 집…"]
  p2["오르소 케인<br/>대화 recruit_orso/relics<br/>뭘 했길래 갇혔어?"]:::src
  s_took["창고의 유물을 우리가 챙겼다. 오르소는 털실 모자 하나만 선반…"]
  p3["오르소 케인<br/>대화 orso_relics/took<br/>다 가져가자. 주인들은 안 돌아와."]:::src
  s_returned["유물을 피난민 캠프에 돌려주었다. 이다가 반지를 받고 울었다."]
  p4["오르소 케인<br/>대화 orso_relics/returned<br/>피난민 캠프에 돌려주자. 가족이 있을 거야."]:::src
  s_left["창고는 건드리지 않았다."]
  p5["오르소 케인<br/>대화 orso_relics/left<br/>손대지 말자. 이름표가 붙어 있잖아."]:::src
  s_mother["오르소는 큰 해넘이제 날 아침 어머니와 싸우고 칼레단을 떠났다…"]
  p6["오르소 케인<br/>대화 camp_orso_act1/origin<br/>어디 출신이야?"]:::src
  s_given(["완료<br/>오르소를 저녁의 집에 넘겼다. 그는 류트를 남겼다."]):::done
  p7["수금 수사 페넬<br/>대화 debt_collector/give_orso<br/> 오르소  이 사람으로 하죠. 오르소요. 반…"]:::src
  s_confessed["오르소가 페란에게 고백하고 어머니의 은방울을 건넸다."]
  p8["페란<br/>대화 orso_toll/confessed<br/>사실대로 말해, 오르소."]:::src
  s_lied["오르소는 그건 다른 가수였다고 했다. 페란은 그 가수를 만나거…"]
  p9["페란<br/>대화 orso_toll/lied<br/>세상에 가수가 한둘이에요? 다른 사람이었겠죠…<br/>판정 기만(매력) DC 15 성공"]:::src
  s_paid["금화로 갚았다. 굳은 여인이 금화를 쥐고 서 있다."]
  p10["페란<br/>대화 orso_toll/paid<br/>보상할게요. 금화 100닢이에요.<br/>판정 금화 100 지불"]:::src
  s_ring(["완료<br/>오르소가 어머니의 반지를 가져갔다. 기념품이라고 했다."]):::done
  p11["오르소 케인<br/>대화 orso_mother/ring<br/>반지, 네가 챙겨."]:::src
  s_sang(["완료<br/>오르소가 어머니 앞에서 성가대 노래를 불렀다. 15년 늦게."]):::done
  p12["오르소 케인<br/>대화 orso_mother/sing<br/>노래를 불러 드려."]:::src
  s_end_unvisited(["완료<br/>오르소는 끝내 어머니의 거리에 닿지 못했다."]):::done
  p13["대화 gnomon_threshold/away<br/>(돌아선다. 해는 남의 손에 맡기고, 여기서…"]:::src
  z1["이어지는 퀘스트<br/>미뤄진 헌납"]:::next
  z2["이어지는 퀘스트<br/>반해 낙인"]:::next
  z3["이어지는 퀘스트<br/>정원의 노인"]:::next
  z4["이어지는 퀘스트<br/>해시계탑"]:::next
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
  p1 --> Q
  p1 --> s_end_unvisited
  p10 --> s_paid
  p11 --> s_ring
  p12 --> s_sang
  p13 --> s_end_unvisited
  p2 --> s_trade
  p3 --> s_took
  p4 --> s_returned
  p5 --> s_left
  p6 --> s_mother
  p7 --> s_given
  p8 --> s_confessed
  p9 --> s_lied
  s_end_unvisited ==> z2
  s_end_unvisited ==> z3
  s_end_unvisited ==> z4
  s_given ==> z1
```

## 시작 조건

**`orso_recruited`**

- 대화 [recruit_orso_camp/join](../04_Dialogue_Database/recruit_orso_camp.md#node-join) 「그럼 같이 가는 거지?」 · `data/dialogues/recruit_orso_camp.json:39`

## 단계와 풀이 길

### trade

일지 글: 바르탄 영주의 창고에는 헌납된 이들의 물건이 있다. 저녁의 집에서 사들인 11년 치다. 오르소도 경계 안 굳은 사람들의 물건을 팔아 왔다.

영어: Lord Vartan's store holds the belongings of the tithed, eleven years' worth, bought from the House. Orso has been selling things off the frozen inside the border himself.

조건: 깃발 `knows_relic_trade`

- 대화 [recruit_orso/relics](../04_Dialogue_Database/recruit_orso.md#node-relics) 「뭘 했길래 갇혔어?」 → [`knows_relic_trade`](../10_World_State_and_Flags/flags_klmn.md#knows_relic_trade) · `data/dialogues/recruit_orso.json:21`

### took

일지 글: 창고의 유물을 우리가 챙겼다. 오르소는 털실 모자 하나만 선반에 되돌려 놓았다.

영어: We took the relics. Orso put one thing back on the shelf, a small knitted cap.

조건: 깃발 `orso_took_loot`

- 대화 [orso_relics/took](../04_Dialogue_Database/orso_relics.md#node-took) 「다 가져가자. 주인들은 안 돌아와.」 → [`orso_took_loot`](../10_World_State_and_Flags/flags_opqr.md#orso_took_loot) · `data/dialogues/orso_relics.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +250

### returned

일지 글: 유물을 피난민 캠프에 돌려주었다. 이다가 반지를 받고 울었다.

영어: We returned the relics to the refugee camp. Ida wept when she got the ring.

조건: 깃발 `orso_returned_relics`

- 대화 [orso_relics/returned](../04_Dialogue_Database/orso_relics.md#node-returned) 「피난민 캠프에 돌려주자. 가족이 있을 거야.」 → [`orso_returned_relics`](../10_World_State_and_Flags/flags_opqr.md#orso_returned_relics) · `data/dialogues/orso_relics.json:20`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용)
- 시뮬레이션에서 켜짐: black

### left

일지 글: 창고는 건드리지 않았다.

영어: We left the storeroom alone.

조건: 깃발 `orso_left_relics`

- 대화 [orso_relics/left](../04_Dialogue_Database/orso_relics.md#node-left) 「손대지 말자. 이름표가 붙어 있잖아.」 → [`orso_left_relics`](../10_World_State_and_Flags/flags_opqr.md#orso_left_relics) · `data/dialogues/orso_relics.json:21`

### mother

일지 글: 오르소는 큰 해넘이제 날 아침 어머니와 싸우고 칼레단을 떠났다. 어머니는 아직 그 거리에 서 있을 것이다. 해마다 조금씩 그리로 가고 있다고 한다.

영어: Orso left Calledan on the morning of the Great Sunset, after a fight with his mother. She must still be standing in that street. Every year, he says, he gets a little closer to it.

조건: 깃발 `orso_told_mother`

- 대화 [camp_orso_act1/origin](../04_Dialogue_Database/camp_orso_act1.md#node-origin) 「어디 출신이야?」 → [`orso_told_mother`](../10_World_State_and_Flags/flags_opqr.md#orso_told_mother) · `data/dialogues/camp_orso_act1.json:11`
- 시뮬레이션에서 켜짐: black

### given — 완료

일지 글: 오르소를 저녁의 집에 넘겼다. 그는 류트를 남겼다.

영어: We handed Orso over to the House. He left his lute behind.

조건: 깃발 `orso_given_to_house`

- 대화 [debt_collector/give_orso](../04_Dialogue_Database/debt_collector.md#node-give_orso) 「[오르소] 이 사람으로 하죠. 오르소요. 반쪽 해도 있어요.」 (조건 [동행: orso]) → [`orso_given_to_house`](../10_World_State_and_Flags/flags_opqr.md#orso_given_to_house) · `data/dialogues/debt_collector.json:128`

### confessed

일지 글: 오르소가 페란에게 고백하고 어머니의 은방울을 건넸다.

영어: Orso confessed to Peran and gave him his mother's silver bell.

조건: 깃발 `orso_confessed`

- 대화 [orso_toll/confessed](../04_Dialogue_Database/orso_toll.md#node-confessed) 「사실대로 말해, 오르소.」 (조건 [동행: orso]) → [`orso_confessed`](../10_World_State_and_Flags/flags_opqr.md#orso_confessed) · `data/dialogues/orso_toll.json:105`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용)
- 시뮬레이션에서 켜짐: black

### lied

일지 글: 오르소는 그건 다른 가수였다고 했다. 페란은 그 가수를 만나거든 노래는 좋았다고 전해 달라고 했다.

영어: Orso said it was some other singer. If you meet him, said Peran, tell him the song was good.

조건: 깃발 `orso_lied`

- 대화 [orso_toll/lied](../04_Dialogue_Database/orso_toll.md#node-lied) 「세상에 가수가 한둘이에요? 다른 사람이었겠죠.」 (조건 [동행: orso]; 기만(매력) DC 15 성공) → [`orso_lied`](../10_World_State_and_Flags/flags_opqr.md#orso_lied) · `data/dialogues/orso_toll.json:124`

### paid

일지 글: 금화로 갚았다. 굳은 여인이 금화를 쥐고 서 있다.

영어: We paid in gold. The frozen woman stands holding it.

조건: 깃발 `orso_paid_off`

- 대화 [orso_toll/paid](../04_Dialogue_Database/orso_toll.md#node-paid) 「보상할게요. 금화 100닢이에요.」 (조건 [동행: orso]; 금화 100 지불) → [`orso_paid_off`](../10_World_State_and_Flags/flags_opqr.md#orso_paid_off) · `data/dialogues/orso_toll.json:138`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 -100

### ring — 완료

일지 글: 오르소가 어머니의 반지를 가져갔다. 기념품이라고 했다.

영어: Orso took his mother's ring. A keepsake, he said.

조건: 깃발 `orso_took_ring`

- 대화 [orso_mother/ring](../04_Dialogue_Database/orso_mother.md#node-ring) 「반지, 네가 챙겨.」 → [`orso_took_ring`](../10_World_State_and_Flags/flags_opqr.md#orso_took_ring) · `data/dialogues/orso_mother.json:69`

### sang — 완료

일지 글: 오르소가 어머니 앞에서 성가대 노래를 불렀다. 15년 늦게.

영어: Orso sang the choir's hymn for his mother. Fifteen years late.

조건: 깃발 `orso_sang_for_mother`

- 대화 [orso_mother/sing](../04_Dialogue_Database/orso_mother.md#node-sing) 「노래를 불러 드려.」 → [`orso_sang_for_mother`](../10_World_State_and_Flags/flags_opqr.md#orso_sang_for_mother) · `data/dialogues/orso_mother.json:83`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용)
- 시뮬레이션에서 켜짐: black

### end_unvisited — 완료

일지 글: 오르소는 끝내 어머니의 거리에 닿지 못했다.

영어: Orso never reached his mother's street.

조건: (깃발 `orso_recruited` 그리고 깃발 `act3_walked_away`)

- 대화 [recruit_orso_camp/join](../04_Dialogue_Database/recruit_orso_camp.md#node-join) 「그럼 같이 가는 거지?」 → [`orso_recruited`](../10_World_State_and_Flags/flags_opqr.md#orso_recruited) · `data/dialogues/recruit_orso_camp.json:39`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 영입: 오르소 케인
- 시뮬레이션에서 켜짐: black
- 대화 [gnomon_threshold/away](../04_Dialogue_Database/gnomon_threshold.md#node-away) 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 → [`act3_walked_away`](../10_World_State_and_Flags/flags_abc.md#act3_walked_away) · `data/dialogues/gnomon_threshold.json:65`
- 시뮬레이션에서 켜짐: x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | `orso_told_mother` |
| [`gnomon_climbed`](../10_World_State_and_Flags/flags_ghij.md#gnomon_climbed) | `act3_walked_away` |
| [`orso_came`](../10_World_State_and_Flags/flags_opqr.md#orso_came) | `knows_relic_trade` |
| [`orso_recruited`](../10_World_State_and_Flags/flags_opqr.md#orso_recruited) | `knows_relic_trade` |

## 결과가 바꾸는 것

**`orso_took_loot`** (단계 took)

- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건
- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건
- 대화 [camp_orso_act2/greet](../04_Dialogue_Database/camp_orso_act2.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [recruit_orso_camp/greet](../04_Dialogue_Database/recruit_orso_camp.md#node-greet) — 조건부 대사

**`orso_returned_relics`** (단계 returned)

- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건
- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건
- 대화 [camp_orso_act1/greet](../04_Dialogue_Database/camp_orso_act1.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [recruit_orso_camp/greet](../04_Dialogue_Database/recruit_orso_camp.md#node-greet) — 조건부 대사

**`orso_told_mother`** (단계 mother)

- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건
- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건

**`orso_given_to_house`** (단계 given)

- 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건
- 퀘스트 [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) — 퀘스트 단계 orso (완료)
- 에필로그 `orso/orso_1` — 에필로그 장면
- 에필로그 `orso/orso_2` — 에필로그 장면
- 에필로그 `love_orso` — 에필로그 묶음 love_orso(꺼져 있어야 함)

**`orso_confessed`** (단계 confessed)

- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건
- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건
- 대화 [camp_orso_act2/greet](../04_Dialogue_Database/camp_orso_act2.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [orso_toll](../04_Dialogue_Database/orso_toll.md) — 시작 노드 갈림(settled)
- 에필로그 `orso/orso_5` — 에필로그 장면
- 동료끼리의 말 `banter_silver_bell` — 동료끼리의 말

**`orso_lied`** (단계 lied)

- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건
- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건
- 대화 [camp_orso_act2/greet](../04_Dialogue_Database/camp_orso_act2.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [orso_toll](../04_Dialogue_Database/orso_toll.md) — 시작 노드 갈림(settled)

**`orso_paid_off`** (단계 paid)

- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건
- 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건
- 대화 [camp_orso_act2/greet](../04_Dialogue_Database/camp_orso_act2.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [orso_toll](../04_Dialogue_Database/orso_toll.md) — 시작 노드 갈림(settled)

**`orso_took_ring`** (단계 ring)

- 대화 [camp_orso_act3/greet](../04_Dialogue_Database/camp_orso_act3.md#node-greet) 선택지 3 — 선택지 조건
- 에필로그 `orso/orso_4` — 에필로그 장면

**`orso_sang_for_mother`** (단계 sang)

- 대화 [camp_orso_act3/greet](../04_Dialogue_Database/camp_orso_act3.md#node-greet) 선택지 2 — 선택지 조건
- 에필로그 `orso/orso_3` — 에필로그 장면

**`orso_recruited`** (단계 end_unvisited)

- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `orso` — 에필로그 묶음 orso

**`act3_walked_away`** (단계 end_unvisited)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 away (완료)
- 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 end_away (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_away (완료)
- 에필로그 `world/walked_freed` — 에필로그 장면
- 에필로그 `world/walked` — 에필로그 장면
- 에필로그 `last/walked` — 에필로그 장면
- 종 `bell_7` — 종이 울리는 조건

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) | `orso_given_to_house` — 퀘스트 단계 orso (완료) |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `act3_walked_away` — 퀘스트 단계 away (완료) |
| [정원의 노인](../05_Quest_Database/mq_dream_garden.md) | `act3_walked_away` — 퀘스트 단계 end_away (완료) |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | `act3_walked_away` — 퀘스트 단계 end_away (완료) |
