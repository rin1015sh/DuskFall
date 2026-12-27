# 우는 우물 (sq_weeping_well)

> 낡은 우물 아래에서 누군가 같은 소절을 부르고 또 부른다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Weeping Well |
| 영어 설명 | At the bottom of an old well, somebody keeps singing the same line. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [간장독 할머니](../03_NPC_Database/amber_fields__denna_mill.md), [간장독 할머니](../03_NPC_Database/vartan_march__denna.md) |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 끝나는 단계 | `done` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:567` |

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
  Q(["퀘스트 시작<br/>우는 우물"])
  p1["대화 sq_well/greet"]:::src
  p2["대화 night_well/greet"]:::src
  s_heard["캠프 서쪽의 낡은 우물에서 노래가 들린다. 오래 부를 수 있을…"]
  s_fed["우물 속의 아이 로완에게 먹을 것을 주었다. 명부에 이름이 올…"]
  p3["대화 sq_well/fed<br/>(빵과 마른 담요를 준다) 조금만 더 버텨.<br/>판정 운동(근력) DC 10 성공"]:::src
  s_gone["노래가 멎었다. 우물에 가 봐야 한다."]
  s_out["로완을 데리고 올라왔다. 간장독 할머니에게 맡길 수 있을지도 …"]
  p4["대화 sq_well/out<br/>이제 나와. 숨을 곳을 알아."]:::src
  p5["대화 sq_well/out2<br/>이제 나와. 캠프에 자리를 알아봐 줄게."]:::src
  s_taken["로완은 누이를 찾으러 스스로 나갔다가 헌납 행렬로 끌려갔다."]
  p6["대화 sq_well/tracks<br/>(발자국을 살핀다)"]:::src
  s_done(["완료<br/>우물은 이제 비었다."]):::done
  p7["간장독 할머니<br/>대화 sq_denna/boy<br/>이 아이를 좀 맡아 주시겠어요?"]:::src
  Q -. "wl_heard" .-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  p1 --> Q
  p1 --> s_heard
  p2 --> Q
  p2 --> s_gone
  p3 --> s_fed
  p4 --> s_out
  p5 --> s_done
  p5 --> s_out
  p6 --> s_done
  p6 --> s_taken
  p7 --> s_done
  s_out -. "wl_out" .-> p7
```

## 시작 조건

**`wl_heard`**

