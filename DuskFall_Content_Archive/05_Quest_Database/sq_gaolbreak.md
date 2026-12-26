# 등불 없는 탈출 (sq_gaolbreak)

> 칼레단 서문 탑 마당의 마른 우물 밑에서 누가 두드리고 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Lampless Escape |
| 영어 설명 | Someone is knocking at the bottom of the dry well in Calledan's western tower yard. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [심부름꾼 미로](../03_NPC_Database/lg_miro.md), [재망토 하벨](../03_NPC_Database/lg_havel.md), [노래꾼 시에나](../03_NPC_Database/lg_siena.md), [서기 도르나](../03_NPC_Database/lg_dorna.md), [등지기 베라](../03_NPC_Database/lg_vera.md), [빵장수 파벨](../03_NPC_Database/lg_pavel.md), [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 끝나는 단계 | `home_six`, `home_vera`, `home_three`, `home_one`, `home_none` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/lightless_gaol_quests.json:5` |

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
  Q(["퀘스트 시작<br/>등불 없는 탈출"])
  p1["대화 lg_well/answer 1번<br/>(밧줄을 살핀다)"]:::src
  p2["대화 lg_well/listen 1번<br/>(밧줄을 살핀다)"]:::src
  p3["왕도 칼레단 살펴보기 탑 마당의 마른 우물  gaol_well…"]:::src
  p4["대화 lg_descend/watch 1번<br/>(불을 낮춘다)"]:::src
  p5["맵 빛 없는 옥<br/>맵 방문"]:::src
  p6["빛 없는 옥 물체·장치  storm_winch <br/>장치 작동"]:::src
  s_listen["우물 밑에서 두드리는 소리가 난다. 세 번, 쉬고, 세 번. …"]
  s_rule["밑에 옥이 있다. 간수들은 등불이 닿는 곳만 본다. 어둠으로 …"]
  s_six["갇힌 사람은 여섯. 하벨·시에나·파벨·미로는 첫째 옥, 도르나…"]
  p7["빛 없는 옥 살펴보기 죄수 명부  gaol_register "]:::src
  p8["빛 없는 옥 살펴보기 죄수 명부  gaol_register "]:::src
  p9["심부름꾼 미로<br/>대화 lg_miro/way 1번<br/>이번엔 우리가 남아서 돌릴게."]:::src
  s_riot["큰 빗장을 풀었다. 문이 한꺼번에 열렸고, 복도에서 못 나온 …"]
  p10["빛 없는 옥 물체·장치  master_bar <br/>장치 작동"]:::src
  s_gate["풀어 준 이들은 동쪽 배수로에 모인다. 물 건너 감개로 수문을…"]
  p11["빛 없는 옥 물체·장치  shackle_havel <br/>장치 작동(lg_saved 1개 모두)"]:::src
  p12["빛 없는 옥 물체·장치  shackle_siena <br/>장치 작동(lg_saved 1개 모두)"]:::src
  p13["빛 없는 옥 물체·장치  shackle_pavel <br/>장치 작동(lg_saved 1개 모두)"]:::src
  p14["빛 없는 옥 물체·장치  shackle_miro <br/>장치 작동(lg_saved 1개 모두)"]:::src
  m_lg_saved_1["그 밖의 2곳"]:::src
  p15["여덟 사람의 뼈<br/>대화 dead_gaol_eight/a1<br/>이 물길은 어디로 나가요?"]:::src
  p16["재망토 하벨<br/>대화 lg_waiting/plan 1번<br/>(감개 쪽을 본다)"]:::src
  p17["빛 없는 옥 살펴보기 수문 앞의 뼈  gate_dead "]:::src
  s_run["수문이 열렸다. 남아서 뒤를 막든지, 북쪽 수문 밖으로 다 같…"]
  s_home_six(["완료<br/>여섯을 모두 데리고 나왔다. 칼레단 광장에 가면 만날 수 있다…"]):::done
  p18["대화 lg_after/six2 1번<br/>(받는다) 광장에서 봐요."]:::src
  p19["대화 lg_after/vera 1번<br/>(반지를 쥔다)"]:::src
  p20["대화 lg_after/three 1번<br/>(받는다) 광장에서 봐요."]:::src
  p21["대화 lg_after/one 1번<br/>잊지 말아요. 나한테도 알려 주고요."]:::src
  m_lg_home["그 밖의 1곳"]:::src
  p22["빛 없는 옥 물체·장치  shackle_havel <br/>장치 작동(lg_saved 6개 모두)"]:::src
  p23["빛 없는 옥 물체·장치  shackle_siena <br/>장치 작동(lg_saved 6개 모두)"]:::src
  p24["빛 없는 옥 물체·장치  shackle_pavel <br/>장치 작동(lg_saved 6개 모두)"]:::src
  p25["빛 없는 옥 물체·장치  shackle_miro <br/>장치 작동(lg_saved 6개 모두)"]:::src
  m_lg_saved_6["그 밖의 2곳"]:::src
  n_lg_vera_stayed{{"lg_vera_stayed 꺼져 있음"}}
  s_home_vera(["완료<br/>우리는 달려서 나왔다. 베라가 수문 줄을 잡고 남았다."]):::done
  s_home_three(["완료<br/>여럿을 데리고 나왔다. 모두는 아니다."]):::done
  p26["빛 없는 옥 물체·장치  shackle_havel <br/>장치 작동(lg_saved 3개 모두)"]:::src
  p27["빛 없는 옥 물체·장치  shackle_siena <br/>장치 작동(lg_saved 3개 모두)"]:::src
  p28["빛 없는 옥 물체·장치  shackle_pavel <br/>장치 작동(lg_saved 3개 모두)"]:::src
  p29["빛 없는 옥 물체·장치  shackle_miro <br/>장치 작동(lg_saved 3개 모두)"]:::src
  m_lg_saved_3["그 밖의 2곳"]:::src
  n_lg_saved_6{{"lg_saved_6 꺼져 있음"}}
  s_home_one(["완료<br/>한둘만 데리고 나왔다. 남은 이름은 나온 사람이 외우고 있다."]):::done
  n_lg_saved_3{{"lg_saved_3 꺼져 있음"}}
  s_home_none(["완료<br/>아무도 데려오지 못했다. 우물은 조용해졌다."]):::done
  n_lg_saved_1{{"lg_saved_1 꺼져 있음"}}
  z1["이어지는 퀘스트<br/>왕을 재판한 사람"]:::next
  z2["이어지는 퀘스트<br/>마지막 형"]:::next
  Q -. "lg_gate_up" .-> p18
  Q -. "lg_gate_up" .-> p19
  Q -. "lg_gate_up" .-> p20
  Q -. "lg_gate_up" .-> p21
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p15
  Q -.-> p16
  Q -.-> p17
  Q -.-> p22
  Q -.-> p23
  Q -.-> p24
  Q -.-> p26
  Q -.-> p27
  Q -.-> p28
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  m_lg_home --> s_home_none
  m_lg_home --> s_home_one
  m_lg_home --> s_home_six
  m_lg_home --> s_home_three
  m_lg_home --> s_home_vera
  m_lg_saved_1 --> s_gate
  m_lg_saved_1 --> s_home_one
  m_lg_saved_3 --> s_home_three
  m_lg_saved_6 --> s_home_six
  n_lg_saved_1 --> s_home_none
  n_lg_saved_3 --> s_home_one
  n_lg_saved_6 --> s_home_three
  n_lg_vera_stayed --> s_home_six
  n_lg_vera_stayed --> s_home_three
  p1 --> Q
  p1 --> s_listen
  p10 --> s_riot
  p11 --> s_gate
  p11 --> s_home_one
  p12 --> s_gate
  p12 --> s_home_one
  p13 --> s_gate
  p13 --> s_home_one
  p14 --> s_gate
  p14 --> s_home_one
  p15 --> s_gate
  p16 --> s_gate
  p17 --> s_gate
  p18 --> s_home_none
  p18 --> s_home_one
  p18 --> s_home_six
  p18 --> s_home_three
  p18 --> s_home_vera
  p19 --> s_home_none
  p19 --> s_home_one
  p19 --> s_home_six
  p19 --> s_home_three
  p19 --> s_home_vera
  p2 --> Q
  p2 --> s_listen
  p20 --> s_home_none
  p20 --> s_home_one
  p20 --> s_home_six
  p20 --> s_home_three
  p20 --> s_home_vera
  p21 --> s_home_none
  p21 --> s_home_one
  p21 --> s_home_six
  p21 --> s_home_three
  p21 --> s_home_vera
  p22 --> s_home_six
  p23 --> s_home_six
  p24 --> s_home_six
  p25 --> s_home_six
  p26 --> s_home_three
  p27 --> s_home_three
  p28 --> s_home_three
  p29 --> s_home_three
  p3 --> Q
  p3 --> s_listen
  p4 --> Q
  p4 --> s_rule
  p5 --> Q
  p5 --> s_listen
  p6 --> Q
  p6 --> s_run
  p7 --> s_six
  p8 --> s_six
  p9 --> s_gate
  p9 --> s_six
  s_gate -. "lg_drain_known" .-> p6
  s_gate -. "lg_saved_1" .-> p6
  s_home_six ==> z1
  s_home_six ==> z2
  s_six -. "lg_met_miro" .-> p14
  s_six -. "lg_met_miro" .-> p25
  s_six -. "lg_met_miro" .-> p29
