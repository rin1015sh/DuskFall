# 열셋 (torvan_thirteen)

> 행렬 호위 토르방은 짐이 사람인 줄 모르고 지켰다. 죽은 열셋을 묻기 전에는 어디에도 가지 않는다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Thirteen |
| 영어 설명 | Torvan guarded the caravan without knowing its cargo was people. He is going nowhere until the thirteen dead are buried. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 관련 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 끝나는 단계 | `joined` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:171` |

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
  Q(["퀘스트 시작<br/>열셋"])
  p1["토르방 하르크<br/>대화 recruit_torvan/greet"]:::src
  p2["토르방 하르크<br/>대화 recruit_torvan_march/stranger"]:::src
  s_cargo["토르방에게 창살 달린 마차에 무엇이 실렸는지 말했다."]
  p3["토르방 하르크<br/>대화 recruit_torvan/cargo<br/>창살 달린 마차요. 저, 거기 실려 왔어요."]:::src
  p4["토르방 하르크<br/>대화 recruit_torvan_march/one_of<br/>그중 하나가 나예요."]:::src
  p5["토르방 하르크<br/>대화 torvan_graves/cargo<br/>창살 달린 마차요. 저, 거기 실려 왔어요."]:::src
  s_asked["같이 가자는 말은 거절당했다. 그는 사당 옆에 사람들을 묻겠다…"]
  p6["토르방 하르크<br/>대화 recruit_torvan/refuse<br/>같이 가요. 혼자서는 무리예요."]:::src
  s_graves["마지막 무덤을 같이 팠다."]
  p7["토르방 하르크<br/>대화 torvan_graves/dig<br/>(말없이 삽을 하나 더 집는다)"]:::src
  s_unsure["토르방은 아직 우리를 모르겠다고 한다. 하는 일을 보고 정하겠…"]
  p8["토르방 하르크<br/>대화 torvan_graves/ask_cold<br/>같이 가자는 말, 아직 유효해요."]:::src
  s_joined(["완료<br/>토르방이 왼쪽에 섰다."]):::done
  p9["토르방 하르크<br/>대화 recruit_torvan_march/join<br/>밀가루가 아니라는 거, 우리 둘은 알죠. 같…"]:::src
  p10["토르방 하르크<br/>대화 recruit_torvan_march/join_cold<br/>그거면 돼요."]:::src
  p11["토르방 하르크<br/>대화 torvan_graves/join<br/>그럴게요. 몇 번을 물어도요."]:::src
  p12["토르방 하르크<br/>대화 torvan_graves/join_honest<br/>대답 못 할 때도 있을 거예요. 그때는 그렇…"]:::src
  m_torvan_recruited["그 밖의 1곳"]:::src
  z1["이어지는 퀘스트<br/>일곱째 관문"]:::next
  Q -. "torvan_met" .-> p11
  Q -. "torvan_met" .-> p12
  Q -. "torvan_met" .-> p5
  Q -. "torvan_met" .-> p7
  Q -. "torvan_met" .-> p8
  Q -.-> p10
  Q -.-> p3
  Q -.-> p4
  Q -.-> p6
  Q -.-> p9
  m_torvan_recruited --> s_joined
  p1 --> Q
  p10 --> s_joined
  p11 --> s_joined
  p12 --> s_joined
  p2 --> Q
  p3 --> s_cargo
  p4 --> s_cargo
  p5 --> s_cargo
  p6 --> s_asked
  p7 --> s_graves
  p8 --> s_unsure
  p9 --> s_joined
  s_graves -. "torvan_graves_done" .-> p11
  s_graves -. "torvan_graves_done" .-> p12
  s_graves -. "torvan_graves_done" .-> p8
  s_joined ==> z1
```

## 시작 조건

**`torvan_met`**

