# 수문을 닫은 손 (sq_who_closed)

> 종골에서는 도둑이 수문을 망가뜨렸다고들 한다. 앞뒤가 맞지 않는다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Hand on the Gate |
| 영어 설명 | In Bellhollow they say a thief broke the sluice. It doesn't add up. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [베 짜는 레나](../03_NPC_Database/renna.md), [촌장 오다 벨름](../03_NPC_Database/oda_belm.md), [젖은 종지기](../03_NPC_Database/_voices.md#voicedead_wet_walker) |
| 관련 인물 | [베 짜는 레나](../03_NPC_Database/renna.md), [촌장 오다 벨름](../03_NPC_Database/oda_belm.md) |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 끝나는 단계 | `confessed`, `exposed`, `covered` |
| 실패 단계 | `dead_oda` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/drowned_bells_quests.json:6` |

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
  Q(["퀘스트 시작<br/>수문을 닫은 손"])
  p1["종골 살펴보기 수문 장부  sluice_ledger "]:::src
  p2["종골 살펴보기 책상 위의 편지  hagen_letter "]:::src
  p3["종골 살펴보기 책상 위의 편지  hagen_letter "]:::src
  p4["베 짜는 레나<br/>대화 db_renna/night 2번<br/>들려줘서 고마워요."]:::src
  p5["베 짜는 레나<br/>대화 db_renna/why 1번<br/>아무한테나 옮기진 않을게요."]:::src
  p6["촌장 오다 벨름<br/>대화 db_oda/hands 1번<br/>그 손, 뭘 돌리던 손이에요?<br/>판정 통찰(지혜) DC 13 성공"]:::src
  p7["젖은 종지기<br/>대화 dead_wet_walker/a1<br/>수문은 누가 닫았어요?"]:::src
  p8["촌장 오다 벨름<br/>대화 db_oda/confess 1번<br/>하겐한테도 전할게요.<br/>판정 설득(매력) DC 13 성공"]:::src
  p9["촌장 오다 벨름<br/>대화 db_oda/expose 1번<br/>(떠나는 뒷모습을 본다)"]:::src
  p10["촌장 오다 벨름<br/>대화 db_oda/cover 1번<br/>(받는다)"]:::src
  s_hands["촌장 오다는 도둑 이야기를 하며 감개 돌리는 손짓을 한다."]
  s_lantern["레나가 그날 밤 둑 위의 등불을 보았다."]
  s_ledger["수문 장부의 마지막 줄 「저녁 종 뒤. 닫음.」 촌장의 글씨다…"]
  s_letter["하겐은 오다에게 우리가 올라올 때까지 수문을 붙들어 달라고 썼…"]
  s_confessed(["완료<br/>오다가 제 손으로 공고문을 고쳐 썼다."]):::done
  s_exposed(["완료<br/>마을에 알렸다. 오다는 보퉁이 하나를 들고 떠났다."]):::done
  s_covered(["완료<br/>덮어 두었다. 종골은 여전히 도둑을 미워한다."]):::done
  s_dead_oda(["실패<br/>오다가 죽었다. 그날 밤 수문을 닫은 손이 누구였는지 제 입으…"]):::fail
  p11["종골의 촌장 오다 벨름( oda )<br/> oda  죽음"]:::src
  Q -. "db_ledger" .-> p10
  Q -. "db_ledger" .-> p8
  Q -. "db_ledger" .-> p9
  Q -. "db_letter" .-> p10
  Q -. "db_letter" .-> p8
  Q -. "db_letter" .-> p9
  Q -.-> p11
  p1 --> Q
  p1 --> s_ledger
  p10 --> Q
  p10 --> s_covered
  p11 --> s_dead_oda
  p2 --> Q
  p2 --> s_letter
  p3 --> Q
  p3 --> s_letter
  p4 --> Q
  p4 --> s_lantern
  p5 --> Q
  p5 --> s_lantern
  p6 --> Q
  p6 --> s_hands
  p7 --> Q
  p7 --> s_hands
  p8 --> Q
  p8 --> s_confessed
  p9 --> Q
  p9 --> s_exposed
```

## 시작 조건

**대화 태그 `db_ledger`**

- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 수문 장부 `sluice_ledger` (살펴보기 성공) · `data/maps/drowned_bells.json:283`

**대화 태그 `db_letter`**

- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 책상 위의 편지 `hagen_letter` (살펴보기 성공) · `data/maps/drowned_bells.json:1151`
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 책상 위의 편지 `hagen_letter` (살펴보기 실패) · `data/maps/drowned_bells.json:1151`

**`db_renna_witness`**

