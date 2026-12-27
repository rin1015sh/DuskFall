# 점 찍힌 이름 (leonic_roll)

> 바르탄의 둘째 딸 레오닉은 아버지를 의심하지 못한다. 근거를 보기 전에는 믿지 않는 것이 자식의 도리라고 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Dotted Names |
| 영어 설명 | Leonic, Vartan's second daughter, can't bring herself to doubt her father. A child's duty, she says, is not to believe it until there is something to be seen. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 관련 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md), [오드릭 바르탄](../03_NPC_Database/odric.md) |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 끝나는 단계 | `joined` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:261` |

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
  Q(["퀘스트 시작<br/>점 찍힌 이름"])
  p1["레오닉 바르탄<br/>대화 recruit_leonic/ask<br/>같이 다닐래요? 손등 얘기할 사람도 필요하잖…"]:::src
  s_roll["피난민 명단에 점 찍힌 이름이 일흔 개 있다."]
  p2["바르탄 영지 살펴보기 피난민 명단  camp_roll "]:::src
  s_secret["레오닉의 그림자 이야기는 아무에게도 하지 않기로 했다."]
  p3["레오닉 바르탄<br/>대화 recruit_leonic/kept<br/>아무한테도 말 안 할게요. 아버지한테도요."]:::src
  s_ledger["레오닉이 아버지의 장부를 읽었다."]
  p4["레오닉 바르탄<br/>대화 recruit_leonic/ledger<br/>장부예요. 11년 치가 다 적혀 있어요."]:::src
  s_told["영주 앞에서 레오닉의 비밀을 꺼냈다."]
  p5["오드릭 바르탄<br/>대화 tithe_night/told_shadow<br/>따님 그림자가 반 박자 늦더라고요. 이 사람…"]:::src
  s_joined(["완료<br/>레오닉이 영지를 나섰다."]):::done
  p6["레오닉 바르탄<br/>대화 recruit_leonic/join<br/>직접 확인해 봐요. 아무한테도 말 안 할 테…"]:::src
  p7["레오닉 바르탄<br/>대화 recruit_leonic/join_ask<br/>아버지한테 직접 물어봐요. 우리가 옆에 있을…"]:::src
  p8["레오닉 바르탄<br/>대화 recruit_leonic/join_after<br/>그럼 우리랑 가요."]:::src
  p9["레오닉 바르탄<br/>대화 recruit_leonic/join_cold<br/>내가 또 그런 짓을 하려고 하면, 말해 줄 …"]:::src
  z1["이어지는 퀘스트<br/>등불 값"]:::next
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p2 --> s_roll
  p3 --> s_secret
  p4 --> s_ledger
  p5 --> s_told
  p6 --> s_joined
  p7 --> s_joined
  p8 --> s_joined
  p9 --> s_joined
  s_joined ==> z1
  s_roll -. "camp_roll_seen" .-> p6
  s_secret -. "leonic_secret_kept" .-> p6
