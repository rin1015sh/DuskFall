# 스무 해째 추락 (sq_long_fall)

> 북쪽 벼랑 너머에서 별배 한 척이 한 시간마다 떨어진다. 스무 해째 같은 추락이다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Twenty Years Falling |
| 영어 설명 | Beyond the northern cliffs a star-ship falls once an hour. It has been the same fall for twenty years. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [시계지기 유그](../03_NPC_Database/yug.md), [선장 오르마](../03_NPC_Database/starwreck__echo_0.md) |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 끝나는 단계 | `landed`, `shattered` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/starwreck_quests.json:5` |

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
  Q(["퀘스트 시작<br/>스무 해째 추락"])
  p1["맵 별배 무덤<br/>맵 방문"]:::src
  p2["호박 평원 살펴보기 북쪽의 불빛  far_fall "]:::src
  p3["별배 무덤 살펴보기 떨어지는 불빛  falling_light "]:::src
  s_yug["시계지기 유그가 그 비명을 멈춰 달라고 했다."]
  p4["시계지기 유그<br/>대화 sw_yug/stop 1번<br/>해 볼게요."]:::src
  s_log["항해 일지를 읽었다. 순서를 틀려 셋을 잃었다고 한다. 옳은 …"]
  p5["별배 무덤 살펴보기 항해 일지  ship_log "]:::src
  s_order["당직 수칙을 찾았다. 별판, 종, 돛, 심장 차례다."]
  p6["별배 무덤 살펴보기 복도의 당직 수칙  crew_rules "]:::src
  s_math["별판의 식에서 틀린 줄을 찾았다. 빈 석판에 고쳐 새기면 고리…"]
  p7["별배 무덤 살펴보기 별판의 셈  star_math "]:::src
  s_aboard["선장 오르마가 우리를 당직으로 받아들였다."]
  p8["선장 오르마<br/>대화 sw_captain/watch 1번<br/>고맙습니다, 선장님. 지금 가요."]:::src
  p9["선장 오르마<br/>대화 sw_captain/orders 1번<br/>알아 올게요.<br/>판정 설득(매력) DC 15 성공"]:::src
  p10["선장 오르마<br/>대화 sw_captain/again 1번<br/>이번에는 다를 거예요.<br/>판정 통찰(지혜) DC 15 성공"]:::src
  s_landed(["완료<br/>배가 끝까지 떨어졌다. 되풀이가 풀렸다."]):::done
  p11["별배 무덤 물체·장치  starheart <br/>물체 부숨"]:::src
  p12["별배 무덤 물체·장치  hour_table <br/>장치 작동(순서 1.0/4.0번째)"]:::src
  p13["별배 무덤 물체·장치  hour_heart <br/>장치 작동(순서 4.0/4.0번째)"]:::src
  p14["별배 무덤 물체·장치  loop_cut <br/>장치 작동"]:::src
  m_sw_loop_broken["그 밖의 2곳"]:::src
  n_sw_heart_broken{{"sw_heart_broken 꺼져 있음"}}
  s_shattered(["완료<br/>별심장을 깨뜨렸다. 비명은 멎었다. 신호를 보낼 힘도 함께 사…"]):::done
  z1["이어지는 퀘스트<br/>마지막 항해사"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p9
  m_sw_loop_broken --> s_landed
  n_sw_heart_broken --> s_landed
  p1 --> Q
  p10 --> s_aboard
  p11 --> s_landed
  p11 --> s_shattered
  p12 --> s_landed
  p13 --> s_landed
  p14 --> s_landed
  p2 --> Q
  p3 --> Q
  p4 --> s_yug
  p5 --> s_log
  p6 --> s_order
  p7 --> s_math
  p8 --> s_aboard
  p9 --> s_aboard
  s_landed ==> z1
  s_math -. "sw_loop_math" .-> p14
  s_order -. "sw_order_known" .-> p8
```

## 시작 조건

**맵 방문 `starwreck`**

- 맵 [별배 무덤](../02_World_and_Maps/starwreck.md) (맵 방문) · `data/maps/starwreck.json:1`

**대화 태그 `sw_fall_seen`**

