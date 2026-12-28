# 집이 어느 쪽이야 (sq_red_door)

> 길가에 앉은 아이가 집을 찾는다. 아는 것은 빨간 문과 개 짖는 소리, 물소리뿐이다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Which Way Is My House? |
| 영어 설명 | A child by the road is looking for her house. All she knows is a red door, a barking dog, and the sound of water. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md), [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md), [콩이](../03_NPC_Database/lent_market__bean_market.md) |
| 관련 인물 | [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md), [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md), [콩이](../03_NPC_Database/lent_market__bean_market.md), [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md), [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md), [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [하루장터](../02_World_and_Maps/lent_market.md) |
| 끝나는 단계 | `done_all`, `done_latch`, `done_shrine` |
| 실패 단계 | `alone` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:561` |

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
  Q(["퀘스트 시작<br/>집이 어느 쪽이야"])
  p1["길 잃은 아이<br/>대화 sq_winny/greet"]:::src
  p2["콩이<br/>대화 sq_bean/calm<br/>(쪼그려 앉아 손등을 내민다)<br/>판정 동물 조련(지혜) DC 10 성공"]:::src
  p3["콩이<br/>대화 sq_bean/snap<br/>(쪼그려 앉아 손등을 내민다)<br/>판정 동물 조련(지혜) DC 10 실패"]:::src
  p4["콩이<br/>대화 sq_bean/talk<br/>너, 누굴 기다리는 거야?"]:::src
  s_lost["다리 남쪽 길가에 길 잃은 아이가 앉아 있다. 집에는 빨간 문…"]
  s_dog["개울가에 묶인 개를 만났다. 목걸이에 '콩이. 위니 거.'라고…"]
  s_walk["위니와 함께 다리 서쪽 개울가로 간다."]
  p5["길 잃은 아이<br/>대화 sq_winny/carry<br/>(아이를 안아 든다) 같이 찾아보자."]:::src
  p6["길 잃은 아이<br/>대화 sq_winny/hand<br/>손 잡아. 네가 앞장서."]:::src
  p7["길 잃은 아이<br/>대화 sq_winny/dog<br/>콩이가 길을 안대. 저 녀석을 따라가자."]:::src
  s_home["빨간 문을 찾았다. 집에는 아무도 없다. 어머니는 위니를 찾으…"]
  p8["위니<br/>대화 sq_winny_home/door"]:::src
  s_clue["어머니는 서쪽의 불탄 농가 쪽으로 갔다. 그쪽에는 늑대가 있다…"]
  p9["위니<br/>대화 sq_winny_home/inside<br/>잠깐만. 안을 먼저 볼게."]:::src
  s_mother["농가 지하실에 숨어 있던 마리엘을 찾았다."]
  p10["마리엘<br/>대화 sq_mariel/told<br/>위니가 집에서 기다려요. 콩이랑 같이요."]:::src
  s_done_all(["완료<br/>위니와 어머니가 빨간 문 앞에서 만났다."]):::done
  p11["위니<br/>대화 sq_winny_home/latch<br/>집 안에서 문 걸고 기다려. 콩이랑 같이."]:::src
  p12["위니<br/>대화 sq_winny_home/shrine<br/>언덕 너머 사당에 가 있자. 거기는 어른이 …"]:::src
  p13["위니<br/>대화 sq_winny_home/soon<br/>엄마는 농가 지하실에 계셔. 곧 오실 거야."]:::src
  s_done_latch(["완료<br/>위니는 콩이와 함께 문을 걸고 어머니를 기다린다."]):::done
  s_done_shrine(["완료<br/>위니와 콩이를 사당에 맡겼다. 문에 쪽지를 남겼다."]):::done
  s_alone(["실패<br/>위니를 혼자 보냈다."]):::fail
  p14["길 잃은 아이<br/>대화 sq_winny/alone<br/>혼자서도 갈 수 있잖아. 가 봐."]:::src
  Q -. "wn_dog" .-> p7
  Q -.-> p11
  Q -.-> p12
  Q -.-> p14
  Q -.-> p5
  Q -.-> p6
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p1 --> s_lost
  p10 --> s_done_all
  p10 --> s_mother
  p11 --> s_done_all
  p11 --> s_done_latch
  p11 --> s_done_shrine
  p12 --> s_done_all
  p12 --> s_done_latch
  p12 --> s_done_shrine
  p13 --> s_done_all
  p13 --> s_done_latch
  p13 --> s_done_shrine
  p14 --> s_alone
  p2 --> Q
  p2 --> s_dog
  p3 --> Q
  p3 --> s_dog
  p4 --> Q
  p4 --> s_clue
  p4 --> s_dog
  p5 --> s_walk
  p6 --> s_walk
  p7 --> s_walk
  p8 --> s_home
  p9 --> s_clue
  s_home -. "wn_home" .-> p10
  s_mother -. "wn_mother" .-> p13
```

## 시작 조건

**`wn_met`**

- 대화 [sq_winny/greet](../04_Dialogue_Database/sq_winny.md#node-greet) · `data/dialogues/sq_winny.json:10`

**`wn_dog`**

- 대화 [sq_bean/calm](../04_Dialogue_Database/sq_bean.md#node-calm) 「(쪼그려 앉아 손등을 내민다)」 (동물 조련(지혜) DC 10 성공) · `data/dialogues/sq_bean.json:11`
- 대화 [sq_bean/snap](../04_Dialogue_Database/sq_bean.md#node-snap) 「(쪼그려 앉아 손등을 내민다)」 (동물 조련(지혜) DC 10 실패) · `data/dialogues/sq_bean.json:12`
- 대화 [sq_bean/talk](../04_Dialogue_Database/sq_bean.md#node-talk) 「너, 누굴 기다리는 거야?」 (조건 [주문 보유: speak_with_animals]) · `data/dialogues/sq_bean.json:13`

## 단계와 풀이 길

### lost

일지 글: 다리 남쪽 길가에 길 잃은 아이가 앉아 있다. 집에는 빨간 문이 있고, 개가 짖고, 물소리가 난다고 한다.

영어: A lost child is sitting by the road south of the bridge. She says her house has a red door, a barking dog, and the sound of water.

조건: 깃발 `wn_met`

- 대화 [sq_winny/greet](../04_Dialogue_Database/sq_winny.md#node-greet) → [`wn_met`](../10_World_State_and_Flags/flags_wxyz.md#wn_met) · `data/dialogues/sq_winny.json:10`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### dog

일지 글: 개울가에 묶인 개를 만났다. 목걸이에 '콩이. 위니 거.'라고 적혀 있다.

영어: Met a dog tied up by the stream. Its collar says 'BEAN. WINNY'S.'

조건: 깃발 `wn_dog`

- 대화 [sq_bean/calm](../04_Dialogue_Database/sq_bean.md#node-calm) 「(쪼그려 앉아 손등을 내민다)」 (동물 조련(지혜) DC 10 성공) → [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog) · `data/dialogues/sq_bean.json:11`
- 대화 [sq_bean/snap](../04_Dialogue_Database/sq_bean.md#node-snap) 「(쪼그려 앉아 손등을 내민다)」 (동물 조련(지혜) DC 10 실패) → [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog) · `data/dialogues/sq_bean.json:12`
- 대화 [sq_bean/talk](../04_Dialogue_Database/sq_bean.md#node-talk) 「너, 누굴 기다리는 거야?」 (조건 [주문 보유: speak_with_animals]) → [`wn_dog`](../10_World_State_and_Flags/flags_wxyz.md#wn_dog) · `data/dialogues/sq_bean.json:13`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### walk

일지 글: 위니와 함께 다리 서쪽 개울가로 간다.

영어: Take Winny along the stream, west of the bridge.

조건: 깃발 `wn_walk`

- 대화 [sq_winny/carry](../04_Dialogue_Database/sq_winny.md#node-carry) 「(아이를 안아 든다) 같이 찾아보자.」 → [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk) · `data/dialogues/sq_winny.json:14`
- 대화 [sq_winny/hand](../04_Dialogue_Database/sq_winny.md#node-hand) 「손 잡아. 네가 앞장서.」 → [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk) · `data/dialogues/sq_winny.json:15`
- 대화 [sq_winny/dog](../04_Dialogue_Database/sq_winny.md#node-dog) 「콩이가 길을 안대. 저 녀석을 따라가자.」 (조건 `wn_dog`) → [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk) · `data/dialogues/sq_winny.json:16`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### home

일지 글: 빨간 문을 찾았다. 집에는 아무도 없다. 어머니는 위니를 찾으러 나갔다.

영어: Found the red door. Nobody's home. Winny's mother has gone out to look for her.

조건: 깃발 `wn_home`

- 대화 [sq_winny_home/door](../04_Dialogue_Database/sq_winny_home.md#node-door) → [`wn_home`](../10_World_State_and_Flags/flags_wxyz.md#wn_home) · `data/dialogues/sq_winny_home.json:11`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### clue

일지 글: 어머니는 서쪽의 불탄 농가 쪽으로 갔다. 그쪽에는 늑대가 있다.

영어: Her mother went toward the burned farm to the west. There are wolves out that way.

조건: 깃발 `wn_clue`

- 대화 [sq_bean/talk](../04_Dialogue_Database/sq_bean.md#node-talk) 「너, 누굴 기다리는 거야?」 (조건 [주문 보유: speak_with_animals]) → [`wn_clue`](../10_World_State_and_Flags/flags_wxyz.md#wn_clue) · `data/dialogues/sq_bean.json:13`
- 대화 [sq_winny_home/inside](../04_Dialogue_Database/sq_winny_home.md#node-inside) 「잠깐만. 안을 먼저 볼게.」 → [`wn_clue`](../10_World_State_and_Flags/flags_wxyz.md#wn_clue) · `data/dialogues/sq_winny_home.json:13`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### mother

일지 글: 농가 지하실에 숨어 있던 마리엘을 찾았다.

영어: Found Mariel hiding in the farmhouse cellar.

조건: 깃발 `wn_mother`

- 대화 [sq_mariel/told](../04_Dialogue_Database/sq_mariel.md#node-told) 「위니가 집에서 기다려요. 콩이랑 같이요.」 (조건 `wn_home`) → [`wn_mother`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother) · `data/dialogues/sq_mariel.json:12`

### done_all — 완료

일지 글: 위니와 어머니가 빨간 문 앞에서 만났다.

영어: Winny and her mother found each other at the red door.

조건: (깃발 `wn_done` 그리고 깃발 `wn_mother`)

- 대화 [sq_winny_home/latch](../04_Dialogue_Database/sq_winny_home.md#node-latch) 「집 안에서 문 걸고 기다려. 콩이랑 같이.」 (조건 꺼짐(`wn_mother`)) → [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) · `data/dialogues/sq_winny_home.json:16`
- 대화 [sq_winny_home/shrine](../04_Dialogue_Database/sq_winny_home.md#node-shrine) 「언덕 너머 사당에 가 있자. 거기는 어른이 있어.」 (조건 꺼짐(`wn_mother`)) → [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) · `data/dialogues/sq_winny_home.json:17`
- 대화 [sq_winny_home/soon](../04_Dialogue_Database/sq_winny_home.md#node-soon) 「엄마는 농가 지하실에 계셔. 곧 오실 거야.」 (조건 `wn_mother`) → [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) · `data/dialogues/sq_winny_home.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용); 경험치 +90(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk
- 대화 [sq_mariel/told](../04_Dialogue_Database/sq_mariel.md#node-told) 「위니가 집에서 기다려요. 콩이랑 같이요.」 (조건 `wn_home`) → [`wn_mother`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother) · `data/dialogues/sq_mariel.json:12`

### done_latch — 완료

일지 글: 위니는 콩이와 함께 문을 걸고 어머니를 기다린다.

영어: Winny barred the door and is waiting for her mother with Bean.

조건: (깃발 `wn_done` 그리고 깃발 `wn_latched`)

- 대화 [sq_winny_home/latch](../04_Dialogue_Database/sq_winny_home.md#node-latch) 「집 안에서 문 걸고 기다려. 콩이랑 같이.」 (조건 꺼짐(`wn_mother`)) → [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) · `data/dialogues/sq_winny_home.json:16`
- 대화 [sq_winny_home/shrine](../04_Dialogue_Database/sq_winny_home.md#node-shrine) 「언덕 너머 사당에 가 있자. 거기는 어른이 있어.」 (조건 꺼짐(`wn_mother`)) → [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) · `data/dialogues/sq_winny_home.json:17`
- 대화 [sq_winny_home/soon](../04_Dialogue_Database/sq_winny_home.md#node-soon) 「엄마는 농가 지하실에 계셔. 곧 오실 거야.」 (조건 `wn_mother`) → [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) · `data/dialogues/sq_winny_home.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용); 경험치 +90(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk
- 대화 [sq_winny_home/latch](../04_Dialogue_Database/sq_winny_home.md#node-latch) 「집 안에서 문 걸고 기다려. 콩이랑 같이.」 (조건 꺼짐(`wn_mother`)) → [`wn_latched`](../10_World_State_and_Flags/flags_wxyz.md#wn_latched) · `data/dialogues/sq_winny_home.json:16`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### done_shrine — 완료

일지 글: 위니와 콩이를 사당에 맡겼다. 문에 쪽지를 남겼다.

영어: Left Winny and Bean at the shrine, and a note in the door.

조건: (깃발 `wn_done` 그리고 깃발 `wn_shrine`)

- 대화 [sq_winny_home/latch](../04_Dialogue_Database/sq_winny_home.md#node-latch) 「집 안에서 문 걸고 기다려. 콩이랑 같이.」 (조건 꺼짐(`wn_mother`)) → [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) · `data/dialogues/sq_winny_home.json:16`
- 대화 [sq_winny_home/shrine](../04_Dialogue_Database/sq_winny_home.md#node-shrine) 「언덕 너머 사당에 가 있자. 거기는 어른이 있어.」 (조건 꺼짐(`wn_mother`)) → [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) · `data/dialogues/sq_winny_home.json:17`
- 대화 [sq_winny_home/soon](../04_Dialogue_Database/sq_winny_home.md#node-soon) 「엄마는 농가 지하실에 계셔. 곧 오실 거야.」 (조건 `wn_mother`) → [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) · `data/dialogues/sq_winny_home.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용); 경험치 +90(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk
- 대화 [sq_winny_home/shrine](../04_Dialogue_Database/sq_winny_home.md#node-shrine) 「언덕 너머 사당에 가 있자. 거기는 어른이 있어.」 (조건 꺼짐(`wn_mother`)) → [`wn_shrine`](../10_World_State_and_Flags/flags_wxyz.md#wn_shrine) · `data/dialogues/sq_winny_home.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용)

### alone — 실패

일지 글: 위니를 혼자 보냈다.

영어: Sent Winny off by herself.

조건: 깃발 `wn_alone`

- 대화 [sq_winny/alone](../04_Dialogue_Database/sq_winny.md#node-alone) 「혼자서도 갈 수 있잖아. 가 봐.」 → [`wn_alone`](../10_World_State_and_Flags/flags_wxyz.md#wn_alone) · `data/dialogues/sq_winny.json:17`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`wn_alone`](../10_World_State_and_Flags/flags_wxyz.md#wn_alone) | `wn_met`, `wn_walk` |
| [`wn_mother`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother) | `wn_latched`, `wn_shrine` |
| [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk) | `wn_alone`, `wn_met` |

## 결과가 바꾸는 것

**`wn_met`** (단계 lost)

- 대화 [sq_winny](../04_Dialogue_Database/sq_winny.md) — 시작 노드 갈림(again)
- 대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 2 — 선택지 조건
- 대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 3 — 선택지 조건
- 대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건

**`wn_dog`** (단계 dog)

- 대화 [sq_bean](../04_Dialogue_Database/sq_bean.md) — 시작 노드 갈림(glad)
- 대화 [sq_winny/again](../04_Dialogue_Database/sq_winny.md#node-again) 선택지 3 — 선택지 조건
- 대화 [sq_winny/look](../04_Dialogue_Database/sq_winny.md#node-look) 선택지 3 — 선택지 조건

**`wn_walk`** (단계 walk)

- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 구역 진입 대화 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_door`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md)(`winny`) — 인물·적 등장 조건(꺼져 있어야 함)

**`wn_home`** (단계 home)

- 대화 [sq_haslow/red](../04_Dialogue_Database/sq_haslow.md#node-red) 선택지 1 — 선택지 조건
- 대화 [sq_mariel/hide](../04_Dialogue_Database/sq_mariel.md#node-hide) 선택지 1 — 선택지 조건
- 대화 [sq_mariel/hide](../04_Dialogue_Database/sq_mariel.md#node-hide) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(wait)

**`wn_mother`** (단계 mother)

- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(home)
- 대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 1 — 선택지 조건
- 대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md)(`mariel_home`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건(꺼져 있어야 함)

**`wn_done`** (단계 done_all)

- 대화 [sq_haslow/red](../04_Dialogue_Database/sq_haslow.md#node-red) 선택지 1 — 선택지 조건
- 대화 [sq_haslow/truth](../04_Dialogue_Database/sq_haslow.md#node-truth) 선택지 1 — 선택지 조건
- 대화 [sq_mariel](../04_Dialogue_Database/sq_mariel.md) — 시작 노드 갈림(thanks)
- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(home)
- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(home_wait)
- 대화 [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) — 시작 노드 갈림(again)
- 대화 [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) — 시작 노드 갈림(both)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md)(`mariel_home`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [위니](../03_NPC_Database/lent_market__winny_market.md)(`winny_market`) — 인물·적 등장 조건

**`wn_mother`** (단계 done_all)

- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(home)
- 대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 1 — 선택지 조건
- 대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md)(`mariel_home`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건(꺼져 있어야 함)

**`wn_done`** (단계 done_latch)

- 대화 [sq_haslow/red](../04_Dialogue_Database/sq_haslow.md#node-red) 선택지 1 — 선택지 조건
- 대화 [sq_haslow/truth](../04_Dialogue_Database/sq_haslow.md#node-truth) 선택지 1 — 선택지 조건
- 대화 [sq_mariel](../04_Dialogue_Database/sq_mariel.md) — 시작 노드 갈림(thanks)
- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(home)
- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(home_wait)
- 대화 [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) — 시작 노드 갈림(again)
- 대화 [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) — 시작 노드 갈림(both)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md)(`mariel_home`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [위니](../03_NPC_Database/lent_market__winny_market.md)(`winny_market`) — 인물·적 등장 조건

**`wn_latched`** (단계 done_latch)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_in`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_door`) — 인물·적 등장 조건(꺼져 있어야 함)

**`wn_done`** (단계 done_shrine)

- 대화 [sq_haslow/red](../04_Dialogue_Database/sq_haslow.md#node-red) 선택지 1 — 선택지 조건
- 대화 [sq_haslow/truth](../04_Dialogue_Database/sq_haslow.md#node-truth) 선택지 1 — 선택지 조건
- 대화 [sq_mariel](../04_Dialogue_Database/sq_mariel.md) — 시작 노드 갈림(thanks)
- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(home)
- 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(home_wait)
- 대화 [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) — 시작 노드 갈림(again)
- 대화 [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) — 시작 노드 갈림(both)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md)(`mariel_home`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md)의 [위니](../03_NPC_Database/lent_market__winny_market.md)(`winny_market`) — 인물·적 등장 조건

**`wn_shrine`** (단계 done_shrine)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md)(`bean_shrine`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md)(`bean`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_shrine`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_door`) — 인물·적 등장 조건(꺼져 있어야 함)

**`wn_alone`** (단계 alone)

- 대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 1 — 선택지 조건
- 대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md)(`winny`) — 인물·적 등장 조건(꺼져 있어야 함)
