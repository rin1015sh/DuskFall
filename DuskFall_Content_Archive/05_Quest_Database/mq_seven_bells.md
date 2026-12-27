# 일곱 번의 종 (mq_seven_bells)

> 해시계탑의 종이 일곱 번 울리면 마지막 해넘이. 그때 누군가 해를 붙잡는다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Seven Bells |
| 영어 설명 | When the Gnomon's bell has tolled seven times, the last sunset comes — and someone catches the sun. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) |
| 관련 인물 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 끝나는 단계 | `end_gate` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:293` |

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
  Q(["퀘스트 시작<br/>일곱 번의 종"])
  p1["점등인 카일렌 모르<br/>대화 lamplighter_bells/greet"]:::src
  p2["대화 calledan_threshold/cross<br/>넘는다. 저녁 들판에는 다시 못 온다."]:::src
  s_bells["점등인이 말했다. 닻은 우리가 끊지 않아도 무너지고, 그때마다…"]
  s_wick["이 손등의 점은 해의 심지다. 왕이 기다리는 것이 이것이다."]
  p3["점등인 카일렌 모르<br/>대화 lamplighter_bells/wick<br/>내 손의 이 점, 뭔지 알아요?"]:::src
  p4["점등인 카일렌 모르<br/>대화 lamplighter_bells/leave<br/>할 말 다 했으면 비켜 줘요. 칼레단으로 갈…"]:::src
  s_gate["칼레단에 들어섰다. 종소리의 여운이 끝나지 않는다."]
  s_sixth["여섯 번째 종이 울렸다. 이번이 마지막 야영이다. 한 번 더 …"]
  p5["대화 camp_last_night/sleep<br/>(불을 끄고 눕는다)"]:::src
  s_end_gate(["완료<br/>칼레단 성문을 넘었다. 종은 이제 해시계탑에서 운다."]):::done
  z1["이어지는 퀘스트<br/>반해 낙인"]:::next
  z2["이어지는 퀘스트<br/>일곱 닻"]:::next
  z3["이어지는 퀘스트<br/>새벽 조각"]:::next
  z4["이어지는 퀘스트<br/>해시계탑"]:::next
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q ==> z1
  Q ==> z2
  Q ==> z3
  Q ==> z4
  p1 --> Q
  p1 --> s_bells
  p2 --> Q
  p2 --> s_end_gate
  p2 --> s_gate
  p3 --> s_wick
  p4 --> s_wick
  p5 --> s_sixth
  s_wick -. "knows_wick" .-> p2
  s_wick ==> z1
```

## 시작 조건

**`knows_seven_bells`**

