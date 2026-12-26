# 건져 올린 몫 (sq_salvage)

> 수문 감개의 손잡이를 남쪽 물가의 인양꾼들이 가져갔다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Salvagers' Share |
| 영어 설명 | The salvagers on the south shore took the crank of the sluice winch. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [촌장 오다 벨름](../03_NPC_Database/oda_belm.md), [뱃사공 핌](../03_NPC_Database/pim.md), [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md) |
| 관련 인물 | [촌장 오다 벨름](../03_NPC_Database/oda_belm.md), [뱃사공 핌](../03_NPC_Database/pim.md), [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md) |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 끝나는 단계 | `cleared`, `dealt`, `dead`, `done` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/drowned_bells_quests.json:7` |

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
  Q(["퀘스트 시작<br/>건져 올린 몫"])
  p1["촌장 오다 벨름<br/>대화 db_oda/ask 1번<br/>손잡이부터 찾아올게요."]:::src
  p2["촌장 오다 벨름<br/>대화 db_oda/thief 1번<br/>그럼 라스코 둔의 아버지네요."]:::src
  p3["뱃사공 핌<br/>대화 db_pim/lasko 1번<br/>고마워. 그물 밑이라 이거지."]:::src
  p4["종골 살펴보기 마을 공고문  village_notice "]:::src
  p5["인양꾼 라스코 둔<br/>대화 db_lasko/nodeal<br/>건진 건 셋으로 나누자. 마을, 너희, 우리…<br/>판정 설득(매력) DC 13 실패"]:::src
  p6["인양꾼 라스코 둔<br/>대화 db_lasko/bye<br/>(물러난다)"]:::src
  p7["인양꾼 라스코 둔<br/>대화 db_lasko/deal 1번<br/>(악수한다)<br/>판정 설득(매력) DC 13 성공"]:::src
  p8["인양꾼 라스코 둔<br/>대화 db_lasko/father 1번<br/>손잡이 줘. 같이 열자."]:::src
  p9["인양꾼 라스코 둔<br/>대화 db_lasko/buy 1번<br/>(손잡이를 받는다)<br/>판정 금화 60 지불"]:::src
  p10["인양꾼 라스코 둔<br/>대화 db_lasko/scared 1번<br/>(손잡이를 챙긴다)<br/>판정 위협(매력) DC 14 성공"]:::src
  ms_db_handle["그 밖의 시작 2곳"]:::src
  p11["인양꾼 라스코 둔<br/>대화 db_lasko/fight<br/>(칼을 뽑는다)"]:::src
  s_dunn["마을은 바엘 둔이 수문을 망가뜨렸다고 한다. 라스코 둔은 그의…"]
  s_handle["수문 손잡이를 손에 넣었다. 둑 위의 감개에 끼우면 된다."]
  m_db_handle["그 밖의 2곳"]:::src
  s_fought["인양꾼들과 싸웠다."]
  s_cleared(["완료<br/>라스코 아버지의 누명을 벗겨 주었다. 인양꾼들은 이제 이웃이다…"]):::done
  p12["인양꾼 라스코 둔<br/>대화 db_lasko/father2<br/>당신 아버지 일이야. (글을 보여 준다)"]:::src
  s_dealt(["완료<br/>몫을 나누기로 했다. 인양꾼들이 아랫마을에서 짐을 끌어 올린다…"]):::done
  p13["종골 물체·장치  sluice_winch <br/>장치 작동"]:::src
  p14["종골 물체·장치  sluice_gear <br/>장치 작동"]:::src
  s_dead(["완료<br/>라스코 둔이 죽었다. 깃발은 그대로 걸려 있다."]):::done
  p15["종골의 인양꾼 라스코 둔( lasko )<br/> lasko  죽음(death_flags)"]:::src
  s_done(["완료<br/>손잡이가 감개에 맞았다. 물이 빠졌다."]):::done
  z1["이어지는 퀘스트<br/>물 밑의 종"]:::next
  Q -. "db_handle" .-> p13
  Q -.-> p12
  Q -.-> p14
  Q -.-> p15
  m_db_handle --> s_handle
  ms_db_handle --> Q
  p1 --> Q
  p10 --> Q
  p10 --> s_handle
  p11 --> Q
  p11 --> s_fought
  p12 --> s_cleared
  p13 --> s_dealt
  p13 --> s_done
  p14 --> s_dealt
  p14 --> s_done
  p15 --> s_dead
  p2 --> Q
  p3 --> Q
  p4 --> Q
  p4 --> s_dunn
  p5 --> Q
  p6 --> Q
  p7 --> Q
  p7 --> s_dealt
  p7 --> s_handle
  p8 --> Q
  p8 --> s_cleared
  p8 --> s_dealt
  p8 --> s_handle
  p9 --> Q
  p9 --> s_handle
  s_dealt ==> z1
```

