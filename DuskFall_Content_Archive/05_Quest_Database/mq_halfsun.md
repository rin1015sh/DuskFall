# 반해 낙인 (mq_halfsun)

> 해가 흔들린 밤, 손등에 지평선에 반쯤 걸린 해 같은 잿빛 낙인이 생겼다. 이게 무엇인지, 어떻게 없애는지 알아내야 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Halfsun Brand |
| 영어 설명 | The night the sky lurched, a grey mark like a half-set sun came up on the back of the hand. We need to learn what it is, and how to be rid of it. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [쓰러진 상인 하몬](../03_NPC_Database/hamon.md), [베스페론](../03_NPC_Database/vesperon.md), [브루나 오스케](../03_NPC_Database/bruna.md), [사이라 벨](../03_NPC_Database/sayra.md), [오렐 수사](../03_NPC_Database/orel.md), [원장 세레이](../03_NPC_Database/serei.md), [재망토 단장 마로크](../03_NPC_Database/marok.md), [올루네](../03_NPC_Database/olune.md), [카스 엘스](../03_NPC_Database/kas.md), [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md), [언덕길](../02_World_and_Maps/ember_road.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md), [호박 평원](../02_World_and_Maps/amber_fields.md), [옛 천문관](../02_World_and_Maps/old_observatory.md), [호박 정원](../02_World_and_Maps/amber_garden.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md), [해시계탑](../02_World_and_Maps/gnomon.md) |
| 끝나는 단계 | `free`, `shattered`, `caught`, `king`, `rewritten`, `away` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:6` |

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
  Q(["퀘스트 시작<br/>반해 낙인"])
  p1["맵 잿개울 골짜기<br/>맵 방문"]:::src
  s_marked["습격당한 행렬의 생존자들 손등에도 같은 낙인이 있다."]
  s_healer_hint["죽어 가던 상인: 잿개울 길가 사당에 사제가 있다."]
  p2["쓰러진 상인 하몬<br/>대화 dying_merchant/wound<br/>정신 차려요. 손 치워 봐요, 상처 좀 볼게…"]:::src
  p3["쓰러진 상인 하몬<br/>대화 dying_merchant/mark<br/>이거 뭐예요? 우리 손등에 있는 거."]:::src
  p4["잿개울 골짜기 살펴보기 마차에 꽂힌 쪽지  hamon_note…"]:::src
  s_dream["꿈속 정원의 노인: '너는 아픈 게 아니라 남겨진 거다.'"]
  p5["베스페론<br/>대화 dream_garden_1/accept<br/>(손을 잡는다) 어떻게 쓰는 건지 알려 주세…"]:::src
  p6["베스페론<br/>대화 dream_garden_1/refuse<br/>(손을 뺀다) 내 것도 아닌 힘은 됐어요."]:::src
  s_handprint["장례 사제 브루나: '저녁 손자국' — 경계 쪽에서 묻어 오는…"]
  p7["브루나 오스케<br/>대화 recruit_bruna/mark<br/>치유사를 찾고 있었어요. 이 손등의 낙인 때…"]:::src
  p8["브루나 오스케<br/>대화 recruit_bruna_camp/mark<br/>치유사를 찾고 있어요. 이 손등의 낙인 때문…"]:::src
  p9["잿개울 골짜기 살펴보기 장례 기록장  shrine_regist…"]:::src
  s_handprint_record["사당의 장례 기록장: 이런 자국은 '저녁 손자국'이라 불린다.…"]
  s_rumor["경계 앞 바르탄 영지의 저녁의 집은 뭐든 고친다고 한다."]
  p10["브루나 오스케<br/>대화 recruit_bruna/who<br/>그럼 누가 고칠 수 있어요?"]:::src
  s_name["재 망토의 기사: 15년 전에도 이 표식이 있었다. 미친 왕 …"]
  p11["사이라 벨<br/>대화 ashcloak_ambush/why<br/>왜 우릴 죽이려는 거예요? 우린 이게 뭔지도…"]:::src
  p12["사이라 벨<br/>대화 ashcloak_ambush/withdraw<br/>활 내려. 다섯으로는 우리 못 막아.<br/>판정 위협(매력) DC 16 성공"]:::src
  p13["사이라 벨<br/>대화 ashcloak_ambush/fight<br/>활 내려. 다섯으로는 우리 못 막아.<br/>판정 위협(매력) DC 16 실패"]:::src
  p14["언덕길 살펴보기 재망토 가방  ashcloak_orders "]:::src
  s_cure["저녁의 집: 경계 안 본원에 가면 낙인을 거둬 준다고 한다."]
  p15["오렐 수사<br/>대화 house_outpost/cure<br/>이 낙인을 고칠 수 있다던데요."]:::src
  s_seven["에셀모어가 멈춘 날, 같은 표식을 지닌 일곱이 있었다."]
  p16["대화 eve_of_border/letter<br/>(사이라의 전령이 두고 간 편지를 편다)"]:::src
  p17["대화 eve_of_border/hymn<br/>(이렌이 건넨 낡은 찬송집을 편다)"]:::src
  p18["대화 eve_of_border/decree<br/>(오드릭의 서고에서 가져온 공문 꾸러미를 푼…"]:::src
  p19["대화 eve_of_border/dream<br/>(그냥 눈을 감는다)"]:::src
  s_crossed["경계를 넘었다. 답은 저녁 안에 있다."]
  p20["대화 border_threshold/cross<br/>넘는다. 남은 일은 여기 두고 간다."]:::src
  s_harvest["저녁의 집이 말한 '치료'는 낙인자를 모아 왕의 손으로 쓰는 …"]
  p21["원장 세레이<br/>대화 abbess_serei/called<br/>왕께서 부르신다고요?"]:::src
  p22["원장 세레이<br/>대화 abbess_serei/shelter"]:::src
  s_anchors["일곱 닻 — 해를 지평선에 묶은 일곱 사람. 하나가 끊어진 밤…"]
  p23["재망토 단장 마로크<br/>대화 marok_camp/anchors<br/>닻이 뭐예요?"]:::src
  p24["재망토 단장 마로크<br/>대화 marok_camp/son<br/>일곱째 관문에도 닻이 있어요?"]:::src
  p25["옛 천문관 살펴보기 일곱 닻 명부  anchor_roster "]:::src
  p26["옛 천문관 살펴보기 일곱 닻 명부  anchor_roster_…"]:::src
  m_knows_seven_anchors["그 밖의 1곳"]:::src
  s_goal["베스페론은 끝맺음의 여신 올루네의 자리에 앉아, 다시는 하루를…"]
  p27["베스페론<br/>대화 garden_vesperon/why2<br/>(말없이 다음 말을 기다린다)"]:::src
  p28["베스페론<br/>대화 garden_vesperon/defied<br/>더 들을 것 없어요. 여기서 당신을 막을 거…"]:::src
  p29["올루네<br/>대화 olune_last/voice<br/>사제들한테 대답한 목소리, 당신은 아니죠. …"]:::src
  s_hastens["닻을 끊으면 해넘이가 빨라진다. 왕이 기다리는 날이 빨리 온다…"]
  p30["카스 엘스<br/>대화 seventh_anchor/father<br/>마로크가 보냈어요. 당신을 끊어 달라고."]:::src
  p31["카스 엘스<br/>대화 seventh_anchor/cut<br/>끊을게요. 전할 말 있어요?"]:::src
  p32["카스 엘스<br/>대화 seventh_anchor/kept<br/>아직은 못 끊어요. 더 버텨 줘요."]:::src
  p33["일곱째 관문의 카스 엘스( kas )<br/> kas  죽음(death_flags)"]:::src
  s_bells["해시계탑의 종이 일곱 번 울리면 마지막 해넘이."]
  p34["점등인 카일렌 모르<br/>대화 lamplighter_bells/greet"]:::src
  s_wick["이 손등의 점은 해의 심지다. 해를 잡을 손이 하나 필요하다면…"]
  p35["점등인 카일렌 모르<br/>대화 lamplighter_bells/wick<br/>내 손의 이 점, 뭔지 알아요?"]:::src
  p36["점등인 카일렌 모르<br/>대화 lamplighter_bells/leave<br/>할 말 다 했으면 비켜 줘요. 칼레단으로 갈…"]:::src
  s_act3["칼레단에 들어섰다. 도시 한가운데의 해시계탑까지 가야 한다."]
  p37["대화 calledan_threshold/cross<br/>넘는다. 저녁 들판에는 다시 못 온다."]:::src
  s_cost["해가 그냥 지면 15년 치 끝이 한꺼번에 온다. 깨어나는 이 …"]
  p38["올루네<br/>대화 olune_last/cost<br/>이대로 해가 지면 어떻게 돼요?"]:::src
  p39["베스페론<br/>대화 vesperon_last/talk<br/>정원에서 당신 말을 끝까지 들었어요. 이번엔…"]:::src
  p40["옛 천문관 살펴보기 오스렐의 계산  osrel_calc "]:::src
  p41["옛 천문관 살펴보기 오스렐의 계산  osrel_calc_ise…"]:::src
  m_knows_sunset_cost["그 밖의 1곳"]:::src
  s_free(["완료<br/>해가 졌다. 15년 만에. 별이 떴다."]):::done
  p42["대화 last_bell/free_fell<br/>(해가 지게 둔다)"]:::src
  p43["대화 last_bell/free_yielded<br/>(해가 지게 둔다. 늙은 왕이 이름을 읽는다…"]:::src
  s_shattered(["완료<br/>해시계 바늘을 부쉈다. 칼레단이 재가 되었다."]):::done
  p44["대화 last_bell/shatter<br/>(해시계 바늘을 부순다. 해를 붙든 것이 한…"]:::src
  s_caught(["완료<br/>해를 잡았다. 낙인이 있는 그 손으로."]):::done
  p45["대화 last_bell/player<br/>(해를 잡는다)"]:::src
  s_king(["완료<br/>왕과 함께 해를 붙잡았다. 해는 다시 움직이지 않는다."]):::done
  p46["대화 last_bell/vesperon<br/>(왕과 함께 당긴다)"]:::src
  s_rewritten(["완료<br/>지는 해를 브루나에게 보냈다. 모두에게 저녁 하나가 주어졌다."]):::done
  p47["대화 last_bell/rewritten<br/>(이세른의 계산대로, 지는 해를 브루나에게 …"]:::src
  s_away(["완료<br/>우리는 등을 돌렸다. 등 뒤에서 일곱 번째 종이 울렸다."]):::done
  p48["대화 gnomon_threshold/away<br/>(돌아선다. 해는 남의 손에 맡기고, 여기서…"]:::src
  z1["이어지는 퀘스트<br/>밀가루 열일곱 자루"]:::next
  z2["이어지는 퀘스트<br/>잿개울의 치유사"]:::next
  z3["이어지는 퀘스트<br/>다리 통행소의 산적"]:::next
  z4["이어지는 퀘스트<br/>움푹 땅의 회색귀"]:::next
  z5["이어지는 퀘스트<br/>잿개울 골짜기의 짐승들"]:::next
  z6["이어지는 퀘스트<br/>정원의 노인"]:::next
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
  Q -.-> p22
  Q -.-> p23
  Q -.-> p24
  Q -.-> p25
  Q -.-> p26
  Q -.-> p27
  Q -.-> p28
  Q -.-> p29
  Q -.-> p3
  Q -.-> p30
  Q -.-> p31
  Q -.-> p32
  Q -.-> p33
  Q -.-> p34
  Q -.-> p35
  Q -.-> p36
  Q -.-> p38
  Q -.-> p39
  Q -.-> p4
  Q -.-> p40
  Q -.-> p41
  Q -.-> p42
  Q -.-> p43
  Q -.-> p44
  Q -.-> p45
  Q -.-> p46
  Q -.-> p47
  Q -.-> p48
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  Q ==> z1
  Q ==> z2
  Q ==> z3
  Q ==> z4
  Q ==> z5
  m_knows_seven_anchors --> s_anchors
  m_knows_sunset_cost --> s_cost
  p1 --> Q
  p1 --> s_marked
  p10 --> s_rumor
  p11 --> s_name
  p12 --> s_name
  p13 --> s_name
  p14 --> s_name
  p15 --> s_cure
  p16 --> s_seven
  p17 --> s_seven
  p18 --> s_seven
  p19 --> s_seven
  p2 --> s_healer_hint
  p20 --> s_crossed
  p21 --> s_harvest
  p22 --> s_harvest
  p23 --> s_anchors
  p24 --> s_anchors
  p25 --> s_anchors
  p26 --> s_anchors
  p27 --> s_goal
  p28 --> s_goal
  p29 --> s_goal
  p3 --> s_healer_hint
  p30 --> s_hastens
  p31 --> s_hastens
  p32 --> s_hastens
  p33 --> s_hastens
  p34 --> s_bells
  p35 --> s_wick
  p36 --> s_wick
  p37 --> s_act3
  p38 --> s_cost
  p39 --> s_cost
  p4 --> s_healer_hint
  p40 --> s_cost
  p41 --> s_cost
  p42 --> s_free
  p43 --> s_free
  p44 --> s_shattered
  p45 --> s_caught
  p46 --> s_king
  p47 --> s_rewritten
  p48 --> s_away
  p5 --> s_dream
  p6 --> s_dream
  p7 --> s_handprint
  p7 --> s_handprint_record
  p8 --> s_handprint
  p8 --> s_handprint_record
  p8 --> s_rumor
  p9 --> s_handprint
  p9 --> s_handprint_record
  s_away ==> z6
  s_cure -. "house_cure_offered" .-> p21
  s_dream ==> z6
  s_handprint ==> z2
  s_healer_hint ==> z2
  s_wick -. "knows_wick" .-> p37
```

