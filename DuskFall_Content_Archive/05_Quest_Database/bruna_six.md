# 여섯 사람의 이름 (bruna_six)

> 브루나는 이름도 못 불러 준 무덤 여섯을 두고는 떠나지 못한다. 다리에서 통행세 대신 신발을 빼앗긴 사람들이라고 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Six Names |
| 영어 설명 | Bruna can't leave six graves with no names on them. The bridge took these people's shoes in place of a toll. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 관련 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 끝나는 단계 | `joined` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:247` |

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
  Q(["퀘스트 시작<br/>여섯 사람의 이름"])
  p1["브루나 오스케<br/>대화 recruit_bruna/ask<br/>여섯 맞아요. 이제 삽 내려놔도 돼요. 같이…"]:::src
  s_found["다리 통행세 판 뒤에 여섯 사람의 이름이 적혀 있었다."]
  p2["잿개울 골짜기 살펴보기 통행세 판  toll_board "]:::src
  s_named["브루나가 여섯 이름을 불러 주었다."]
  p3["브루나 오스케<br/>대화 recruit_bruna/names<br/>이름을 찾았어요. 다리 통행세 판에 적혀 있…"]:::src
  p4["브루나 오스케<br/>대화 recruit_bruna/names_cold<br/>이름을 찾았어요. 다리 통행세 판에 적혀 있…"]:::src
  p5["브루나 오스케<br/>대화 recruit_bruna_camp/names<br/>사당의 여섯 사람, 이름을 찾았어요."]:::src
  s_minded["농가에 들어온 니브 할매가 무덤을 봐 주기로 했다."]
  p6["브루나 오스케<br/>대화 recruit_bruna/keeper<br/>농가에 고블린 할머니가 들어왔어요. 무덤을 …"]:::src
  s_march["브루나는 바르탄 캠프에 와 있다."]
  p7["브루나 오스케<br/>대화 recruit_bruna_camp/greet"]:::src
  s_joined(["완료<br/>브루나가 삽을 메고 따라나섰다."]):::done
  p8["브루나 오스케<br/>대화 recruit_bruna/join<br/>이제 갈 수 있겠어요?"]:::src
  p9["브루나 오스케<br/>대화 recruit_bruna_camp/cold<br/>맞아요. 내가 했어요. 변명은 안 할게요."]:::src
  p10["브루나 오스케<br/>대화 recruit_bruna_camp/join<br/>이제 같이 가요."]:::src
  z1["이어지는 퀘스트<br/>사당의 무덤"]:::next
  z2["이어지는 퀘스트<br/>하루를 닫는 노래"]:::next
  Q -. "bruna_asked" .-> p10
  Q -. "bruna_asked" .-> p5
  Q -.-> p2
  Q -.-> p6
  Q -.-> p7
  Q -.-> p9
  p1 --> Q
  p10 --> s_joined
  p2 --> s_found
  p3 --> s_named
  p4 --> s_named
  p5 --> s_named
  p6 --> s_minded
  p7 --> s_march
  p8 --> s_joined
  p9 --> s_joined
  s_found -. "bruna_names_found" .-> p10
  s_found -. "bruna_names_found" .-> p3
  s_found -. "bruna_names_found" .-> p4
  s_found -. "bruna_names_found" .-> p5
  s_joined ==> z1
  s_joined ==> z2
  s_minded -. "bruna_graves_minded" .-> p8
  s_named -. "bruna_names_given" .-> p8
```

## 시작 조건

**`bruna_asked`**