## 시작 조건

**`db_salvage_known`**

- 대화 [db_oda/ask](../04_Dialogue_Database/db_oda.md#node-ask) 선택지 1 「손잡이부터 찾아올게요.」 (조건 꺼짐(`db_lower_dry`)) · `data/dialogues/db_oda.json:26`
- 대화 [db_oda/thief](../04_Dialogue_Database/db_oda.md#node-thief) 선택지 1 「그럼 라스코 둔의 아버지네요.」 · `data/dialogues/db_oda.json:29`
- 대화 [db_pim/lasko](../04_Dialogue_Database/db_pim.md#node-lasko) 선택지 1 「고마워. 그물 밑이라 이거지.」 · `data/dialogues/db_pim.json:12`

**대화 태그 `db_notice`**

- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 마을 공고문 `village_notice` (살펴보기 성공) · `data/maps/drowned_bells.json:315`

**`db_lasko_met`**

- 대화 [db_lasko/nodeal](../04_Dialogue_Database/db_lasko.md#node-nodeal) 「건진 건 셋으로 나누자. 마을, 너희, 우리.」 (설득(매력) DC 13 실패) · `data/dialogues/db_lasko.json:15`
- 대화 [db_lasko/bye](../04_Dialogue_Database/db_lasko.md#node-bye) 「(물러난다)」 · `data/dialogues/db_lasko.json:24`

**`db_handle`**

- 대화 [db_lasko/deal](../04_Dialogue_Database/db_lasko.md#node-deal) 선택지 1 「(악수한다)」 (설득(매력) DC 13 성공) · `data/dialogues/db_lasko.json:14`
- 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1 「손잡이 줘. 같이 열자.」 (조건 (`db_ledger` 또는 `db_letter`)) · `data/dialogues/db_lasko.json:16`
- 대화 [db_lasko/buy](../04_Dialogue_Database/db_lasko.md#node-buy) 선택지 1 「(손잡이를 받는다)」 (금화 60 지불) · `data/dialogues/db_lasko.json:17`
- 대화 [db_lasko/scared](../04_Dialogue_Database/db_lasko.md#node-scared) 선택지 1 「(손잡이를 챙긴다)」 (위협(매력) DC 14 성공) · `data/dialogues/db_lasko.json:18`
- [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음(death_flags)) · `data/maps/drowned_bells.json:106`
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` (조건 꺼짐(`db_handle`); 살펴보기 성공) · `data/maps/drowned_bells.json:331`

**대화 태그 `db_handle`**

- 대화 [db_lasko/deal](../04_Dialogue_Database/db_lasko.md#node-deal) 선택지 1 「(악수한다)」 (설득(매력) DC 13 성공) · `data/dialogues/db_lasko.json:14`
- 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1 「손잡이 줘. 같이 열자.」 (조건 (`db_ledger` 또는 `db_letter`)) · `data/dialogues/db_lasko.json:16`
- 대화 [db_lasko/buy](../04_Dialogue_Database/db_lasko.md#node-buy) 선택지 1 「(손잡이를 받는다)」 (금화 60 지불) · `data/dialogues/db_lasko.json:17`
- 대화 [db_lasko/scared](../04_Dialogue_Database/db_lasko.md#node-scared) 선택지 1 「(손잡이를 챙긴다)」 (위협(매력) DC 14 성공) · `data/dialogues/db_lasko.json:18`
- [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음(death_flags)) · `data/maps/drowned_bells.json:106`
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` (조건 꺼짐(`db_handle`); 살펴보기 성공) · `data/maps/drowned_bells.json:331`

**`db_salvage_fight`**

- 대화 [db_lasko/fight](../04_Dialogue_Database/db_lasko.md#node-fight) 「(칼을 뽑는다)」 · `data/dialogues/db_lasko.json:19`

## 단계와 풀이 길

### dunn

일지 글: 마을은 바엘 둔이 수문을 망가뜨렸다고 한다. 라스코 둔은 그의 아들이다.

영어: The village blames Bael Dunn for the gate. Lasko Dunn is his child.

조건: 대화 태그 `db_notice`

- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 마을 공고문 `village_notice` (살펴보기 성공) → [`db_notice`](../10_World_State_and_Flags/flags_def.md#db_notice) · `data/maps/drowned_bells.json:315`

### handle

일지 글: 수문 손잡이를 손에 넣었다. 둑 위의 감개에 끼우면 된다.

영어: We have the crank. It goes on the winch, up on the dam.

조건: (깃발 `db_handle` 또는 대화 태그 `db_handle`)

- 대화 [db_lasko/deal](../04_Dialogue_Database/db_lasko.md#node-deal) 선택지 1 「(악수한다)」 (설득(매력) DC 13 성공) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/dialogues/db_lasko.json:14`
- 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1 「손잡이 줘. 같이 열자.」 (조건 (`db_ledger` 또는 `db_letter`)) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/dialogues/db_lasko.json:16`
- 대화 [db_lasko/buy](../04_Dialogue_Database/db_lasko.md#node-buy) 선택지 1 「(손잡이를 받는다)」 (금화 60 지불) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/dialogues/db_lasko.json:17`
- 대화 [db_lasko/scared](../04_Dialogue_Database/db_lasko.md#node-scared) 선택지 1 「(손잡이를 챙긴다)」 (위협(매력) DC 14 성공) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/dialogues/db_lasko.json:18`
- [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음(death_flags)) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/maps/drowned_bells.json:106`
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` (조건 꺼짐(`db_handle`); 살펴보기 성공) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/maps/drowned_bells.json:331`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +30(맵별 배율 적용); 경험치 +45(맵별 배율 적용); 경험치 +60(맵별 배율 적용); 아이템 얻음: 인양꾼의 갈고리 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [db_lasko/deal](../04_Dialogue_Database/db_lasko.md#node-deal) 선택지 1 「(악수한다)」 (설득(매력) DC 13 성공) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/dialogues/db_lasko.json:14`
- 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1 「손잡이 줘. 같이 열자.」 (조건 (`db_ledger` 또는 `db_letter`)) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/dialogues/db_lasko.json:16`
- 대화 [db_lasko/buy](../04_Dialogue_Database/db_lasko.md#node-buy) 선택지 1 「(손잡이를 받는다)」 (금화 60 지불) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/dialogues/db_lasko.json:17`
- 대화 [db_lasko/scared](../04_Dialogue_Database/db_lasko.md#node-scared) 선택지 1 「(손잡이를 챙긴다)」 (위협(매력) DC 14 성공) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/dialogues/db_lasko.json:18`
- [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음(death_flags)) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/maps/drowned_bells.json:106`
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` (조건 꺼짐(`db_handle`); 살펴보기 성공) → [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) · `data/maps/drowned_bells.json:331`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +30(맵별 배율 적용); 경험치 +45(맵별 배율 적용); 경험치 +60(맵별 배율 적용); 아이템 얻음: 인양꾼의 갈고리 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### fought

일지 글: 인양꾼들과 싸웠다.

영어: It came to blows with the salvagers.

조건: 깃발 `db_salvage_fight`

- 대화 [db_lasko/fight](../04_Dialogue_Database/db_lasko.md#node-fight) 「(칼을 뽑는다)」 → [`db_salvage_fight`](../10_World_State_and_Flags/flags_def.md#db_salvage_fight) · `data/dialogues/db_lasko.json:19`

### cleared — 완료

일지 글: 라스코 아버지의 누명을 벗겨 주었다. 인양꾼들은 이제 이웃이다.

영어: We cleared the name of Lasko's father. The salvagers are neighbors now.

조건: 깃발 `db_lasko_cleared`

- 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1 「손잡이 줘. 같이 열자.」 (조건 (`db_ledger` 또는 `db_letter`)) → [`db_lasko_cleared`](../10_World_State_and_Flags/flags_def.md#db_lasko_cleared) · `data/dialogues/db_lasko.json:16`
- 대화 [db_lasko/father2](../04_Dialogue_Database/db_lasko.md#node-father2) 「당신 아버지 일이야. (글을 보여 준다)」 (조건 (`db_ledger` 또는 `db_letter`) 그리고 꺼짐(`db_lasko_cleared`)) → [`db_lasko_cleared`](../10_World_State_and_Flags/flags_def.md#db_lasko_cleared) · `data/dialogues/db_lasko.json:23`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +30(맵별 배율 적용); 경험치 +60(맵별 배율 적용); 아이템 얻음: 인양꾼의 갈고리 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### dealt — 완료

일지 글: 몫을 나누기로 했다. 인양꾼들이 아랫마을에서 짐을 끌어 올린다.

영어: We agreed on shares. The salvagers are hauling goods out of the lower village.

조건: (깃발 `db_lower_dry` 그리고 깃발 `db_salvage_deal`)

- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` (조건 `db_handle` 그리고 꺼짐(`db_lower_dry`); 장치 작동) → [`db_lower_dry`](../10_World_State_and_Flags/flags_def.md#db_lower_dry) · `data/maps/drowned_bells.json:163`
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_gear` (조건 꺼짐(`db_lower_dry`); 장치 작동) → [`db_lower_dry`](../10_World_State_and_Flags/flags_def.md#db_lower_dry) · `data/maps/drowned_bells.json:181`
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [db_lasko/deal](../04_Dialogue_Database/db_lasko.md#node-deal) 선택지 1 「(악수한다)」 (설득(매력) DC 13 성공) → [`db_salvage_deal`](../10_World_State_and_Flags/flags_def.md#db_salvage_deal) · `data/dialogues/db_lasko.json:14`
- 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1 「손잡이 줘. 같이 열자.」 (조건 (`db_ledger` 또는 `db_letter`)) → [`db_salvage_deal`](../10_World_State_and_Flags/flags_def.md#db_salvage_deal) · `data/dialogues/db_lasko.json:16`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +45(맵별 배율 적용); 경험치 +60(맵별 배율 적용); 아이템 얻음: 인양꾼의 갈고리 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### dead — 완료

일지 글: 라스코 둔이 죽었다. 깃발은 그대로 걸려 있다.

영어: Lasko Dunn is dead. The flag still hangs.

조건: 깃발 `db_lasko_dead`

- [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 죽음(death_flags)) → [`db_lasko_dead`](../10_World_State_and_Flags/flags_def.md#db_lasko_dead) · `data/maps/drowned_bells.json:106`

### done — 완료

일지 글: 손잡이가 감개에 맞았다. 물이 빠졌다.

영어: The crank fit the winch, and the water went out.

조건: 깃발 `db_lower_dry`

- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` (조건 `db_handle` 그리고 꺼짐(`db_lower_dry`); 장치 작동) → [`db_lower_dry`](../10_World_State_and_Flags/flags_def.md#db_lower_dry) · `data/maps/drowned_bells.json:163`
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_gear` (조건 꺼짐(`db_lower_dry`); 장치 작동) → [`db_lower_dry`](../10_World_State_and_Flags/flags_def.md#db_lower_dry) · `data/maps/drowned_bells.json:181`
- 시뮬레이션에서 켜짐: side, side_fight

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_lasko_dunn`](../10_World_State_and_Flags/flags_def.md#dead_lasko_dunn) | `db_lasko_cleared`, `db_lasko_dead`, `db_lasko_met`, `db_salvage_deal`, `db_salvage_fight` |

## 결과가 바꾸는 것

**`db_handle`** (단계 handle)

- 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(after)
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` — 살펴보기 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건

**`db_handle`** (단계 handle)

- 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(after)
- [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker` — 살펴보기 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건

**`db_lasko_cleared`** (단계 cleared)

- 대화 [db_diver](../04_Dialogue_Database/db_diver.md) — 시작 노드 갈림(b)
- 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(friend)
- 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 대화 뒤 한마디 조건(sayra)
- 대화 [db_lasko/after](../04_Dialogue_Database/db_lasko.md#node-after) 선택지 1 — 선택지 조건(꺼져 있어야 함)

**`db_lower_dry`** (단계 dealt)

- 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_0`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_1`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_2`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_3`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 종 울리는 망자(`drowned_4`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_gear` — 장치 사용 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md) 물 `lower` — 물이 빠지는 조건
- [종골](../02_World_and_Maps/drowned_bells.md) 화면 `mood6` — 빛과 색이 바뀜
- 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 dry

**`db_salvage_deal`** (단계 dealt)

- 대화 [db_diver](../04_Dialogue_Database/db_diver.md) — 시작 노드 갈림(b)
- 대화 [db_pim_bell/greet](../04_Dialogue_Database/db_pim_bell.md#node-greet) 선택지 3 — 선택지 조건

**`db_lower_dry`** (단계 done)

- 대화 [db_oda/again](../04_Dialogue_Database/db_oda.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_0`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_1`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_2`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`drowned_3`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md)의 종 울리는 망자(`drowned_4`) — 인물·적 등장 조건
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch` — 장치 사용 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_gear` — 장치 사용 조건(꺼져 있어야 함)
- [종골](../02_World_and_Maps/drowned_bells.md) 물 `lower` — 물이 빠지는 조건
- [종골](../02_World_and_Maps/drowned_bells.md) 화면 `mood6` — 빛과 색이 바뀜
- 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 dry

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [물 밑의 종](../05_Quest_Database/sq_bell_below.md) | `db_lower_dry` — 퀘스트 단계 dry |