## 시작 조건

**맵 방문 `ashbrook_vale`**

- 맵 [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) (맵 방문) · `data/maps/ashbrook_vale.json:1`

## 단계와 풀이 길

### marked

일지 글: 습격당한 행렬의 생존자들 손등에도 같은 낙인이 있다.

영어: The caravan's survivors bear the same mark.

조건: 맵 방문 `ashbrook_vale`

- 맵 [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) (맵 방문) → `map:ashbrook_vale` · `data/maps/ashbrook_vale.json:1`

### healer_hint

일지 글: 죽어 가던 상인: 잿개울 길가 사당에 사제가 있다.

영어: The dying merchant: there's a priest at the Ashbrook roadside shrine.

조건: 깃발 `heard_ashbrook_healer`

- 대화 [dying_merchant/wound](../04_Dialogue_Database/dying_merchant.md#node-wound) 「정신 차려요. 손 치워 봐요, 상처 좀 볼게요.」 → [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer) · `data/dialogues/dying_merchant.json:126`
- 대화 [dying_merchant/mark](../04_Dialogue_Database/dying_merchant.md#node-mark) 「이거 뭐예요? 우리 손등에 있는 거.」 → [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer) · `data/dialogues/dying_merchant.json:148`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 마차에 꽂힌 쪽지 `hamon_note` (살펴보기 성공) → [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer) · `data/maps/ashbrook_vale.json:1191`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### dream

일지 글: 꿈속 정원의 노인: '너는 아픈 게 아니라 남겨진 거다.'

영어: The old man in the dream garden: 'You're not ill. You're left behind.'

조건: 깃발 `dream1_seen`

- 대화 [dream_garden_1/accept](../04_Dialogue_Database/dream_garden_1.md#node-accept) 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 → [`dream1_seen`](../10_World_State_and_Flags/flags_def.md#dream1_seen) · `data/dialogues/dream_garden_1.json:168`
- 대화 [dream_garden_1/refuse](../04_Dialogue_Database/dream_garden_1.md#node-refuse) 「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」 → [`dream1_seen`](../10_World_State_and_Flags/flags_def.md#dream1_seen) · `data/dialogues/dream_garden_1.json:186`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### handprint

일지 글: 장례 사제 브루나: '저녁 손자국' — 경계 쪽에서 묻어 오는 것. 그는 고칠 수 없다.

영어: Funeral priest Bruna: an 'evening handprint', something that comes from the border. He can't cure it.

조건: 깃발 `knows_dusk_handprint`

- 대화 [recruit_bruna/mark](../04_Dialogue_Database/recruit_bruna.md#node-mark) 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/dialogues/recruit_bruna.json:20`
- 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/dialogues/recruit_bruna_camp.json:19`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 장례 기록장 `shrine_register` (살펴보기 성공) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/maps/ashbrook_vale.json:1391`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### handprint_record

일지 글: 사당의 장례 기록장: 이런 자국은 '저녁 손자국'이라 불린다. 경계 쪽에서 온다.

영어: The shrine's funeral register calls marks like these 'evening handprints'. They come from the border.

조건: 대화 태그 `knows_dusk_handprint`

- 대화 [recruit_bruna/mark](../04_Dialogue_Database/recruit_bruna.md#node-mark) 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/dialogues/recruit_bruna.json:20`
- 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/dialogues/recruit_bruna_camp.json:19`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 장례 기록장 `shrine_register` (살펴보기 성공) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/maps/ashbrook_vale.json:1391`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### rumor

일지 글: 경계 앞 바르탄 영지의 저녁의 집은 뭐든 고친다고 한다.

영어: They say the House of Evening at the Vartan estate can cure anything.

조건: 깃발 `heard_house_rumor`

- 대화 [recruit_bruna/who](../04_Dialogue_Database/recruit_bruna.md#node-who) 「그럼 누가 고칠 수 있어요?」 (조건 꺼짐(`knows_dusk_handprint`)) → [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor) · `data/dialogues/recruit_bruna.json:24`
- 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`heard_house_rumor`](../10_World_State_and_Flags/flags_ghij.md#heard_house_rumor) · `data/dialogues/recruit_bruna_camp.json:19`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### name

일지 글: 재 망토의 기사: 15년 전에도 이 표식이 있었다. 미친 왕 베스페론이 그들을 골랐다.

영어: An Ashcloak knight: this mark appeared fifteen years ago too. The mad king Vesperon chose them.

조건: 깃발 `knows_vesperon_name`

- 대화 [ashcloak_ambush/why](../04_Dialogue_Database/ashcloak_ambush.md#node-why) 「왜 우릴 죽이려는 거예요? 우린 이게 뭔지도 몰라요.」 → [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) · `data/dialogues/ashcloak_ambush.json:72`
- 대화 [ashcloak_ambush/withdraw](../04_Dialogue_Database/ashcloak_ambush.md#node-withdraw) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 성공) → [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) · `data/dialogues/ashcloak_ambush.json:254`
- 대화 [ashcloak_ambush/fight](../04_Dialogue_Database/ashcloak_ambush.md#node-fight) 「활 내려. 다섯으로는 우리 못 막아.」 (위협(매력) DC 16 실패) → [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) · `data/dialogues/ashcloak_ambush.json:278`
- [언덕길](../02_World_and_Maps/ember_road.md) 살펴보기 재망토 가방 `ashcloak_orders` (살펴보기 성공) → [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) · `data/maps/ember_road.json:822`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### cure

일지 글: 저녁의 집: 경계 안 본원에 가면 낙인을 거둬 준다고 한다.

영어: The House of Evening says the mother house beyond the border can lift the mark.

조건: 깃발 `house_cure_offered`

- 대화 [house_outpost/cure](../04_Dialogue_Database/house_outpost.md#node-cure) 「이 낙인을 고칠 수 있다던데요.」 → [`house_cure_offered`](../10_World_State_and_Flags/flags_ghij.md#house_cure_offered) · `data/dialogues/house_outpost.json:99`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### seven

일지 글: 에셀모어가 멈춘 날, 같은 표식을 지닌 일곱이 있었다.

영어: On the day Ethelmore stopped, there were seven who bore this mark.

조건: 깃발 `act1_seven_truth`

- 대화 [eve_of_border/letter](../04_Dialogue_Database/eve_of_border.md#node-letter) 「(사이라의 전령이 두고 간 편지를 편다)」 (조건 `ashcloak_truce`) → [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) · `data/dialogues/eve_of_border.json:73`
- 대화 [eve_of_border/hymn](../04_Dialogue_Database/eve_of_border.md#node-hymn) 「(이렌이 건넨 낡은 찬송집을 편다)」 (조건 `act1_refugees_given`) → [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) · `data/dialogues/eve_of_border.json:95`
- 대화 [eve_of_border/decree](../04_Dialogue_Database/eve_of_border.md#node-decree) 「(오드릭의 서고에서 가져온 공문 꾸러미를 푼다)」 (조건 `act1_odric_blackmailed`) → [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) · `data/dialogues/eve_of_border.json:117`
- 대화 [eve_of_border/dream](../04_Dialogue_Database/eve_of_border.md#node-dream) 「(그냥 눈을 감는다)」 → [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) · `data/dialogues/eve_of_border.json:139`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### crossed

일지 글: 경계를 넘었다. 답은 저녁 안에 있다.

영어: We crossed the border. The answer lies within the evening.

조건: 깃발 `act2_started`

- 대화 [border_threshold/cross](../04_Dialogue_Database/border_threshold.md#node-cross) 「넘는다. 남은 일은 여기 두고 간다.」 → [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) · `data/dialogues/border_threshold.json:89`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### harvest

일지 글: 저녁의 집이 말한 '치료'는 낙인자를 모아 왕의 손으로 쓰는 일이었다.

영어: What the House called a 'cure' was collecting the marked, to serve as the King's hands.

조건: 깃발 `house_truth_seen`

- 대화 [abbess_serei/called](../04_Dialogue_Database/abbess_serei.md#node-called) 「왕께서 부르신다고요?」 (조건 `house_cure_offered`) → [`house_truth_seen`](../10_World_State_and_Flags/flags_ghij.md#house_truth_seen) · `data/dialogues/abbess_serei.json:27`
- 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) → [`house_truth_seen`](../10_World_State_and_Flags/flags_ghij.md#house_truth_seen) · `data/dialogues/abbess_serei.json:40`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### anchors

일지 글: 일곱 닻 — 해를 지평선에 묶은 일곱 사람. 하나가 끊어진 밤 낙인이 생겼다.

영어: Seven anchors — seven people pinning the sun to the horizon. The night one broke, the marks appeared.

조건: 깃발 `knows_seven_anchors`

- 대화 [marok_camp/anchors](../04_Dialogue_Database/marok_camp.md#node-anchors) 「닻이 뭐예요?」 → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/dialogues/marok_camp.json:42`
- 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) 「일곱째 관문에도 닻이 있어요?」 → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/dialogues/marok_camp.json:46`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster` (조건 꺼짐([동행: isern]); 살펴보기 성공) → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/maps/old_observatory.json:11`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 성공) → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/maps/old_observatory.json:11`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 실패) → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/maps/old_observatory.json:11`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite

### goal

일지 글: 베스페론은 끝맺음의 여신 올루네의 자리에 앉아, 다시는 하루를 닫지 않으려 한다.

영어: Vesperon means to take Olune's seat as goddess of endings, and never close a day again.

조건: 깃발 `knows_vesperon_goal`

- 대화 [garden_vesperon/why2](../04_Dialogue_Database/garden_vesperon.md#node-why2) 「(말없이 다음 말을 기다린다)」 → [`knows_vesperon_goal`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_goal) · `data/dialogues/garden_vesperon.json:265`
- 대화 [garden_vesperon/defied](../04_Dialogue_Database/garden_vesperon.md#node-defied) 「더 들을 것 없어요. 여기서 당신을 막을 거예요.」 → [`knows_vesperon_goal`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_goal) · `data/dialogues/garden_vesperon.json:502`
- 대화 [olune_last/voice](../04_Dialogue_Database/olune_last.md#node-voice) 「사제들한테 대답한 목소리, 당신은 아니죠. 누구예요?」 → [`knows_vesperon_goal`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_goal) · `data/dialogues/olune_last.json:24`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### hastens

일지 글: 닻을 끊으면 해넘이가 빨라진다. 왕이 기다리는 날이 빨리 온다.

영어: Cutting the anchors brings the sunset sooner — and the King's day with it.

조건: 깃발 `knows_cut_hastens`

- 대화 [seventh_anchor/father](../04_Dialogue_Database/seventh_anchor.md#node-father) 「마로크가 보냈어요. 당신을 끊어 달라고.」 (조건 (`marok_asked_cut` 또는 `knows_marok_order`)) → [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) · `data/dialogues/seventh_anchor.json:58`
- 대화 [seventh_anchor/cut](../04_Dialogue_Database/seventh_anchor.md#node-cut) 「끊을게요. 전할 말 있어요?」 → [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) · `data/dialogues/seventh_anchor.json:100`
- 대화 [seventh_anchor/kept](../04_Dialogue_Database/seventh_anchor.md#node-kept) 「아직은 못 끊어요. 더 버텨 줘요.」 → [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) · `data/dialogues/seventh_anchor.json:122`
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) (조건 꺼짐(`seventh_anchor_cut`); `kas` 죽음(death_flags)) → [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) · `data/maps/seventh_gate.json:429`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### bells

일지 글: 해시계탑의 종이 일곱 번 울리면 마지막 해넘이.

영어: When the Gnomon's bell tolls seven times, the last sunset comes.

조건: 깃발 `knows_seven_bells`

- 대화 [lamplighter_bells/greet](../04_Dialogue_Database/lamplighter_bells.md#node-greet) → [`knows_seven_bells`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_bells) · `data/dialogues/lamplighter_bells.json:17`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### wick

일지 글: 이 손등의 점은 해의 심지다. 해를 잡을 손이 하나 필요하다면, 그건 이 손이다.

영어: The dot in this mark is the sun's wick. If a hand is needed to catch the sun, it's this one.

조건: 깃발 `knows_wick`

- 대화 [lamplighter_bells/wick](../04_Dialogue_Database/lamplighter_bells.md#node-wick) 「내 손의 이 점, 뭔지 알아요?」 → [`knows_wick`](../10_World_State_and_Flags/flags_klmn.md#knows_wick) · `data/dialogues/lamplighter_bells.json:89`
- 대화 [lamplighter_bells/leave](../04_Dialogue_Database/lamplighter_bells.md#node-leave) 「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까.」 → [`knows_wick`](../10_World_State_and_Flags/flags_klmn.md#knows_wick) · `data/dialogues/lamplighter_bells.json:111`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### act3

일지 글: 칼레단에 들어섰다. 도시 한가운데의 해시계탑까지 가야 한다.

영어: We entered Calledan. The Gnomon stands at the heart of the city. That's where we have to go.

조건: 깃발 `act3_started`

- 대화 [calledan_threshold/cross](../04_Dialogue_Database/calledan_threshold.md#node-cross) 「넘는다. 저녁 들판에는 다시 못 온다.」 (조건 `knows_wick`) → [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) · `data/dialogues/calledan_threshold.json:64`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### cost

일지 글: 해가 그냥 지면 15년 치 끝이 한꺼번에 온다. 깨어나는 이 절반쯤은 버티지 못한다. 누가 셈해도 답이 같다.

영어: If the sun simply sets, fifteen years of endings arrive at once. About half of those who wake won't bear it. It comes out the same no matter who does the sum.

조건: 깃발 `knows_sunset_cost`

- 대화 [olune_last/cost](../04_Dialogue_Database/olune_last.md#node-cost) 「이대로 해가 지면 어떻게 돼요?」 → [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost) · `data/dialogues/olune_last.json:32`
- 대화 [vesperon_last/talk](../04_Dialogue_Database/vesperon_last.md#node-talk) 「정원에서 당신 말을 끝까지 들었어요. 이번엔 당신 차례예요.」 (조건 `vesperon_heard_out`) → [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost) · `data/dialogues/vesperon_last.json:108`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 오스렐의 계산 `osrel_calc` (조건 꺼짐(`isern_memory_restored`); 살펴보기 성공) → [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost) · `data/maps/old_observatory.json:11`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 오스렐의 계산 `osrel_calc_isern` (조건 `isern_memory_restored`; 살펴보기 성공) → [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost) · `data/maps/old_observatory.json:11`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 오스렐의 계산 `osrel_calc_isern` (조건 `isern_memory_restored`; 살펴보기 실패) → [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost) · `data/maps/old_observatory.json:11`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, solo, talk

### free — 완료

일지 글: 해가 졌다. 15년 만에. 별이 떴다.

영어: The sun set. For the first time in fifteen years. The stars came out.

조건: 깃발 `act3_sun_set_free`

- 대화 [last_bell/free_fell](../04_Dialogue_Database/last_bell.md#node-free_fell) 「(해가 지게 둔다)」 (조건 `act3_vesperon_fell`) → [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free) · `data/dialogues/last_bell.json:106`
- 대화 [last_bell/free_yielded](../04_Dialogue_Database/last_bell.md#node-free_yielded) 「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」 (조건 `act3_vesperon_yielded`) → [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free) · `data/dialogues/last_bell.json:124`
- 시뮬레이션에서 켜짐: alt, dead, fight, min_fight, side_fight, solo, talk

### shattered — 완료

일지 글: 해시계 바늘을 부쉈다. 칼레단이 재가 되었다.

영어: We shattered the Gnomon's needle. Calledan turned to ash.

조건: 깃발 `act3_gnomon_shattered`

- 대화 [last_bell/shatter](../04_Dialogue_Database/last_bell.md#node-shatter) 「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록)」 → [`act3_gnomon_shattered`](../10_World_State_and_Flags/flags_abc.md#act3_gnomon_shattered) · `data/dialogues/last_bell.json:243`
- 시뮬레이션에서 켜짐: leave, min, side

### caught — 완료

일지 글: 해를 잡았다. 낙인이 있는 그 손으로.

영어: We caught the sun, with the hand that bore the mark.

조건: 깃발 `act3_player_caught_sun`

- 대화 [last_bell/player](../04_Dialogue_Database/last_bell.md#node-player) 「(해를 잡는다)」 (조건 `act3_claimed_seat` 그리고 `mark_spread_3`) → [`act3_player_caught_sun`](../10_World_State_and_Flags/flags_abc.md#act3_player_caught_sun) · `data/dialogues/last_bell.json:142`
- 시뮬레이션에서 켜짐: black, seat, x_erase

### king — 완료

일지 글: 왕과 함께 해를 붙잡았다. 해는 다시 움직이지 않는다.

영어: We held the sun with the King. It will never move again.

조건: 깃발 `act3_vesperon_caught_sun`

- 대화 [last_bell/vesperon](../04_Dialogue_Database/last_bell.md#node-vesperon) 「(왕과 함께 당긴다)」 (조건 `act3_sided_with_vesperon`) → [`act3_vesperon_caught_sun`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_caught_sun) · `data/dialogues/last_bell.json:207`
- 시뮬레이션에서 켜짐: king

### rewritten — 완료

일지 글: 지는 해를 브루나에게 보냈다. 모두에게 저녁 하나가 주어졌다.

영어: We sent the setting sun to Bruna. Everyone was given one evening.

조건: 깃발 `act3_rite_rewritten`

- 대화 [last_bell/rewritten](../04_Dialogue_Database/last_bell.md#node-rewritten) 「(이세른의 계산대로, 지는 해를 브루나에게 보낸다)」 (조건 `bruna_mantle_taken` 그리고 `isern_reversed_calc`) → [`act3_rite_rewritten`](../10_World_State_and_Flags/flags_abc.md#act3_rite_rewritten) · `data/dialogues/last_bell.json:225`
- 시뮬레이션에서 켜짐: x_rite

### away — 완료

일지 글: 우리는 등을 돌렸다. 등 뒤에서 일곱 번째 종이 울렸다.

영어: We turned our backs. Behind us, the seventh bell tolled.

조건: 깃발 `act3_walked_away`

- 대화 [gnomon_threshold/away](../04_Dialogue_Database/gnomon_threshold.md#node-away) 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 → [`act3_walked_away`](../10_World_State_and_Flags/flags_abc.md#act3_walked_away) · `data/dialogues/gnomon_threshold.json:65`
- 시뮬레이션에서 켜짐: x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) | `house_truth_seen` |
| [`gnomon_climbed`](../10_World_State_and_Flags/flags_ghij.md#gnomon_climbed) | `act3_walked_away` |
| [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) | `heard_house_rumor` |
| [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) | `knows_cut_hastens` |

## 결과가 바꾸는 것

**`map:ashbrook_vale`** (단계 marked)

- 퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 out (완료)
- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작
- 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 시작
- 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 시작
- 퀘스트 [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) — 퀘스트 시작

**`heard_ashbrook_healer`** (단계 healer_hint)

- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작
- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 go

**`dream1_seen`** (단계 dream)

- 대화 [dream_garden_1](../04_Dialogue_Database/dream_garden_1.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 시작

**`knows_dusk_handprint`** (단계 handprint)

- 대화 [recruit_bruna/laid](../04_Dialogue_Database/recruit_bruna.md#node-laid) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작
- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met (완료)
- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met_record (완료)
- 퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작

**`knows_dusk_handprint`** (단계 handprint_record)

- 대화 [recruit_bruna/laid](../04_Dialogue_Database/recruit_bruna.md#node-laid) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작
- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met (완료)
- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 단계 met_record (완료)
- 퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작

**`heard_house_rumor`** (단계 rumor)

- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 시작
- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 rumor
- 마을 사람 말 `gossip_vartan_march_3` — 마을 사람 말

**`knows_vesperon_name`** (단계 name)

- 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 5 — 선택지 조건
- 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 시작
- 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 ambush

**`house_cure_offered`** (단계 cure)

- 대화 [abbess_serei/greet](../04_Dialogue_Database/abbess_serei.md#node-greet) 선택지 1 — 선택지 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `house_cure_offered` — 맵 변화: unlock
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `cloister` — 출입 허락 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `chapel` — 출입 허락 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `abbess_hall` — 출입 허락 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `dormitory` — 출입 허락 조건
- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 시작
- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 offer

**`act1_seven_truth`** (단계 seven)

- 대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 퀘스트 [경계를 넘어](../05_Quest_Database/mq_crossing.md) — 퀘스트 단계 seven

**`act2_started`** (단계 crossed)

- 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건
- 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건
- 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건
- 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건
- 대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건
- 대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건
- 대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 긴 휴식 장면 조건
- 대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 캠프 대화 조건
- 대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 긴 휴식 장면 조건
- 대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 캠프 대화 조건
- 대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 긴 휴식 장면 조건
- 대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 캠프 대화 조건
- 대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 긴 휴식 장면 조건
- 대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 캠프 대화 조건
- 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act1](../04_Dialogue_Database/camp_bruna_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) — 캠프 대화 조건
- 대화 [camp_iren_act1](../04_Dialogue_Database/camp_iren_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) — 캠프 대화 조건
- 대화 [camp_isern_act1](../04_Dialogue_Database/camp_isern_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) — 캠프 대화 조건
- 대화 [camp_leonic_act1](../04_Dialogue_Database/camp_leonic_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) — 캠프 대화 조건
- 대화 [camp_orso_act1](../04_Dialogue_Database/camp_orso_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) — 캠프 대화 조건
- 대화 [camp_sayra_act1](../04_Dialogue_Database/camp_sayra_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) — 캠프 대화 조건
- 대화 [camp_tis_act1](../04_Dialogue_Database/camp_tis_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_tis_act2](../04_Dialogue_Database/camp_tis_act2.md) — 캠프 대화 조건
- 대화 [camp_torvan_act1](../04_Dialogue_Database/camp_torvan_act1.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_torvan_act2](../04_Dialogue_Database/camp_torvan_act2.md) — 캠프 대화 조건
- 대화 [clash_orso_iren](../04_Dialogue_Database/clash_orso_iren.md) — 캠프 대화 조건
- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 대화 [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) — 긴 휴식 장면 조건
- 대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건
- 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [sq_rowan](../04_Dialogue_Database/sq_rowan.md) — 시작 노드 갈림(taken)
- 대화 [sq_rowan](../04_Dialogue_Database/sq_rowan.md) — 시작 노드 갈림(mill)
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건
- 대화 [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 그 밖에 6곳 — [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started)

**`house_truth_seen`** (단계 harvest)

- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 대화 [garden_vesperon/why2](../04_Dialogue_Database/garden_vesperon.md#node-why2) 선택지 2 — 선택지 조건
- 대화 [house_waiting/greet](../04_Dialogue_Database/house_waiting.md#node-greet) 선택지 3 — 선택지 조건
- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 시작
- 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 truth
- 종 `bell_3` — 종이 울리는 조건
- 마을 사람 말 `gossip_house_of_evening_9` — 마을 사람 말(꺼져 있어야 함)

**`knows_seven_anchors`** (단계 anchors)

- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 시작
- 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 list
- 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 list_read

**`knows_vesperon_goal`** (단계 goal)

- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(isern)
- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(bruna)

**`knows_cut_hastens`** (단계 hastens)

- 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 hastens

**`knows_seven_bells`** (단계 bells)

- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 시작
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 bells

**`knows_wick`** (단계 wick)

- 대화 [calledan_threshold/greet](../04_Dialogue_Database/calledan_threshold.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [calledan_threshold/greet](../04_Dialogue_Database/calledan_threshold.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 5 — 선택지 조건
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 wick

**`act3_started`** (단계 act3)

- 대화 [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act3](../04_Dialogue_Database/camp_bruna_act3.md) — 캠프 대화 조건
- 대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_iren_act3](../04_Dialogue_Database/camp_iren_act3.md) — 캠프 대화 조건
- 대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_isern_act3](../04_Dialogue_Database/camp_isern_act3.md) — 캠프 대화 조건
- 대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_leonic_act3](../04_Dialogue_Database/camp_leonic_act3.md) — 캠프 대화 조건
- 대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_orso_act3](../04_Dialogue_Database/camp_orso_act3.md) — 캠프 대화 조건
- 대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 캠프 대화 조건
- 대화 [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) — 긴 휴식 장면 조건
- 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 end_left (완료)
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 시작
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 gate
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 end_gate (완료)
- 퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 end_unused (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 시작
- 종 `bell_5` — 종이 울리는 조건
- 동료끼리의 말 `banter_calledan_shadow` — 동료끼리의 말
- 동료끼리의 말 `banter_last_street` — 동료끼리의 말
- 동료끼리의 말 `banter_quiet_city` — 동료끼리의 말

**`act3_sun_set_free`** (단계 free)

- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_free (완료)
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

**`act3_gnomon_shattered`** (단계 shattered)

- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_shatter (완료)
- 에필로그 `world/shattered` — 에필로그 장면
- 에필로그 `torvan/torvan_6` — 에필로그 장면

**`act3_player_caught_sun`** (단계 caught)

- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_player (완료)
- 에필로그 `last/full` — 에필로그 장면

**`act3_vesperon_caught_sun`** (단계 king)

- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_king (완료)
- 에필로그 `world/king_god` — 에필로그 장면

**`act3_rite_rewritten`** (단계 rewritten)

- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_rewrite (완료)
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

**`act3_walked_away`** (단계 away)

- 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 end_away (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_away (완료)
- 퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 end_unvisited (완료)
- 에필로그 `world/walked_freed` — 에필로그 장면
- 에필로그 `world/walked` — 에필로그 장면
- 에필로그 `last/walked` — 에필로그 장면
- 종 `bell_7` — 종이 울리는 조건

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) | `map:ashbrook_vale` — 퀘스트 단계 out (완료) |
| [잿개울의 치유사](../05_Quest_Database/mq_healer.md) | `heard_ashbrook_healer` — 퀘스트 단계 go<br>`heard_ashbrook_healer` — 퀘스트 시작<br>`knows_dusk_handprint` — 퀘스트 단계 met (완료)<br>`knows_dusk_handprint` — 퀘스트 단계 met_record (완료)<br>`knows_dusk_handprint` — 퀘스트 시작<br>`map:ashbrook_vale` — 퀘스트 시작 |
| [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) | `map:ashbrook_vale` — 퀘스트 시작 |
| [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | `map:ashbrook_vale` — 퀘스트 시작 |
| [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) | `map:ashbrook_vale` — 퀘스트 시작 |
| [정원의 노인](../05_Quest_Database/mq_dream_garden.md) | `act3_walked_away` — 퀘스트 단계 end_away (완료)<br>`dream1_seen` — 퀘스트 시작 |
| [사당의 무덤](../05_Quest_Database/shrine_graves.md) | `knows_dusk_handprint` — 퀘스트 시작 |
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | `heard_house_rumor` — 퀘스트 단계 rumor<br>`heard_house_rumor` — 퀘스트 시작<br>`house_cure_offered` — 퀘스트 단계 offer<br>`house_cure_offered` — 퀘스트 시작<br>`house_truth_seen` — 퀘스트 단계 truth<br>`house_truth_seen` — 퀘스트 시작 |
| [재 망토](../05_Quest_Database/mq_ashcloak.md) | `knows_vesperon_name` — 퀘스트 단계 ambush<br>`knows_vesperon_name` — 퀘스트 시작 |
| [경계를 넘어](../05_Quest_Database/mq_crossing.md) | `act1_seven_truth` — 퀘스트 단계 seven<br>`act2_started` — 퀘스트 단계 crossed (완료) |
| [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) | `act3_started` — 퀘스트 단계 end_left (완료)<br>`knows_cut_hastens` — 퀘스트 단계 hastens<br>`knows_seven_anchors` — 퀘스트 단계 list<br>`knows_seven_anchors` — 퀘스트 단계 list_read<br>`knows_seven_anchors` — 퀘스트 시작 |
| [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) | `act3_started` — 퀘스트 단계 end_gate (완료)<br>`act3_started` — 퀘스트 단계 gate<br>`act3_started` — 퀘스트 시작<br>`knows_seven_bells` — 퀘스트 단계 bells<br>`knows_seven_bells` — 퀘스트 시작<br>`knows_wick` — 퀘스트 단계 wick |
| [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) | `act3_started` — 퀘스트 단계 end_unused (완료) |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | `act3_gnomon_shattered` — 퀘스트 단계 end_shatter (완료)<br>`act3_player_caught_sun` — 퀘스트 단계 end_player (완료)<br>`act3_rite_rewritten` — 퀘스트 단계 end_rewrite (완료)<br>`act3_started` — 퀘스트 시작<br>`act3_sun_set_free` — 퀘스트 단계 end_free (완료)<br>`act3_vesperon_caught_sun` — 퀘스트 단계 end_king (완료)<br>`act3_walked_away` — 퀘스트 단계 end_away (완료) |
| [입장료](../05_Quest_Database/cq_orso.md) | `act3_walked_away` — 퀘스트 단계 end_unvisited (완료) |
