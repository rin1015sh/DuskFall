# 마흔한 번째 아이 (sq_forty_one)

> 여울 옆 천막에 고블린 아이 마흔 명이 산다. 마흔한 명이어야 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Forty-First Child |
| 영어 설명 | Forty goblin children live in the tents by the ford. There ought to be forty-one. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [보모 할멈 뭅](../03_NPC_Database/ff_mup.md), [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md), [모그](../03_NPC_Database/frozen_ford__mog_tent.md) |
| 관련 인물 | [보모 할멈 뭅](../03_NPC_Database/ff_mup.md), [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md), [모그](../03_NPC_Database/frozen_ford__mog_tent.md), [흰 이빨 이스킬](../03_NPC_Database/iskil.md) |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 끝나는 단계 | `home`, `home_quiet` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/frozen_ford_quests.json:6` |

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
  Q(["퀘스트 시작<br/>마흔한 번째 아이"])
  p1["보모 할멈 뭅<br/>대화 ff_mup/missing<br/>한 명이 없어요?"]:::src
  p2["얼어붙은 여울 살펴보기 눈 위의 작은 발자국  small_bo…"]:::src
  p3["고블린 아이 모그<br/>대화 ff_mog/greet"]:::src
  s_asked["보모 할멈 뭅이 모그라는 아이를 찾는다."]
  s_trail["아이의 발자국이 용 바위로 올라갔다. 끌려간 자국은 없다."]
  s_met["모그가 용의 바위에 있다. 용에게 이야기를 해 주고 있다."]
  s_home(["완료<br/>모그가 천막으로 돌아갔다. 마흔한 명이다."]):::done
  p4["흰 이빨 이스킬<br/>대화 ff_iskil/thaw<br/>얼음이 풀리면 너도 자랄 거야."]:::src
  p5["흰 이빨 이스킬<br/>대화 ff_iskil/letgo<br/>아이는 할머니한테 돌려보내자. 기다리고 있어…<br/>판정 설득(매력) DC 15 성공"]:::src
  p6["고블린 아이 모그<br/>대화 ff_mog/home<br/>(함께 눈을 감겨 준다)"]:::src
  n_dead_iskil{{"dead_iskil 꺼져 있음"}}
  s_home_quiet(["완료<br/>모그가 천막으로 돌아갔다. 이야기는 이제 하지 않는다."]):::done
  p7["얼어붙은 여울의 흰 이빨 이스킬( iskil )<br/> iskil  죽음"]:::src
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  n_dead_iskil --> s_home
  p1 --> Q
  p1 --> s_asked
  p2 --> Q
  p2 --> s_trail
  p3 --> Q
  p3 --> s_met
  p4 --> s_home
  p4 --> s_home_quiet
  p5 --> s_home
  p5 --> s_home_quiet
  p6 --> s_home
  p6 --> s_home_quiet
  p7 --> s_home_quiet
```

## 시작 조건

**`ff_mup_asked`**