- 대화 [lamplighter_bells/greet](../04_Dialogue_Database/lamplighter_bells.md#node-greet) · `data/dialogues/lamplighter_bells.json:17`

**`act3_started`**

- 대화 [calledan_threshold/cross](../04_Dialogue_Database/calledan_threshold.md#node-cross) 「넘는다. 저녁 들판에는 다시 못 온다.」 (조건 `knows_wick`) · `data/dialogues/calledan_threshold.json:64`

## 단계와 풀이 길

### bells

일지 글: 점등인이 말했다. 닻은 우리가 끊지 않아도 무너지고, 그때마다 종이 운다고.

영어: The Lamplighter says the anchors will fail even if we leave them be, and the bell will toll for each.

조건: 깃발 `knows_seven_bells`

- 대화 [lamplighter_bells/greet](../04_Dialogue_Database/lamplighter_bells.md#node-greet) → [`knows_seven_bells`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_bells) · `data/dialogues/lamplighter_bells.json:17`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### wick

일지 글: 이 손등의 점은 해의 심지다. 왕이 기다리는 것이 이것이다.

영어: The dot on this hand is the sun's wick. It's what the King is waiting for.

조건: 깃발 `knows_wick`

- 대화 [lamplighter_bells/wick](../04_Dialogue_Database/lamplighter_bells.md#node-wick) 「내 손의 이 점, 뭔지 알아요?」 → [`knows_wick`](../10_World_State_and_Flags/flags_klmn.md#knows_wick) · `data/dialogues/lamplighter_bells.json:89`
- 대화 [lamplighter_bells/leave](../04_Dialogue_Database/lamplighter_bells.md#node-leave) 「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까.」 → [`knows_wick`](../10_World_State_and_Flags/flags_klmn.md#knows_wick) · `data/dialogues/lamplighter_bells.json:111`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### gate

일지 글: 칼레단에 들어섰다. 종소리의 여운이 끝나지 않는다.

영어: We entered Calledan. The bell's echo never ends.

조건: 깃발 `act3_started`

- 대화 [calledan_threshold/cross](../04_Dialogue_Database/calledan_threshold.md#node-cross) 「넘는다. 저녁 들판에는 다시 못 온다.」 (조건 `knows_wick`) → [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) · `data/dialogues/calledan_threshold.json:64`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### sixth

일지 글: 여섯 번째 종이 울렸다. 이번이 마지막 야영이다. 한 번 더 울리면 해가 진다.

영어: The sixth bell has tolled. This is our last camp. One more, and the sun goes down.

조건: 깃발 `last_night_seen`

- 대화 [camp_last_night/sleep](../04_Dialogue_Database/camp_last_night.md#node-sleep) 「(불을 끄고 눕는다)」 → [`last_night_seen`](../10_World_State_and_Flags/flags_klmn.md#last_night_seen) · `data/dialogues/camp_last_night.json:19`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### end_gate — 완료

일지 글: 칼레단 성문을 넘었다. 종은 이제 해시계탑에서 운다.

영어: We passed the gates of Calledan. The bells now toll from the Gnomon itself.

조건: 깃발 `act3_started`

- 대화 [calledan_threshold/cross](../04_Dialogue_Database/calledan_threshold.md#node-cross) 「넘는다. 저녁 들판에는 다시 못 온다.」 (조건 `knows_wick`) → [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) · `data/dialogues/calledan_threshold.json:64`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

## 결과가 바꾸는 것

**`knows_seven_bells`** (단계 bells)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 bells

**`knows_wick`** (단계 wick)

- 대화 [calledan_threshold/greet](../04_Dialogue_Database/calledan_threshold.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [calledan_threshold/greet](../04_Dialogue_Database/calledan_threshold.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 5 — 선택지 조건
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 wick

**`act3_started`** (단계 gate)

- 대화 [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act3](../04_Dialogue_Database/camp_bruna_act3.md) — 캠프 대화 조건
- 대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_iren_act3](../04_Dialogue_Database/camp_iren_act3.md) — 캠프 대화 조건
- 대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_isern_act3](../04_Dialogue_Database/camp_isern_act3.md) — 캠프 대화 조건
- 대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_leonic_act3](../04_Dialogue_Database/camp_leonic_act3.md) — 캠프 대화 조건
- 대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_orso_act3](../04_Dialogue_Database/camp_orso_act3.md) — 캠프 대화 조건
- 대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 캠프 대화 조건
- 대화 [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) — 긴 휴식 장면 조건
- 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 act3
- 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 end_left (완료)
- 퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 end_unused (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 시작
- 종 `bell_5` — 종이 울리는 조건
- 동료끼리의 말 `banter_calledan_shadow` — 동료끼리의 말
- 동료끼리의 말 `banter_last_street` — 동료끼리의 말
- 동료끼리의 말 `banter_quiet_city` — 동료끼리의 말

**`last_night_seen`** (단계 sixth)

- 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [tis_last_night](../04_Dialogue_Database/tis_last_night.md) — 캠프 대화 조건
- 대화 [torvan_gate](../04_Dialogue_Database/torvan_gate.md) — 캠프 대화 조건
- 종 `bell_6` — 종이 울리는 조건

**`act3_started`** (단계 end_gate)

- 대화 [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act3](../04_Dialogue_Database/camp_bruna_act3.md) — 캠프 대화 조건
- 대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_iren_act3](../04_Dialogue_Database/camp_iren_act3.md) — 캠프 대화 조건
- 대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_isern_act3](../04_Dialogue_Database/camp_isern_act3.md) — 캠프 대화 조건
- 대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_leonic_act3](../04_Dialogue_Database/camp_leonic_act3.md) — 캠프 대화 조건
- 대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_orso_act3](../04_Dialogue_Database/camp_orso_act3.md) — 캠프 대화 조건
- 대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 캠프 대화 조건
- 대화 [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) — 긴 휴식 장면 조건
- 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 act3
- 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 end_left (완료)
- 퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 end_unused (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 시작
- 종 `bell_5` — 종이 울리는 조건
- 동료끼리의 말 `banter_calledan_shadow` — 동료끼리의 말
- 동료끼리의 말 `banter_last_street` — 동료끼리의 말
- 동료끼리의 말 `banter_quiet_city` — 동료끼리의 말

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `act3_started` — 퀘스트 단계 act3<br>`knows_seven_bells` — 퀘스트 단계 bells<br>`knows_wick` — 퀘스트 단계 wick |
| [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) | `act3_started` — 퀘스트 단계 end_left (완료) |
| [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) | `act3_started` — 퀘스트 단계 end_unused (완료) |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | `act3_started` — 퀘스트 시작 |