```

## 시작 조건

**`lg_knock`**

- 대화 [lg_well/answer](../04_Dialogue_Database/lg_well.md#node-answer) 선택지 1 「(밧줄을 살핀다)」 · `data/dialogues/lg_well.json:12`
- 대화 [lg_well/listen](../04_Dialogue_Database/lg_well.md#node-listen) 선택지 1 「(밧줄을 살핀다)」 · `data/dialogues/lg_well.json:13`
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 탑 마당의 마른 우물 `gaol_well_look` (살펴보기 성공) · `data/maps/calledan.json:1695`

**`lg_rule`**

- 대화 [lg_descend/watch](../04_Dialogue_Database/lg_descend.md#node-watch) 선택지 1 「(불을 낮춘다)」 · `data/dialogues/lg_descend.json:12`

**맵 방문 `lightless_gaol`**

- 맵 [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) (맵 방문) · `data/maps/lightless_gaol.json:1`

**`lg_gate_up`**

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` (조건 (`lg_saved_1` 또는 `lg_drain_known`); 장치 작동) · `data/maps/lightless_gaol.json:459`

## 단계와 풀이 길

### listen

일지 글: 우물 밑에서 두드리는 소리가 난다. 세 번, 쉬고, 세 번. 내려가 보자.

영어: There is knocking beneath the well. Three knocks, a pause, three more. We should go down and see.