- 대화 [ff_mup/missing](../04_Dialogue_Database/ff_mup.md#node-missing) 「한 명이 없어요?」 · `data/dialogues/ff_mup.json:11`

**대화 태그 `ff_mog_trail`**

- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 살펴보기 눈 위의 작은 발자국 `small_boots` (살펴보기 성공) · `data/maps/frozen_ford.json:601`

**`ff_mog_met`**

- 대화 [ff_mog/greet](../04_Dialogue_Database/ff_mog.md#node-greet) · `data/dialogues/ff_mog.json:10`

## 단계와 풀이 길

### asked

일지 글: 보모 할멈 뭅이 모그라는 아이를 찾는다.

영어: Granny Mup is looking for a child called Mog.

조건: 깃발 `ff_mup_asked`

- 대화 [ff_mup/missing](../04_Dialogue_Database/ff_mup.md#node-missing) 「한 명이 없어요?」 → [`ff_mup_asked`](../10_World_State_and_Flags/flags_def.md#ff_mup_asked) · `data/dialogues/ff_mup.json:11`
- 시뮬레이션에서 켜짐: side, side_fight

### trail

일지 글: 아이의 발자국이 용 바위로 올라갔다. 끌려간 자국은 없다.

영어: A child's footprints go up to the dragon's rock. Nobody was dragged.

조건: 대화 태그 `ff_mog_trail`

- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 살펴보기 눈 위의 작은 발자국 `small_boots` (살펴보기 성공) → [`ff_mog_trail`](../10_World_State_and_Flags/flags_def.md#ff_mog_trail) · `data/maps/frozen_ford.json:601`

### met

일지 글: 모그가 용의 바위에 있다. 용에게 이야기를 해 주고 있다.

영어: Mog is on the dragon's rock, telling the dragon stories.

조건: 깃발 `ff_mog_met`

- 대화 [ff_mog/greet](../04_Dialogue_Database/ff_mog.md#node-greet) → [`ff_mog_met`](../10_World_State_and_Flags/flags_def.md#ff_mog_met) · `data/dialogues/ff_mog.json:10`
- 시뮬레이션에서 켜짐: side, side_fight

### home — 완료

일지 글: 모그가 천막으로 돌아갔다. 마흔한 명이다.

영어: Mog has gone back to the tents. That makes forty-one.

조건: (깃발 `ff_mog_home` 그리고 아님 깃발 `dead_iskil`)

- 대화 [ff_iskil/thaw](../04_Dialogue_Database/ff_iskil.md#node-thaw) 「얼음이 풀리면 너도 자랄 거야.」 (조건 `ff_tally`) → [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) · `data/dialogues/ff_iskil.json:17`
- 대화 [ff_iskil/letgo](../04_Dialogue_Database/ff_iskil.md#node-letgo) 「아이는 할머니한테 돌려보내자. 기다리고 있어.」 (조건 꺼짐(`ff_mog_home`); 설득(매력) DC 15 성공) → [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) · `data/dialogues/ff_iskil.json:19`
- 대화 [ff_mog/home](../04_Dialogue_Database/ff_mog.md#node-home) 「(함께 눈을 감겨 준다)」 → [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) · `data/dialogues/ff_mog.json:15`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +125(맵별 배율 적용); 경험치 +60(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight
- `dead_iskil`이(가) 꺼져 있어야 한다

### home_quiet — 완료

일지 글: 모그가 천막으로 돌아갔다. 이야기는 이제 하지 않는다.

영어: Mog has gone back to the tents. She doesn't tell stories anymore.

조건: (깃발 `ff_mog_home` 그리고 깃발 `dead_iskil`)

- 대화 [ff_iskil/thaw](../04_Dialogue_Database/ff_iskil.md#node-thaw) 「얼음이 풀리면 너도 자랄 거야.」 (조건 `ff_tally`) → [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) · `data/dialogues/ff_iskil.json:17`
- 대화 [ff_iskil/letgo](../04_Dialogue_Database/ff_iskil.md#node-letgo) 「아이는 할머니한테 돌려보내자. 기다리고 있어.」 (조건 꺼짐(`ff_mog_home`); 설득(매력) DC 15 성공) → [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) · `data/dialogues/ff_iskil.json:19`
- 대화 [ff_mog/home](../04_Dialogue_Database/ff_mog.md#node-home) 「(함께 눈을 감겨 준다)」 → [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) · `data/dialogues/ff_mog.json:15`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +125(맵별 배율 적용); 경험치 +60(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흰 이빨 이스킬](../03_NPC_Database/iskil.md)(`iskil`) (조건 꺼짐(`dead_iskil`); `iskil` 죽음) → [`dead_iskil`](../10_World_State_and_Flags/flags_def.md#dead_iskil) · `data/maps/frozen_ford.json:108`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_ff_mup`](../10_World_State_and_Flags/flags_def.md#dead_ff_mup) | `ff_mup_asked` |

## 결과가 바꾸는 것

**`ff_mup_asked`** (단계 asked)

- 대화 [ff_mog/greet](../04_Dialogue_Database/ff_mog.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(again)
- 대화 [ff_mup/why](../04_Dialogue_Database/ff_mup.md#node-why) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/coal_yes](../04_Dialogue_Database/ff_mup.md#node-coal_yes) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 3 — 선택지 조건(꺼져 있어야 함)

**`ff_mog_home`** (단계 home)

- 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(alone)
- 대화 [ff_iskil/why](../04_Dialogue_Database/ff_iskil.md#node-why) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent2)
- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent)
- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent0)
- 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(found)
- 대화 [ff_mup/spring](../04_Dialogue_Database/ff_mup.md#node-spring) 선택지 1 — 선택지 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md)(`mog_rock`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [모그](../03_NPC_Database/frozen_ford__mog_tent.md)(`mog_tent`) — 인물·적 등장 조건

**`dead_iskil`** (단계 home)

- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent2)
- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(dead)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흰 이빨 이스킬](../03_NPC_Database/iskil.md)(`iskil`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/ff_wings` — 에필로그 장면(꺼져 있어야 함)

**`ff_mog_home`** (단계 home_quiet)

- 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(alone)
- 대화 [ff_iskil/why](../04_Dialogue_Database/ff_iskil.md#node-why) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent2)
- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent)
- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent0)
- 대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(found)
- 대화 [ff_mup/spring](../04_Dialogue_Database/ff_mup.md#node-spring) 선택지 1 — 선택지 조건
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md)(`mog_rock`) — 인물·적 등장 조건(꺼져 있어야 함)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [모그](../03_NPC_Database/frozen_ford__mog_tent.md)(`mog_tent`) — 인물·적 등장 조건

**`dead_iskil`** (단계 home_quiet)

- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent2)
- 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(dead)
- [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흰 이빨 이스킬](../03_NPC_Database/iskil.md)(`iskil`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/ff_wings` — 에필로그 장면(꺼져 있어야 함)