- 대화 [sq_well/greet](../04_Dialogue_Database/sq_well.md#node-greet) · `data/dialogues/sq_well.json:11`

**`wl_gone`**

- 대화 [night_well/greet](../04_Dialogue_Database/night_well.md#node-greet) · `data/dialogues/night_well.json:10`

## 단계와 풀이 길

### heard

일지 글: 캠프 서쪽의 낡은 우물에서 노래가 들린다. 오래 부를 수 있을 것 같지는 않다.

영어: There's singing in the old well west of the camp. It doesn't sound as if it can go on for long.

조건: 깃발 `wl_heard`

- 대화 [sq_well/greet](../04_Dialogue_Database/sq_well.md#node-greet) → [`wl_heard`](../10_World_State_and_Flags/flags_wxyz.md#wl_heard) · `data/dialogues/sq_well.json:11`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### fed

일지 글: 우물 속의 아이 로완에게 먹을 것을 주었다. 명부에 이름이 올라 나올 수 없다고 한다.

영어: Gave food to Rowan, the boy in the well. His name is on the list, so he can't come out.

조건: 깃발 `wl_fed`

- 대화 [sq_well/fed](../04_Dialogue_Database/sq_well.md#node-fed) 「(빵과 마른 담요를 준다) 조금만 더 버텨.」 (조건 ([소지품: white_bread] 또는 [소지품: supply_pack]); 운동(근력) DC 10 성공) → [`wl_fed`](../10_World_State_and_Flags/flags_wxyz.md#wl_fed) · `data/dialogues/sq_well.json:21`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 관계(본 일의 표식): 자비(`mercy`)

### gone

일지 글: 노래가 멎었다. 우물에 가 봐야 한다.

영어: The singing has stopped. Go and look at the well.

조건: 깃발 `wl_gone`

- 대화 [night_well/greet](../04_Dialogue_Database/night_well.md#node-greet) → [`wl_gone`](../10_World_State_and_Flags/flags_wxyz.md#wl_gone) · `data/dialogues/night_well.json:10`

### out

일지 글: 로완을 데리고 올라왔다. 간장독 할머니에게 맡길 수 있을지도 모른다.

영어: Brought Rowan up. The grandmother with the crock might take him in.

조건: 깃발 `wl_out`

- 대화 [sq_well/out](../04_Dialogue_Database/sq_well.md#node-out) 「이제 나와. 숨을 곳을 알아.」 (조건 `cr_done` 그리고 꺼짐(`cr_lie`)) → [`wl_out`](../10_World_State_and_Flags/flags_wxyz.md#wl_out) · `data/dialogues/sq_well.json:19`
- 대화 [sq_well/out2](../04_Dialogue_Database/sq_well.md#node-out2) 「이제 나와. 캠프에 자리를 알아봐 줄게.」 (조건 모두 꺼짐(`cr_done` 또는 `cr_lie`)) → [`wl_out`](../10_World_State_and_Flags/flags_wxyz.md#wl_out) · `data/dialogues/sq_well.json:20`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 공동체 평판 +2: 순례자들 — 명부에 오른 아이를 숨겨 줬다
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### taken

일지 글: 로완은 누이를 찾으러 스스로 나갔다가 헌납 행렬로 끌려갔다.

영어: Rowan climbed out to look for his sister and was dragged off to the tithe.

조건: 깃발 `wl_taken`

- 대화 [sq_well/tracks](../04_Dialogue_Database/sq_well.md#node-tracks) 「(발자국을 살핀다)」 → [`wl_taken`](../10_World_State_and_Flags/flags_wxyz.md#wl_taken) · `data/dialogues/sq_well.json:26`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +60(맵별 배율 적용)

### done — 완료

일지 글: 우물은 이제 비었다.

영어: The well is empty now.

조건: 깃발 `wl_done`

- 대화 [sq_denna/boy](../04_Dialogue_Database/sq_denna.md#node-boy) 「이 아이를 좀 맡아 주시겠어요?」 (조건 `wl_out` 그리고 꺼짐(`wl_saved`)) → [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done) · `data/dialogues/sq_denna.json:30`
- 대화 [sq_well/out2](../04_Dialogue_Database/sq_well.md#node-out2) 「이제 나와. 캠프에 자리를 알아봐 줄게.」 (조건 모두 꺼짐(`cr_done` 또는 `cr_lie`)) → [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done) · `data/dialogues/sq_well.json:20`
- 대화 [sq_well/tracks](../04_Dialogue_Database/sq_well.md#node-tracks) 「(발자국을 살핀다)」 → [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done) · `data/dialogues/sq_well.json:26`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 경험치 +60(맵별 배율 적용); 공동체 평판 +2: 순례자들 — 명부에 오른 아이를 숨겨 줬다; 공동체 평판 +3: 순례자들 — 명부에 오른 아이를 숨겨 줬다
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | `wl_gone` |
| [`cr_lie`](../10_World_State_and_Flags/flags_abc.md#cr_lie) | `wl_out` |
| [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done) | `wl_fed`, `wl_gone`, `wl_heard`, `wl_out`, `wl_taken` |
| [`wl_out`](../10_World_State_and_Flags/flags_wxyz.md#wl_out) | `wl_fed`, `wl_gone`, `wl_heard`, `wl_taken` |

## 결과가 바꾸는 것

**`wl_heard`** (단계 heard)

- 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건

**`wl_fed`** (단계 fed)

- 대화 [sq_well](../04_Dialogue_Database/sq_well.md) — 시작 노드 갈림(fedgreet)

**`wl_gone`** (단계 gone)

- 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [sq_rowan](../04_Dialogue_Database/sq_rowan.md) — 시작 노드 갈림(taken)
- 대화 [sq_well](../04_Dialogue_Database/sq_well.md) — 시작 노드 갈림(silent)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완](../03_NPC_Database/amber_fields__rowan_mill.md)(`rowan_mill`) — 인물·적 등장 조건

**`wl_out`** (단계 out)

- 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [sq_denna/after](../04_Dialogue_Database/sq_denna.md#node-after) 선택지 2 — 선택지 조건
- 대화 [sq_well](../04_Dialogue_Database/sq_well.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [로완](../03_NPC_Database/vartan_march__rowan_boy.md)(`rowan_boy`) — 인물·적 등장 조건

**`wl_done`** (단계 done)

- 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [sq_well](../04_Dialogue_Database/sq_well.md) — 구역 진입 대화 조건(꺼져 있어야 함)
