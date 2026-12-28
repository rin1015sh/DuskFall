# 다리 통행소의 산적 (ashbrook_toll)

> 잿개울 다리를 산적들이 막고 통행세를 걷는다. 그 틈에 점쟁이가 하나 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Bandits at the Bridge Toll |
| 영어 설명 | Bandits block the Ashbrook bridge and demand a toll. There's a fortune-teller among them. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md) |
| 관련 인물 | [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md), [티스 마르로우](../03_NPC_Database/tis.md), [두목 하르트 벤](../03_NPC_Database/tower_captain.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 끝나는 단계 | `tower` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/quests.json:185` |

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
  Q(["퀘스트 시작<br/>다리 통행소의 산적"])
  p1["맵 잿개울 골짜기<br/>맵 방문"]:::src
  p2["통행소 산적<br/>대화 bandit_toll/let_pass<br/>물이 이렇게 얕은데 다리값을 내라고? 하류로…<br/>판정 설득(매력) DC 15 성공"]:::src
  p3["통행소 산적<br/>대화 bandit_toll/scared_pass<br/>탑의 두목이 우리를 불렀어. 늦으면 네 탓이…<br/>판정 기만(매력) DC 12 성공"]:::src
  p4["통행소 산적<br/>대화 bandit_toll/flee<br/>탑 위 두목한테 맞는 게 무섭지? 두목은 저…<br/>판정 위협(매력) DC 12 성공"]:::src
  p5["통행소 산적<br/>대화 bandit_toll/paid<br/>자, 받아. (금화 40닢)<br/>판정 금화 40 지불"]:::src
  s_passed["통행소를 싸우지 않고 지나갔다."]
  s_seer["점쟁이가 통행세 자루에 손을 댄다. 산적들은 모른다. 한패가 …"]
  p6["티스 마르로우<br/>대화 recruit_tis/greet"]:::src
  s_tis["점쟁이 티스가 동행한다."]
  p7["티스 마르로우<br/>대화 recruit_tis_camp/join<br/>그 솥, 다 저으면 같이 가자."]:::src
  p8["티스 마르로우<br/>대화 tis_road/join<br/>그냥 '같이 가자' 하면 돼."]:::src
  p9["티스 마르로우<br/>대화 tis_road/join_price<br/>값은 나중에 정하자. 가자."]:::src
  s_tis_fled["티스는 다리 밑으로 사라졌다."]
  p10["티스 마르로우<br/>대화 recruit_tis/coerced<br/>우리랑 가. 싫으면 지금 여기서 크게 말할게…<br/>판정 위협(매력) DC 12 성공"]:::src
  p11["티스 마르로우<br/>대화 recruit_tis/exposed<br/>(산적들에게) 어이, 너희 점쟁이가 자루에 …"]:::src
  s_bluff["두목이 보냈다고 둘러댔다. 감시탑에 있는 진짜 두목에게는 통하…"]
  s_toll_cleared["통행소의 산적을 쓰러뜨렸다."]
  p12["잿개울 골짜기 구역 다리 통행소<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  s_tower_dismissed["탑의 산적은 옛 수비대였다. 스무 해 만에 해산을 명하자 자리…"]
  p13["두목 하르트 벤<br/>대화 tower_captain/stand_down<br/>종이 울리면 문을 열어라."]:::src
  s_tower_paid["탑의 두목에게 밀린 봉급을 채워 주었다."]
  p14["두목 하르트 벤<br/>대화 tower_captain/paid<br/>(금화 60닢을 내려놓는다) 이걸로 끝내요.<br/>판정 금화 60 지불"]:::src
  s_tower_ran["탑의 산적들이 북쪽 비탈로 물러났다."]
  p15["두목 하르트 벤<br/>대화 tower_captain/leave_cold<br/>부하가 둘 남았네. 셈해 봐.<br/>판정 위협(매력) DC 15 성공"]:::src
  s_tower(["완료<br/>감시탑 고원의 산적 두목을 처리했다."]):::done
  p16["잿개울 골짜기 구역 무너진 감시탑<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  z1["이어지는 퀘스트<br/>마지막 인사"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p16
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p10 --> s_tis_fled
  p11 --> s_tis_fled
  p12 --> s_toll_cleared
  p13 --> s_tower_dismissed
  p14 --> s_tower_paid
  p15 --> s_tower_ran
  p16 --> s_tower
  p2 --> Q
  p2 --> s_passed
  p3 --> Q
  p3 --> s_bluff
  p3 --> s_passed
  p4 --> Q
  p4 --> s_passed
  p5 --> Q
  p5 --> s_passed
  p6 --> s_seer
  p7 --> s_tis
  p8 --> s_tis
  p9 --> s_tis
  s_tis ==> z1
```

## 시작 조건

**맵 방문 `ashbrook_vale`**

- 맵 [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) (맵 방문) · `data/maps/ashbrook_vale.json:1`

**`bandit_toll_passed`**

- 대화 [bandit_toll/let_pass](../04_Dialogue_Database/bandit_toll.md#node-let_pass) 「물이 이렇게 얕은데 다리값을 내라고? 하류로 돌아가면 한 푼도 못 받을 텐데.」 (설득(매력) DC 15 성공) · `data/dialogues/bandit_toll.json:21`
- 대화 [bandit_toll/scared_pass](../04_Dialogue_Database/bandit_toll.md#node-scared_pass) 「탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고 전할게.」 (조건 `fears_captain`; 기만(매력) DC 12 성공) · `data/dialogues/bandit_toll.json:22`
- 대화 [bandit_toll/flee](../04_Dialogue_Database/bandit_toll.md#node-flee) 「탑 위 두목한테 맞는 게 무섭지? 두목은 저 위에 있고, 우리는 여기 있어.」 (조건 `fears_captain`; 위협(매력) DC 12 성공) · `data/dialogues/bandit_toll.json:23`
- 대화 [bandit_toll/paid](../04_Dialogue_Database/bandit_toll.md#node-paid) 「자, 받아. (금화 40닢)」 (금화 40 지불) · `data/dialogues/bandit_toll.json:24`

## 단계와 풀이 길

### passed

일지 글: 통행소를 싸우지 않고 지나갔다.

영어: Got past the toll without a fight.

조건: 깃발 `bandit_toll_passed`

- 대화 [bandit_toll/let_pass](../04_Dialogue_Database/bandit_toll.md#node-let_pass) 「물이 이렇게 얕은데 다리값을 내라고? 하류로 돌아가면 한 푼도 못 받을 텐데.」 (설득(매력) DC 15 성공) → [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed) · `data/dialogues/bandit_toll.json:21`
- 대화 [bandit_toll/scared_pass](../04_Dialogue_Database/bandit_toll.md#node-scared_pass) 「탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고 전할게.」 (조건 `fears_captain`; 기만(매력) DC 12 성공) → [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed) · `data/dialogues/bandit_toll.json:22`
- 대화 [bandit_toll/flee](../04_Dialogue_Database/bandit_toll.md#node-flee) 「탑 위 두목한테 맞는 게 무섭지? 두목은 저 위에 있고, 우리는 여기 있어.」 (조건 `fears_captain`; 위협(매력) DC 12 성공) → [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed) · `data/dialogues/bandit_toll.json:23`
- 대화 [bandit_toll/paid](../04_Dialogue_Database/bandit_toll.md#node-paid) 「자, 받아. (금화 40닢)」 (금화 40 지불) → [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed) · `data/dialogues/bandit_toll.json:24`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 -40
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, seat, side, solo, talk, x_erase, x_rite, x_walk

### seer

일지 글: 점쟁이가 통행세 자루에 손을 댄다. 산적들은 모른다. 한패가 아닌 모양이다.

영어: The fortune-teller has a hand in the toll sack, and the bandits don't know. She can't be one of theirs.

조건: 대화 태그 `tis_not_bandit`

- 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) → [`tis_not_bandit`](../10_World_State_and_Flags/flags_stuv.md#tis_not_bandit) · `data/dialogues/recruit_tis.json:116`

### tis

일지 글: 점쟁이 티스가 동행한다.

영어: Tis the seer travels with us.

조건: 깃발 `tis_recruited`

- 대화 [recruit_tis_camp/join](../04_Dialogue_Database/recruit_tis_camp.md#node-join) 「그 솥, 다 저으면 같이 가자.」 → [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) · `data/dialogues/recruit_tis_camp.json:71`
- 대화 [tis_road/join](../04_Dialogue_Database/tis_road.md#node-join) 「그냥 '같이 가자' 하면 돼.」 (조건 [마음이 기욺(호감 +2 이상): tis]) → [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) · `data/dialogues/tis_road.json:35`
- 대화 [tis_road/join_price](../04_Dialogue_Database/tis_road.md#node-join_price) 「값은 나중에 정하자. 가자.」 (조건 [마음이 기욺(호감 +2 이상): tis]) → [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) · `data/dialogues/tis_road.json:36`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 영입: 티스 마르로우
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk

### tis_fled

일지 글: 티스는 다리 밑으로 사라졌다.

영어: Tis vanished under the bridge.

조건: 깃발 `tis_fled_toll`

- 대화 [recruit_tis/coerced](../04_Dialogue_Database/recruit_tis.md#node-coerced) 「우리랑 가. 싫으면 지금 여기서 크게 말할게.」 (위협(매력) DC 12 성공) → [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll) · `data/dialogues/recruit_tis.json:363`
- 대화 [recruit_tis/exposed](../04_Dialogue_Database/recruit_tis.md#node-exposed) 「(산적들에게) 어이, 너희 점쟁이가 자루에 손을 대는데.」 → [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll) · `data/dialogues/recruit_tis.json:451`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 관계(본 일의 표식): 잔혹(`cruelty`)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, x_erase, x_rite, x_walk

### bluff

일지 글: 두목이 보냈다고 둘러댔다. 감시탑에 있는 진짜 두목에게는 통하지 않을 것이다.

영어: We said the captain sent us. That won't work on the real captain, up at the tower.

조건: 깃발 `tower_bluff`

- 대화 [bandit_toll/scared_pass](../04_Dialogue_Database/bandit_toll.md#node-scared_pass) 「탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고 전할게.」 (조건 `fears_captain`; 기만(매력) DC 12 성공) → [`tower_bluff`](../10_World_State_and_Flags/flags_stuv.md#tower_bluff) · `data/dialogues/bandit_toll.json:22`
- 시뮬레이션에서 켜짐: min, side

### toll_cleared

일지 글: 통행소의 산적을 쓰러뜨렸다.

영어: Defeated the toll bandits.

조건: 구역 정리 `toll`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 다리 통행소 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:toll` · `data/maps/ashbrook_vale.json:1457`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치

### tower_dismissed

일지 글: 탑의 산적은 옛 수비대였다. 스무 해 만에 해산을 명하자 자리를 떴다.

영어: The bandits in the tower were the old garrison. Twenty years late, we gave them the order to stand down, and they went.

조건: 깃발 `tower_stood_down`

- 대화 [tower_captain/stand_down](../04_Dialogue_Database/tower_captain.md#node-stand_down) 「종이 울리면 문을 열어라.」 (조건 (`captain_was_guard` 또는 [직업: bard] 또는 [배경: soldier])) → [`tower_stood_down`](../10_World_State_and_Flags/flags_stuv.md#tower_stood_down) · `data/dialogues/tower_captain.json:39`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 아이템 얻음: 롱소드 +1 ×1
- 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

### tower_paid

일지 글: 탑의 두목에게 밀린 봉급을 채워 주었다.

영어: Made up the captain's back pay.

조건: 깃발 `tower_paid_off`

- 대화 [tower_captain/paid](../04_Dialogue_Database/tower_captain.md#node-paid) 「(금화 60닢을 내려놓는다) 이걸로 끝내요.」 (금화 60 지불) → [`tower_paid_off`](../10_World_State_and_Flags/flags_stuv.md#tower_paid_off) · `data/dialogues/tower_captain.json:40`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용); 금화 -60

### tower_ran

일지 글: 탑의 산적들이 북쪽 비탈로 물러났다.

영어: The tower bandits withdrew down the northern slope.

조건: 깃발 `tower_driven_off`

- 대화 [tower_captain/leave_cold](../04_Dialogue_Database/tower_captain.md#node-leave_cold) 「부하가 둘 남았네. 셈해 봐.」 (위협(매력) DC 15 성공) → [`tower_driven_off`](../10_World_State_and_Flags/flags_stuv.md#tower_driven_off) · `data/dialogues/tower_captain.json:41`

### tower — 완료

일지 글: 감시탑 고원의 산적 두목을 처리했다.

영어: Dealt with the bandit captain on the tower plateau.

조건: 구역 정리 `tower`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 무너진 감시탑 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:tower` · `data/maps/ashbrook_vale.json:1426`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`tis_at_march`](../10_World_State_and_Flags/flags_stuv.md#tis_at_march) | `tis_fled_toll`, `tis_not_bandit` |
| [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll) | `tis_not_bandit` |
| [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) | `tis_fled_toll`, `tis_not_bandit` |

## 결과가 바꾸는 것

**`bandit_toll_passed`** (단계 passed)

- 대화 [bandit_toll](../04_Dialogue_Database/bandit_toll.md) — 시작 노드 갈림(settled)

**`tis_not_bandit`** (단계 seer)

- 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) 선택지 2 — 선택지 조건

**`tis_recruited`** (단계 tis)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)
- 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 시작
- 에필로그 `tis` — 에필로그 묶음 tis

**`tis_fled_toll`** (단계 tis_fled)

- 대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(ahead)(꺼져 있어야 함)
- 대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(stranger)(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)

**`tower_bluff`** (단계 bluff)

- 대화 [tower_captain/greet](../04_Dialogue_Database/tower_captain.md#node-greet) 선택지 1 — 선택지 조건

**`tower_stood_down`** (단계 tower_dismissed)

- 에필로그 `regions/seventh_post` — 에필로그 장면
- 사건 장부 `d_tower_stood_down` — 사건 장부

**`tower_paid_off`** (단계 tower_paid)

- 사건 장부 `d_tower_paid_off` — 사건 장부

**`tower_driven_off`** (단계 tower_ran)

- 사건 장부 `d_tower_driven_off` — 사건 장부

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [마지막 인사](../05_Quest_Database/cq_tis.md) | `tis_recruited` — 퀘스트 시작 |