- [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 북쪽의 불빛 `far_fall` (살펴보기 성공) · `data/maps/amber_fields.json:2936`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 떨어지는 불빛 `falling_light` (살펴보기 성공) · `data/maps/starwreck.json:223`

## 단계와 풀이 길

### yug

일지 글: 시계지기 유그가 그 비명을 멈춰 달라고 했다.

영어: Yug the timekeeper asked us to stop the screaming.

조건: 깃발 `sw_asked_by_yug`

- 대화 [sw_yug/stop](../04_Dialogue_Database/sw_yug.md#node-stop) 선택지 1 「해 볼게요.」 → [`sw_asked_by_yug`](../10_World_State_and_Flags/flags_stuv.md#sw_asked_by_yug) · `data/dialogues/sw_yug.json:12`
- 시뮬레이션에서 켜짐: side, side_fight

### log

일지 글: 항해 일지를 읽었다. 순서를 틀려 셋을 잃었다고 한다. 옳은 순서를 알아내야 한다.

영어: We read the ship's log. They did things in the wrong order and lost three. We need to find out the right one.

조건: 대화 태그 `sw_log_read`

- [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 항해 일지 `ship_log` (살펴보기 성공) → [`sw_log_read`](../10_World_State_and_Flags/flags_stuv.md#sw_log_read) · `data/maps/starwreck.json:359`

### order

일지 글: 당직 수칙을 찾았다. 별판, 종, 돛, 심장 차례다.

영어: We found the watch rules. The order is star table, bell, sail, heart.

조건: 대화 태그 `sw_order_known`

- [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 복도의 당직 수칙 `crew_rules` (살펴보기 성공) → [`sw_order_known`](../10_World_State_and_Flags/flags_stuv.md#sw_order_known) · `data/maps/starwreck.json:359`

### math

일지 글: 별판의 식에서 틀린 줄을 찾았다. 빈 석판에 고쳐 새기면 고리가 풀린다.

영어: We found the wrong line in the star table's equation. Carving the correction into the blank tablet will undo the loop.

조건: 대화 태그 `sw_loop_math`

- [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 별판의 셈 `star_math` (살펴보기 성공) → [`sw_loop_math`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_math) · `data/maps/starwreck.json:359`

### aboard

일지 글: 선장 오르마가 우리를 당직으로 받아들였다.

영어: Captain Ormah accepted us as the relief watch.

조건: 깃발 `sw_aboard`

- 대화 [sw_captain/watch](../04_Dialogue_Database/sw_captain.md#node-watch) 선택지 1 「고맙습니다, 선장님. 지금 가요.」 (조건 `sw_order_known`) → [`sw_aboard`](../10_World_State_and_Flags/flags_stuv.md#sw_aboard) · `data/dialogues/sw_captain.json:13`
- 대화 [sw_captain/orders](../04_Dialogue_Database/sw_captain.md#node-orders) 선택지 1 「알아 올게요.」 (설득(매력) DC 15 성공) → [`sw_aboard`](../10_World_State_and_Flags/flags_stuv.md#sw_aboard) · `data/dialogues/sw_captain.json:14`
- 대화 [sw_captain/again](../04_Dialogue_Database/sw_captain.md#node-again) 선택지 1 「이번에는 다를 거예요.」 (통찰(지혜) DC 15 성공) → [`sw_aboard`](../10_World_State_and_Flags/flags_stuv.md#sw_aboard) · `data/dialogues/sw_captain.json:15`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용)

### landed — 완료

일지 글: 배가 끝까지 떨어졌다. 되풀이가 풀렸다.

영어: The ship fell all the way. The loop is undone.

조건: (깃발 `sw_loop_broken` 그리고 아님 깃발 `sw_heart_broken`)

- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `starheart` (물체 부숨) → [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_table` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 1.0/4.0번째)) → [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_heart` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 4.0/4.0번째)) → [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `loop_cut` (조건 `sw_loop_math` 그리고 꺼짐(`sw_loop_broken`); 장치 작동) → [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_bell` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 2.0/4.0번째)) → [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) · `data/maps/starwreck.json:359`
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_sail` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 3.0/4.0번째)) → [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) · `data/maps/starwreck.json:359`
- 시뮬레이션에서 켜짐: side, side_fight
- `sw_heart_broken`이(가) 꺼져 있어야 한다

### shattered — 완료

일지 글: 별심장을 깨뜨렸다. 비명은 멎었다. 신호를 보낼 힘도 함께 사라졌다.

영어: We shattered the starheart. The screaming stopped, and any hope of a signal went with it.

조건: 깃발 `sw_heart_broken`

- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `starheart` (물체 부숨) → [`sw_heart_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_heart_broken) · `data/maps/starwreck.json:359`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_yug`](../10_World_State_and_Flags/flags_def.md#dead_yug) | `sw_asked_by_yug` |
| [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) | `sw_aboard` |

## 결과가 바꾸는 것

**`sw_order_known`** (단계 order)

- 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(sayra)
- 대화 [sw_captain/greet](../04_Dialogue_Database/sw_captain.md#node-greet) 선택지 1 — 선택지 조건

**`sw_loop_math`** (단계 math)

- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `loop_cut` — 장치 사용 조건

**`sw_aboard`** (단계 aboard)

- 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 시작 노드 갈림(wait)
- 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(isern)
- 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(sayra)

**`sw_loop_broken`** (단계 landed)

- 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [sw_yug](../04_Dialogue_Database/sw_yug.md) — 시작 노드 갈림(quiet)
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) — 인물·적 등장 조건
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 [선장 오르마](../03_NPC_Database/starwreck__echo_0.md)(`echo_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 되풀이하는 선원(`echo_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 되풀이하는 선원(`echo_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 되풀이하는 포수(`echo_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md)의 되풀이하는 포수(`echo_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md) 장면 인물 `ain_frozen` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md) 장면 인물 `pio` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_table` — 장치 사용 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_heart` — 장치 사용 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `loop_cut` — 장치 사용 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_bell` — 장치 사용 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_sail` — 장치 사용 조건(꺼져 있어야 함)
- [별배 무덤](../02_World_and_Maps/starwreck.md) 맵 변화 `sw_loop_broken` — 맵 변화: mark
- 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 시작

**`sw_heart_broken`** (단계 landed)

- 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [sw_madi/waiting](../04_Dialogue_Database/sw_madi.md#node-waiting) 선택지 1 — 선택지 조건
- [별배 무덤](../02_World_and_Maps/starwreck.md) 화면 `mover8_heart_beam` — 움직이는 배경이 나타남(꺼져 있어야 함)

**`sw_heart_broken`** (단계 shattered)

- 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [sw_madi/waiting](../04_Dialogue_Database/sw_madi.md#node-waiting) 선택지 1 — 선택지 조건
- [별배 무덤](../02_World_and_Maps/starwreck.md) 화면 `mover8_heart_beam` — 움직이는 배경이 나타남(꺼져 있어야 함)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [마지막 항해사](../05_Quest_Database/sq_navigator.md) | `sw_loop_broken` — 퀘스트 시작 |
