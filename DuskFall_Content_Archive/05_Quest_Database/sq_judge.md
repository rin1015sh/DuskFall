# 왕을 재판한 사람 (sq_judge)

> 심문실 화로에서 타다 만 판결문 반쪽이 나왔다. 피고의 이름은 왕이다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The One Who Tried a King |
| 영어 설명 | Half of a charred verdict lay in the question room's brazier. The accused was the king. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [서기 도르나](../03_NPC_Database/lg_dorna.md), [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) |
| 관련 인물 | [서기 도르나](../03_NPC_Database/lg_dorna.md), [판사 로엔 하스트](../03_NPC_Database/lg_roen.md), [간수장 바스크](../03_NPC_Database/lg_bask.md) |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 끝나는 단계 | `end_sold`, `end_written`, `end_walks` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/lightless_gaol_quests.json:6` |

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
  Q(["퀘스트 시작<br/>왕을 재판한 사람"])
  p1["빛 없는 옥 살펴보기 심문실 화로  ash_brazier "]:::src
  p2["빛 없는 옥 살펴보기 심문실 화로  ash_brazier "]:::src
  p3["서기 도르나<br/>대화 lg_dorna/greet 2번<br/>여덟 부요? 판결문 말이에요?"]:::src
  p4["서기 도르나<br/>대화 lg_dorna/free 1번<br/>그 판결문이 뭔데요?"]:::src
  p5["판사 로엔 하스트<br/>대화 lg_roen/trial<br/>왕을 재판하셨다면서요."]:::src
  p6["판사 로엔 하스트<br/>대화 lg_roen/come 1번<br/>배수로에서 봬요."]:::src
  ms_lg_judge_known["그 밖의 시작 1곳"]:::src
  s_half["판결문의 앞 반쪽은 심문실 화로에 있었다. 뒤는 판사 로엔 하…"]
  m_lg_judge_known["그 밖의 1곳"]:::src
  s_bask["간수장 바스크가 길을 비켰다. 더 내려가면 판사가 있다."]
  p7["간수장 바스크<br/>대화 lg_bask/turn 1번<br/>손, 물에 담가. …고마워.<br/>판정 설득(매력) DC 14 성공"]:::src
  p8["간수장 바스크<br/>대화 lg_bask/sell 1번<br/>(돈을 챙긴다)"]:::src
  p9["간수장 바스크<br/>대화 lg_bask/sell_full 1번<br/>(돈을 챙긴다)"]:::src
  s_written["판결문이 완성되었다. 판사는 형이 집행될 때까지 독방에서 기다…"]
  p10["판사 로엔 하스트<br/>대화 lg_roen/stays 1번<br/>(고개를 숙인다)"]:::src
  n_lg_sold{{"lg_sold 꺼져 있음"}}
  s_walks["판사가 직접 읽겠다며 나섰다. 동쪽 배수로로 함께 나가야 한다…"]
  s_end_sold(["완료<br/>판결문을 간수장에게 팔았다. 쫓아오는 사람은 없었다. 이제 그…"]):::done
  s_end_written(["완료<br/>로엔의 판결문을 가지고 나왔다. 해시계탑 꼭대기에서 왕에게 읽…"]):::done
  p11["대화 lg_after/six2 1번<br/>(받는다) 광장에서 봐요."]:::src
  p12["대화 lg_after/vera 1번<br/>(반지를 쥔다)"]:::src
  p13["대화 lg_after/three 1번<br/>(받는다) 광장에서 봐요."]:::src
  p14["대화 lg_after/one 1번<br/>잊지 말아요. 나한테도 알려 주고요."]:::src
  m_lg_home["그 밖의 1곳"]:::src
  s_end_walks(["완료<br/>판사가 칼레단 광장에서 판결을 읽고 있다. 소리는 탑까지 간다…"]):::done
  z1["이어지는 퀘스트<br/>등불 없는 탈출"]:::next
  z2["이어지는 퀘스트<br/>마지막 형"]:::next
  Q -. "lg_half" .-> p10
  Q -. "lg_half" .-> p7
  Q -. "lg_half" .-> p8
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  m_lg_home --> s_end_walks
  m_lg_home --> s_end_written
  m_lg_judge_known --> s_half
  ms_lg_judge_known --> Q
  n_lg_sold --> s_end_written
  n_lg_sold --> s_written
  p1 --> Q
  p1 --> s_half
  p10 --> s_end_written
  p10 --> s_written
  p11 --> s_end_walks
  p11 --> s_end_written
  p12 --> s_end_walks
  p12 --> s_end_written
  p13 --> s_end_walks
  p13 --> s_end_written
  p14 --> s_end_walks
  p14 --> s_end_written
  p2 --> Q
  p2 --> s_half
  p3 --> Q
  p3 --> s_half
  p4 --> Q
  p4 --> s_half
  p5 --> Q
  p5 --> s_half
  p6 --> Q
  p6 --> s_end_walks
  p6 --> s_half
  p6 --> s_walks
  p7 --> s_bask
  p8 --> s_bask
  p8 --> s_end_sold
  p9 --> s_bask
  p9 --> s_end_sold
  s_end_written ==> z1
  s_end_written ==> z2
  s_written -. "lg_verdict" .-> p9
```

