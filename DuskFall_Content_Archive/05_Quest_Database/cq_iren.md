# 멈춘 숨 (cq_iren)

> 이렌 콜은 해가 지지 않아서 살아 있다. 해가 지면 그는 죽는다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Held Breath |
| 영어 설명 | Iren Kol lives because the sun does not set. When it sets, he dies. |
| 갈래 | 동료 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 관련 인물 | [이렌 콜](../03_NPC_Database/iren.md), [베스페론](../03_NPC_Database/vesperon.md) |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md), [해시계탑](../02_World_and_Maps/gnomon.md) |
| 끝나는 단계 | `end`, `king`, `begged`, `end_iren_made_anchor` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/quests.json:488` |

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
  Q(["퀘스트 시작<br/>멈춘 숨"])
  p1["이렌 콜<br/>대화 recruit_iren_camp/join<br/>그래요. 같이 가요."]:::src
  p2["이렌 콜<br/>대화 iren_shelter_guard/stood_aside<br/>당신이 데려온 사람들, 지금 닳고 있어요. …<br/>판정 설득(매력) DC 18 성공"]:::src
  p3["이렌 콜<br/>대화 iren_tithe/withdrew<br/>이 줄에서 몇 분이나 가고 싶어 했어요? 당…<br/>판정 설득(매력) DC 16 성공"]:::src
  p4["이렌 콜<br/>대화 iren_tithe/why<br/>다정한 사람이 왜 이런 줄 앞에 서 있어요?"]:::src
  s_illness["십 년 전 저녁의 집이 그를 첫 환자로 경계 안에 데려갔다. …"]
  s_withdrew["이렌이 물러섰다. 제가 데려온 사람들 이야기를 하는데 자꾸 숨…"]
  s_let_one["호송 길에 이렌이 노인 하스킨을 놓아주었다. 이렌이 데려가지 …"]
  p5["이렌 콜<br/>대화 iren_convoy/let_go<br/>풀어 줘요. 손녀 보고 싶다잖아요."]:::src
  s_complete["이렌이 일흔 명을 모두 데리고 경계를 넘었다."]
  p6["이렌 콜<br/>대화 iren_convoy/complete<br/>일으켜요. 일흔 명이라고 했으면 일흔 명이에…"]:::src
  s_stars["이렌의 고향 별은 저녁에는 보이지 않는다고 한다."]
  p7["이렌 콜<br/>대화 camp_iren_act1/stars<br/>고향 별은 어떤 곳이에요?"]:::src
  s_faith["이렌은 쉼터의 진실을 보고도 믿음을 지켰다."]
  p8["이렌 콜<br/>대화 iren_hospice/faith<br/>믿음을 지켜요, 이렌."]:::src
  s_turned["이렌이 저녁의 집에 등을 돌렸다."]
  p9["이렌 콜<br/>대화 iren_hospice/turned<br/>이건 자비가 아니라 저장고예요.<br/>판정 설득(매력) DC 16 성공"]:::src
  s_freed["이렌이 쉼터의 멈춘 이들을 깨워 내보냈다."]
  p10["이렌 콜<br/>대화 iren_hospice/freed<br/>깨워요. 당신이 앞장서요."]:::src
  s_anchor["이렌이 닻의 빈자리에 섰다. 죽지 않는다. 멈춰 있을 뿐이다."]
  p11["베스페론<br/>대화 spare_anchor/iren<br/> 이렌  이렌. 저 빛 속에 서 줘요."]:::src
  s_fought["이렌이 숨을 멈춘 채 검을 들었다."]
  p12["이렌 콜<br/>대화 iren_last/fight<br/>별을 보고 싶다고 했잖아요. 밤이 와야 떠요…<br/>판정 설득(매력) DC 18 실패"]:::src
  s_end(["완료<br/>이렌이 자기 끝을 골랐다."]):::done
  p13["이렌 콜<br/>대화 iren_last/end<br/>별을 보고 싶다고 했잖아요. 밤이 와야 떠요…<br/>판정 설득(매력) DC 18 성공"]:::src
  s_king(["완료<br/>이렌은 왕의 기사로 남았다."]):::done
  p14["이렌 콜<br/>대화 iren_last/king<br/>우리도 왕의 편이에요. 왕의 곁에 서요."]:::src
  s_begged(["완료<br/>이렌이 우리에게 살려 달라고 했다."]):::done
  p15["이렌 콜<br/>대화 iren_last/begged<br/>해는 내가 잡아요. 말해 봐요. 살고 싶어요…"]:::src
  s_end_iren_made_anchor(["완료<br/>이렌은 닻의 방에 남았다."]):::done
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p13
  Q -.-> p14
  Q -.-> p15
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p10 --> s_freed
  p11 --> s_anchor
  p11 --> s_end_iren_made_anchor
  p12 --> s_fought
  p13 --> s_end
  p14 --> s_king
  p15 --> s_begged
  p2 --> Q
  p2 --> s_withdrew
  p3 --> Q
  p3 --> s_withdrew
  p4 --> Q
  p4 --> s_illness
  p5 --> s_let_one
  p6 --> s_complete
  p7 --> s_stars
  p8 --> s_faith
  p9 --> s_turned
```

