# 마지막 형 (sq_last_sentence)

> 물 감옥 끝, 잠기지 않은 문 안에서 형리가 새벽을 기다린다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Last Sentence |
| 영어 설명 | At the end of the water gaol, behind a door that was never locked, a headsman is waiting for dawn. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [형리 타울](../03_NPC_Database/lg_taul.md) |
| 관련 인물 | [형리 타울](../03_NPC_Database/lg_taul.md) |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 끝나는 단계 | `end_done`, `end_wild`, `end_loose`, `end_oath`, `end_left` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/lightless_gaol_quests.json:7` |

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
  Q(["퀘스트 시작<br/>마지막 형"])
  p1["빛 없는 옥 살펴보기 문에 새긴 글  last_door_wor…"]:::src
  p2["빛 없는 옥 살펴보기 문에 새긴 글  last_door_wor…"]:::src
  p3["형리 타울<br/>대화 lg_taul/oath 1번<br/>거기서 봐요."]:::src
  p4["형리 타울<br/>대화 lg_taul/wild 1번<br/>(빈 방을 본다)"]:::src
  p5["형리 타울<br/>대화 lg_taul/ended 1번<br/>(두건을 챙긴다)"]:::src
  p6["형리 타울<br/>대화 lg_taul/left 1번<br/>(문을 닫는다)"]:::src
  s_door["물 감옥 끝의 문에 '열지 마시오'라고 새겨져 있다. 안쪽에서…"]
  s_oath["타울이 판결을 받아들였다. 배수로에서 문 하나를 막아 주기로 …"]
  s_wild["타울이 어둠 속으로 걸어 나갔다. 명은 거두어지지 않았다."]
  s_end_done(["완료<br/>우리 손으로 타울의 형을 집행했다. 서른두 번째 이름은 제 이…"]):::done
  s_end_wild(["완료<br/>배수로에서 타울을 쓰러뜨렸다. 하던 일은 거기서 멈췄다."]):::done
  p7["빛 없는 옥의 형리 타울( taul_wild )<br/> taul_wild  죽음(death_fla…"]:::src
  s_end_loose(["완료<br/>타울은 옥의 어둠 속에 아직 있다. 도끼도 함께."]):::done
  p8["대화 lg_after/six2 1번<br/>(받는다) 광장에서 봐요."]:::src
  p9["대화 lg_after/vera 1번<br/>(반지를 쥔다)"]:::src
  p10["대화 lg_after/three 1번<br/>(받는다) 광장에서 봐요."]:::src
  p11["대화 lg_after/one 1번<br/>잊지 말아요. 나한테도 알려 주고요."]:::src
  m_lg_home["그 밖의 1곳"]:::src
  n_lg_taul_down{{"lg_taul_down 꺼져 있음"}}
  s_end_oath(["완료<br/>타울이 배수로에서 우리와 함께 싸웠다."]):::done
  s_end_left(["완료<br/>타울을 남겨 두고 나왔다. 문은 닫혀 있고, 잠겨 있지 않다."]):::done
  z1["이어지는 퀘스트<br/>등불 없는 탈출"]:::next
  z2["이어지는 퀘스트<br/>왕을 재판한 사람"]:::next
  Q -.-> p10
  Q -.-> p11
  Q -.-> p8
  Q -.-> p9
  m_lg_home --> s_end_left
  m_lg_home --> s_end_loose
  m_lg_home --> s_end_oath
  n_lg_taul_down --> s_end_loose
  p1 --> Q
  p1 --> s_door
  p10 --> s_end_left
  p10 --> s_end_loose
  p10 --> s_end_oath
  p11 --> s_end_left
  p11 --> s_end_loose
  p11 --> s_end_oath
  p2 --> Q
  p2 --> s_door
  p3 --> Q
  p3 --> s_door
  p3 --> s_end_oath
  p3 --> s_oath
  p4 --> Q
  p4 --> s_door
  p4 --> s_end_loose
  p4 --> s_end_wild
  p4 --> s_wild
  p5 --> Q
  p5 --> s_door
  p5 --> s_end_done
  p6 --> Q
  p6 --> s_door
  p6 --> s_end_left
  p7 --> s_end_wild
  p8 --> s_end_left
  p8 --> s_end_loose
  p8 --> s_end_oath
  p9 --> s_end_left
  p9 --> s_end_loose
  p9 --> s_end_oath
  s_end_loose ==> z1
  s_end_loose ==> z2
  s_wild -. "lg_taul_wild" .-> p7
```

## 시작 조건

**`lg_last_words`**

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 문에 새긴 글 `last_door_words` (살펴보기 성공) · `data/maps/lightless_gaol.json:1915`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 문에 새긴 글 `last_door_words` (살펴보기 실패) · `data/maps/lightless_gaol.json:1915`