- 대화 [recruit_torvan/greet](../04_Dialogue_Database/recruit_torvan.md#node-greet) · `data/dialogues/recruit_torvan.json:18`
- 대화 [recruit_torvan_march/stranger](../04_Dialogue_Database/recruit_torvan_march.md#node-stranger) · `data/dialogues/recruit_torvan_march.json:16`

## 단계와 풀이 길

### cargo

일지 글: 토르방에게 창살 달린 마차에 무엇이 실렸는지 말했다.

영어: Told Torvan what the barred wagon was carrying.

조건: 깃발 `torvan_knows_cargo`

- 대화 [recruit_torvan/cargo](../04_Dialogue_Database/recruit_torvan.md#node-cargo) 「창살 달린 마차요. 저, 거기 실려 왔어요.」 (조건 `tc_prisoner` 그리고 꺼짐(`torvan_knows_cargo`)) → [`torvan_knows_cargo`](../10_World_State_and_Flags/flags_stuv.md#torvan_knows_cargo) · `data/dialogues/recruit_torvan.json:36`
- 대화 [recruit_torvan_march/one_of](../04_Dialogue_Database/recruit_torvan_march.md#node-one_of) 「그중 하나가 나예요.」 (조건 `tc_prisoner`) → [`torvan_knows_cargo`](../10_World_State_and_Flags/flags_stuv.md#torvan_knows_cargo) · `data/dialogues/recruit_torvan_march.json:21`
- 대화 [torvan_graves/cargo](../04_Dialogue_Database/torvan_graves.md#node-cargo) 「창살 달린 마차요. 저, 거기 실려 왔어요.」 (조건 `tc_prisoner` 그리고 꺼짐(`torvan_knows_cargo`)) → [`torvan_knows_cargo`](../10_World_State_and_Flags/flags_stuv.md#torvan_knows_cargo) · `data/dialogues/torvan_graves.json:36`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### asked

일지 글: 같이 가자는 말은 거절당했다. 그는 사당 옆에 사람들을 묻겠다고 했다.

영어: He would not come along. He means to bury them by the shrine.

조건: 깃발 `torvan_asked`

- 대화 [recruit_torvan/refuse](../04_Dialogue_Database/recruit_torvan.md#node-refuse) 「같이 가요. 혼자서는 무리예요.」 → [`torvan_asked`](../10_World_State_and_Flags/flags_stuv.md#torvan_asked) · `data/dialogues/recruit_torvan.json:65`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### graves

일지 글: 마지막 무덤을 같이 팠다.

영어: Dug the last grave with him.

조건: 깃발 `torvan_graves_done`

- 대화 [torvan_graves/dig](../04_Dialogue_Database/torvan_graves.md#node-dig) 「(말없이 삽을 하나 더 집는다)」 (조건 꺼짐(`torvan_graves_done`)) → [`torvan_graves_done`](../10_World_State_and_Flags/flags_stuv.md#torvan_graves_done) · `data/dialogues/torvan_graves.json:21`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 관계(본 일의 표식): 희생(`sacrifice`)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### unsure

일지 글: 토르방은 아직 우리를 모르겠다고 한다. 하는 일을 보고 정하겠다고.

영어: Torvan says he does not know us yet. He will decide by what we do.

조건: 깃발 `torvan_unsure`

- 대화 [torvan_graves/ask_cold](../04_Dialogue_Database/torvan_graves.md#node-ask_cold) 「같이 가자는 말, 아직 유효해요.」 (조건 `torvan_graves_done` 그리고 꺼짐([마음이 기욺(호감 +2 이상): torvan])) → [`torvan_unsure`](../10_World_State_and_Flags/flags_stuv.md#torvan_unsure) · `data/dialogues/torvan_graves.json:28`
- 시뮬레이션에서 켜짐: solo

### joined — 완료

일지 글: 토르방이 왼쪽에 섰다.

영어: Torvan took the left side.

조건: 깃발 `torvan_recruited`

- 대화 [recruit_torvan_march/join](../04_Dialogue_Database/recruit_torvan_march.md#node-join) 「밀가루가 아니라는 거, 우리 둘은 알죠. 같이 알아봐요.」 (조건 꺼짐([마음이 상함(호감 0 미만): torvan])) → [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) · `data/dialogues/recruit_torvan_march.json:37`
- 대화 [recruit_torvan_march/join_cold](../04_Dialogue_Database/recruit_torvan_march.md#node-join_cold) 「그거면 돼요.」 (조건 [마음이 상함(호감 0 미만): torvan]) → [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) · `data/dialogues/recruit_torvan_march.json:38`
- 대화 [torvan_graves/join](../04_Dialogue_Database/torvan_graves.md#node-join) 「그럴게요. 몇 번을 물어도요.」 (조건 `torvan_graves_done` 그리고 [마음이 기욺(호감 +2 이상): torvan]) → [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) · `data/dialogues/torvan_graves.json:34`
- 대화 [torvan_graves/join_honest](../04_Dialogue_Database/torvan_graves.md#node-join_honest) 「대답 못 할 때도 있을 거예요. 그때는 그렇다고 말할게요.」 (조건 `torvan_graves_done` 그리고 [마음이 기욺(호감 +2 이상): torvan]) → [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) · `data/dialogues/torvan_graves.json:35`
- 대화 [torvan_graves/forced](../04_Dialogue_Database/torvan_graves.md#node-forced) 「일어나. 죽은 놈들은 어디 안 가. 네 칼이 필요해.」 (조건 꺼짐(`torvan_pushed`); 위협(매력) DC 14 성공) → [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) · `data/dialogues/torvan_graves.json:48`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 관계(본 일의 표식): 잔혹(`cruelty`); 동료 관계(본 일의 표식): 정직(`honesty`); 동료 영입: 토르방 하르크
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`torvan_at_march`](../10_World_State_and_Flags/flags_stuv.md#torvan_at_march) | `torvan_asked`, `torvan_graves_done`, `torvan_unsure` |
| [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) | `torvan_asked`, `torvan_graves_done`, `torvan_knows_cargo`, `torvan_met`, `torvan_unsure` |
| `warm:torvan` | `torvan_unsure` |

## 결과가 바꾸는 것

**`torvan_knows_cargo`** (단계 cargo)

- 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 — 선택지 조건
- 대화 [recruit_torvan/refuse](../04_Dialogue_Database/recruit_torvan.md#node-refuse) — 조건부 대사
- 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 — 선택지 조건

**`torvan_graves_done`** (단계 graves)

- 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) — 조건부 대사
- 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 4 — 선택지 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story3` — 바닥 이야기 장면이 나타남

**`torvan_recruited`** (단계 joined)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)
- 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 시작
- 에필로그 `torvan` — 에필로그 묶음 torvan

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [일곱째 관문](../05_Quest_Database/cq_torvan.md) | `torvan_recruited` — 퀘스트 시작 |
