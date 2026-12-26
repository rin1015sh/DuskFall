# 정원의 노인 (mq_dream_garden)

> 잠들 때마다 같은 저녁 정원이 나온다. 백발의 노인이 시든 꽃을 받치고 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Old Man in the Garden |
| 영어 설명 | Every time we sleep, the same evening garden. A white-haired man holds up a withered flower. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [베스페론](../03_NPC_Database/vesperon.md) |
| 관련 인물 | [베스페론](../03_NPC_Database/vesperon.md) |
| 맵 | [호박 정원](../02_World_and_Maps/amber_garden.md), [해시계탑](../02_World_and_Maps/gnomon.md) |
| 끝나는 단계 | `spread3`, `refused3`, `end_away` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:50` |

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
  Q(["퀘스트 시작<br/>정원의 노인"])
  p1["베스페론<br/>대화 dream_garden_1/accept<br/>(손을 잡는다) 어떻게 쓰는 건지 알려 주세…"]:::src
  p2["베스페론<br/>대화 dream_garden_1/refuse<br/>(손을 뺀다) 내 것도 아닌 힘은 됐어요."]:::src
  s_accepted["노인의 손을 잡았다. 낙인이 호박빛으로 달아올랐다. 쓰러지는 …"]
  s_refused["노인의 손을 뿌리쳤다. 그가 받치던 꽃잎 하나가 떨어졌다."]
  s_seven["노인이 말했다. 같은 표식을 지닌 아이들이 전에도 있었다고. …"]
  p3["대화 eve_of_border/dream<br/>(그냥 눈을 감는다)"]:::src
  s_summon["노인: '동쪽 들판 끝, 꽃잎이 떠 있는 곳으로 오너라.'"]
  p4["베스페론<br/>대화 dream_garden_3/greet"]:::src
  s_spread2["두 번째 선물 — 그림자에서 그림자로 걷는 법."]
  p5["베스페론<br/>대화 dream_garden_3/accept<br/>(손을 잡는다)"]:::src
  s_refused2["두 번째 선물도 받지 않았다."]
  p6["베스페론<br/>대화 dream_garden_3/refuse<br/>(손을 잡지 않는다) 내 발로 걸을게요."]:::src
  s_met["정원의 노인은 베스페론 왕이었다."]
  p7["베스페론<br/>대화 garden_vesperon/greet"]:::src
  s_heard["그의 말을 끝까지 들었다. 140년 만에 처음이라고 했다."]
  p8["베스페론<br/>대화 garden_vesperon/heard<br/>기억은 해 둘게요. 약속은 아니에요."]:::src
  s_defied["그를 막겠다고 했다. 정원의 석상들이 움직였다."]
  p9["베스페론<br/>대화 garden_vesperon/defied<br/>더 들을 것 없어요. 여기서 당신을 막을 거…"]:::src
  s_bargained["동료 하나의 소원을 두고 왕과 거래했다."]
  p10["베스페론<br/>대화 garden_vesperon/b_torvan<br/>리네를 토르방한테 돌려줄 수 있어요?"]:::src
  p11["베스페론<br/>대화 garden_vesperon/b_isern<br/>마렌을 놓아줄 수 있어요? 이세른이 듣고 있…"]:::src
  p12["베스페론<br/>대화 garden_vesperon/b_iren<br/>이렌의 병, 당신은 고칠 수 있어요?"]:::src
  s_last["마지막 꿈. 꽃잎이 모두 떨어졌다 — 그러나 하나도 끝나지 않…"]
  p13["베스페론<br/>대화 dream_garden_4/gift<br/>이번엔 무슨 선물인데요?"]:::src
  s_spread3(["완료<br/>반원이 꽉 찬 원이 되었다. 이 손이면 해를 잡을 수 있다."]):::done
  p14["베스페론<br/>대화 dream_garden_4/accept<br/>(손을 잡는다)"]:::src
  s_refused3(["완료<br/>세 번 다 뿌리쳤다. 이제 노인의 손은 여기까지 닿지 못한다."]):::done
  p15["베스페론<br/>대화 dream_garden_4/refuse<br/>(손을 잡지 않는다) 그런 건 쥐고 싶지 않…"]:::src
  s_end_away(["완료<br/>마지막 계단에서 돌아섰다. 노인의 정원은 다시 꿈에 나오지 않…"]):::done
  p16["대화 gnomon_threshold/away<br/>(돌아선다. 해는 남의 손에 맡기고, 여기서…"]:::src
  z1["이어지는 퀘스트<br/>반해 낙인"]:::next
  z2["이어지는 퀘스트<br/>해시계탑"]:::next
  z3["이어지는 퀘스트<br/>입장료"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p16
  Q -.-> p3
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p1 --> s_accepted
  p10 --> s_bargained
  p11 --> s_bargained
  p12 --> s_bargained
  p13 --> s_last
  p14 --> s_spread3
  p15 --> s_refused3
  p16 --> s_end_away
  p2 --> Q
  p2 --> s_refused
  p3 --> s_seven
  p4 --> s_summon
  p5 --> s_spread2
  p6 --> s_refused2
  p7 --> s_met
  p8 --> s_heard
  p9 --> s_defied
  s_end_away ==> z1
  s_end_away ==> z2
  s_end_away ==> z3
  s_met -. "vesperon_met" .-> p4
  s_met -. "vesperon_met" .-> p5
  s_met -. "vesperon_met" .-> p6
```

