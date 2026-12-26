# 경로 min_fight: 꼭 지나야 하는 곳만, 싸워서

엔진 통주행 기록(`13_Raw_Data/sim/min_fight.json`)을 그대로 옮겼다. 전투는 적을 바로 쓰러뜨리는 방식으로 넘겼으므로 난이도 시험은 아니다. 캠프에서 인사만 하고 끝난 대화는 뺐다.

| 맵 | 도착 레벨 | 파티 |
|---|---|---|
| [무너진 초소](../../02_World_and_Maps/fallen_watch.md) | 1 | fighter, rogue |
| [잿개울 골짜기](../../02_World_and_Maps/ashbrook_vale.md) | 2 | fighter, rogue, torvan, isern |
| [언덕길](../../02_World_and_Maps/ember_road.md) | 3 | fighter, rogue, torvan, isern |
| [바르탄 영지](../../02_World_and_Maps/vartan_march.md) | 4 | fighter, rogue, torvan, isern |
| [호박 평원](../../02_World_and_Maps/amber_fields.md) | 5 | fighter, rogue, torvan, isern |
| [왕도 칼레단](../../02_World_and_Maps/calledan.md) | 8 | fighter, rogue, torvan, isern |
| [해시계탑](../../02_World_and_Maps/gnomon.md) | 9 | fighter, rogue, torvan, isern |

## 전투

1. 무너진 초소·clearing(고블린 두목 1, 고블린 전사 3)
2. 무너진 초소·절벽 위(고블린 전사 4, 오우거 2)
3. 언덕길·바위 협로(재망토 부관 사이라 1)
4. 바르탄 영지·tithe_gate(영지 경비 1, 오드릭 바르탄 1)
5. 호박 평원·멈춘 축제 행렬(황혼 사냥개 3)
6. 왕도 칼레단·축제 광장(황혼 물든 마법사 3)
7. 왕도 칼레단·해시계탑 정문 광장(늘어진 그림자 4, 점등인 카일렌 모르 1)
8. 해시계탑·hall(호박 망령 4)
9. 해시계탑·gallery(궁정 마법사 3, 왕의 시종 골렘 1)
10. 해시계탑·gnomon_top(베스페론 1)

## 대화와 고를 말


### 무너진 초소

- [goblin_toll](../../04_Dialogue_Database/goblin_toll.md): 7번 「금화 대신 칼을 주지.」
- [recruit_torvan](../../04_Dialogue_Database/recruit_torvan.md): 6번 「여기서 죽을 거면 칼은 두고 죽어. 내가 쓰게.」 [위협(매력) DC 12 성공] ⇒ `torvan_recruited`, `torvan_coerced`
- [recruit_isern](../../04_Dialogue_Database/recruit_isern.md): 2번 「그 셋째 줄, 경고문이 아니라 순찰 기록이에요.」 [역사(지능) DC 14 성공] ⇒ `isern_corrected`, `isern_recruited`

### 캠프

- [dream_garden_1](../../04_Dialogue_Database/dream_garden_1.md): 3번 「내 손에 이거, 당신이 한 거예요?」 → 1번 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 ⇒ `mark_spread_1`, `dream1_seen`

### 언덕길

- [ashcloak_ambush](../../04_Dialogue_Database/ashcloak_ambush.md): 6번 「내려와. 아니면 내가 올라가서 벤다.」 ⇒ `knows_vesperon_name`

### 바르탄 영지

- [tithe_night](../../04_Dialogue_Database/tithe_night.md): 6번 「그 줄 풀어. 두 번 말 안 해.」

### 캠프

- [eve_of_border](../../04_Dialogue_Database/eve_of_border.md): 4번 「(그냥 눈을 감는다)」 ⇒ `act1_seven_truth`, `dream2_seen`

### 바르탄 영지

- [border_threshold](../../04_Dialogue_Database/border_threshold.md): 2번 「넘는다. 남은 일은 여기 두고 간다.」 ⇒ `act2_started`

### 호박 평원

- [lamplighter_bells](../../04_Dialogue_Database/lamplighter_bells.md): 7번 「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까.」 ⇒ `knows_seven_bells`, `knows_wick`
- [calledan_threshold](../../04_Dialogue_Database/calledan_threshold.md): 1번 「넘는다. 저녁 들판에는 다시 못 온다.」 ⇒ `act3_started`

### 왕도 칼레단

- [calledan_arrival](../../04_Dialogue_Database/calledan_arrival.md): 1번 「(거리 서쪽 그늘에서 움직인 것을 눈으로 좇는다)」
- [calledan_factions](../../04_Dialogue_Database/calledan_factions.md): 8번 「어느 쪽 편도 안 들어요. 다들 비켜요.」 → 3번 「(칼자루에 손을 얹고, 막아서는 이들에게 똑바로 걸어간다)」 ⇒ `act3_alone`, `square_blocked`
- [gnomon_gate](../../04_Dialogue_Database/gnomon_gate.md): 10번 「비켜. 안 비키면 베고 지나간다.」

### 캠프

- [dream_garden_4](../../04_Dialogue_Database/dream_garden_4.md): 1번 「이번엔 무슨 선물인데요?」 → 1번 「(손을 잡는다)」 ⇒ `dream4_seen`, `mark_spread_3`

### 해시계탑

- [spare_anchor](../../04_Dialogue_Database/spare_anchor.md): 3번 「하나도 안 줘. 다들 뛰어!」 ⇒ `anchors_left`
- [isern_maren](../../04_Dialogue_Database/isern_maren.md): 1번 「(이세른이 마렌 앞에 선다)」 → 3번 「왕의 제안을 받아들여요.」 ⇒ `maren_met`, `isern_took_heir`
- [gnomon_threshold](../../04_Dialogue_Database/gnomon_threshold.md): 1번 「올라간다. 여기서부터는 끝까지다.」 ⇒ `gnomon_climbed`
- [vesperon_last](../../04_Dialogue_Database/vesperon_last.md): 6번 「더 들을 말 없어. (칼을 뽑는다)」 ⇒ `vesperon_fight`
- [last_bell](../../04_Dialogue_Database/last_bell.md): 1번 「(해가 지게 둔다)」 ⇒ `act3_sun_set_free`, `world_sun_set`

## 결말

에필로그: sunset, mill, torvan_9, isern_7, scar