## 시작 조건

**`lg_half`**

- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 심문실 화로 `ash_brazier` (살펴보기 성공) · `data/maps/lightless_gaol.json:1457`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 심문실 화로 `ash_brazier` (살펴보기 실패) · `data/maps/lightless_gaol.json:1457`

**`lg_judge_known`**

- 대화 [lg_dorna/greet](../04_Dialogue_Database/lg_dorna.md#node-greet) 선택지 2 「여덟 부요? 판결문 말이에요?」 · `data/dialogues/lg_dorna.json:10`
- 대화 [lg_dorna/free](../04_Dialogue_Database/lg_dorna.md#node-free) 선택지 1 「그 판결문이 뭔데요?」 · `data/dialogues/lg_dorna.json:11`
- 대화 [lg_roen/trial](../04_Dialogue_Database/lg_roen.md#node-trial) 「왕을 재판하셨다면서요.」 · `data/dialogues/lg_roen.json:16`
- 대화 [lg_roen/come](../04_Dialogue_Database/lg_roen.md#node-come) 선택지 1 「배수로에서 봬요.」 (조건 (`lg_free_dorna` 또는 `lg_met_dorna`)) · `data/dialogues/lg_roen.json:50`
- 대화 [lg_roen/bye](../04_Dialogue_Database/lg_roen.md#node-bye) 「조금 더 찾아볼게요.」 · `data/dialogues/lg_roen.json:63`

## 단계와 풀이 길

### half

일지 글: 판결문의 앞 반쪽은 심문실 화로에 있었다. 뒤는 판사 로엔 하스트의 머릿속에 있다. 판사는 물 감옥보다 더 아래에 갇혀 있다.

영어: The first half of the verdict was in the question room's brazier. The rest is in the mind of Judge Roen Hast, held somewhere below the water gaol.

조건: (깃발 `lg_judge_known` 또는 깃발 `lg_half`)

- 대화 [lg_dorna/greet](../04_Dialogue_Database/lg_dorna.md#node-greet) 선택지 2 「여덟 부요? 판결문 말이에요?」 → [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) · `data/dialogues/lg_dorna.json:10`
- 대화 [lg_dorna/free](../04_Dialogue_Database/lg_dorna.md#node-free) 선택지 1 「그 판결문이 뭔데요?」 → [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) · `data/dialogues/lg_dorna.json:11`
- 대화 [lg_roen/trial](../04_Dialogue_Database/lg_roen.md#node-trial) 「왕을 재판하셨다면서요.」 → [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) · `data/dialogues/lg_roen.json:16`
- 대화 [lg_roen/come](../04_Dialogue_Database/lg_roen.md#node-come) 선택지 1 「배수로에서 봬요.」 (조건 (`lg_free_dorna` 또는 `lg_met_dorna`)) → [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) · `data/dialogues/lg_roen.json:50`
- 대화 [lg_roen/bye](../04_Dialogue_Database/lg_roen.md#node-bye) 「조금 더 찾아볼게요.」 → [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) · `data/dialogues/lg_roen.json:63`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 아이템 얻음: 하스트의 판사봉 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 심문실 화로 `ash_brazier` (살펴보기 성공) → [`lg_half`](../10_World_State_and_Flags/flags_klmn.md#lg_half) · `data/maps/lightless_gaol.json:1457`
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 심문실 화로 `ash_brazier` (살펴보기 실패) → [`lg_half`](../10_World_State_and_Flags/flags_klmn.md#lg_half) · `data/maps/lightless_gaol.json:1457`

### bask

일지 글: 간수장 바스크가 길을 비켰다. 더 내려가면 판사가 있다.

영어: Warden Bask has stood aside. The judge is further down.

조건: 깃발 `lg_dealt`

- 대화 [lg_bask/turn](../04_Dialogue_Database/lg_bask.md#node-turn) 선택지 1 「손, 물에 담가. …고마워.」 (조건 `lg_half` 그리고 `lg_royal_order`; 설득(매력) DC 14 성공) → [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) · `data/dialogues/lg_bask.json:35`
- 대화 [lg_bask/sell](../04_Dialogue_Database/lg_bask.md#node-sell) 선택지 1 「(돈을 챙긴다)」 (조건 `lg_half` 그리고 꺼짐(`lg_verdict`) 그리고 꺼짐(`lg_judge_free`)) → [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) · `data/dialogues/lg_bask.json:38`
- 대화 [lg_bask/sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) 선택지 1 「(돈을 챙긴다)」 (조건 `lg_verdict` 그리고 꺼짐(`lg_judge_free`)) → [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) · `data/dialogues/lg_bask.json:41`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용); 금화 +500

### written

일지 글: 판결문이 완성되었다. 판사는 형이 집행될 때까지 독방에서 기다리겠다고 한다. 왕 앞에서 읽는 것은 우리 몫이다.

영어: The verdict is complete. The judge will wait in the cell until it is carried out. Reading it to the king falls to us.

조건: (깃발 `lg_verdict` 그리고 아님 깃발 `lg_sold`)

- 대화 [lg_roen/stays](../04_Dialogue_Database/lg_roen.md#node-stays) 선택지 1 「(고개를 숙인다)」 (조건 `lg_half`) → [`lg_verdict`](../10_World_State_and_Flags/flags_klmn.md#lg_verdict) · `data/dialogues/lg_roen.json:38`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 아이템 얻음: 로엔의 판결문 ×1
- 시뮬레이션에서 켜짐: side_fight
- `lg_sold`이(가) 꺼져 있어야 한다

### walks

일지 글: 판사가 직접 읽겠다며 나섰다. 동쪽 배수로로 함께 나가야 한다.

영어: The judge means to read it in person. We have to get out together, by the storm drain to the east.

조건: 깃발 `lg_judge_free`

- 대화 [lg_roen/come](../04_Dialogue_Database/lg_roen.md#node-come) 선택지 1 「배수로에서 봬요.」 (조건 (`lg_free_dorna` 또는 `lg_met_dorna`)) → [`lg_judge_free`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_free) · `data/dialogues/lg_roen.json:50`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 아이템 얻음: 하스트의 판사봉 ×1
- 시뮬레이션에서 켜짐: side

### end_sold — 완료

일지 글: 판결문을 간수장에게 팔았다. 쫓아오는 사람은 없었다. 이제 그 글은 누구에게도 읽히지 않는다.

영어: We sold the verdict to the warden. No one gave chase. No one will read it now.

조건: 깃발 `lg_sold`

- 대화 [lg_bask/sell](../04_Dialogue_Database/lg_bask.md#node-sell) 선택지 1 「(돈을 챙긴다)」 (조건 `lg_half` 그리고 꺼짐(`lg_verdict`) 그리고 꺼짐(`lg_judge_free`)) → [`lg_sold`](../10_World_State_and_Flags/flags_klmn.md#lg_sold) · `data/dialogues/lg_bask.json:38`
- 대화 [lg_bask/sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) 선택지 1 「(돈을 챙긴다)」 (조건 `lg_verdict` 그리고 꺼짐(`lg_judge_free`)) → [`lg_sold`](../10_World_State_and_Flags/flags_klmn.md#lg_sold) · `data/dialogues/lg_bask.json:41`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +500

### end_written — 완료

일지 글: 로엔의 판결문을 가지고 나왔다. 해시계탑 꼭대기에서 왕에게 읽을 수 있다.

영어: We carried Roen's verdict out. It can be read to the king at the top of the Gnomon.

조건: (깃발 `lg_home` 그리고 깃발 `lg_verdict` 그리고 아님 깃발 `lg_sold`)

- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [lg_roen/stays](../04_Dialogue_Database/lg_roen.md#node-stays) 선택지 1 「(고개를 숙인다)」 (조건 `lg_half`) → [`lg_verdict`](../10_World_State_and_Flags/flags_klmn.md#lg_verdict) · `data/dialogues/lg_roen.json:38`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 아이템 얻음: 로엔의 판결문 ×1
- 시뮬레이션에서 켜짐: side_fight
- `lg_sold`이(가) 꺼져 있어야 한다

### end_walks — 완료

일지 글: 판사가 칼레단 광장에서 판결을 읽고 있다. 소리는 탑까지 간다.

영어: The judge is reading the verdict in Calledan's square. The sound carries to the tower.

조건: (깃발 `lg_home` 그리고 깃발 `lg_judge_free`)

- 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:13`
- 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1 「(반지를 쥔다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:14`
- 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 「(받는다) 광장에서 봐요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:15`
- 대화 [lg_after/one](../04_Dialogue_Database/lg_after.md#node-one) 선택지 1 「잊지 말아요. 나한테도 알려 주고요.」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:16`
- 대화 [lg_after/none](../04_Dialogue_Database/lg_after.md#node-none) 선택지 1 「(걷는다)」 → [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) · `data/dialogues/lg_after.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +120(맵별 배율 적용); 경험치 +150(맵별 배율 적용); 경험치 +220(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 간수의 고리 ×1; 아이템 얻음: 여섯 번 기운 망토 ×1
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [lg_roen/come](../04_Dialogue_Database/lg_roen.md#node-come) 선택지 1 「배수로에서 봬요.」 (조건 (`lg_free_dorna` 또는 `lg_met_dorna`)) → [`lg_judge_free`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_free) · `data/dialogues/lg_roen.json:50`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 아이템 얻음: 하스트의 판사봉 ×1
- 시뮬레이션에서 켜짐: side

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_lg_bask`](../10_World_State_and_Flags/flags_def.md#dead_lg_bask) | `lg_dealt`, `lg_sold` |
| [`dead_lg_roen`](../10_World_State_and_Flags/flags_def.md#dead_lg_roen) | `lg_judge_free`, `lg_verdict` |
| [`lg_gate_up`](../10_World_State_and_Flags/flags_klmn.md#lg_gate_up) | `lg_dealt`, `lg_sold` |
| [`lg_judge_free`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_free) | `lg_sold`, `lg_verdict` |

## 결과가 바꾸는 것

**`lg_half`** (단계 half)

- 대화 [lg_bask/greet](../04_Dialogue_Database/lg_bask.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건
- 대화 [lg_roen/rest](../04_Dialogue_Database/lg_roen.md#node-rest) 선택지 1 — 선택지 조건
- 대화 [lg_roen/write](../04_Dialogue_Database/lg_roen.md#node-write) 선택지 3 — 선택지 조건
- 대화 [lg_roen/decline](../04_Dialogue_Database/lg_roen.md#node-decline) 선택지 1 — 선택지 조건
- 대화 [lg_roen/again](../04_Dialogue_Database/lg_roen.md#node-again) 선택지 1 — 선택지 조건
- 대화 [nl_cornel/what2](../04_Dialogue_Database/nl_cornel.md#node-what2) 선택지 1 — 선택지 조건

**`lg_dealt`** (단계 bask)

- 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 시작 노드 갈림(quiet)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_dealt` — 맵 변화: unlock
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_yard` — 출입 허락 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gate_hall` — 출입 허락 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `first_gaol` — 출입 허락 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `guard_post` — 출입 허락 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_upper` — 출입 허락 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `warden_office` — 출입 허락 조건

**`lg_verdict`** (단계 written)

- 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 2 — 선택지 조건
- 대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건
- 대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건
- 대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건

**`lg_sold`** (단계 written)

- 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 대화 뒤 한마디 조건(tis)
- 대화 [lg_roen](../04_Dialogue_Database/lg_roen.md) — 시작 노드 갈림(sold)
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 사건 장부 `d_lg_sold` — 사건 장부

**`lg_judge_free`** (단계 walks)

- 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건
- 대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건
- 대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건
- 대화 [nl_cornel/what2](../04_Dialogue_Database/nl_cornel.md#node-what2) 선택지 1 — 선택지 조건
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) — 인물·적 등장 조건

**`lg_sold`** (단계 end_sold)

- 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 대화 뒤 한마디 조건(tis)
- 대화 [lg_roen](../04_Dialogue_Database/lg_roen.md) — 시작 노드 갈림(sold)
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 사건 장부 `d_lg_sold` — 사건 장부

**`lg_home`** (단계 end_written)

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
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

**`lg_verdict`** (단계 end_written)

- 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 2 — 선택지 조건
- 대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건
- 대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건
- 대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건

**`lg_sold`** (단계 end_written)

- 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md) — 대화 뒤 한마디 조건(tis)
- 대화 [lg_roen](../04_Dialogue_Database/lg_roen.md) — 시작 노드 갈림(sold)
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 사건 장부 `d_lg_sold` — 사건 장부

**`lg_home`** (단계 end_walks)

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
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)
- 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)
- 에필로그 `byroads/lg_home` — 에필로그 장면
- 사건 장부 `d_lg_home` — 사건 장부

**`lg_judge_free`** (단계 end_walks)

- 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건
- 대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건
- 대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건
- 대화 [nl_cornel/what2](../04_Dialogue_Database/nl_cornel.md#node-what2) 선택지 1 — 선택지 조건
- 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) — 인물·적 등장 조건(꺼져 있어야 함)
- [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) — 인물·적 등장 조건

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) | `lg_home` — 퀘스트 단계 home_none (완료)<br>`lg_home` — 퀘스트 단계 home_one (완료)<br>`lg_home` — 퀘스트 단계 home_six (완료)<br>`lg_home` — 퀘스트 단계 home_three (완료)<br>`lg_home` — 퀘스트 단계 home_vera (완료) |
| [마지막 형](../05_Quest_Database/sq_last_sentence.md) | `lg_home` — 퀘스트 단계 end_left (완료)<br>`lg_home` — 퀘스트 단계 end_loose (완료)<br>`lg_home` — 퀘스트 단계 end_oath (완료) |
