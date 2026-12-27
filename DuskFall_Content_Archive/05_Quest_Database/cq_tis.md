# 마지막 인사 (cq_tis)

> 티스는 목소리를 판다. 죽은 사람 목소리로 한마디 해 주면 유족이 울면서 돈을 낸다. 가끔은 티스도 모르는 목소리가 섞여 나온다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Last Goodbyes |
| 영어 설명 | Tis sells voices. She says a few words as the dead, and the family weeps and pays. Now and then a voice comes out that even Tis doesn't know. |
| 갈래 | 동료 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 관련 인물 | [티스 마르로우](../03_NPC_Database/tis.md), [과부 이다](../03_NPC_Database/ida.md), [로웨나 마르로우](../03_NPC_Database/rowena.md) |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 끝나는 단계 | `curtain`, `last_lie`, `end_tis_left` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:397` |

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
  Q(["퀘스트 시작<br/>마지막 인사"])
  p1["티스 마르로우<br/>대화 recruit_tis_camp/join<br/>그 솥, 다 저으면 같이 가자."]:::src
  p2["티스 마르로우<br/>대화 tis_road/join<br/>그냥 '같이 가자' 하면 돼."]:::src
  p3["티스 마르로우<br/>대화 tis_road/join_price<br/>값은 나중에 정하자. 가자."]:::src
  s_father["엄마 로웨나는 8년 전 경계가 마을을 스친 밤 사라졌다. 티스…"]
  p4["티스 마르로우<br/>대화 camp_tis_act1/father<br/>목소리 흉내, 언제부터 했어?"]:::src
  s_told["과부 이다에게 사실을 말했다. 이다는 알고 있었다."]
  p5["과부 이다<br/>대화 tis_ida/told<br/>티스, 이분한테는 사실대로 말해."]:::src
  p6["과부 이다<br/>대화 tis_ida/knew<br/>이다 씨. 그 목소리가 누구 건지, 이미 알…"]:::src
  s_voiced["티스가 한 번 더 이다 남편의 목소리를 냈다. 티스가 모르는 …"]
  p7["과부 이다<br/>대화 tis_ida/voiced<br/>티스, 해 드려. 한 번만 더."]:::src
  s_scared["표식이 누구 목소리를 빌려 오는지 티스도 모른다."]
  p8["티스 마르로우<br/>대화 camp_tis_act1/voiced<br/>이다 씨 남편 목소리… 그거 뭐였어?"]:::src
  s_tricked["티스가 엄마를 속여 데리고 나왔다. 아버지가 엄마 이름만 부른…"]
  p9["로웨나 마르로우<br/>대화 tis_rowena/tricked<br/>티스, 거짓말로라도 데리고 나가자. 아빠가 …<br/>판정 기만(매력) DC 17 성공"]:::src
  s_let_go["엄마는 스스로 걸어 들어갔다. 티스는 혼자 돌아섰다."]
  p10["로웨나 마르로우<br/>대화 tis_rowena/let_go<br/>티스, 네 엄마야. 네가 정해."]:::src
  s_exposed["티스가 엄마에게 화를 퍼붓고, 숨은 마을이 어디인지 넘겼다."]
  p11["로웨나 마르로우<br/>대화 tis_rowena/exposed<br/>그럼 재망토에 이 마을을 알릴게요. 그 사람…"]:::src
  s_own["티스가 자기 목소리로 자기 이름을 불렀다."]
  p12["티스 마르로우<br/>대화 camp_tis_act2/own<br/>엄마 목소리 말고. 네 목소리로 네 이름을 …<br/>판정 설득(매력) DC 13 성공"]:::src
  s_tis_left["티스가 떠났다. 우리 거스름돈은 남겨 두었다."]
  p13["티스 마르로우<br/>대화 camp_tis_act2/expose<br/>다들 모아 놓고 말할 거야. 네가 그동안 뭘…"]:::src
  s_curtain(["완료<br/>티스가 커튼을 걷고 자기 목소리로 아버지와 작별했다."]):::done
  p14["티스 마르로우<br/>대화 tis_last_night/curtain<br/>엄마 말고 네가 대답해, 티스. 네 목소리로…<br/>판정 설득(매력) DC 16 성공"]:::src
  p15["티스 마르로우<br/>대화 tis_last_night/mother<br/>(밖에서 서성이는 로웨나를 들여보낸다)"]:::src
  s_night["티스 아버지의 마지막 밤이다. 커튼 너머에서 '로웨나?' 하고…"]
  p16["티스 마르로우<br/>대화 tis_last_night/greet"]:::src
  s_family["로웨나가 자기 목소리로 페르를 불렀다. 티스는 8년 동안 흉내…"]
  s_last_lie(["완료<br/>티스는 마지막 밤에도 엄마 목소리로 아버지를 재웠다."]):::done
  p17["티스 마르로우<br/>대화 tis_last_night/lie<br/>(말없이 곁에 선다)"]:::src
  s_end_tis_left(["완료<br/>티스는 우리 곁을 떠났다."]):::done
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p16
  Q -.-> p17
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p9
  p1 --> Q
  p10 --> s_let_go
  p11 --> s_exposed
  p12 --> s_own
  p13 --> s_end_tis_left
  p13 --> s_tis_left
  p14 --> s_curtain
  p15 --> s_curtain
  p15 --> s_family
  p16 --> s_night
  p17 --> s_last_lie
  p2 --> Q
  p3 --> Q
  p4 --> s_father
  p5 --> s_told
  p6 --> s_told
  p7 --> s_voiced
  p8 --> s_scared
  p9 --> s_tricked
  s_tricked -. "tis_mother_tricked" .-> p15
  s_voiced -. "tis_widow_voiced" .-> p8
```