- 대화 [recruit_bruna/ask](../04_Dialogue_Database/recruit_bruna.md#node-ask) 「여섯 맞아요. 이제 삽 내려놔도 돼요. 같이 가요.」 · `data/dialogues/recruit_bruna.json:63`

## 단계와 풀이 길

### found

일지 글: 다리 통행세 판 뒤에 여섯 사람의 이름이 적혀 있었다.

영어: The six names were on the back of the toll board at the bridge.

조건: 깃발 `bruna_names_found`

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 통행세 판 `toll_board` (살펴보기 성공) → [`bruna_names_found`](../10_World_State_and_Flags/flags_abc.md#bruna_names_found) · `data/maps/ashbrook_vale.json:1001`

### named

일지 글: 브루나가 여섯 이름을 불러 주었다.

영어: Bruna said the six names aloud.

조건: 깃발 `bruna_names_given`

- 대화 [recruit_bruna/names](../04_Dialogue_Database/recruit_bruna.md#node-names) 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 (조건 `bruna_names_found` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐(`bruna_graves_minded`)) → [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) · `data/dialogues/recruit_bruna.json:82`
- 대화 [recruit_bruna/names_cold](../04_Dialogue_Database/recruit_bruna.md#node-names_cold) 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 (조건 `bruna_names_found` 그리고 [마음이 상함(호감 0 미만): bruna] 그리고 꺼짐(`bruna_names_given`)) → [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) · `data/dialogues/recruit_bruna.json:86`
- 대화 [recruit_bruna_camp/names](../04_Dialogue_Database/recruit_bruna_camp.md#node-names) 「사당의 여섯 사람, 이름을 찾았어요.」 (조건 `bruna_names_found` 그리고 `bruna_asked` 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna])) → [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) · `data/dialogues/recruit_bruna_camp.json:15`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_walk

### minded

일지 글: 농가에 들어온 니브 할매가 무덤을 봐 주기로 했다.

영어: Old Nib at the farm will mind the graves.

조건: 깃발 `bruna_graves_minded`

- 대화 [recruit_bruna/keeper](../04_Dialogue_Database/recruit_bruna.md#node-keeper) 「농가에 고블린 할머니가 들어왔어요. 무덤을 봐 줄 수 있대요.」 (조건 `goblins_resettled` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐(`bruna_graves_minded`)) → [`bruna_graves_minded`](../10_World_State_and_Flags/flags_abc.md#bruna_graves_minded) · `data/dialogues/recruit_bruna.json:87`

### march

일지 글: 브루나는 바르탄 캠프에 와 있다.

영어: Bruna has come to the camp at Vartan.

조건: 깃발 `bruna_at_march`

- 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) → [`bruna_at_march`](../10_World_State_and_Flags/flags_abc.md#bruna_at_march) · `data/dialogues/recruit_bruna_camp.json:9`
- 시뮬레이션에서 켜짐: min, min_fight, side, side_fight, solo, x_rite

### joined — 완료

일지 글: 브루나가 삽을 메고 따라나섰다.

영어: Bruna shouldered the shovel and came along.

조건: 깃발 `bruna_recruited`

- 대화 [recruit_bruna/join](../04_Dialogue_Database/recruit_bruna.md#node-join) 「이제 갈 수 있겠어요?」 (조건 (`bruna_names_given` 또는 `bruna_graves_minded`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna])) → [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) · `data/dialogues/recruit_bruna.json:91`
- 대화 [recruit_bruna_camp/cold](../04_Dialogue_Database/recruit_bruna_camp.md#node-cold) 「맞아요. 내가 했어요. 변명은 안 할게요.」 (조건 [마음이 상함(호감 0 미만): bruna]) → [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) · `data/dialogues/recruit_bruna_camp.json:33`
- 대화 [recruit_bruna_camp/join](../04_Dialogue_Database/recruit_bruna_camp.md#node-join) 「이제 같이 가요.」 (조건 `bruna_names_found` 그리고 `bruna_asked` 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna])) → [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) · `data/dialogues/recruit_bruna_camp.json:35`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 영입: 브루나 오스케
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`bruna_at_march`](../10_World_State_and_Flags/flags_abc.md#bruna_at_march) | `bruna_asked`, `bruna_graves_minded` |
| [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) | `bruna_graves_minded` |
| [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) | `bruna_at_march` |
| `cool:bruna` | `bruna_graves_minded` |
| [`dead_bruna`](../10_World_State_and_Flags/flags_def.md#dead_bruna) | `bruna_at_march` |

## 결과가 바꾸는 것

**`bruna_names_found`** (단계 found)

- 대화 [recruit_bruna/ask](../04_Dialogue_Database/recruit_bruna.md#node-ask) 선택지 3 — 선택지 조건
- 대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 1 — 선택지 조건
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 2 — 선택지 조건
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 3 — 선택지 조건
- 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 2 — 선택지 조건

**`bruna_names_given`** (단계 named)

- 대화 [recruit_bruna/ask](../04_Dialogue_Database/recruit_bruna.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) — 조건부 대사
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 1 — 선택지 조건
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) — 조건부 대사
- 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)

**`bruna_graves_minded`** (단계 minded)

- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 1 — 선택지 조건
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) — 조건부 대사

**`bruna_at_march`** (단계 march)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함)

**`bruna_recruited`** (단계 joined)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_c`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_d`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_e`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_f`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 단계 laid (완료)
- 퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 시작
- 에필로그 `bruna` — 에필로그 묶음 bruna

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [사당의 무덤](../05_Quest_Database/shrine_graves.md) | `bruna_recruited` — 퀘스트 단계 laid (완료) |
| [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) | `bruna_recruited` — 퀘스트 시작 |