- 대화 [db_renna/night](../04_Dialogue_Database/db_renna.md#node-night) 선택지 2 「들려줘서 고마워요.」 · `data/dialogues/db_renna.json:12`
- 대화 [db_renna/why](../04_Dialogue_Database/db_renna.md#node-why) 선택지 1 「아무한테나 옮기진 않을게요.」 · `data/dialogues/db_renna.json:13`

**`db_oda_suspect`**

- 대화 [db_oda/hands](../04_Dialogue_Database/db_oda.md#node-hands) 선택지 1 「그 손, 뭘 돌리던 손이에요?」 (통찰(지혜) DC 13 성공) · `data/dialogues/db_oda.json:33`
- 대화 [dead_wet_walker/a1](../04_Dialogue_Database/dead_wet_walker.md#node-a1) 「수문은 누가 닫았어요?」 (조건 꺼짐(`dead_wet_walker_q1`)) · `data/dialogues/dead_wet_walker.json:19`

**`db_oda_done`**

- 대화 [db_oda/confess](../04_Dialogue_Database/db_oda.md#node-confess) 선택지 1 「하겐한테도 전할게요.」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`); 설득(매력) DC 13 성공) · `data/dialogues/db_oda.json:42`
- 대화 [db_oda/expose](../04_Dialogue_Database/db_oda.md#node-expose) 선택지 1 「(떠나는 뒷모습을 본다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:46`
- 대화 [db_oda/cover](../04_Dialogue_Database/db_oda.md#node-cover) 선택지 1 「(받는다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) · `data/dialogues/db_oda.json:49`

## 단계와 풀이 길

### hands

일지 글: 촌장 오다는 도둑 이야기를 하며 감개 돌리는 손짓을 한다.

영어: The elder's hand turns an invisible crank whenever the thief is mentioned.

조건: 깃발 `db_oda_suspect`

- 대화 [db_oda/hands](../04_Dialogue_Database/db_oda.md#node-hands) 선택지 1 「그 손, 뭘 돌리던 손이에요?」 (통찰(지혜) DC 13 성공) → [`db_oda_suspect`](../10_World_State_and_Flags/flags_def.md#db_oda_suspect) · `data/dialogues/db_oda.json:33`
- 대화 [dead_wet_walker/a1](../04_Dialogue_Database/dead_wet_walker.md#node-a1) 「수문은 누가 닫았어요?」 (조건 꺼짐(`dead_wet_walker_q1`)) → [`db_oda_suspect`](../10_World_State_and_Flags/flags_def.md#db_oda_suspect) · `data/dialogues/dead_wet_walker.json:19`

### lantern

일지 글: 레나가 그날 밤 둑 위의 등불을 보았다.

영어: Renna saw a lantern on the dam that night.

조건: 깃발 `db_renna_witness`

- 대화 [db_renna/night](../04_Dialogue_Database/db_renna.md#node-night) 선택지 2 「들려줘서 고마워요.」 → [`db_renna_witness`](../10_World_State_and_Flags/flags_def.md#db_renna_witness) · `data/dialogues/db_renna.json:12`
- 대화 [db_renna/why](../04_Dialogue_Database/db_renna.md#node-why) 선택지 1 「아무한테나 옮기진 않을게요.」 → [`db_renna_witness`](../10_World_State_and_Flags/flags_def.md#db_renna_witness) · `data/dialogues/db_renna.json:13`
- 시뮬레이션에서 켜짐: side, side_fight

### ledger

일지 글: 수문 장부의 마지막 줄 「저녁 종 뒤. 닫음.」 촌장의 글씨다.

영어: The last line of the sluice ledger, "After the evening bell. Closed," is in the elder's hand.

조건: 대화 태그 `db_ledger`

- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 수문 장부 `sluice_ledger` (살펴보기 성공) → [`db_ledger`](../10_World_State_and_Flags/flags_def.md#db_ledger) · `data/maps/drowned_bells.json:283`

### letter

일지 글: 하겐은 오다에게 우리가 올라올 때까지 수문을 붙들어 달라고 썼다. 뒷면의 답은 「미안해요」였다.

영어: Hagen asked Oda to hold the gate until they came up. The answer on the back was "I'm sorry."

조건: 대화 태그 `db_letter`

- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 책상 위의 편지 `hagen_letter` (살펴보기 성공) → [`db_letter`](../10_World_State_and_Flags/flags_def.md#db_letter) · `data/maps/drowned_bells.json:1151`
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 책상 위의 편지 `hagen_letter` (살펴보기 실패) → [`db_letter`](../10_World_State_and_Flags/flags_def.md#db_letter) · `data/maps/drowned_bells.json:1151`

### confessed — 완료

일지 글: 오다가 제 손으로 공고문을 고쳐 썼다.

영어: Oda rewrote the notice in their own hand.

조건: 깃발 `db_oda_confessed`

- 대화 [db_oda/confess](../04_Dialogue_Database/db_oda.md#node-confess) 선택지 1 「하겐한테도 전할게요.」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`); 설득(매력) DC 13 성공) → [`db_oda_confessed`](../10_World_State_and_Flags/flags_def.md#db_oda_confessed) · `data/dialogues/db_oda.json:42`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용); 아이템 얻음: 둑지기 장화 ×1

### exposed — 완료

일지 글: 마을에 알렸다. 오다는 보퉁이 하나를 들고 떠났다.

영어: We told the village. Oda left with a single bundle.

조건: 깃발 `db_oda_exposed`

- 대화 [db_oda/expose](../04_Dialogue_Database/db_oda.md#node-expose) 선택지 1 「(떠나는 뒷모습을 본다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) → [`db_oda_exposed`](../10_World_State_and_Flags/flags_def.md#db_oda_exposed) · `data/dialogues/db_oda.json:46`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### covered — 완료

일지 글: 덮어 두었다. 종골은 여전히 도둑을 미워한다.

영어: We buried it. Bellhollow still hates its thief.

조건: 깃발 `db_oda_covered`

- 대화 [db_oda/cover](../04_Dialogue_Database/db_oda.md#node-cover) 선택지 1 「(받는다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_oda_done`)) → [`db_oda_covered`](../10_World_State_and_Flags/flags_def.md#db_oda_covered) · `data/dialogues/db_oda.json:49`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용); 금화 +90; 아이템 얻음: 둑지기 장화 ×1

### dead_oda — 실패

일지 글: 오다가 죽었다. 그날 밤 수문을 닫은 손이 누구였는지 제 입으로 말할 사람은 이제 없다.

영어: Oda is dead. No one is left who could say, in their own words, whose hand closed the gate that night.

조건: 깃발 `dead_oda_belm`

- [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) (조건 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`); `oda` 죽음) → [`dead_oda_belm`](../10_World_State_and_Flags/flags_def.md#dead_oda_belm) · `data/maps/drowned_bells.json:29`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`db_bell_sold`](../10_World_State_and_Flags/flags_def.md#db_bell_sold) | `db_renna_witness` |
| [`db_oda_done`](../10_World_State_and_Flags/flags_def.md#db_oda_done) | `db_oda_confessed`, `db_oda_covered`, `db_oda_exposed` |
| [`db_oda_left`](../10_World_State_and_Flags/flags_def.md#db_oda_left) | `db_oda_confessed`, `db_oda_covered`, `db_oda_done`, `db_oda_exposed`, `dead_oda_belm` |
| [`dead_oda_belm`](../10_World_State_and_Flags/flags_def.md#dead_oda_belm) | `db_oda_confessed`, `db_oda_covered`, `db_oda_done`, `db_oda_exposed` |

## 결과가 바꾸는 것

**`db_ledger`** (단계 ledger)

- 대화 [db_lasko/greet](../04_Dialogue_Database/db_lasko.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [db_lasko/again](../04_Dialogue_Database/db_lasko.md#node-again) 선택지 1 — 선택지 조건
- 대화 [db_lasko/when](../04_Dialogue_Database/db_lasko.md#node-when) 선택지 2 — 선택지 조건
- 대화 [db_lasko/after](../04_Dialogue_Database/db_lasko.md#node-after) 선택지 1 — 선택지 조건
- 대화 [db_oda/greet](../04_Dialogue_Database/db_oda.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 2 — 선택지 조건
- 대화 [db_oda/quiet](../04_Dialogue_Database/db_oda.md#node-quiet) 선택지 1 — 선택지 조건

**`db_letter`** (단계 letter)

- 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [db_lasko/greet](../04_Dialogue_Database/db_lasko.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [db_lasko/again](../04_Dialogue_Database/db_lasko.md#node-again) 선택지 1 — 선택지 조건
- 대화 [db_lasko/when](../04_Dialogue_Database/db_lasko.md#node-when) 선택지 2 — 선택지 조건
- 대화 [db_lasko/after](../04_Dialogue_Database/db_lasko.md#node-after) 선택지 1 — 선택지 조건
- 대화 [db_oda/greet](../04_Dialogue_Database/db_oda.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 2 — 선택지 조건
- 대화 [db_oda/quiet](../04_Dialogue_Database/db_oda.md#node-quiet) 선택지 1 — 선택지 조건

**`db_oda_confessed`** (단계 confessed)

- 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 사건 장부 `d_db_oda_confessed` — 사건 장부

**`db_oda_exposed`** (단계 exposed)

- 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(c)
- 사건 장부 `d_db_oda_exposed` — 사건 장부

**`db_oda_covered`** (단계 covered)

- 대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 대화 뒤 한마디 조건(tis)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) — 인물·적 등장 조건
- 사건 장부 `d_db_oda_covered` — 사건 장부

**`dead_oda_belm`** (단계 dead_oda)

- [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) — 인물·적 등장 조건(꺼져 있어야 함)
- 이름의 책 `oda_belm` — 이름의 책에 적힘