## 시작 조건

**`tis_recruited`**

- 대화 [recruit_tis_camp/join](../04_Dialogue_Database/recruit_tis_camp.md#node-join) 「그 솥, 다 저으면 같이 가자.」 · `data/dialogues/recruit_tis_camp.json:71`
- 대화 [tis_road/join](../04_Dialogue_Database/tis_road.md#node-join) 「그냥 '같이 가자' 하면 돼.」 (조건 [마음이 기욺(호감 +2 이상): tis]) · `data/dialogues/tis_road.json:35`
- 대화 [tis_road/join_price](../04_Dialogue_Database/tis_road.md#node-join_price) 「값은 나중에 정하자. 가자.」 (조건 [마음이 기욺(호감 +2 이상): tis]) · `data/dialogues/tis_road.json:36`

## 단계와 풀이 길

### father

일지 글: 엄마 로웨나는 8년 전 경계가 마을을 스친 밤 사라졌다. 티스는 그 뒤로 밤마다 커튼 뒤에서 엄마 목소리로 아버지 페르를 재웠다. 페르는 매일 처음처럼 그 소식을 듣는다.

영어: Her mother Rowena vanished eight years ago, the night the border brushed their village. Every night after that, Tis stood behind a curtain and put her father Per to sleep in her mother's voice. He hears the news fresh every day.

조건: 깃발 `tis_told_father`

- 대화 [camp_tis_act1/father](../04_Dialogue_Database/camp_tis_act1.md#node-father) 「목소리 흉내, 언제부터 했어?」 → [`tis_told_father`](../10_World_State_and_Flags/flags_stuv.md#tis_told_father) · `data/dialogues/camp_tis_act1.json:11`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### told

일지 글: 과부 이다에게 사실을 말했다. 이다는 알고 있었다.

영어: Tis told widow Ida the truth. Ida already knew.

조건: 깃발 `tis_widow_told`

- 대화 [tis_ida/told](../04_Dialogue_Database/tis_ida.md#node-told) 「티스, 이분한테는 사실대로 말해.」 (조건 [동행: tis]) → [`tis_widow_told`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_told) · `data/dialogues/tis_ida.json:111`
- 대화 [tis_ida/knew](../04_Dialogue_Database/tis_ida.md#node-knew) 「이다 씨. 그 목소리가 누구 건지, 이미 알고 계셨죠?」 (조건 [동행: tis] 그리고 `ida_knows`) → [`tis_widow_told`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_told) · `data/dialogues/tis_ida.json:122`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용); 금화 -50
- 시뮬레이션에서 켜짐: talk

### voiced

일지 글: 티스가 한 번 더 이다 남편의 목소리를 냈다. 티스가 모르는 이야기가 나왔다.

영어: Tis did the voice of Ida's husband one more time. Out came a story Tis had never heard.

조건: 깃발 `tis_widow_voiced`

- 대화 [tis_ida/voiced](../04_Dialogue_Database/tis_ida.md#node-voiced) 「티스, 해 드려. 한 번만 더.」 (조건 [동행: tis]) → [`tis_widow_voiced`](../10_World_State_and_Flags/flags_stuv.md#tis_widow_voiced) · `data/dialogues/tis_ida.json:130`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +20

### scared

일지 글: 표식이 누구 목소리를 빌려 오는지 티스도 모른다.

영어: Tis doesn't know whose voices the mark borrows.

조건: 깃발 `tis_voice_scared`

- 대화 [camp_tis_act1/voiced](../04_Dialogue_Database/camp_tis_act1.md#node-voiced) 「이다 씨 남편 목소리… 그거 뭐였어?」 (조건 `tis_widow_voiced`) → [`tis_voice_scared`](../10_World_State_and_Flags/flags_stuv.md#tis_voice_scared) · `data/dialogues/camp_tis_act1.json:12`

### tricked

일지 글: 티스가 엄마를 속여 데리고 나왔다. 아버지가 엄마 이름만 부른다고 했다.

영어: Tis tricked her mother into leaving. She said Father kept calling her name.

조건: 깃발 `tis_mother_tricked`

- 대화 [tis_rowena/tricked](../04_Dialogue_Database/tis_rowena.md#node-tricked) 「티스, 거짓말로라도 데리고 나가자. 아빠가 죽어 간다고 해.」 (조건 [동행: tis]; 기만(매력) DC 17 성공) → [`tis_mother_tricked`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_tricked) · `data/dialogues/tis_rowena.json:171`
- 시뮬레이션에서 켜짐: alt, black, talk, x_erase

### let_go

일지 글: 엄마는 스스로 걸어 들어갔다. 티스는 혼자 돌아섰다.

영어: Her mother walked in of her own will. Tis turned back alone.

조건: 깃발 `tis_mother_let_go`

- 대화 [tis_rowena/let_go](../04_Dialogue_Database/tis_rowena.md#node-let_go) 「티스, 네 엄마야. 네가 정해.」 (조건 [동행: tis]) → [`tis_mother_let_go`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_let_go) · `data/dialogues/tis_rowena.json:201`

### exposed

일지 글: 티스가 엄마에게 화를 퍼붓고, 숨은 마을이 어디인지 넘겼다.

영어: Tis raged at her mother, and gave away where the hidden village lies.

조건: 깃발 `tis_mother_exposed`

- 대화 [tis_rowena/exposed](../04_Dialogue_Database/tis_rowena.md#node-exposed) 「그럼 재망토에 이 마을을 알릴게요. 그 사람들이 다 끝내 주겠죠.」 (조건 [동행: tis]) → [`tis_mother_exposed`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_exposed) · `data/dialogues/tis_rowena.json:215`

### own

일지 글: 티스가 자기 목소리로 자기 이름을 불렀다.

영어: Tis said her own name, in her own voice.

조건: 깃발 `tis_own_voice`

- 대화 [camp_tis_act2/own](../04_Dialogue_Database/camp_tis_act2.md#node-own) 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 (조건 `met_rowena`; 설득(매력) DC 13 성공) → [`tis_own_voice`](../10_World_State_and_Flags/flags_stuv.md#tis_own_voice) · `data/dialogues/camp_tis_act2.json:12`
- 시뮬레이션에서 켜짐: alt, black, talk, x_erase

### tis_left

일지 글: 티스가 떠났다. 우리 거스름돈은 남겨 두었다.

영어: Tis left. She left us our change.

조건: 깃발 `tis_left`

- 대화 [camp_tis_act2/expose](../04_Dialogue_Database/camp_tis_act2.md#node-expose) 「다들 모아 놓고 말할 거야. 네가 그동안 뭘 팔고 다녔는지.」 → [`tis_left`](../10_World_State_and_Flags/flags_stuv.md#tis_left) · `data/dialogues/camp_tis_act2.json:16`
- 시뮬레이션에서 켜짐: leave

### curtain — 완료

일지 글: 티스가 커튼을 걷고 자기 목소리로 아버지와 작별했다.

영어: Tis drew back the curtain and said goodbye to her father in her own voice.

조건: 깃발 `tis_curtain_opened`

- 대화 [tis_last_night/curtain](../04_Dialogue_Database/tis_last_night.md#node-curtain) 「엄마 말고 네가 대답해, 티스. 네 목소리로.」 (설득(매력) DC 16 성공) → [`tis_curtain_opened`](../10_World_State_and_Flags/flags_stuv.md#tis_curtain_opened) · `data/dialogues/tis_last_night.json:108`
- 대화 [tis_last_night/mother](../04_Dialogue_Database/tis_last_night.md#node-mother) 「(밖에서 서성이는 로웨나를 들여보낸다)」 (조건 `tis_mother_tricked`) → [`tis_curtain_opened`](../10_World_State_and_Flags/flags_stuv.md#tis_curtain_opened) · `data/dialogues/tis_last_night.json:122`
- 시뮬레이션에서 켜짐: alt, black, talk, x_erase

### night

일지 글: 티스 아버지의 마지막 밤이다. 커튼 너머에서 '로웨나?' 하고 부른다.

영어: It's the last night for Tis's father. From behind the curtain he calls, 'Rowena?'

조건: 깃발 `tis_last_night_seen`

- 대화 [tis_last_night/greet](../04_Dialogue_Database/tis_last_night.md#node-greet) → [`tis_last_night_seen`](../10_World_State_and_Flags/flags_stuv.md#tis_last_night_seen) · `data/dialogues/tis_last_night.json:28`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, side, side_fight, talk, x_erase, x_rite, x_walk

### family

일지 글: 로웨나가 자기 목소리로 페르를 불렀다. 티스는 8년 동안 흉내만 내던 말을 엄마 입으로 들었다.

영어: Rowena called Per in her own voice. Tis had been imitating it for eight years. Now she heard the real thing.

조건: 깃발 `tis_family_together`

- 대화 [tis_last_night/mother](../04_Dialogue_Database/tis_last_night.md#node-mother) 「(밖에서 서성이는 로웨나를 들여보낸다)」 (조건 `tis_mother_tricked`) → [`tis_family_together`](../10_World_State_and_Flags/flags_stuv.md#tis_family_together) · `data/dialogues/tis_last_night.json:126`
- 시뮬레이션에서 켜짐: alt, black, talk, x_erase

### last_lie — 완료

일지 글: 티스는 마지막 밤에도 엄마 목소리로 아버지를 재웠다.

영어: On the last night too, Tis put her father to sleep in her mother's voice.

조건: 깃발 `tis_last_lie`

- 대화 [tis_last_night/lie](../04_Dialogue_Database/tis_last_night.md#node-lie) 「(말없이 곁에 선다)」 → [`tis_last_lie`](../10_World_State_and_Flags/flags_stuv.md#tis_last_lie) · `data/dialogues/tis_last_night.json:94`
- 시뮬레이션에서 켜짐: dead, fight, king, seat, side, side_fight, x_rite, x_walk

### end_tis_left — 완료

일지 글: 티스는 우리 곁을 떠났다.

영어: Tis has left us.

조건: 깃발 `tis_left`

- 대화 [camp_tis_act2/expose](../04_Dialogue_Database/camp_tis_act2.md#node-expose) 「다들 모아 놓고 말할 거야. 네가 그동안 뭘 팔고 다녔는지.」 → [`tis_left`](../10_World_State_and_Flags/flags_stuv.md#tis_left) · `data/dialogues/camp_tis_act2.json:16`
- 시뮬레이션에서 켜짐: leave

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | `tis_told_father`, `tis_voice_scared` |
| [`tis_last_night_seen`](../10_World_State_and_Flags/flags_stuv.md#tis_last_night_seen) | `tis_curtain_opened`, `tis_family_together`, `tis_last_lie` |

## 결과가 바꾸는 것

**`tis_widow_told`** (단계 told)

- 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [tis_ida](../04_Dialogue_Database/tis_ida.md) — 시작 노드 갈림(after_told)

**`tis_widow_voiced`** (단계 voiced)

- 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [tis_ida](../04_Dialogue_Database/tis_ida.md) — 시작 노드 갈림(after_voiced)

**`tis_mother_tricked`** (단계 tricked)

- 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건
- 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건
- 대화 [camp_tis_act2/greet](../04_Dialogue_Database/camp_tis_act2.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [tis_last_night/greet](../04_Dialogue_Database/tis_last_night.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [tis_rowena](../04_Dialogue_Database/tis_rowena.md) — 시작 노드 갈림(after_tricked)
- 동료끼리의 말 `banter_same_illness` — 동료끼리의 말
- 동료끼리의 말 `banter_your_mother` — 동료끼리의 말

**`tis_mother_let_go`** (단계 let_go)

- 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건
- 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건
- 대화 [tis_rowena](../04_Dialogue_Database/tis_rowena.md) — 시작 노드 갈림(after_let_go)
- 에필로그 `tis/tis_3` — 에필로그 장면
- 동료끼리의 말 `banter_same_illness` — 동료끼리의 말
- 동료끼리의 말 `banter_your_mother` — 동료끼리의 말

**`tis_mother_exposed`** (단계 exposed)

- 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건
- 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건
- 대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [tis_rowena](../04_Dialogue_Database/tis_rowena.md) — 시작 노드 갈림(after_exposed)
- 사건 장부 `d_tis_mother_exposed` — 사건 장부
- 동료끼리의 말 `banter_same_illness` — 동료끼리의 말
- 동료끼리의 말 `banter_your_mother` — 동료끼리의 말

**`tis_own_voice`** (단계 own)

- 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건
- 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건
- 대화 [tis_last_night/greet](../04_Dialogue_Database/tis_last_night.md#node-greet) 선택지 3 — 선택지 조건

**`tis_left`** (단계 tis_left)

- 에필로그 `tis/tis_1` — 에필로그 장면
- 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함)

**`tis_curtain_opened`** (단계 curtain)

- 에필로그 `tis/tis_4` — 에필로그 장면
- 에필로그 `tis/tis_5` — 에필로그 장면
- 에필로그 `tis/tis_6` — 에필로그 장면

**`tis_last_night_seen`** (단계 night)

- 대화 [tis_last_night](../04_Dialogue_Database/tis_last_night.md) — 캠프 대화 조건(꺼져 있어야 함)

**`tis_family_together`** (단계 family)

- 에필로그 `tis/tis_4` — 에필로그 장면

**`tis_last_lie`** (단계 last_lie)

- 에필로그 `tis/tis_2` — 에필로그 장면
- 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함)

**`tis_left`** (단계 end_tis_left)

- 에필로그 `tis/tis_1` — 에필로그 장면
- 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함)
