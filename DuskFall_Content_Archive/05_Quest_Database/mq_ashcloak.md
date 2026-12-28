# 재 망토 (mq_ashcloak)

> 재로 물들인 망토의 기사들이 낙인을 지닌 자를 사냥한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Ashcloaks |
| 영어 설명 | Knights in ash-dyed cloaks hunt those who bear the mark. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 관련 인물 | [사이라 벨](../03_NPC_Database/sayra.md), [재망토 단장 마로크](../03_NPC_Database/marok.md) |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md), [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 끝나는 단계 | `together`, `end_alone`, `end_house`, `end_marok_dead` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:74` |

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
  Q(["퀘스트 시작<br/>재 망토"])
  p1["사이라 벨<br/>대화 ashcloak_ambush/why<br/>왜 우릴 죽이려는 거예요? 우린 이게 뭔지도…"]:::src
  p2["사이라 벨<br/>대화 ashcloak_ambush/withdraw<br/>활 내려. 다섯으로는 우리 못 막아.<br/>판정 위협(매력) DC 16 성공"]:::src
  p3["사이라 벨<br/>대화 ashcloak_ambush/fight<br/>활 내려. 다섯으로는 우리 못 막아.<br/>판정 위협(매력) DC 16 실패"]:::src
  p4["언덕길 살펴보기 재망토 가방  ashcloak_orders "]:::src
  p5["맵 언덕길<br/>맵 방문"]:::src
  s_ambush["언덕길에서 재망토 기사들이 우리를 막아섰다. 손등의 낙인을 보…"]
  s_truce["부관 사이라 벨과 휴전했다. 경계 안에서 단장 마로크 엘스를 …"]
  p6["사이라 벨<br/>대화 ashcloak_ambush/truce<br/>죽 식기 전에 같이 내려가요.<br/>판정 설득(매력) DC 10 성공"]:::src
  s_fled["재망토 기사들이 물러났다. 끝난 게 아니라고 했다."]
  p7["언덕길의 사이라 벨( sayra )<br/> sayra  물러남(HP 50%)"]:::src
  s_slain["재망토 기사들과 싸웠다. 그들의 상복이 언덕길에 남았다."]
  p8["사이라 벨<br/>대화 ashcloak_ambush/fight<br/>활 내려. 다섯으로는 우리 못 막아.<br/>판정 위협(매력) DC 16 실패"]:::src
  s_forgave["마로크가 사이라의 일을 용서했다. '우리가 늘 먼저 겨눴지.'"]
  p9["재망토 단장 마로크<br/>대화 marok_camp/forgave<br/>사이라가 먼저 겨눴어요. 그래도, 미안해요.<br/>판정 설득(매력) DC 20 성공"]:::src
  s_asked["마로크의 청: 일곱째 관문 탑 꼭대기의 닻을 끊어 달라. 그 …"]
  p10["재망토 단장 마로크<br/>대화 marok_camp/son<br/>일곱째 관문에도 닻이 있어요?"]:::src
  s_allied["재망토와 손잡았다. 마지막 저녁에 칼레단에서 함께 선다."]
  p11["재망토 단장 마로크<br/>대화 marok_camp/truce<br/>사이라가 그랬어요. 경계 안에서 당신을 찾으…"]:::src
  p12["재망토 단장 마로크<br/>대화 marok_camp/allied<br/>언덕길에선 서로 물러섰잖아요. 이번엔 같은 …<br/>판정 설득(매력) DC 17 성공"]:::src
  s_together(["완료<br/>칼레단 광장 — 재망토가 점등인을 붙잡고 우리를 올려 보냈다."]):::done
  p13["대화 calledan_factions/ashcloak<br/>(마로크에게) 약속대로 왔어요. 우리가 설 …"]:::src
  p14["대화 calledan_factions/ashcloak_cut<br/>(마로크에게) 약속대로 왔어요. 카스가 지키…"]:::src
  p15["대화 calledan_factions/ashcloak_heir<br/>(재망토 부관들에게) 단장이 한 약속은 아직…"]:::src
  s_end_alone(["완료<br/>칼레단 광장에서 재망토와 손잡지 않고 우리끼리 갔다."]):::done
  p16["대화 calledan_factions/osrel<br/>이세른, 저 마법사들 중에 오스렐이 있어요?…"]:::src
  p17["대화 calledan_factions/alone<br/>어느 쪽 편도 안 들어요. 다들 비켜요."]:::src
  s_end_house(["완료<br/>칼레단 광장에서 재망토 대신 저녁의 집 편에 섰다."]):::done
  p18["대화 calledan_factions/house<br/>(세레이에게) 원장님, 저 문 좀 열어 주시…"]:::src
  p19["대화 calledan_factions/house_seized<br/>(수사들에게) 이 집이 누구 말을 듣는지 잊…"]:::src
  p20["대화 calledan_factions/house_heir<br/>(오렐 수사에게) 원장님 열쇠, 당신이 갖고…"]:::src
  s_end_marok_dead(["완료<br/>마로크 엘스가 쓰러졌다. 재망토는 단장 없이 남았다."]):::done
  p21["호박 평원의 재망토 단장 마로크( marok )<br/> marok  죽음"]:::src
  p22["왕도 칼레단의 재망토 단장 마로크( marok_square )<br/> marok_square  죽음"]:::src
  z1["이어지는 퀘스트<br/>반해 낙인"]:::next
  z2["이어지는 퀘스트<br/>일곱 닻"]:::next
  z3["이어지는 퀘스트<br/>해시계탑"]:::next
  z4["이어지는 퀘스트<br/>저녁의 집"]:::next
  Q -.-> p10
  Q -.-> p16
  Q -.-> p17
  Q -.-> p18
  Q -.-> p19
  Q -.-> p20
  Q -.-> p21
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q ==> z1
  p1 --> Q
  p1 --> s_ambush
  p10 --> s_asked
  p11 --> s_allied
  p12 --> s_allied
  p13 --> s_together
  p14 --> s_together
  p15 --> s_together
  p16 --> s_end_alone
  p17 --> s_end_alone
  p18 --> s_end_house
  p19 --> s_end_house
  p2 --> Q
  p2 --> s_ambush
  p2 --> s_fled
  p20 --> s_end_house
  p21 --> s_end_marok_dead
  p22 --> s_end_marok_dead
  p3 --> Q
  p3 --> s_ambush
  p4 --> Q
  p4 --> s_ambush
  p5 --> Q
  p6 --> s_truce
  p7 --> s_fled
  p8 --> s_slain
  p9 --> s_forgave
  s_allied -. "ashcloak_allied" .-> p13
  s_allied -. "ashcloak_allied" .-> p14
  s_allied -. "ashcloak_allied" .-> p15
  s_allied -. "ashcloak_allied" .-> p22
  s_asked ==> z2
  s_end_alone ==> z3
  s_end_house ==> z3
  s_end_house ==> z4
  s_end_marok_dead -. "dead_marok" .-> p15
  s_fled -. "ashcloak_fled" .-> p12
  s_slain -. "ashcloak_slain" .-> p9
  s_together ==> z3
  s_truce -. "ashcloak_truce" .-> p11
```

## 시작 조건

**`knows_vesperon_name`**

- 대화 [ashcloak_ambush/why](../04_Dialogue_Database/ashcloak_ambush.md#node-why) 「왜 우릴 죽이려는 거예요? 우린 이게 뭔지도 몰라요.」 · `data/dialogues/ashcloak_ambush.json:72`
- 대화 [ashcloak_ambush/withdraw](../04_Dialogue_Database/ashcloak_ambush.md#node-withdraw) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 성공) · `data/dialogues/ashcloak_ambush.json:254`
- 대화 [ashcloak_ambush/fight](../04_Dialogue_Database/ashcloak_ambush.md#node-fight) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 실패) · `data/dialogues/ashcloak_ambush.json:278`
- [언덕길](../02_World_and_Maps/ember_road.md) 살펴보기 재망토 가방 `ashcloak_orders` (살펴보기 성공) · `data/maps/ember_road.json:822`

**맵 방문 `ember_road`**

- 맵 [언덕길](../02_World_and_Maps/ember_road.md) (맵 방문) · `data/maps/ember_road.json:1`

## 단계와 풀이 길

### ambush

일지 글: 언덕길에서 재망토 기사들이 우리를 막아섰다. 손등의 낙인을 보고 온 사람들이다.

영어: Ashcloak knights blocked us on the hill road. It's the marks on our hands they came for.

조건: 깃발 `knows_vesperon_name`

- 대화 [ashcloak_ambush/why](../04_Dialogue_Database/ashcloak_ambush.md#node-why) 「왜 우릴 죽이려는 거예요? 우린 이게 뭔지도 몰라요.」 → [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) · `data/dialogues/ashcloak_ambush.json:72`
- 대화 [ashcloak_ambush/withdraw](../04_Dialogue_Database/ashcloak_ambush.md#node-withdraw) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 성공) → [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) · `data/dialogues/ashcloak_ambush.json:254`
- 대화 [ashcloak_ambush/fight](../04_Dialogue_Database/ashcloak_ambush.md#node-fight) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 실패) → [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) · `data/dialogues/ashcloak_ambush.json:278`
- [언덕길](../02_World_and_Maps/ember_road.md) 살펴보기 재망토 가방 `ashcloak_orders` (살펴보기 성공) → [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) · `data/maps/ember_road.json:822`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### truce

일지 글: 부관 사이라 벨과 휴전했다. 경계 안에서 단장 마로크 엘스를 찾으라고 한다.

영어: A truce with Lieutenant Sayra Bell. She says to look for Commander Marok Els, inside the border.

조건: 깃발 `ashcloak_truce`

- 대화 [ashcloak_ambush/truce](../04_Dialogue_Database/ashcloak_ambush.md#node-truce) 「죽 식기 전에 같이 내려가요.」 (조건 `kiln_message`; 설득(매력) DC 10 성공) → [`ashcloak_truce`](../10_World_State_and_Flags/flags_abc.md#ashcloak_truce) · `data/dialogues/ashcloak_ambush.json:229`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk

### fled

일지 글: 재망토 기사들이 물러났다. 끝난 게 아니라고 했다.

영어: The Ashcloaks withdrew. They said it isn't over.

조건: 깃발 `ashcloak_fled`

- 대화 [ashcloak_ambush/withdraw](../04_Dialogue_Database/ashcloak_ambush.md#node-withdraw) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 성공) → [`ashcloak_fled`](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled) · `data/dialogues/ashcloak_ambush.json:250`
- [언덕길](../02_World_and_Maps/ember_road.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) (`sayra` 물러남(HP 50%)) → [`ashcloak_fled`](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled) · `data/maps/ember_road.json:571`
- 시뮬레이션에서 켜짐: dead, fight, min_fight, side_fight, x_erase

### slain

일지 글: 재망토 기사들과 싸웠다. 그들의 상복이 언덕길에 남았다.

영어: We fought the Ashcloaks. Their mourning cloaks lie on the hill road.

조건: 깃발 `ashcloak_slain`

- 대화 [ashcloak_ambush/fight](../04_Dialogue_Database/ashcloak_ambush.md#node-fight) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 실패; 그 인물(대화 상대)이 죽으면) → [`ashcloak_slain`](../10_World_State_and_Flags/flags_abc.md#ashcloak_slain) · `data/dialogues/ashcloak_ambush.json:271`

### forgave

일지 글: 마로크가 사이라의 일을 용서했다. '우리가 늘 먼저 겨눴지.'

영어: Marok forgave us for Sayra. 'We always drew first.'

조건: 깃발 `marok_forgave`

- 대화 [marok_camp/forgave](../04_Dialogue_Database/marok_camp.md#node-forgave) 「사이라가 먼저 겨눴어요. 그래도, 미안해요.」 (조건 `ashcloak_slain`; 설득(매력) DC 20 성공) → [`marok_forgave`](../10_World_State_and_Flags/flags_klmn.md#marok_forgave) · `data/dialogues/marok_camp.json:38`

### asked

일지 글: 마로크의 청: 일곱째 관문 탑 꼭대기의 닻을 끊어 달라. 그 닻이 그의 아들 카스다.

영어: Marok's request: cut the anchor at the top of the Seventh Gate tower. The anchor is his son, Kas.

조건: 깃발 `marok_asked_cut`

- 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) 「일곱째 관문에도 닻이 있어요?」 → [`marok_asked_cut`](../10_World_State_and_Flags/flags_klmn.md#marok_asked_cut) · `data/dialogues/marok_camp.json:46`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite

### allied

일지 글: 재망토와 손잡았다. 마지막 저녁에 칼레단에서 함께 선다.

영어: Allied with the Ashcloaks. We'll stand together in Calledan on the last evening.

조건: 깃발 `ashcloak_allied`

- 대화 [marok_camp/truce](../04_Dialogue_Database/marok_camp.md#node-truce) 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 (조건 `ashcloak_truce` 그리고 꺼짐(`ashcloak_allied`)) → [`ashcloak_allied`](../10_World_State_and_Flags/flags_abc.md#ashcloak_allied) · `data/dialogues/marok_camp.json:52`
- 대화 [marok_camp/allied](../04_Dialogue_Database/marok_camp.md#node-allied) 「언덕길에선 서로 물러섰잖아요. 이번엔 같은 쪽에 서요.」 (조건 `ashcloak_fled` 그리고 꺼짐(`ashcloak_allied`); 설득(매력) DC 17 성공) → [`ashcloak_allied`](../10_World_State_and_Flags/flags_abc.md#ashcloak_allied) · `data/dialogues/marok_camp.json:55`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 아이템 얻음: 새벽 조각 ×1
- 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

### together — 완료

일지 글: 칼레단 광장 — 재망토가 점등인을 붙잡고 우리를 올려 보냈다.

영어: The Calledan square — the Ashcloaks held the Lamplighter and sent us up.

조건: 깃발 `act3_with_ashcloak`

- 대화 [calledan_factions/ashcloak](../04_Dialogue_Database/calledan_factions.md#node-ashcloak) 「(마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요?」 (조건 `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`seventh_anchor_cut`)) → [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) · `data/dialogues/calledan_factions.json:116`
- 대화 [calledan_factions/ashcloak_cut](../04_Dialogue_Database/calledan_factions.md#node-ashcloak_cut) 「(마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요.」 (조건 `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 `seventh_anchor_cut`) → [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) · `data/dialogues/calledan_factions.json:117`
- 대화 [calledan_factions/ashcloak_heir](../04_Dialogue_Database/calledan_factions.md#node-ashcloak_heir) 「(재망토 부관들에게) 단장이 한 약속은 아직 살아 있어요?」 (조건 `ashcloak_allied` 그리고 `dead_marok`) → [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) · `data/dialogues/calledan_factions.json:158`
- 시뮬레이션에서 켜짐: x_walk

### end_alone — 완료

일지 글: 칼레단 광장에서 재망토와 손잡지 않고 우리끼리 갔다.

영어: In Calledan's square we went on by ourselves, without the Ashcloaks.

조건: 깃발 `act3_alone`

- 대화 [calledan_factions/osrel](../04_Dialogue_Database/calledan_factions.md#node-osrel) 「이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게 해요.」 (조건 [동행: isern] 그리고 `isern_memory_restored` 그리고 꺼짐(`dead_osrel`)) → [`act3_alone`](../10_World_State_and_Flags/flags_abc.md#act3_alone) · `data/dialogues/calledan_factions.json:140`
- 대화 [calledan_factions/alone](../04_Dialogue_Database/calledan_factions.md#node-alone) 「어느 쪽 편도 안 들어요. 다들 비켜요.」 → [`act3_alone`](../10_World_State_and_Flags/flags_abc.md#act3_alone) · `data/dialogues/calledan_factions.json:186`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk

### end_house — 완료

일지 글: 칼레단 광장에서 재망토 대신 저녁의 집 편에 섰다.

영어: In Calledan's square, we stood with the House rather than the Ashcloaks.

조건: 깃발 `act3_with_house`

- 대화 [calledan_factions/house](../04_Dialogue_Database/calledan_factions.md#node-house) 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」 (조건 `house_protected` 그리고 꺼짐(`dead_serei`)) → [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · `data/dialogues/calledan_factions.json:118`
- 대화 [calledan_factions/house_seized](../04_Dialogue_Database/calledan_factions.md#node-house_seized) 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」 (조건 `house_seized`) → [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · `data/dialogues/calledan_factions.json:126`
- 대화 [calledan_factions/house_heir](../04_Dialogue_Database/calledan_factions.md#node-house_heir) 「(오렐 수사에게) 원장님 열쇠, 당신이 갖고 있죠. 문을 열어요.」 (조건 `house_protected` 그리고 `dead_serei` 그리고 꺼짐(`dead_orel`)) → [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · `data/dialogues/calledan_factions.json:172`
- 시뮬레이션에서 켜짐: x_erase, x_rite

### end_marok_dead — 완료

일지 글: 마로크 엘스가 쓰러졌다. 재망토는 단장 없이 남았다.

영어: Marok Els has fallen. The Ashcloaks are left without a commander.

조건: 깃발 `dead_marok`

- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok`) (`marok` 죽음) → [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok) · `data/maps/amber_fields.json:948`
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) (조건 `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`); `marok_square` 죽음) → [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok) · `data/maps/calledan.json:67`

## 결과가 바꾸는 것

**`knows_vesperon_name`** (단계 ambush)

- 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 5 — 선택지 조건
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 name

**`ashcloak_truce`** (단계 truce)

- 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) — 시작 노드 갈림(settled)
- 대화 [eve_of_border/greet](../04_Dialogue_Database/eve_of_border.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_truce)
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 6 — 선택지 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)(`crater_ally_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)(`crater_ally_1`) — 인물·적 등장 조건
- [숲속 캠프](../02_World_and_Maps/camp.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건
- 사건 장부 `d_ashcloak_truce` — 사건 장부

**`ashcloak_fled`** (단계 fled)

- 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) — 시작 노드 갈림(settled)
- 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) — 구역 진입 대화 조건
- 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 7 — 선택지 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)(`hunt_scout_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)(`hunt_scout_1`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)(`hunt_scout_2`) — 인물·적 등장 조건

**`ashcloak_slain`** (단계 slain)

- 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) — 구역 진입 대화 조건
- 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_slain)
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 1 — 선택지 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_1`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_2`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_3`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_4`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_0`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_1`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_2`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_3`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 사건 장부 `d_ashcloak_slain` — 사건 장부

**`marok_forgave`** (단계 forgave)

- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건

**`marok_asked_cut`** (단계 asked)

- 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 marok

**`ashcloak_allied`** (단계 allied)

- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) — 조건부 대사
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)
- 대화 [marok_camp/anchors](../04_Dialogue_Database/marok_camp.md#node-anchors) — 조건부 대사
- 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) — 조건부 대사
- 대화 [marok_camp/tl_wind](../04_Dialogue_Database/marok_camp.md#node-tl_wind) — 조건부 대사
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)(`crater_ally_0`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)(`crater_ally_1`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건
- 에필로그 `regions/ashcloaks` — 에필로그 장면
- 사건 장부 `d_ashcloak_allied` — 사건 장부

**`act3_with_ashcloak`** (단계 together)

- 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_0.md)(`square_knight_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_1.md)(`square_knight_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md)(`square_knight_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_0`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_1`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_2`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md)(`gate_knight_3`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 ashcloak

**`act3_alone`** (단계 end_alone)

- 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 square

**`act3_with_house`** (단계 end_house)

- 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건
- 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 5 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_0.md)(`square_brother_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md)(`square_brother_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_0.md)(`gate_brother_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_1.md)(`gate_brother_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜
- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 door (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 house

**`dead_marok`** (단계 end_marok_dead)

- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [camp_sayra_act3/spread](../04_Dialogue_Database/camp_sayra_act3.md#node-spread) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 이름의 책 `marok` — 이름의 책에 적힘

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `knows_vesperon_name` — 퀘스트 단계 name |
| [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) | `marok_asked_cut` — 퀘스트 단계 marok |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | `act3_alone` — 퀘스트 단계 square<br>`act3_with_ashcloak` — 퀘스트 단계 ashcloak<br>`act3_with_house` — 퀘스트 단계 house |
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | `act3_with_house` — 퀘스트 단계 door (완료) |