```

## 시작 조건

**`leonic_asked`**

- 대화 [recruit_leonic/ask](../04_Dialogue_Database/recruit_leonic.md#node-ask) 「같이 다닐래요? 손등 얘기할 사람도 필요하잖아요.」 (조건 꺼짐(`leonic_asked`)) · `data/dialogues/recruit_leonic.json:32`

## 단계와 풀이 길

### roll

일지 글: 피난민 명단에 점 찍힌 이름이 일흔 개 있다.

영어: Seventy names on the refugee roll have a dot beside them.

조건: 깃발 `camp_roll_seen`

- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 피난민 명단 `camp_roll` (살펴보기 성공) → [`camp_roll_seen`](../10_World_State_and_Flags/flags_abc.md#camp_roll_seen) · `data/maps/vartan_march.json:1973`

### secret

일지 글: 레오닉의 그림자 이야기는 아무에게도 하지 않기로 했다.

영어: Promised to tell no one about Leonic's shadow.

조건: 깃발 `leonic_secret_kept`

- 대화 [recruit_leonic/kept](../04_Dialogue_Database/recruit_leonic.md#node-kept) 「아무한테도 말 안 할게요. 아버지한테도요.」 (조건 `leonic_shadow_lag` 그리고 꺼짐(`leonic_secret_kept`)) → [`leonic_secret_kept`](../10_World_State_and_Flags/flags_klmn.md#leonic_secret_kept) · `data/dialogues/recruit_leonic.json:26`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 관계(본 일의 표식): 정직(`honesty`)
- 시뮬레이션에서 켜짐: alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### ledger

일지 글: 레오닉이 아버지의 장부를 읽었다.

영어: Leonic read her father's ledger.

조건: 깃발 `leonic_read_ledger`

- 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 「장부예요. 11년 치가 다 적혀 있어요.」 (조건 `tithe_ledger_found` 그리고 꺼짐(`leonic_read_ledger`)) → [`leonic_read_ledger`](../10_World_State_and_Flags/flags_klmn.md#leonic_read_ledger) · `data/dialogues/recruit_leonic.json:49`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 관계(본 일의 표식): 정직(`honesty`)
- 시뮬레이션에서 켜짐: black

### told

일지 글: 영주 앞에서 레오닉의 비밀을 꺼냈다.

영어: Brought up Leonic's secret in front of the lord.

조건: 깃발 `leonic_secret_told`

- 대화 [tithe_night/told_shadow](../04_Dialogue_Database/tithe_night.md#node-told_shadow) 「따님 그림자가 반 박자 늦더라고요. 이 사람들 앞에서 이유를 말해 볼까요?」 (조건 `leonic_pact_glimpsed` 그리고 꺼짐([동행: leonic]) 그리고 꺼짐(`leonic_recruited`)) → [`leonic_secret_told`](../10_World_State_and_Flags/flags_klmn.md#leonic_secret_told) · `data/dialogues/tithe_night.json:50`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 관계(본 일의 표식): 기만(`deceit`)
- 시뮬레이션에서 켜짐: x_rite

### joined — 완료

일지 글: 레오닉이 영지를 나섰다.

영어: Leonic left the estate.

조건: 깃발 `leonic_recruited`

- 대화 [recruit_leonic/join](../04_Dialogue_Database/recruit_leonic.md#node-join) 「직접 확인해 봐요. 아무한테도 말 안 할 테니까.」 (조건 `camp_roll_seen` 그리고 `leonic_secret_kept` 그리고 꺼짐([마음이 상함(호감 0 미만): leonic])) → [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) · `data/dialogues/recruit_leonic.json:55`
- 대화 [recruit_leonic/join_ask](../04_Dialogue_Database/recruit_leonic.md#node-join_ask) 「아버지한테 직접 물어봐요. 우리가 옆에 있을게요.」 (조건 `tithe_ledger_found` 그리고 꺼짐(`leonic_read_ledger`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic])) → [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) · `data/dialogues/recruit_leonic.json:56`
- 대화 [recruit_leonic/join_after](../04_Dialogue_Database/recruit_leonic.md#node-join_after) 「그럼 우리랑 가요.」 → [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) · `data/dialogues/recruit_leonic.json:57`
- 대화 [recruit_leonic/join_cold](../04_Dialogue_Database/recruit_leonic.md#node-join_cold) 「내가 또 그런 짓을 하려고 하면, 말해 줄 사람이 필요해서요.」 (조건 [마음이 상함(호감 0 미만): leonic]) → [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) · `data/dialogues/recruit_leonic.json:63`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 영입: 레오닉 바르탄
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | `leonic_secret_told` |
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | `leonic_secret_told` |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | `leonic_secret_told` |
| `leonic_in_party` | `leonic_secret_told` |
| [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) | `leonic_asked`, `leonic_read_ledger`, `leonic_secret_kept`, `leonic_secret_told` |

## 결과가 바꾸는 것

**`camp_roll_seen`** (단계 roll)

- 대화 [recruit_leonic/greet](../04_Dialogue_Database/recruit_leonic.md#node-greet) 선택지 5 — 선택지 조건

**`leonic_secret_kept`** (단계 secret)

- 대화 [recruit_leonic/shadow](../04_Dialogue_Database/recruit_leonic.md#node-shadow) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_leonic/roll](../04_Dialogue_Database/recruit_leonic.md#node-roll) 선택지 1 — 선택지 조건
- 대화 [recruit_leonic/roll](../04_Dialogue_Database/recruit_leonic.md#node-roll) 선택지 2 — 선택지 조건(꺼져 있어야 함)

**`leonic_read_ledger`** (단계 ledger)

- 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_leonic/after_given](../04_Dialogue_Database/recruit_leonic.md#node-after_given) 선택지 1 — 선택지 조건(꺼져 있어야 함)

**`leonic_secret_told`** (단계 told)

- 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 1 — 선택지 조건
- 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 4 — 선택지 조건(꺼져 있어야 함)

**`leonic_recruited`** (단계 joined)

- 대화 [tithe_night/greet](../04_Dialogue_Database/tithe_night.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [레오닉 바르탄](../03_NPC_Database/leonic.md)(`leonic`) — 인물·적 등장 조건(꺼져 있어야 함)
- 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 시작
- 에필로그 `leonic` — 에필로그 묶음 leonic

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [등불 값](../05_Quest_Database/cq_leonic.md) | `leonic_recruited` — 퀘스트 시작 |