**`lg_met_taul`**

- 대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1 「거기서 봐요.」 (조건 (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)) · `data/dialogues/lg_taul.json:16`
- 대화 [lg_taul/wild](../04_Dialogue_Database/lg_taul.md#node-wild) 선택지 1 「(빈 방을 본다)」 · `data/dialogues/lg_taul.json:17`
- 대화 [lg_taul/ended](../04_Dialogue_Database/lg_taul.md#node-ended) 선택지 1 「(두건을 챙긴다)」 · `data/dialogues/lg_taul.json:18`
- 대화 [lg_taul/left](../04_Dialogue_Database/lg_taul.md#node-left) 선택지 1 「(문을 닫는다)」 · `data/dialogues/lg_taul.json:19`

## 단계와 풀이 길

### door

일지 글: 물 감옥 끝의 문에 '열지 마시오'라고 새겨져 있다. 안쪽에서 새긴 글이다. 안에 누가 있다.

영어: The door at the end of the water gaol says 'Do not open'. The words were cut from inside. Someone is in there.

조건: (깃발 `lg_last_words` 또는 깃발 `lg_met_taul`)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 문에 새긴 글 `last_door_words` (살펴보기 성공) → [`lg_last_words`](../10_World_State_and_Flags/flags_klmn.md#lg_last_words) · `data/maps/lightless_gaol.json:1915`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 문에 새긴 글 `last_door_words` (살펴보기 실패) → [`lg_last_words`](../10_World_State_and_Flags/flags_klmn.md#lg_last_words) · `data/maps/lightless_gaol.json:1915`
- 대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1 「거기서 봐요.」 (조건 (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)) → [`lg_met_taul`](../10_World_State_and_Flags/flags_klmn.md#lg_met_taul) · `data/dialogues/lg_taul.json:16`
- 대화 [lg_taul/wild](../04_Dialogue_Database/lg_taul.md#node-wild) 선택지 1 「(빈 방을 본다)」 → [`lg_met_taul`](../10_World_State_and_Flags/flags_klmn.md#lg_met_taul) · `data/dialogues/lg_taul.json:17`
- 대화 [lg_taul/ended](../04_Dialogue_Database/lg_taul.md#node-ended) 선택지 1 「(두건을 챙긴다)」 → [`lg_met_taul`](../10_World_State_and_Flags/flags_klmn.md#lg_met_taul) · `data/dialogues/lg_taul.json:18`
- 대화 [lg_taul/left](../04_Dialogue_Database/lg_taul.md#node-left) 선택지 1 「(문을 닫는다)」 → [`lg_met_taul`](../10_World_State_and_Flags/flags_klmn.md#lg_met_taul) · `data/dialogues/lg_taul.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +180(맵별 배율 적용); 경험치 +90(맵별 배율 적용); 아이템 얻음: 사형수의 두건 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### oath

일지 글: 타울이 판결을 받아들였다. 배수로에서 문 하나를 막아 주기로 했다.

영어: Taul has accepted the stay, and will hold a door for us at the drain.

조건: 깃발 `lg_taul_oath`

- 대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1 「거기서 봐요.」 (조건 (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)) → [`lg_taul_oath`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_oath) · `data/dialogues/lg_taul.json:16`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +180(맵별 배율 적용); 아이템 얻음: 사형수의 두건 ×1

### wild

일지 글: 타울이 어둠 속으로 걸어 나갔다. 명은 거두어지지 않았다.

영어: Taul walked out into the dark. The order was never withdrawn.

조건: 깃발 `lg_taul_wild`

- 대화 [lg_taul/wild](../04_Dialogue_Database/lg_taul.md#node-wild) 선택지 1 「(빈 방을 본다)」 → [`lg_taul_wild`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wild) · `data/dialogues/lg_taul.json:17`
- 시뮬레이션에서 켜짐: side, side_fight

### end_done — 완료

일지 글: 우리 손으로 타울의 형을 집행했다. 서른두 번째 이름은 제 이름이었다.

영어: We carried out Taul's sentence ourselves. The thirty-second name was Taul's own.

조건: 깃발 `lg_taul_ended`

- 대화 [lg_taul/ended](../04_Dialogue_Database/lg_taul.md#node-ended) 선택지 1 「(두건을 챙긴다)」 → [`lg_taul_ended`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_ended) · `data/dialogues/lg_taul.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 아이템 얻음: 사형수의 두건 ×1

### end_wild — 완료

일지 글: 배수로에서 타울을 쓰러뜨렸다. 하던 일은 거기서 멈췄다.

영어: We struck Taul down at the drain. The work ended there.

조건: (깃발 `lg_taul_wild` 그리고 깃발 `lg_taul_down`)

- 대화 [lg_taul/wild](../04_Dialogue_Database/lg_taul.md#node-wild) 선택지 1 「(빈 방을 본다)」 → [`lg_taul_wild`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wild) · `data/dialogues/lg_taul.json:17`
- 시뮬레이션에서 켜짐: side, side_fight
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) (조건 `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); `taul_wild` 죽음(death_flags)) → [`lg_taul_down`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_down) · `data/maps/lightless_gaol.json:232`

### end_loose — 완료

일지 글: 타울은 옥의 어둠 속에 아직 있다. 도끼도 함께.

영어: Taul is still out there in the dark of the gaol. So is the axe.

조건: (깃발 `lg_taul_wild` 그리고 깃발 `lg_home` 그리고 아님 깃발 `lg_taul_down`)

- 대화 [lg_taul/wild](../04_Dialogue_Database/lg_taul.md#node-wild) 선택지 1 「(빈 방을 본다)」 → [`lg_taul_wild`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wild) · `data/dialogues/lg_taul.json:17`
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- `lg_taul_down`이(가) 꺼져 있어야 한다

### end_oath — 완료

일지 글: 타울이 배수로에서 우리와 함께 싸웠다.

영어: Taul stood with us at the drain.

조건: (깃발 `lg_taul_oath` 그리고 깃발 `lg_home`)

- 대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1 「거기서 봐요.」 (조건 (`lg_verdict` 또는 `lg_judge_free` 또는 `lg_roen_stay`)) → [`lg_taul_oath`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_oath) · `data/dialogues/lg_taul.json:16`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +180(맵별 배율 적용); 아이템 얻음: 사형수의 두건 ×1
- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### end_left — 완료

일지 글: 타울을 남겨 두고 나왔다. 문은 닫혀 있고, 잠겨 있지 않다.

영어: We left Taul behind. The door is shut. It isn't locked.

조건: (깃발 `lg_taul_left` 그리고 깃발 `lg_home`)

- 대화 [lg_taul/left](../04_Dialogue_Database/lg_taul.md#node-left) 선택지 1 「(문을 닫는다)」 → [`lg_taul_left`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_left) · `data/dialogues/lg_taul.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +90(맵별 배율 적용)
- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul) | `lg_met_taul`, `lg_taul_down`, `lg_taul_ended`, `lg_taul_left`, `lg_taul_oath`, `lg_taul_wild` |
| [`lg_fled`](../10_World_State_and_Flags/flags_klmn.md#lg_fled) | `lg_taul_down` |
| [`lg_held`](../10_World_State_and_Flags/flags_klmn.md#lg_held) | `lg_taul_down` |
| [`lg_taul_ended`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_ended) | `lg_met_taul`, `lg_taul_left`, `lg_taul_oath`, `lg_taul_wild` |
| [`lg_taul_oath`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_oath) | `lg_met_taul`, `lg_taul_ended`, `lg_taul_left`, `lg_taul_wild` |
| [`lg_taul_wild`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wild) | `lg_met_taul`, `lg_taul_ended`, `lg_taul_left`, `lg_taul_oath` |

## 결과가 바꾸는 것

**`lg_taul_oath`** (단계 oath)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 아군 참전 `storm_drain` — 아군 참전 조건

**`lg_taul_wild`** (단계 wild)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건

**`lg_taul_ended`** (단계 end_done)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)

**`lg_taul_wild`** (단계 end_wild)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건

**`lg_taul_wild`** (단계 end_loose)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) — 인물·적 등장 조건

**`lg_home`** (단계 end_loose)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_six (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_vera (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_three (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_one (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_none (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

**`lg_taul_oath`** (단계 end_oath)

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 아군 참전 `storm_drain` — 아군 참전 조건

**`lg_home`** (단계 end_oath)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_six (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_vera (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_three (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_one (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_none (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

**`lg_taul_left`** (단계 end_left)

- 대화 [lg_taul](../04_Dialogue_Database/lg_taul.md) — 시작 노드 갈림(again)

**`lg_home`** (단계 end_left)

- 대화 [lg_after](../04_Dialogue_Database/lg_after.md) — 이어지는 장면 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_six (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_vera (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_three (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_one (완료)
- 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_none (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)
- 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) | `lg_home` — 퀘스트 단계 home_none (완료)<br>`lg_home` — 퀘스트 단계 home_one (완료)<br>`lg_home` — 퀘스트 단계 home_six (완료)<br>`lg_home` — 퀘스트 단계 home_three (완료)<br>`lg_home` — 퀘스트 단계 home_vera (완료) |
| [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) | `lg_home` — 퀘스트 단계 end_walks (완료)<br>`lg_home` — 퀘스트 단계 end_written (완료) |
