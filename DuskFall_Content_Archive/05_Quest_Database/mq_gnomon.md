# 해시계탑 (mq_gnomon)

> 칼레단 한가운데의 해시계탑. 꼭대기에서 베스페론이 마지막 해넘이를 기다린다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Gnomon |
| 영어 설명 | The Gnomon at the heart of Calledan. At its top, Vesperon waits for the last sunset. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md), [베스페론](../03_NPC_Database/vesperon.md) |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md), [해시계탑](../02_World_and_Maps/gnomon.md) |
| 끝나는 단계 | `end_free`, `end_shatter`, `end_player`, `end_king`, `end_rewrite`, `end_away` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:333` |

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
  Q(["퀘스트 시작<br/>해시계탑"])
  p1["대화 calledan_threshold/cross<br/>넘는다. 저녁 들판에는 다시 못 온다."]:::src
  s_square["칼레단 광장의 세 무리 가운데 누구와도 손잡지 않았다. 해시계…"]
  p2["대화 calledan_factions/osrel<br/>이세른, 저 마법사들 중에 오스렐이 있어요?…"]:::src
  p3["대화 calledan_factions/alone<br/>어느 쪽 편도 안 들어요. 다들 비켜요."]:::src
  s_ashcloak["재망토와 함께 해시계탑 정문으로 간다."]
  p4["대화 calledan_factions/ashcloak<br/>(마로크에게) 약속대로 왔어요. 우리가 설 …"]:::src
  p5["대화 calledan_factions/ashcloak_cut<br/>(마로크에게) 약속대로 왔어요. 카스가 지키…"]:::src
  p6["대화 calledan_factions/ashcloak_heir<br/>(재망토 부관들에게) 단장이 한 약속은 아직…"]:::src
  s_house["저녁의 집과 함께 해시계탑 정문으로 간다."]
  p7["대화 calledan_factions/house<br/>(세레이에게) 원장님, 저 문 좀 열어 주시…"]:::src
  p8["대화 calledan_factions/house_seized<br/>(수사들에게) 이 집이 누구 말을 듣는지 잊…"]:::src
  p9["대화 calledan_factions/house_heir<br/>(오렐 수사에게) 원장님 열쇠, 당신이 갖고…"]:::src
  s_calmed["이세른과 오스렐이 마법사들을 멈췄다."]
  s_lamp["점등인이 등을 내려놓았다. '마지막 하나는 켜지 못했다.'"]
  p10["점등인 카일렌 모르<br/>대화 gnomon_gate/lamp_down<br/>카일렌 모르. 궁정 점등관. 해 질 녘마다 …<br/>판정 설득(매력) DC 20 성공"]:::src
  s_spare["동료 하나가 닻의 빈자리에 서서 시간을 벌어 주었다. 우리는 …"]
  p11["베스페론<br/>대화 spare_anchor/iren<br/> 이렌  이렌. 저 빛 속에 서 줘요."]:::src
  p12["베스페론<br/>대화 spare_anchor/isern<br/> 이세른  이세른. 저 자리를 맡아 줘요."]:::src
  s_no_spare["닻의 빈자리에 아무도 내주지 않았다. 꼭대기에서 베스페론이 먼…"]
  p13["베스페론<br/>대화 spare_anchor/none<br/>하나도 안 줘. 다들 뛰어!"]:::src
  s_yielded["베스페론이 손을 내렸다. 그리고 이름을 읽기 시작했다."]
  p14["베스페론<br/>대화 vesperon_last/yield<br/>(그의 손이 내려오기를 기다린다)"]:::src
  s_ash["손을 폈다. 낙인이 재가 되어 떨어졌다. 베스페론의 손은 해에…"]
  p15["베스페론<br/>대화 vesperon_last/q3_ash<br/>(손을 펴 보인다) 당신이 내민 손, 세 번…"]:::src
  s_fell["베스페론과 싸웠다."]
  p16["베스페론<br/>대화 vesperon_last/fight<br/>더 들을 말 없어. (칼을 뽑는다)"]:::src
  p17["베스페론<br/>대화 vesperon_last/shaken<br/>(왜 끝나야 하는지, 그 답만 닿았다. 칼을…<br/>판정 설득(매력) DC 20 실패"]:::src
  p18["해시계탑의 베스페론( vesperon )<br/> vesperon  죽음(death_flag…"]:::src
  p19["해시계탑 물체·장치  mirror_a <br/>장치 작동(top_mirrors 4개 모두)"]:::src
  m_act3_vesperon_fell["그 밖의 3곳"]:::src
  s_sided["베스페론의 편에 섰다."]
  p20["베스페론<br/>대화 vesperon_last/sided<br/>당신을 도울게요. 같이 멈춰요, 영영."]:::src
  s_claimed["왕이 아니라 우리가 해를 잡겠다고 했다. 그는 물러섰다."]
  p21["베스페론<br/>대화 vesperon_last/claim<br/>그 손 내려요. 심지는 내 손에 있어요. 해…"]:::src
  s_end_free(["완료<br/>마지막 종. 해가 졌다."]):::done
  p22["대화 last_bell/free_fell<br/>(해가 지게 둔다)"]:::src
  p23["대화 last_bell/free_yielded<br/>(해가 지게 둔다. 늙은 왕이 이름을 읽는다…"]:::src
  s_end_shatter(["완료<br/>마지막 종. 바늘이 부러졌다."]):::done
  p24["대화 last_bell/shatter<br/>(해시계 바늘을 부순다. 해를 붙든 것이 한…"]:::src
  s_end_player(["완료<br/>마지막 종. 낙인이 있는 손이 해를 쥐었다."]):::done
  p25["대화 last_bell/player<br/>(해를 잡는다)"]:::src
  s_end_king(["완료<br/>마지막 종. 해가 멈췄다. 영원히."]):::done
  p26["대화 last_bell/vesperon<br/>(왕과 함께 당긴다)"]:::src
  s_end_rewrite(["완료<br/>마지막 종. 저녁 하나."]):::done
  p27["대화 last_bell/rewritten<br/>(이세른의 계산대로, 지는 해를 브루나에게 …"]:::src
  s_end_away(["완료<br/>마지막 종은 등 뒤에서 울렸다."]):::done
  p28["대화 gnomon_threshold/away<br/>(돌아선다. 해는 남의 손에 맡기고, 여기서…"]:::src
  z1["이어지는 퀘스트<br/>재 망토"]:::next
  z2["이어지는 퀘스트<br/>저녁의 집"]:::next
  z3["이어지는 퀘스트<br/>반해 낙인"]:::next
  z4["이어지는 퀘스트<br/>정원의 노인"]:::next
  z5["이어지는 퀘스트<br/>입장료"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p16
  Q -.-> p17
  Q -.-> p18
  Q -.-> p19
  Q -.-> p2
  Q -.-> p20
  Q -.-> p21
  Q -.-> p28
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  m_act3_vesperon_fell --> s_fell
  p1 --> Q
  p10 --> s_lamp
  p11 --> s_spare
  p12 --> s_spare
  p13 --> s_no_spare
  p14 --> s_yielded
  p15 --> s_ash
  p16 --> s_fell
  p17 --> s_fell
  p18 --> s_fell
  p19 --> s_fell
  p2 --> s_calmed
  p2 --> s_square
  p20 --> s_sided
  p21 --> s_claimed
  p22 --> s_end_free
  p23 --> s_end_free
  p24 --> s_end_shatter
  p25 --> s_end_player
  p26 --> s_end_king
  p27 --> s_end_rewrite
  p28 --> s_end_away
  p3 --> s_square
  p4 --> s_ashcloak
  p5 --> s_ashcloak
  p6 --> s_ashcloak
  p7 --> s_house
  p8 --> s_house
  p9 --> s_house
  s_ashcloak ==> z1
  s_claimed -. "act3_claimed_seat" .-> p22
  s_claimed -. "act3_claimed_seat" .-> p23
  s_claimed -. "act3_claimed_seat" .-> p24
  s_claimed -. "act3_claimed_seat" .-> p25
  s_claimed -. "act3_claimed_seat" .-> p26
  s_claimed -. "act3_claimed_seat" .-> p27
  s_end_away ==> z3
  s_end_away ==> z4
  s_end_away ==> z5
  s_end_free ==> z3
  s_end_king ==> z3
  s_end_player ==> z3
  s_end_rewrite ==> z3
  s_end_shatter ==> z3
  s_fell -. "act3_vesperon_fell" .-> p22
  s_fell -. "act3_vesperon_fell" .-> p23
  s_fell -. "act3_vesperon_fell" .-> p24
  s_fell -. "act3_vesperon_fell" .-> p25
  s_fell -. "act3_vesperon_fell" .-> p26
  s_fell -. "act3_vesperon_fell" .-> p27
  s_house ==> z1
  s_house ==> z2
  s_sided -. "act3_sided_with_vesperon" .-> p22
  s_sided -. "act3_sided_with_vesperon" .-> p23
  s_sided -. "act3_sided_with_vesperon" .-> p24
  s_sided -. "act3_sided_with_vesperon" .-> p25
  s_sided -. "act3_sided_with_vesperon" .-> p26
  s_sided -. "act3_sided_with_vesperon" .-> p27
  s_square ==> z1
  s_yielded -. "act3_vesperon_yielded" .-> p22
  s_yielded -. "act3_vesperon_yielded" .-> p23
  s_yielded -. "act3_vesperon_yielded" .-> p24
  s_yielded -. "act3_vesperon_yielded" .-> p25
  s_yielded -. "act3_vesperon_yielded" .-> p26
  s_yielded -. "act3_vesperon_yielded" .-> p27
```