## 시작 조건

**`iren_recruited`**

- 대화 [recruit_iren_camp/join](../04_Dialogue_Database/recruit_iren_camp.md#node-join) 「그래요. 같이 가요.」 · `data/dialogues/recruit_iren_camp.json:35`

**`iren_withdrew`**

- 대화 [iren_shelter_guard/stood_aside](../04_Dialogue_Database/iren_shelter_guard.md#node-stood_aside) 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 (설득(매력) DC 18 성공) · `data/dialogues/iren_shelter_guard.json:19`
- 대화 [iren_tithe/withdrew](../04_Dialogue_Database/iren_tithe.md#node-withdrew) 「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은 물어봤죠?」 (조건 꺼짐(`act1_refugees_given`); 설득(매력) DC 16 성공) · `data/dialogues/iren_tithe.json:17`

**`iren_told_illness`**

- 대화 [iren_tithe/why](../04_Dialogue_Database/iren_tithe.md#node-why) 「다정한 사람이 왜 이런 줄 앞에 서 있어요?」 · `data/dialogues/iren_tithe.json:14`

## 단계와 풀이 길

### illness

일지 글: 십 년 전 저녁의 집이 그를 첫 환자로 경계 안에 데려갔다. 병이 멈췄다.

영어: Ten years ago, the House carried him into the border as its first patient. His illness stopped.

조건: 깃발 `iren_told_illness`

- 대화 [iren_tithe/why](../04_Dialogue_Database/iren_tithe.md#node-why) 「다정한 사람이 왜 이런 줄 앞에 서 있어요?」 → [`iren_told_illness`](../10_World_State_and_Flags/flags_ghij.md#iren_told_illness) · `data/dialogues/iren_tithe.json:14`

### withdrew

일지 글: 이렌이 물러섰다. 제가 데려온 사람들 이야기를 하는데 자꾸 숨이 멎었다.

영어: Iren stood down. He spoke of the people he'd brought in, and his breath kept stopping.

조건: 깃발 `iren_withdrew`

- 대화 [iren_shelter_guard/stood_aside](../04_Dialogue_Database/iren_shelter_guard.md#node-stood_aside) 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 (설득(매력) DC 18 성공) → [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew) · `data/dialogues/iren_shelter_guard.json:19`
- 대화 [iren_tithe/withdrew](../04_Dialogue_Database/iren_tithe.md#node-withdrew) 「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은 물어봤죠?」 (조건 꺼짐(`act1_refugees_given`); 설득(매력) DC 16 성공) → [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew) · `data/dialogues/iren_tithe.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용); 경험치 +200(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, king, seat, solo, talk, x_rite, x_walk

### let_one

일지 글: 호송 길에 이렌이 노인 하스킨을 놓아주었다. 이렌이 데려가지 않은 첫 사람이다.

영어: On the road, Iren let old Haskin go. He's the first Iren didn't take.

조건: 깃발 `iren_let_one_go`

- 대화 [iren_convoy/let_go](../04_Dialogue_Database/iren_convoy.md#node-let_go) 「풀어 줘요. 손녀 보고 싶다잖아요.」 → [`iren_let_one_go`](../10_World_State_and_Flags/flags_ghij.md#iren_let_one_go) · `data/dialogues/iren_convoy.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용)
- 시뮬레이션에서 켜짐: dead, leave

### complete

일지 글: 이렌이 일흔 명을 모두 데리고 경계를 넘었다.

영어: Iren took all seventy across the border.

조건: 깃발 `iren_convoy_complete`

- 대화 [iren_convoy/complete](../04_Dialogue_Database/iren_convoy.md#node-complete) 「일으켜요. 일흔 명이라고 했으면 일흔 명이에요.」 → [`iren_convoy_complete`](../10_World_State_and_Flags/flags_ghij.md#iren_convoy_complete) · `data/dialogues/iren_convoy.json:23`

### stars

일지 글: 이렌의 고향 별은 저녁에는 보이지 않는다고 한다.

영어: Iren says the star he comes from can't be seen in the evening.

조건: 깃발 `iren_mentioned_stars`

- 대화 [camp_iren_act1/stars](../04_Dialogue_Database/camp_iren_act1.md#node-stars) 「고향 별은 어떤 곳이에요?」 → [`iren_mentioned_stars`](../10_World_State_and_Flags/flags_ghij.md#iren_mentioned_stars) · `data/dialogues/camp_iren_act1.json:12`
- 시뮬레이션에서 켜짐: dead, leave

### faith

일지 글: 이렌은 쉼터의 진실을 보고도 믿음을 지켰다.

영어: Iren saw the truth of the sanctuary, and kept his faith.

조건: 깃발 `iren_faith_kept`

- 대화 [iren_hospice/faith](../04_Dialogue_Database/iren_hospice.md#node-faith) 「믿음을 지켜요, 이렌.」 → [`iren_faith_kept`](../10_World_State_and_Flags/flags_ghij.md#iren_faith_kept) · `data/dialogues/iren_hospice.json:156`

### turned

일지 글: 이렌이 저녁의 집에 등을 돌렸다.

영어: Iren turned his back on the House.

조건: 깃발 `iren_turned`

- 대화 [iren_hospice/turned](../04_Dialogue_Database/iren_hospice.md#node-turned) 「이건 자비가 아니라 저장고예요.」 (설득(매력) DC 16 성공) → [`iren_turned`](../10_World_State_and_Flags/flags_ghij.md#iren_turned) · `data/dialogues/iren_hospice.json:170`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, king, seat, solo, talk, x_rite, x_walk

### freed

일지 글: 이렌이 쉼터의 멈춘 이들을 깨워 내보냈다.

영어: Iren woke the people held in the sanctuary and sent them out.

조건: 깃발 `iren_freed_kept`

- 대화 [iren_hospice/freed](../04_Dialogue_Database/iren_hospice.md#node-freed) 「깨워요. 당신이 앞장서요.」 → [`iren_freed_kept`](../10_World_State_and_Flags/flags_ghij.md#iren_freed_kept) · `data/dialogues/iren_hospice.json:188`

### anchor

일지 글: 이렌이 닻의 빈자리에 섰다. 죽지 않는다. 멈춰 있을 뿐이다.

영어: Iren stepped into the empty anchor's place. He won't die. He'll only be stopped.

조건: 깃발 `iren_made_anchor`

- 대화 [spare_anchor/iren](../04_Dialogue_Database/spare_anchor.md#node-iren) 「[이렌] 이렌. 저 빛 속에 서 줘요.」 (조건 [동행: iren]) → [`iren_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#iren_made_anchor) · `data/dialogues/spare_anchor.json:69`

### fought

일지 글: 이렌이 숨을 멈춘 채 검을 들었다.

영어: Iren raised his sword, his breath held.

조건: 깃발 `iren_fought_last`

- 대화 [iren_last/fight](../04_Dialogue_Database/iren_last.md#node-fight) 「별을 보고 싶다고 했잖아요. 밤이 와야 떠요.」 (설득(매력) DC 18 실패) → [`iren_fought_last`](../10_World_State_and_Flags/flags_ghij.md#iren_fought_last) · `data/dialogues/iren_last.json:158`
- 시뮬레이션에서 켜짐: dead

### end — 완료

일지 글: 이렌이 자기 끝을 골랐다.

영어: Iren chose his own ending.

조건: 깃발 `iren_chose_end`

- 대화 [iren_last/end](../04_Dialogue_Database/iren_last.md#node-end) 「별을 보고 싶다고 했잖아요. 밤이 와야 떠요.」 (설득(매력) DC 18 성공) → [`iren_chose_end`](../10_World_State_and_Flags/flags_ghij.md#iren_chose_end) · `data/dialogues/iren_last.json:116`

### king — 완료

일지 글: 이렌은 왕의 기사로 남았다.

영어: Iren remained the king's knight.

조건: 깃발 `iren_kept_by_king`

- 대화 [iren_last/king](../04_Dialogue_Database/iren_last.md#node-king) 「우리도 왕의 편이에요. 왕의 곁에 서요.」 (조건 `act3_sided_with_vesperon`) → [`iren_kept_by_king`](../10_World_State_and_Flags/flags_ghij.md#iren_kept_by_king) · `data/dialogues/iren_last.json:144`

### begged — 완료

일지 글: 이렌이 우리에게 살려 달라고 했다.

영어: Iren asked us to let him live.

조건: 깃발 `iren_begged_player`

- 대화 [iren_last/begged](../04_Dialogue_Database/iren_last.md#node-begged) 「해는 내가 잡아요. 말해 봐요. 살고 싶어요?」 (조건 `act3_claimed_seat`) → [`iren_begged_player`](../10_World_State_and_Flags/flags_ghij.md#iren_begged_player) · `data/dialogues/iren_last.json:130`

### end_iren_made_anchor — 완료

일지 글: 이렌은 닻의 방에 남았다.

영어: Iren stayed in the Chamber of Anchors.

조건: 깃발 `iren_made_anchor`

- 대화 [spare_anchor/iren](../04_Dialogue_Database/spare_anchor.md#node-iren) 「[이렌] 이렌. 저 빛 속에 서 줘요.」 (조건 [동행: iren]) → [`iren_made_anchor`](../10_World_State_and_Flags/flags_ghij.md#iren_made_anchor) · `data/dialogues/spare_anchor.json:69`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | `iren_told_illness` |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | `iren_told_illness` |
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | `iren_mentioned_stars` |
| [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given) | `iren_made_anchor` |
| [`anchors_left`](../10_World_State_and_Flags/flags_abc.md#anchors_left) | `iren_made_anchor` |
| [`iren_convoy_complete`](../10_World_State_and_Flags/flags_ghij.md#iren_convoy_complete) | `iren_let_one_go`, `iren_told_illness` |
| [`iren_let_one_go`](../10_World_State_and_Flags/flags_ghij.md#iren_let_one_go) | `iren_convoy_complete`, `iren_told_illness` |
| [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) | `iren_told_illness` |
| [`iren_went_home`](../10_World_State_and_Flags/flags_ghij.md#iren_went_home) | `iren_recruited` |
| [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew) | `iren_told_illness` |

## 결과가 바꾸는 것

**`iren_withdrew`** (단계 withdrew)

- 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) — 구역 진입 대화 조건
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 4 — 선택지 조건
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_guard`) — 인물·적 등장 조건(꺼져 있어야 함)
- [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md)(`tithe_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)

**`iren_let_one_go`** (단계 let_one)

- 대화 [abbess_serei/given_line](../04_Dialogue_Database/abbess_serei.md#node-given_line) — 조건부 대사
- 대화 [camp_iren_act1/greet](../04_Dialogue_Database/camp_iren_act1.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [iren_convoy](../04_Dialogue_Database/iren_convoy.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [iren_hospice/truth](../04_Dialogue_Database/iren_hospice.md#node-truth) 선택지 3 — 선택지 조건
- 대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 3 — 선택지 조건
- [숲속 캠프](../02_World_and_Maps/camp.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `iren/iren_6_haskin` — 에필로그 장면

**`iren_convoy_complete`** (단계 complete)

- 대화 [abbess_serei/given_line](../04_Dialogue_Database/abbess_serei.md#node-given_line) — 조건부 대사
- 대화 [iren_convoy](../04_Dialogue_Database/iren_convoy.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [recruit_iren_camp/greet](../04_Dialogue_Database/recruit_iren_camp.md#node-greet) — 조건부 대사
- [숲속 캠프](../02_World_and_Maps/camp.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)

**`iren_faith_kept`** (단계 faith)

- 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 긴 휴식 장면 조건
- 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 캠프 대화 조건
- 대화 [camp_iren_act2/greet](../04_Dialogue_Database/camp_iren_act2.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) — 시작 노드 갈림(after_faith)

**`iren_turned`** (단계 turned)

- 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 긴 휴식 장면 조건
- 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 캠프 대화 조건
- 대화 [camp_iren_act2/greet](../04_Dialogue_Database/camp_iren_act2.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) — 시작 노드 갈림(after_turned)
- 대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 2 — 선택지 조건
- 에필로그 `iren` — 에필로그 묶음 iren
- 에필로그 `iren/iren_9` — 에필로그 장면

**`iren_freed_kept`** (단계 freed)

- 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 긴 휴식 장면 조건
- 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 캠프 대화 조건
- 대화 [camp_iren_act2/greet](../04_Dialogue_Database/camp_iren_act2.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) — 시작 노드 갈림(after_turned)
- 에필로그 `iren` — 에필로그 묶음 iren
- 에필로그 `iren/iren_10` — 에필로그 장면

**`iren_made_anchor`** (단계 anchor)

- 에필로그 `iren/iren_1` — 에필로그 장면
- 에필로그 `iren/iren_2` — 에필로그 장면
- 에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함)

**`iren_fought_last`** (단계 fought)

- [해시계탑](../02_World_and_Maps/gnomon.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_foe`) — 인물·적 등장 조건
- 에필로그 `iren/iren_8` — 에필로그 장면

**`iren_chose_end`** (단계 end)

- 에필로그 `iren/iren_6_haskin` — 에필로그 장면
- 에필로그 `iren/iren_6` — 에필로그 장면
- 에필로그 `iren/iren_7` — 에필로그 장면
- 에필로그 `love_iren/love_iren_sun` — 에필로그 장면

**`iren_kept_by_king`** (단계 king)

- 에필로그 `iren/iren_3` — 에필로그 장면
- 에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함)

**`iren_begged_player`** (단계 begged)

- 에필로그 `iren/iren_4` — 에필로그 장면
- 에필로그 `iren/iren_5` — 에필로그 장면

**`iren_made_anchor`** (단계 end_iren_made_anchor)

- 에필로그 `iren/iren_1` — 에필로그 장면
- 에필로그 `iren/iren_2` — 에필로그 장면
- 에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함)