## 시작 조건

**`dream1_seen`**

- 대화 [dream_garden_1/accept](../04_Dialogue_Database/dream_garden_1.md#node-accept) 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 · `data/dialogues/dream_garden_1.json:167`
- 대화 [dream_garden_1/refuse](../04_Dialogue_Database/dream_garden_1.md#node-refuse) 「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」 · `data/dialogues/dream_garden_1.json:185`

## 단계와 풀이 길

### accepted

일지 글: 노인의 손을 잡았다. 낙인이 호박빛으로 달아올랐다. 쓰러지는 순간을 한 번 멈출 수 있다.

영어: Took the old man's hand. The mark glowed amber. Once, it can stop the moment of falling.

조건: 깃발 `mark_spread_1`

- 대화 [dream_garden_1/accept](../04_Dialogue_Database/dream_garden_1.md#node-accept) 「(손을 잡는다) 어떻게 쓰는 건지 알려 주세요.」 → [`mark_spread_1`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_1) · `data/dialogues/dream_garden_1.json:163`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_walk

### refused

일지 글: 노인의 손을 뿌리쳤다. 그가 받치던 꽃잎 하나가 떨어졌다.

영어: Refused the old man's hand. A petal fell from the flower he held.

조건: 깃발 `mark_refused_1`

- 대화 [dream_garden_1/refuse](../04_Dialogue_Database/dream_garden_1.md#node-refuse) 「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」 → [`mark_refused_1`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_1) · `data/dialogues/dream_garden_1.json:181`
- 시뮬레이션에서 켜짐: x_rite

### seven

일지 글: 노인이 말했다. 같은 표식을 지닌 아이들이 전에도 있었다고. 일곱이었다고.

영어: The old man says there were children with this mark before. Seven of them.

조건: 깃발 `dream2_seen`

- 대화 [eve_of_border/dream](../04_Dialogue_Database/eve_of_border.md#node-dream) 「(그냥 눈을 감는다)」 → [`dream2_seen`](../10_World_State_and_Flags/flags_def.md#dream2_seen) · `data/dialogues/eve_of_border.json:143`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### summon

일지 글: 노인: '동쪽 들판 끝, 꽃잎이 떠 있는 곳으로 오너라.'

영어: The old man: 'Come to the end of the eastern fields, where the petals float.'

조건: 깃발 `dream3_seen`

- 대화 [dream_garden_3/greet](../04_Dialogue_Database/dream_garden_3.md#node-greet) → [`dream3_seen`](../10_World_State_and_Flags/flags_def.md#dream3_seen) · `data/dialogues/dream_garden_3.json:21`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### spread2

일지 글: 두 번째 선물 — 그림자에서 그림자로 걷는 법.

영어: The second gift — walking from shadow to shadow.

조건: 깃발 `mark_spread_2`

- 대화 [dream_garden_3/accept](../04_Dialogue_Database/dream_garden_3.md#node-accept) 「(손을 잡는다)」 → [`mark_spread_2`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_2) · `data/dialogues/dream_garden_3.json:84`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk

### refused2

일지 글: 두 번째 선물도 받지 않았다.

영어: Refused the second gift as well.

조건: 깃발 `mark_refused_2`

- 대화 [dream_garden_3/refuse](../04_Dialogue_Database/dream_garden_3.md#node-refuse) 「(손을 잡지 않는다) 내 발로 걸을게요.」 → [`mark_refused_2`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_2) · `data/dialogues/dream_garden_3.json:98`
- 시뮬레이션에서 켜짐: x_rite

### met

일지 글: 정원의 노인은 베스페론 왕이었다.

영어: The old man in the garden was King Vesperon.

조건: 깃발 `vesperon_met`

- 대화 [garden_vesperon/greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) → [`vesperon_met`](../10_World_State_and_Flags/flags_stuv.md#vesperon_met) · `data/dialogues/garden_vesperon.json:51`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### heard

일지 글: 그의 말을 끝까지 들었다. 140년 만에 처음이라고 했다.

영어: We heard him out. He said no one had in a hundred and forty years.

조건: 깃발 `vesperon_heard_out`

- 대화 [garden_vesperon/heard](../04_Dialogue_Database/garden_vesperon.md#node-heard) 「기억은 해 둘게요. 약속은 아니에요.」 → [`vesperon_heard_out`](../10_World_State_and_Flags/flags_stuv.md#vesperon_heard_out) · `data/dialogues/garden_vesperon.json:353`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

### defied

일지 글: 그를 막겠다고 했다. 정원의 석상들이 움직였다.

영어: We said we'd stop him. The garden's statues moved.

조건: 깃발 `vesperon_defied`

- 대화 [garden_vesperon/defied](../04_Dialogue_Database/garden_vesperon.md#node-defied) 「더 들을 것 없어요. 여기서 당신을 막을 거예요.」 → [`vesperon_defied`](../10_World_State_and_Flags/flags_stuv.md#vesperon_defied) · `data/dialogues/garden_vesperon.json:486`
- 시뮬레이션에서 켜짐: dead, fight, x_erase

### bargained

일지 글: 동료 하나의 소원을 두고 왕과 거래했다.

영어: We bargained with the King over a companion's wish.

조건: 깃발 `vesperon_bargained`

- 대화 [garden_vesperon/b_torvan](../04_Dialogue_Database/garden_vesperon.md#node-b_torvan) 「리네를 토르방한테 돌려줄 수 있어요?」 (조건 [동행: torvan] 그리고 꺼짐(`bargain_for_torvan`) 그리고 꺼짐(`torvan_daughter_woken`)) → [`vesperon_bargained`](../10_World_State_and_Flags/flags_stuv.md#vesperon_bargained) · `data/dialogues/garden_vesperon.json:387`
- 대화 [garden_vesperon/b_isern](../04_Dialogue_Database/garden_vesperon.md#node-b_isern) 「마렌을 놓아줄 수 있어요? 이세른이 듣고 있어요.」 (조건 [동행: isern] 그리고 꺼짐(`bargain_for_isern`)) → [`vesperon_bargained`](../10_World_State_and_Flags/flags_stuv.md#vesperon_bargained) · `data/dialogues/garden_vesperon.json:420`
- 대화 [garden_vesperon/b_iren](../04_Dialogue_Database/garden_vesperon.md#node-b_iren) 「이렌의 병, 당신은 고칠 수 있어요?」 (조건 [동행: iren] 그리고 꺼짐(`bargain_for_iren`)) → [`vesperon_bargained`](../10_World_State_and_Flags/flags_stuv.md#vesperon_bargained) · `data/dialogues/garden_vesperon.json:453`

### last

일지 글: 마지막 꿈. 꽃잎이 모두 떨어졌다 — 그러나 하나도 끝나지 않았다.

영어: The last dream. All the petals had fallen — yet none had ended.

조건: 깃발 `dream4_seen`

- 대화 [dream_garden_4/gift](../04_Dialogue_Database/dream_garden_4.md#node-gift) 「이번엔 무슨 선물인데요?」 → [`dream4_seen`](../10_World_State_and_Flags/flags_def.md#dream4_seen) · `data/dialogues/dream_garden_4.json:44`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### spread3 — 완료

일지 글: 반원이 꽉 찬 원이 되었다. 이 손이면 해를 잡을 수 있다.

영어: The half-circle has become a full one. This hand can catch the sun.

조건: 깃발 `mark_spread_3`

- 대화 [dream_garden_4/accept](../04_Dialogue_Database/dream_garden_4.md#node-accept) 「(손을 잡는다)」 → [`mark_spread_3`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_3) · `data/dialogues/dream_garden_4.json:73`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_walk

### refused3 — 완료

일지 글: 세 번 다 뿌리쳤다. 이제 노인의 손은 여기까지 닿지 못한다.

영어: Refused all three times. The old man's hand can't reach this far now.

조건: 깃발 `mark_refused_3`

- 대화 [dream_garden_4/refuse](../04_Dialogue_Database/dream_garden_4.md#node-refuse) 「(손을 잡지 않는다) 그런 건 쥐고 싶지 않아요.」 → [`mark_refused_3`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_3) · `data/dialogues/dream_garden_4.json:87`
- 시뮬레이션에서 켜짐: x_rite

### end_away — 완료

일지 글: 마지막 계단에서 돌아섰다. 노인의 정원은 다시 꿈에 나오지 않았다.

영어: We turned back at the last stair. The old man's garden never came back in our dreams.

조건: 깃발 `act3_walked_away`

- 대화 [gnomon_threshold/away](../04_Dialogue_Database/gnomon_threshold.md#node-away) 「(돌아선다. 해는 남의 손에 맡기고, 여기서 영영 떠난다)」 → [`act3_walked_away`](../10_World_State_and_Flags/flags_abc.md#act3_walked_away) · `data/dialogues/gnomon_threshold.json:65`
- 시뮬레이션에서 켜짐: x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act1_seven_truth`](../10_World_State_and_Flags/flags_abc.md#act1_seven_truth) | `dream2_seen` |
| [`dream1_seen`](../10_World_State_and_Flags/flags_def.md#dream1_seen) | `mark_refused_1`, `mark_spread_1` |
| [`dream3_seen`](../10_World_State_and_Flags/flags_def.md#dream3_seen) | `mark_refused_2`, `mark_spread_2` |
| [`dream4_seen`](../10_World_State_and_Flags/flags_def.md#dream4_seen) | `mark_refused_3`, `mark_spread_3` |
| [`gnomon_climbed`](../10_World_State_and_Flags/flags_ghij.md#gnomon_climbed) | `act3_walked_away` |
| [`vesperon_defied`](../10_World_State_and_Flags/flags_stuv.md#vesperon_defied) | `vesperon_bargained`, `vesperon_heard_out`, `vesperon_met` |
| [`vesperon_heard_out`](../10_World_State_and_Flags/flags_stuv.md#vesperon_heard_out) | `vesperon_bargained`, `vesperon_defied`, `vesperon_met` |

## 결과가 바꾸는 것

**`mark_spread_1`** (단계 accepted)

- 낙인의 힘 `held_breath` — 낙인의 힘 획득

**`mark_refused_1`** (단계 refused)

- 대화 [ashcloak_ambush/decide](../04_Dialogue_Database/ashcloak_ambush.md#node-decide) 선택지 3 — 선택지 조건
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건
- 낙인의 힘 `clear_eyes` — 낙인의 힘 획득

**`dream3_seen`** (단계 summon)

- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md) 맵 이동 → 호박 정원 — 맵 이동 칸 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md) 맵 변화 `dream3_seen` — 맵 변화: mark
- [호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `story0` — 바닥 이야기 장면이 나타남

**`mark_spread_2`** (단계 spread2)

- 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 — 선택지 조건
- 낙인의 힘 `evening_walk` — 낙인의 힘 획득

**`mark_refused_2`** (단계 refused2)

- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건

**`vesperon_met`** (단계 met)

- 대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 시작 노드 갈림(ask)
- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(tis)
- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(leonic)

**`vesperon_heard_out`** (단계 heard)

- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 3 — 선택지 조건

**`vesperon_defied`** (단계 defied)

- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 3 — 선택지 조건
- [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `vesperon` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)

**`dream4_seen`** (단계 last)

- 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) — 긴 휴식 장면 조건
- 대화 [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) — 긴 휴식 장면 조건(꺼져 있어야 함)

**`mark_spread_3`** (단계 spread3)

- 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [vesperon_last/claim](../04_Dialogue_Database/vesperon_last.md#node-claim) — 조건부 대사
- 에필로그 `tis/tis_2` — 에필로그 장면
- 낙인의 힘 `amber_gaze` — 낙인의 힘 획득

**`mark_refused_3`** (단계 refused3)

- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 — 선택지 조건

**`act3_walked_away`** (단계 end_away)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 away (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_away (완료)
- 퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 end_unvisited (완료)
- 에필로그 `world/walked_freed` — 에필로그 장면
- 에필로그 `world/walked` — 에필로그 장면
- 에필로그 `last/walked` — 에필로그 장면
- 종 `bell_7` — 종이 울리는 조건

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `act3_walked_away` — 퀘스트 단계 away (완료) |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | `act3_walked_away` — 퀘스트 단계 end_away (완료) |
| [입장료](../05_Quest_Database/cq_orso.md) | `act3_walked_away` — 퀘스트 단계 end_unvisited (완료) |