조건: (맵 방문 `lightless_gaol` 또는 깃발 `lg_knock`)

- 맵 [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) (맵 방문) → `map:lightless_gaol` · `data/maps/lightless_gaol.json:1`
- 대화 [lg_well/answer](../04_Dialogue_Database/lg_well.md#node-answer) 선택지 1 「(밧줄을 살핀다)」 → [`lg_knock`](../10_World_State_and_Flags/flags_klmn.md#lg_knock) · `data/dialogues/lg_well.json:12`
- 대화 [lg_well/listen](../04_Dialogue_Database/lg_well.md#node-listen) 선택지 1 「(밧줄을 살핀다)」 → [`lg_knock`](../10_World_State_and_Flags/flags_klmn.md#lg_knock) · `data/dialogues/lg_well.json:13`
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 탑 마당의 마른 우물 `gaol_well_look` (살펴보기 성공) → [`lg_knock`](../10_World_State_and_Flags/flags_klmn.md#lg_knock) · `data/maps/calledan.json:1695`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### rule

일지 글: 밑에 옥이 있다. 간수들은 등불이 닿는 곳만 본다. 어둠으로 다니거나, 벽의 등을 끄거나, 교대인 척하면 된다.

영어: There's a gaol down there. The turnkeys see only what lamplight touches. We can keep to the dark, put out the lamps on the walls, or pass as their relief.

조건: 깃발 `lg_rule`

- 대화 [lg_descend/watch](../04_Dialogue_Database/lg_descend.md#node-watch) 선택지 1 「(불을 낮춘다)」 → [`lg_rule`](../10_World_State_and_Flags/flags_klmn.md#lg_rule) · `data/dialogues/lg_descend.json:12`
- 시뮬레이션에서 켜짐: side, side_fight

### six

일지 글: 갇힌 사람은 여섯. 하벨·시에나·파벨·미로는 첫째 옥, 도르나는 위층 심문실, 베라는 물 감옥. 이야기를 나누고 족쇄를 풀자.

영어: Six are held here. Havel, Siena, Pavel and Miro in the first gaol, Dorna in the question room above, Vera in the water gaol. Speak to them and unfasten their shackles.

조건: (깃발 `lg_register` 또는 깃발 `lg_met_miro`)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 죄수 명부 `gaol_register` (살펴보기 성공) → [`lg_register`](../10_World_State_and_Flags/flags_klmn.md#lg_register) · `data/maps/lightless_gaol.json:1330`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 죄수 명부 `gaol_register` (살펴보기 실패) → [`lg_register`](../10_World_State_and_Flags/flags_klmn.md#lg_register) · `data/maps/lightless_gaol.json:1330`
- 대화 [lg_miro/way](../04_Dialogue_Database/lg_miro.md#node-way) 선택지 1 「이번엔 우리가 남아서 돌릴게.」 → [`lg_met_miro`](../10_World_State_and_Flags/flags_klmn.md#lg_met_miro) · `data/dialogues/lg_miro.json:13`
- 시뮬레이션에서 켜짐: side, side_fight

### riot

일지 글: 큰 빗장을 풀었다. 문이 한꺼번에 열렸고, 복도에서 못 나온 사람이 있다.

영어: The master bar is off. Every door opened at once, and not everyone made it out of the corridor.

조건: 깃발 `lg_riot`

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `master_bar` (장치 작동) → [`lg_riot`](../10_World_State_and_Flags/flags_klmn.md#lg_riot) · `data/maps/lightless_gaol.json:1291`
- 시뮬레이션에서 켜짐: side, side_fight

### gate

일지 글: 풀어 준 이들은 동쪽 배수로에 모인다. 물 건너 감개로 수문을 올려야 한다. 감기 시작하면 온 옥이 듣는다.

영어: Those we free are gathering at the storm drain to the east. The winch across the water raises the gate. Once it starts to turn, the whole gaol will hear.

조건: (깃발 `lg_saved_1` 또는 깃발 `lg_drain_known`)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` (조건 `lg_met_havel`; 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1198`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` (조건 `lg_met_siena` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1221`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` (조건 `lg_met_pavel` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1244`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` (조건 `lg_met_miro`; 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1267`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` (조건 `lg_met_dorna`; 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1484`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` (조건 `lg_met_vera`; 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1869`
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [dead_gaol_eight/a1](../04_Dialogue_Database/dead_gaol_eight.md#node-a1) 「이 물길은 어디로 나가요?」 (조건 꺼짐(`dead_gaol_eight_q1`)) → [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) · `data/dialogues/dead_gaol_eight.json:19`
- 대화 [lg_miro/way](../04_Dialogue_Database/lg_miro.md#node-way) 선택지 1 「이번엔 우리가 남아서 돌릴게.」 → [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) · `data/dialogues/lg_miro.json:13`
- 대화 [lg_waiting/plan](../04_Dialogue_Database/lg_waiting.md#node-plan) 선택지 1 「(감개 쪽을 본다)」 → [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) · `data/dialogues/lg_waiting.json:10`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 수문 앞의 뼈 `gate_dead` (살펴보기 성공) → [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) · `data/maps/lightless_gaol.json:549`
- 시뮬레이션에서 켜짐: side, side_fight

### run

일지 글: 수문이 열렸다. 남아서 뒤를 막든지, 북쪽 수문 밖으로 다 같이 뛰든지, 둘 중 하나다.

영어: The gate is up. Either we stay and hold the way behind them, or we all run, north and out.

조건: 깃발 `lg_gate_up`

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` (조건 (`lg_saved_1` 또는 `lg_drain_known`); 장치 작동) → [`lg_gate_up`](../10_World_State_and_Flags/flags_klmn.md#lg_gate_up) · `data/maps/lightless_gaol.json:459`
- 시뮬레이션에서 켜짐: side, side_fight

### home_six — 완료

일지 글: 여섯을 모두 데리고 나왔다. 칼레단 광장에 가면 만날 수 있다.

영어: We brought out all six. We can find them in the square at Calledan.

조건: (깃발 `lg_home` 그리고 깃발 `lg_saved_6` 그리고 아님 깃발 `lg_vera_stayed`)

- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` (조건 `lg_met_havel`; 장치 작동(lg_saved 6개 모두)) → [`lg_saved_6`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_6) · `data/maps/lightless_gaol.json:1198`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` (조건 `lg_met_siena` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 6개 모두)) → [`lg_saved_6`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_6) · `data/maps/lightless_gaol.json:1221`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` (조건 `lg_met_pavel` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 6개 모두)) → [`lg_saved_6`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_6) · `data/maps/lightless_gaol.json:1244`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` (조건 `lg_met_miro`; 장치 작동(lg_saved 6개 모두)) → [`lg_saved_6`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_6) · `data/maps/lightless_gaol.json:1267`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` (조건 `lg_met_dorna`; 장치 작동(lg_saved 6개 모두)) → [`lg_saved_6`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_6) · `data/maps/lightless_gaol.json:1484`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` (조건 `lg_met_vera`; 장치 작동(lg_saved 6개 모두)) → [`lg_saved_6`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_6) · `data/maps/lightless_gaol.json:1869`
- `lg_vera_stayed`이(가) 꺼져 있어야 한다

### home_vera — 완료

일지 글: 우리는 달려서 나왔다. 베라가 수문 줄을 잡고 남았다.

영어: We ran, and got out. Vera stayed behind, holding the gate rope.

조건: (깃발 `lg_home` 그리고 깃발 `lg_vera_stayed`)

- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_vera_stayed`](../10_World_State_and_Flags/flags_klmn.md#lg_vera_stayed) · `data/dialogues/lg_after.json:14`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용); 아이템 얻음: 간수의 고리 ×1

### home_three — 완료

일지 글: 여럿을 데리고 나왔다. 모두는 아니다.

영어: We brought out most of them. Not everyone.

조건: (깃발 `lg_home` 그리고 깃발 `lg_saved_3` 그리고 아님 깃발 `lg_saved_6` 그리고 아님 깃발 `lg_vera_stayed`)

- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` (조건 `lg_met_havel`; 장치 작동(lg_saved 3개 모두)) → [`lg_saved_3`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_3) · `data/maps/lightless_gaol.json:1198`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` (조건 `lg_met_siena` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 3개 모두)) → [`lg_saved_3`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_3) · `data/maps/lightless_gaol.json:1221`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` (조건 `lg_met_pavel` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 3개 모두)) → [`lg_saved_3`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_3) · `data/maps/lightless_gaol.json:1244`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` (조건 `lg_met_miro`; 장치 작동(lg_saved 3개 모두)) → [`lg_saved_3`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_3) · `data/maps/lightless_gaol.json:1267`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` (조건 `lg_met_dorna`; 장치 작동(lg_saved 3개 모두)) → [`lg_saved_3`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_3) · `data/maps/lightless_gaol.json:1484`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` (조건 `lg_met_vera`; 장치 작동(lg_saved 3개 모두)) → [`lg_saved_3`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_3) · `data/maps/lightless_gaol.json:1869`
- 시뮬레이션에서 켜짐: side, side_fight
- `lg_saved_6`이(가) 꺼져 있어야 한다
- `lg_vera_stayed`이(가) 꺼져 있어야 한다

### home_one — 완료

일지 글: 한둘만 데리고 나왔다. 남은 이름은 나온 사람이 외우고 있다.

영어: Only one or two came out with us. They remember the names of the rest.

조건: (깃발 `lg_home` 그리고 깃발 `lg_saved_1` 그리고 아님 깃발 `lg_saved_3`)

- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` (조건 `lg_met_havel`; 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1198`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` (조건 `lg_met_siena` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1221`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` (조건 `lg_met_pavel` 그리고 꺼짐(`lg_riot`); 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1244`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` (조건 `lg_met_miro`; 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1267`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` (조건 `lg_met_dorna`; 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1484`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_vera` (조건 `lg_met_vera`; 장치 작동(lg_saved 1개 모두)) → [`lg_saved_1`](../10_World_State_and_Flags/flags_klmn.md#lg_saved_1) · `data/maps/lightless_gaol.json:1869`
- 시뮬레이션에서 켜짐: side, side_fight
- `lg_saved_3`이(가) 꺼져 있어야 한다

### home_none — 완료

일지 글: 아무도 데려오지 못했다. 우물은 조용해졌다.

영어: We brought out no one. The well has gone quiet.

조건: (깃발 `lg_home` 그리고 아님 깃발 `lg_saved_1`)

- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- `lg_saved_1`이(가) 꺼져 있어야 한다

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_lg_miro`](../10_World_State_and_Flags/flags_def.md#dead_lg_miro) | `lg_met_miro` |
| [`lg_free_miro`](../10_World_State_and_Flags/flags_klmn.md#lg_free_miro) | `lg_met_miro` |
| [`lg_gate_up`](../10_World_State_and_Flags/flags_klmn.md#lg_gate_up) | `lg_rule` |
| [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) | `lg_vera_stayed` |

## 결과가 바꾸는 것

**`lg_register`** (단계 six)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_register` — 맵 변화: mark

**`lg_met_miro`** (단계 six)

- 대화 [lg_miro](../04_Dialogue_Database/lg_miro.md) — 시작 노드 갈림(again)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_miro` — 장치 사용 조건

**`lg_riot`** (단계 riot)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`block_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`block_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`post_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md)(`post_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md)(`upper_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_0`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_1`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_2`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`riot_3`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 장면 인물 `siena_lost` — 굳은 사람·장면 인물 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 장면 인물 `pavel_lost` — 굳은 사람·장면 인물 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` — 장치 사용 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` — 장치 사용 조건(꺼져 있어야 함)

**`lg_saved_1`** (단계 gate)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(one)
- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(none)(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` — 장치 사용 조건

**`lg_drain_known`** (단계 gate)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` — 장치 사용 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_drain_known` — 맵 변화: mark

**`lg_gate_up`** (단계 run)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건
- 대화 [lg_descend](../04_Dialogue_Database/lg_descend.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [lg_well](../04_Dialogue_Database/lg_well.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md)(`yard_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md)(`yard_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [사슬잡이 간수](../03_NPC_Database/lightless_gaol__yard_c.md)(`yard_c`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`block_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`block_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md)(`post_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md)(`post_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md)(`upper_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md)(`upper_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`riot_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`riot_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 이동 → 왕도 칼레단 — 맵 이동 칸 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_gate_up` — 맵 변화: mark
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_gate_up` — 맵 변화: unlock
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 버티기 전투 `storm_drain` — 버티기 전투 조건

**`lg_home`** (단계 home_six)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

**`lg_saved_6`** (단계 home_six)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(six)

**`lg_vera_stayed`** (단계 home_six)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 대화 뒤 한마디 조건(torvan)

**`lg_home`** (단계 home_vera)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

**`lg_vera_stayed`** (단계 home_vera)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 대화 뒤 한마디 조건(torvan)

**`lg_home`** (단계 home_three)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

**`lg_saved_3`** (단계 home_three)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(vera)
- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(three)
- 에필로그 `byroads/lg_home` — 에필로그 장면

**`lg_saved_6`** (단계 home_three)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(six)

**`lg_vera_stayed`** (단계 home_three)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 대화 뒤 한마디 조건(torvan)

**`lg_home`** (단계 home_one)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

**`lg_saved_1`** (단계 home_one)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(one)
- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(none)(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` — 장치 사용 조건

**`lg_saved_3`** (단계 home_one)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(vera)
- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(three)
- 에필로그 `byroads/lg_home` — 에필로그 장면

**`lg_home`** (단계 home_none)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

**`lg_saved_1`** (단계 home_none)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(one)
- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 시작 노드 갈림(none)(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` — 장치 사용 조건

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) | `lg_home` — 퀘스트 단계 end_walks (완료)<br>`lg_home` — 퀘스트 단계 end_written (완료) |
| [마지막 형](../05_Quest_Database/sq_last_sentence.md) | `lg_home` — 퀘스트 단계 end_left (완료)<br>`lg_home` — 퀘스트 단계 end_loose (완료)<br>`lg_home` — 퀘스트 단계 end_oath (완료) |