## 시작 조건

**`act3_started`**

- 대화 [calledan_threshold/cross](../04_Dialogue_Database/calledan_threshold.md#node-cross) 「넘는다. 저녁 들판에는 다시 못 온다.」 (조건 `knows_wick`) · `data/dialogues/calledan_threshold.json:64`

## 단계와 풀이 길

### square

일지 글: 칼레단 광장의 세 무리 가운데 누구와도 손잡지 않았다. 해시계탑 정문으로는 우리끼리 간다.

영어: There are three factions in Calledan's square, and we've sided with none of them. We'll go to the Gnomon's gate by ourselves.

조건: 깃발 `act3_alone`

- 대화 [calledan_factions/osrel](../04_Dialogue_Database/calledan_factions.md#node-osrel) 「이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게 해요.」 (조건 [동행: isern] 그리고 `isern_memory_restored` 그리고 꺼짐(`dead_osrel`)) → [`act3_alone`](../10_World_State_and_Flags/flags_abc.md#act3_alone) · `data/dialogues/calledan_factions.json:140`
- 대화 [calledan_factions/alone](../04_Dialogue_Database/calledan_factions.md#node-alone) 「어느 쪽 편도 안 들어요. 다들 비켜요.」 → [`act3_alone`](../10_World_State_and_Flags/flags_abc.md#act3_alone) · `data/dialogues/calledan_factions.json:186`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk

### ashcloak

일지 글: 재망토와 함께 해시계탑 정문으로 간다.

영어: We go to the Gnomon's gate with the Ashcloaks.

조건: 깃발 `act3_with_ashcloak`

- 대화 [calledan_factions/ashcloak](../04_Dialogue_Database/calledan_factions.md#node-ashcloak) 「(마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요?」 (조건 `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`seventh_anchor_cut`)) → [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) · `data/dialogues/calledan_factions.json:116`
- 대화 [calledan_factions/ashcloak_cut](../04_Dialogue_Database/calledan_factions.md#node-ashcloak_cut) 「(마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요.」 (조건 `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 `seventh_anchor_cut`) → [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) · `data/dialogues/calledan_factions.json:117`
- 대화 [calledan_factions/ashcloak_heir](../04_Dialogue_Database/calledan_factions.md#node-ashcloak_heir) 「(재망토 부관들에게) 단장이 한 약속은 아직 살아 있어요?」 (조건 `ashcloak_allied` 그리고 `dead_marok`) → [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) · `data/dialogues/calledan_factions.json:158`
- 시뮬레이션에서 켜짐: x_walk

### house

일지 글: 저녁의 집과 함께 해시계탑 정문으로 간다.

영어: We go to the Gnomon's gate with the House.

조건: 깃발 `act3_with_house`

- 대화 [calledan_factions/house](../04_Dialogue_Database/calledan_factions.md#node-house) 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」 (조건 `house_protected` 그리고 꺼짐(`dead_serei`)) → [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · `data/dialogues/calledan_factions.json:118`
- 대화 [calledan_factions/house_seized](../04_Dialogue_Database/calledan_factions.md#node-house_seized) 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」 (조건 `house_seized`) → [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · `data/dialogues/calledan_factions.json:126`
- 대화 [calledan_factions/house_heir](../04_Dialogue_Database/calledan_factions.md#node-house_heir) 「(오렐 수사에게) 원장님 열쇠, 당신이 갖고 있죠. 문을 열어요.」 (조건 `house_protected` 그리고 `dead_serei` 그리고 꺼짐(`dead_orel`)) → [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · `data/dialogues/calledan_factions.json:172`
- 시뮬레이션에서 켜짐: x_erase, x_rite

### calmed

일지 글: 이세른과 오스렐이 마법사들을 멈췄다.

영어: Isern and Osrel stopped the mages.

조건: 깃발 `observatory_calmed`

- 대화 [calledan_factions/osrel](../04_Dialogue_Database/calledan_factions.md#node-osrel) 「이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게 해요.」 (조건 [동행: isern] 그리고 `isern_memory_restored` 그리고 꺼짐(`dead_osrel`)) → [`observatory_calmed`](../10_World_State_and_Flags/flags_opqr.md#observatory_calmed) · `data/dialogues/calledan_factions.json:144`

### lamp

일지 글: 점등인이 등을 내려놓았다. '마지막 하나는 켜지 못했다.'

영어: The Lamplighter set down his lamp. 'I never lit the last one.'

조건: 깃발 `lamplighter_yielded`

- 대화 [gnomon_gate/lamp_down](../04_Dialogue_Database/gnomon_gate.md#node-lamp_down) 「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 사람. 그게 당신이죠.」 (설득(매력) DC 20 성공) → [`lamplighter_yielded`](../10_World_State_and_Flags/flags_klmn.md#lamplighter_yielded) · `data/dialogues/gnomon_gate.json:124`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +800(맵별 배율 적용)
- 시뮬레이션에서 켜짐: black, king, leave, min, seat, side, solo, talk, x_rite, x_walk

### spare

일지 글: 동료 하나가 닻의 빈자리에 서서 시간을 벌어 주었다. 우리는 꼭대기로 간다.

영어: One of our own stepped into the empty anchor's place, and bought us time. We're going up to the top.

조건: 깃발 `anchors_given`

- 대화 [spare_anchor/iren](../04_Dialogue_Database/spare_anchor.md#node-iren) 「[이렌] 이렌. 저 빛 속에 서 줘요.」 (조건 [동행: iren]) → [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given) · `data/dialogues/spare_anchor.json:73`
- 대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) 「[이세른] 이세른. 저 자리를 맡아 줘요.」 (조건 [동행: isern]) → [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given) · `data/dialogues/spare_anchor.json:96`
- 시뮬레이션에서 켜짐: x_rite, x_walk

### no_spare

일지 글: 닻의 빈자리에 아무도 내주지 않았다. 꼭대기에서 베스페론이 먼저 해를 붙잡기 시작했다.

영어: We gave no one to the empty anchor. At the top, Vesperon has already begun to take hold of the sun.

조건: 깃발 `anchors_left`

- 대화 [spare_anchor/none](../04_Dialogue_Database/spare_anchor.md#node-none) 「하나도 안 줘. 다들 뛰어!」 → [`anchors_left`](../10_World_State_and_Flags/flags_abc.md#anchors_left) · `data/dialogues/spare_anchor.json:115`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase

### yielded

일지 글: 베스페론이 손을 내렸다. 그리고 이름을 읽기 시작했다.

영어: Vesperon lowered his hands. And began to read the names.

조건: 깃발 `act3_vesperon_yielded`

- 대화 [vesperon_last/yield](../04_Dialogue_Database/vesperon_last.md#node-yield) 「(그의 손이 내려오기를 기다린다)」 (조건 `vesperon_heard_out` 그리고 `torvan_daughter_woken` 그리고 `lg_verdict` 그리고 `lg_verdict_sealed` 그리고 꺼짐(`lg_sold`) 그리고 `mark_refused_1` 그리고 `mark_refused_2` 그리고 `mark_refused_3` 그리고 (`king_q1` 또는 `king_q2`) 그리고 (`king_q2` 또는 `king_q3`) 그리고 (`king_q1` 또는 `king_q3`)) → [`act3_vesperon_yielded`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_yielded) · `data/dialogues/vesperon_last.json:116`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +2000(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, solo, talk

### ash

일지 글: 손을 폈다. 낙인이 재가 되어 떨어졌다. 베스페론의 손은 해에 닿지 않았다.

영어: The hand opened. The mark fell away as ash, and Vesperon's reach fell short of the sun.

조건: 깃발 `mark_ash_fallen`

- 대화 [vesperon_last/q3_ash](../04_Dialogue_Database/vesperon_last.md#node-q3_ash) 「(손을 펴 보인다) 당신이 내민 손, 세 번 다 뿌리쳤어요. 이 손은 한 번도 당신 것이었던 적이 없어요.」 (조건 `vesperon_heard_out` 그리고 `torvan_daughter_woken` 그리고 `lg_verdict` 그리고 `lg_verdict_sealed` 그리고 꺼짐(`lg_sold`) 그리고 `mark_refused_1` 그리고 `mark_refused_2` 그리고 `mark_refused_3`) → [`mark_ash_fallen`](../10_World_State_and_Flags/flags_klmn.md#mark_ash_fallen) · `data/dialogues/vesperon_last.json:173`

### fell

일지 글: 베스페론과 싸웠다.

영어: We fought Vesperon.

조건: 깃발 `act3_vesperon_fell`

- 대화 [vesperon_last/fight](../04_Dialogue_Database/vesperon_last.md#node-fight) 「더 들을 말 없어. (칼을 뽑는다)」 (그 인물(대화 상대)이 쓰러지거나 물러나면) → [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) · `data/dialogues/vesperon_last.json:153`
- 대화 [vesperon_last/shaken](../04_Dialogue_Database/vesperon_last.md#node-shaken) 「(왜 끝나야 하는지, 그 답만 닿았다. 칼을 뽑는다)」 (조건 `vesperon_heard_out` 그리고 `torvan_daughter_woken` 그리고 `king_q1` 그리고 꺼짐(`king_q2`) 그리고 꺼짐(`king_q3`); 설득(매력) DC 20 실패; 설득(매력) DC 20 실패; 그 인물(대화 상대)이 쓰러지거나 물러나면) → [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) · `data/dialogues/vesperon_last.json:177`
- [해시계탑](../02_World_and_Maps/gnomon.md)의 [베스페론](../03_NPC_Database/vesperon.md)(`vesperon`) (`vesperon` 죽음(death_flags)) → [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) · `data/maps/gnomon.json:1245`
- [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_a` (조건 `vesperon_fight`; 장치 작동(top_mirrors 4개 모두)) → [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) · `data/maps/gnomon.json:1105`
- [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_b` (조건 `vesperon_fight`; 장치 작동(top_mirrors 4개 모두)) → [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) · `data/maps/gnomon.json:1129`
- [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_c` (조건 `vesperon_fight`; 장치 작동(top_mirrors 4개 모두)) → [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) · `data/maps/gnomon.json:1153`
- [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_d` (조건 `vesperon_fight`; 장치 작동(top_mirrors 4개 모두)) → [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) · `data/maps/gnomon.json:1177`
- 시뮬레이션에서 켜짐: dead, fight, leave, min_fight, side_fight

### sided

일지 글: 베스페론의 편에 섰다.

영어: We stood with Vesperon.

조건: 깃발 `act3_sided_with_vesperon`

- 대화 [vesperon_last/sided](../04_Dialogue_Database/vesperon_last.md#node-sided) 「당신을 도울게요. 같이 멈춰요, 영영.」 → [`act3_sided_with_vesperon`](../10_World_State_and_Flags/flags_abc.md#act3_sided_with_vesperon) · `data/dialogues/vesperon_last.json:134`
- 시뮬레이션에서 켜짐: king, min, side, x_rite

### claimed

일지 글: 왕이 아니라 우리가 해를 잡겠다고 했다. 그는 물러섰다.

영어: We said the sun was ours to catch, not the King's. He stepped back.

조건: 깃발 `act3_claimed_seat`

- 대화 [vesperon_last/claim](../04_Dialogue_Database/vesperon_last.md#node-claim) 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」 (조건 `knows_wick` 그리고 `mark_spread_3`) → [`act3_claimed_seat`](../10_World_State_and_Flags/flags_abc.md#act3_claimed_seat) · `data/dialogues/vesperon_last.json:141`
- 시뮬레이션에서 켜짐: black, seat, x_erase

### end_free — 완료

일지 글: 마지막 종. 해가 졌다.

영어: The last bell. The sun set.

조건: 깃발 `act3_sun_set_free`

- 대화 [last_bell/free_fell](../04_Dialogue_Database/last_bell.md#node-free_fell) 「(해가 지게 둔다)」 (조건 `act3_vesperon_fell`) → [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free) · `data/dialogues/last_bell.json:106`
- 대화 [last_bell/free_yielded](../04_Dialogue_Database/last_bell.md#node-free_yielded) 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」 (조건 `act3_vesperon_yielded`) → [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free) · `data/dialogues/last_bell.json:124`
- 시뮬레이션에서 켜짐: alt, dead, fight, min_fight, side_fight, solo, talk

### end_shatter — 완료

일지 글: 마지막 종. 바늘이 부러졌다.

영어: The last bell. The needle broke.

조건: 깃발 `act3_gnomon_shattered`

- 대화 [last_bell/shatter](../04_Dialogue_Database/last_bell.md#node-shatter) 「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록)」 → [`act3_gnomon_shattered`](../10_World_State_and_Flags/flags_abc.md#act3_gnomon_shattered) · `data/dialogues/last_bell.json:243`
- 시뮬레이션에서 켜짐: leave, min, side

### end_player — 완료

일지 글: 마지막 종. 낙인이 있는 손이 해를 쥐었다.

영어: The last bell. The marked hand closed on the sun.

조건: 깃발 `act3_player_caught_sun`

- 대화 [last_bell/player](../04_Dialogue_Database/last_bell.md#node-player) 「(해를 잡는다)」 (조건 `act3_claimed_seat` 그리고 `mark_spread_3`) → [`act3_player_caught_sun`](../10_World_State_and_Flags/flags_abc.md#act3_player_caught_sun) · `data/dialogues/last_bell.json:142`
- 시뮬레이션에서 켜짐: black, seat, x_erase

### end_king — 완료

일지 글: 마지막 종. 해가 멈췄다. 영원히.

영어: The last bell. The sun stopped. Forever.

조건: 깃발 `act3_vesperon_caught_sun`

- 대화 [last_bell/vesperon](../04_Dialogue_Database/last_bell.md#node-vesperon) 「(왕과 함께 당긴다)」 (조건 `act3_sided_with_vesperon`) → [`act3_vesperon_caught_sun`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_caught_sun) · `data/dialogues/last_bell.json:207`
- 시뮬레이션에서 켜짐: king

### end_rewrite — 완료

일지 글: 마지막 종. 저녁 하나.

영어: The last bell. One evening.

조건: 깃발 `act3_rite_rewritten`

- 대화 [last_bell/rewritten](../04_Dialogue_Database/last_bell.md#node-rewritten) 「(이세른의 계산대로, 지는 해를 브루나에게 보낸다)」 (조건 `bruna_mantle_taken` 그리고 `isern_reversed_calc`) → [`act3_rite_rewritten`](../10_World_State_and_Flags/flags_abc.md#act3_rite_rewritten) · `data/dialogues/last_bell.json:225`
- 시뮬레이션에서 켜짐: x_rite

### end_away — 완료

일지 글: 마지막 종은 등 뒤에서 울렸다.

영어: The last bell tolled behind us.

조건: 깃발 `act3_walked_away`

- 대화 [gnomon_threshold/away](../04_Dialogue_Database/gnomon_threshold.md#node-away) 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 → [`act3_walked_away`](../10_World_State_and_Flags/flags_abc.md#act3_walked_away) · `data/dialogues/gnomon_threshold.json:65`
- 시뮬레이션에서 켜짐: x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given) | `anchors_left` |
| [`anchors_left`](../10_World_State_and_Flags/flags_abc.md#anchors_left) | `anchors_given` |
| [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel) | `observatory_calmed` |
| [`gnomon_climbed`](../10_World_State_and_Flags/flags_ghij.md#gnomon_climbed) | `act3_walked_away` |
| [`lg_sold`](../10_World_State_and_Flags/flags_klmn.md#lg_sold) | `act3_vesperon_yielded`, `mark_ash_fallen` |

## 결과가 바꾸는 것

**`act3_alone`** (단계 square)

- 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood1` — 빛과 색이 바뀜
- 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 end_alone (완료)

**`act3_with_ashcloak`** (단계 ashcloak)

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
- 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 together (완료)

**`act3_with_house`** (단계 house)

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
- 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 end_house (완료)
- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 door (완료)

**`observatory_calmed`** (단계 calmed)

- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 황혼 물든 마법사(`obs_mage_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md)(`calm_mage_0`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md)(`calm_mage_1`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md)(`calm_mage_2`) — 인물·적 등장 조건

**`anchors_given`** (단계 spare)

- 대화 [spare_anchor](../04_Dialogue_Database/spare_anchor.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- [해시계탑](../02_World_and_Maps/gnomon.md) 장면 인물 `spare_beam` — 굳은 사람·장면 인물 등장 조건

**`anchors_left`** (단계 no_spare)

- 대화 [spare_anchor](../04_Dialogue_Database/spare_anchor.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 6 — 선택지 조건

**`act3_vesperon_yielded`** (단계 yielded)

- 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건
- 대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건
- 대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건
- 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)
- 에필로그 `world/names_read` — 에필로그 장면
- 종 `bell_7` — 종이 울리는 조건

**`mark_ash_fallen`** (단계 ash)

- 에필로그 `last/ash` — 에필로그 장면

**`act3_vesperon_fell`** (단계 fell)

- 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건
- 대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건
- 대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건
- 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_a` — 장치 작동 무리 진정 조건
- [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_b` — 장치 작동 무리 진정 조건
- [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_c` — 장치 작동 무리 진정 조건
- [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_d` — 장치 작동 무리 진정 조건
- 컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)
- 종 `bell_7` — 종이 울리는 조건

**`act3_sided_with_vesperon`** (단계 sided)

- 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건
- 대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건
- 대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건
- 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)
- 종 `bell_7` — 종이 울리는 조건

**`act3_claimed_seat`** (단계 claimed)

- 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건
- 대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건
- 대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건
- 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [sayra_last](../04_Dialogue_Database/sayra_last.md) — 이어지는 장면 조건
- 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)
- 종 `bell_7` — 종이 울리는 조건

**`act3_sun_set_free`** (단계 end_free)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 free (완료)
- 에필로그 `world/names_read` — 에필로그 장면
- 에필로그 `world/sunset` — 에필로그 장면
- 에필로그 `regions/gate_village` — 에필로그 장면
- 에필로그 `regions/sanctuary` — 에필로그 장면
- 에필로그 `regions/greyears_wake` — 에필로그 장면
- 에필로그 `regions/den_pup` — 에필로그 장면
- 에필로그 `regions/ashcloaks` — 에필로그 장면
- 에필로그 `byroads/grushak_home` — 에필로그 장면
- 에필로그 `byroads/mio_bell` — 에필로그 장면
- 에필로그 `byroads/db_bell` — 에필로그 장면
- 에필로그 `byroads/nh_dark` — 에필로그 장면
- 에필로그 `byroads/nh_bright` — 에필로그 장면
- 에필로그 `byroads/gw_kids_wake` — 에필로그 장면
- 에필로그 `byroads/gw_kids_worn` — 에필로그 장면
- 에필로그 `byroads/sw_line` — 에필로그 장면
- 에필로그 `byroads/sw_ashore` — 에필로그 장면
- 에필로그 `byroads/cw_receipt` — 에필로그 장면
- 에필로그 `byroads/cw_cold` — 에필로그 장면
- 에필로그 `byroads/ff_ferry` — 에필로그 장면
- 에필로그 `byroads/ff_name` — 에필로그 장면
- 에필로그 `byroads/ff_still` — 에필로그 장면
- 에필로그 `byroads/ff_wings` — 에필로그 장면
- 에필로그 `byroads/gs_sunrise` — 에필로그 장면
- 에필로그 `byroads/gs_empty_seat` — 에필로그 장면
- 에필로그 `byroads/gs_rested` — 에필로그 장면
- 에필로그 `byroads/gs_vote` — 에필로그 장면
- 에필로그 `byroads/nl_supper` — 에필로그 장면
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면

**`act3_gnomon_shattered`** (단계 end_shatter)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 shattered (완료)
- 에필로그 `world/shattered` — 에필로그 장면
- 에필로그 `torvan/torvan_6` — 에필로그 장면

**`act3_player_caught_sun`** (단계 end_player)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 caught (완료)
- 에필로그 `last/full` — 에필로그 장면

**`act3_vesperon_caught_sun`** (단계 end_king)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 king (완료)
- 에필로그 `world/king_god` — 에필로그 장면

**`act3_rite_rewritten`** (단계 end_rewrite)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 rewritten (완료)
- 에필로그 `world/gentle` — 에필로그 장면
- 에필로그 `regions/gate_evening` — 에필로그 장면
- 에필로그 `regions/sanctuary` — 에필로그 장면
- 에필로그 `regions/den_pup` — 에필로그 장면
- 에필로그 `regions/ashcloaks` — 에필로그 장면
- 에필로그 `byroads/grushak_home` — 에필로그 장면
- 에필로그 `byroads/mio_bell` — 에필로그 장면
- 에필로그 `torvan/torvan_3` — 에필로그 장면
- 에필로그 `isern/isern_3` — 에필로그 장면
- 에필로그 `bruna/bruna_1` — 에필로그 장면

**`act3_walked_away`** (단계 end_away)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 away (완료)
- 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 end_away (완료)
- 퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 end_unvisited (완료)
- 에필로그 `world/walked_freed` — 에필로그 장면
- 에필로그 `world/walked` — 에필로그 장면
- 에필로그 `last/walked` — 에필로그 장면
- 종 `bell_7` — 종이 울리는 조건

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [재 망토](../05_Quest_Database/mq_ashcloak.md) | `act3_alone` — 퀘스트 단계 end_alone (완료)<br>`act3_with_ashcloak` — 퀘스트 단계 together (완료)<br>`act3_with_house` — 퀘스트 단계 end_house (완료) |
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | `act3_with_house` — 퀘스트 단계 door (완료) |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `act3_gnomon_shattered` — 퀘스트 단계 shattered (완료)<br>`act3_player_caught_sun` — 퀘스트 단계 caught (완료)<br>`act3_rite_rewritten` — 퀘스트 단계 rewritten (완료)<br>`act3_sun_set_free` — 퀘스트 단계 free (완료)<br>`act3_vesperon_caught_sun` — 퀘스트 단계 king (완료)<br>`act3_walked_away` — 퀘스트 단계 away (완료) |
| [정원의 노인](../05_Quest_Database/mq_dream_garden.md) | `act3_walked_away` — 퀘스트 단계 end_away (완료) |
| [입장료](../05_Quest_Database/cq_orso.md) | `act3_walked_away` — 퀘스트 단계 end_unvisited (완료) |
