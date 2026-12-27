# 하루를 닫는 노래 (cq_bruna)

> 브루나가 물어도 여신 올루네는 대답하지 않는다. 요즘 자주 그런다고, 별일 아닌 듯 말한다. 손목의 자국은 소매로 가린다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Song That Closes the Day |
| 영어 설명 | Bruna asks, and his goddess Olune doesn't answer. It happens a lot lately, he says, as if it were nothing. He keeps his sleeve pulled down over the mark. |
| 갈래 | 동료 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 관련 인물 | [브루나 오스케](../03_NPC_Database/bruna.md), [미오의 어머니](../03_NPC_Database/mio_mother.md), [올루네](../03_NPC_Database/olune.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md), [해시계탑](../02_World_and_Maps/gnomon.md) |
| 끝나는 단계 | `rang`, `silent`, `end_bruna_put_down_bell`, `end_bruna_left`, `end_hp_fought` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:445` |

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
  Q(["퀘스트 시작<br/>하루를 닫는 노래"])
  p1["브루나 오스케<br/>대화 recruit_bruna/join<br/>이제 갈 수 있겠어요?"]:::src
  p2["브루나 오스케<br/>대화 recruit_bruna_camp/cold<br/>맞아요. 내가 했어요. 변명은 안 할게요."]:::src
  p3["브루나 오스케<br/>대화 recruit_bruna_camp/join<br/>이제 같이 가요."]:::src
  s_brewery["브루나의 꿈: 동생 헤다와 양조장 '하루 끝'."]
  p4["브루나 오스케<br/>대화 camp_bruna_act1/dream<br/>사제 말고, 하고 싶은 거 있어요?"]:::src
  s_answered["브루나가 기도하자 올루네가 아닌 목소리가 대답했다. 미오의 열…"]
  p5["미오의 어머니<br/>대화 bruna_mio/answered<br/>불러요, 브루나. 누구든 간에 애부터 살려야…"]:::src
  s_refused["올루네가 아닌 목소리가 돕겠다고 했다. 브루나는 부르지 않았다…"]
  p6["미오의 어머니<br/>대화 bruna_mio/refused_ok<br/>천은 제가 짤게요. 한숨이라도 자 둬요.<br/>판정 의학(지혜) DC 14 성공"]:::src
  p7["미오의 어머니<br/>대화 bruna_mio/refused_long<br/>천은 제가 짤게요. 한숨이라도 자 둬요.<br/>판정 의학(지혜) DC 14 실패"]:::src
  s_left["브루나가 떠났다. '난 사람을 묻는 사람이에요.' 그 말을 남…"]
  p8["브루나 오스케<br/>대화 camp_bruna_act1/leaving<br/>브루나, 짐은 왜 싸요?"]:::src
  s_released["브루나가 올루네를 편히 보냈다. 이제 신 없는 사제다."]
  p9["올루네<br/>대화 olune_last/released<br/>편히 보내 드려요, 브루나. 당신 일이잖아요…"]:::src
  s_mantle["올루네의 마지막 빛이 브루나 안에 깃들었다."]
  p10["올루네<br/>대화 olune_last/mantle<br/>마지막 빛을 받아요, 브루나. 누군가는 이어…"]:::src
  s_voice["브루나가 목소리를 받아들였다."]
  p11["올루네<br/>대화 olune_last/embraced<br/>그 목소리는 대답이라도 해 줬잖아요. 받아들…"]:::src
  s_rang(["완료<br/>마지막 해넘이에 브루나가 종을 쳤다. 15년 만에."]):::done
  p12["브루나 오스케<br/>대화 bruna_bell/rang<br/>쳐요, 브루나."]:::src
  s_putdown["대사제 브루나가 종을 떨어뜨렸다. '하루 끝이었어요.'"]
  p13["브루나 오스케<br/>대화 bruna_high_priest/brewery<br/>양조장 이름이 뭐였죠?<br/>판정 설득(매력) DC 15 성공"]:::src
  s_silent(["완료<br/>브루나는 종을 치지 않았다."]):::done
  p14["브루나 오스케<br/>대화 bruna_bell/silent<br/>치지 말아요."]:::src
  s_end_bruna_put_down_bell(["완료<br/>대사제 브루나가 종을 내려놓았다."]):::done
  s_end_bruna_left(["완료<br/>브루나는 피난민을 넘긴 밤에 떠났다."]):::done
  s_end_hp_fought(["완료<br/>4층 예배당에서 대사제 브루나와 싸웠다."]):::done
  p15["해시계탑의 브루나 오스케( high_priest_bruna )<br/> high_priest_bruna  죽음"]:::src
  Q -.-> p10
  Q -.-> p12
  Q -.-> p14
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p10 --> s_mantle
  p11 --> s_voice
  p12 --> s_rang
  p13 --> s_end_bruna_put_down_bell
  p13 --> s_putdown
  p14 --> s_silent
  p15 --> s_end_hp_fought
  p2 --> Q
  p3 --> Q
  p4 --> s_brewery
  p5 --> s_answered
  p6 --> s_refused
  p7 --> s_refused
  p8 --> s_end_bruna_left
  p8 --> s_left
  p9 --> s_released
  s_answered -. "bruna_voice_answered" .-> p11
  s_brewery -. "bruna_told_brewery" .-> p13
  s_voice -. "bruna_voice_embraced" .-> p13
  s_voice -. "bruna_voice_embraced" .-> p15
```

## 시작 조건

**`bruna_recruited`**

- 대화 [recruit_bruna/join](../04_Dialogue_Database/recruit_bruna.md#node-join) 「이제 갈 수 있겠어요?」 (조건 (`bruna_names_given` 또는 `bruna_graves_minded`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna])) · `data/dialogues/recruit_bruna.json:91`
- 대화 [recruit_bruna_camp/cold](../04_Dialogue_Database/recruit_bruna_camp.md#node-cold) 「맞아요. 내가 했어요. 변명은 안 할게요.」 (조건 [마음이 상함(호감 0 미만): bruna]) · `data/dialogues/recruit_bruna_camp.json:33`
- 대화 [recruit_bruna_camp/join](../04_Dialogue_Database/recruit_bruna_camp.md#node-join) 「이제 같이 가요.」 (조건 `bruna_names_found` 그리고 `bruna_asked` 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna])) · `data/dialogues/recruit_bruna_camp.json:35`

## 단계와 풀이 길

### brewery

일지 글: 브루나의 꿈: 동생 헤다와 양조장 '하루 끝'.

영어: Bruna's dream: a brewery called 'Day's End' with his sister Heda.

조건: 깃발 `bruna_told_brewery`

- 대화 [camp_bruna_act1/dream](../04_Dialogue_Database/camp_bruna_act1.md#node-dream) 「사제 말고, 하고 싶은 거 있어요?」 → [`bruna_told_brewery`](../10_World_State_and_Flags/flags_abc.md#bruna_told_brewery) · `data/dialogues/camp_bruna_act1.json:14`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### answered

일지 글: 브루나가 기도하자 올루네가 아닌 목소리가 대답했다. 미오의 열이 그 자리에서 내렸다.

영어: Bruna prayed, and a voice that wasn't Olune's answered. Mio's fever broke on the spot.

조건: 깃발 `bruna_voice_answered`

- 대화 [bruna_mio/answered](../04_Dialogue_Database/bruna_mio.md#node-answered) 「불러요, 브루나. 누구든 간에 애부터 살려야죠.」 (조건 [동행: bruna]) → [`bruna_voice_answered`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_answered) · `data/dialogues/bruna_mio.json:98`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용)
- 시뮬레이션에서 켜짐: leave, x_walk

### refused

일지 글: 올루네가 아닌 목소리가 돕겠다고 했다. 브루나는 부르지 않았다. 미오는 천천히 나았다.

영어: A voice that wasn't Olune's offered to help. Bruna didn't call on it. Mio got well slowly.

조건: 깃발 `bruna_voice_refused`

- 대화 [bruna_mio/refused_ok](../04_Dialogue_Database/bruna_mio.md#node-refused_ok) 「천은 제가 짤게요. 한숨이라도 자 둬요.」 (조건 [동행: bruna]; 의학(지혜) DC 14 성공) → [`bruna_voice_refused`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_refused) · `data/dialogues/bruna_mio.json:117`
- 대화 [bruna_mio/refused_long](../04_Dialogue_Database/bruna_mio.md#node-refused_long) 「천은 제가 짤게요. 한숨이라도 자 둬요.」 (조건 [동행: bruna]; 의학(지혜) DC 14 실패) → [`bruna_voice_refused`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_refused) · `data/dialogues/bruna_mio.json:135`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +50(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, x_erase, x_rite

### left

일지 글: 브루나가 떠났다. '난 사람을 묻는 사람이에요.' 그 말을 남겼다.

영어: Bruna left. 'I bury people,' he said, and that was all.

조건: 깃발 `bruna_left`

- 대화 [camp_bruna_act1/leaving](../04_Dialogue_Database/camp_bruna_act1.md#node-leaving) 「브루나, 짐은 왜 싸요?」 (조건 `act1_refugees_given`) → [`bruna_left`](../10_World_State_and_Flags/flags_abc.md#bruna_left) · `data/dialogues/camp_bruna_act1.json:16`
- 시뮬레이션에서 켜짐: leave

### released

일지 글: 브루나가 올루네를 편히 보냈다. 이제 신 없는 사제다.

영어: Bruna let Olune rest. He's a priest without a god now.

조건: 깃발 `bruna_goddess_released`

- 대화 [olune_last/released](../04_Dialogue_Database/olune_last.md#node-released) 「편히 보내 드려요, 브루나. 당신 일이잖아요.」 (조건 [동행: bruna]) → [`bruna_goddess_released`](../10_World_State_and_Flags/flags_abc.md#bruna_goddess_released) · `data/dialogues/olune_last.json:35`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용)
- 시뮬레이션에서 켜짐: black, dead, fight, king, seat

### mantle

일지 글: 올루네의 마지막 빛이 브루나 안에 깃들었다.

영어: Olune's last light now dwells in Bruna.

조건: 깃발 `bruna_mantle_taken`

- 대화 [olune_last/mantle](../04_Dialogue_Database/olune_last.md#node-mantle) 「마지막 빛을 받아요, 브루나. 누군가는 이어야 해요.」 (조건 [동행: bruna]) → [`bruna_mantle_taken`](../10_World_State_and_Flags/flags_abc.md#bruna_mantle_taken) · `data/dialogues/olune_last.json:36`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, x_rite

### voice

일지 글: 브루나가 목소리를 받아들였다.

영어: Bruna embraced the voice.

조건: 깃발 `bruna_voice_embraced`

- 대화 [olune_last/embraced](../04_Dialogue_Database/olune_last.md#node-embraced) 「그 목소리는 대답이라도 해 줬잖아요. 받아들여요, 브루나.」 (조건 [동행: bruna] 그리고 `bruna_voice_answered`) → [`bruna_voice_embraced`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_embraced) · `data/dialogues/olune_last.json:37`
- 시뮬레이션에서 켜짐: x_walk

### rang — 완료

일지 글: 마지막 해넘이에 브루나가 종을 쳤다. 15년 만에.

영어: At the last sunset, Bruna rang his bell. The first time in fifteen years.

조건: 깃발 `bruna_rang_bell`

- 대화 [bruna_bell/rang](../04_Dialogue_Database/bruna_bell.md#node-rang) 「쳐요, 브루나.」 → [`bruna_rang_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_rang_bell) · `data/dialogues/bruna_bell.json:54`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, min, min_fight, seat, side, side_fight, x_rite

### putdown

일지 글: 대사제 브루나가 종을 떨어뜨렸다. '하루 끝이었어요.'

영어: High Priest Bruna dropped his bell. 'It was Day's End.'

조건: 깃발 `bruna_put_down_bell`

- 대화 [bruna_high_priest/brewery](../04_Dialogue_Database/bruna_high_priest.md#node-brewery) 「양조장 이름이 뭐였죠?」 (조건 `bruna_told_brewery`; 설득(매력) DC 15 성공) → [`bruna_put_down_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_put_down_bell) · `data/dialogues/bruna_high_priest.json:78`
- 시뮬레이션에서 켜짐: x_walk

### silent — 완료

일지 글: 브루나는 종을 치지 않았다.

영어: Bruna didn't ring the bell.

조건: 깃발 `bruna_silenced_bell`

- 대화 [bruna_bell/silent](../04_Dialogue_Database/bruna_bell.md#node-silent) 「치지 말아요.」 → [`bruna_silenced_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_silenced_bell) · `data/dialogues/bruna_bell.json:68`

### end_bruna_put_down_bell — 완료

일지 글: 대사제 브루나가 종을 내려놓았다.

영어: High Priest Bruna put down his bell.

조건: 깃발 `bruna_put_down_bell`

- 대화 [bruna_high_priest/brewery](../04_Dialogue_Database/bruna_high_priest.md#node-brewery) 「양조장 이름이 뭐였죠?」 (조건 `bruna_told_brewery`; 설득(매력) DC 15 성공) → [`bruna_put_down_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_put_down_bell) · `data/dialogues/bruna_high_priest.json:78`
- 시뮬레이션에서 켜짐: x_walk

### end_bruna_left — 완료

일지 글: 브루나는 피난민을 넘긴 밤에 떠났다.

영어: Bruna left the night the refugees were handed over.

조건: 깃발 `bruna_left`

- 대화 [camp_bruna_act1/leaving](../04_Dialogue_Database/camp_bruna_act1.md#node-leaving) 「브루나, 짐은 왜 싸요?」 (조건 `act1_refugees_given`) → [`bruna_left`](../10_World_State_and_Flags/flags_abc.md#bruna_left) · `data/dialogues/camp_bruna_act1.json:16`
- 시뮬레이션에서 켜짐: leave

### end_hp_fought — 완료

일지 글: 4층 예배당에서 대사제 브루나와 싸웠다.

영어: We fought High Priest Bruna in the fourth-floor chapel.

조건: 깃발 `dead_bruna_foe`

- [해시계탑](../02_World_and_Maps/gnomon.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`high_priest_bruna`) (조건 `bruna_voice_embraced`; `high_priest_bruna` 죽음) → [`dead_bruna_foe`](../10_World_State_and_Flags/flags_def.md#dead_bruna_foe) · `data/maps/gnomon.json:621`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | `bruna_left`, `bruna_told_brewery` |
| [`bruna_goddess_released`](../10_World_State_and_Flags/flags_abc.md#bruna_goddess_released) | `bruna_mantle_taken`, `bruna_voice_embraced` |
| [`bruna_mantle_taken`](../10_World_State_and_Flags/flags_abc.md#bruna_mantle_taken) | `bruna_goddess_released`, `bruna_voice_embraced` |
| [`bruna_voice_embraced`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_embraced) | `bruna_goddess_released`, `bruna_mantle_taken` |
| [`olune_given_to_king`](../10_World_State_and_Flags/flags_opqr.md#olune_given_to_king) | `bruna_goddess_released`, `bruna_mantle_taken`, `bruna_voice_embraced` |
| [`olune_released`](../10_World_State_and_Flags/flags_opqr.md#olune_released) | `bruna_goddess_released`, `bruna_mantle_taken`, `bruna_voice_embraced` |

## 결과가 바꾸는 것

**`bruna_told_brewery`** (단계 brewery)

- 대화 [bruna_high_priest/greet](../04_Dialogue_Database/bruna_high_priest.md#node-greet) 선택지 1 — 선택지 조건

**`bruna_voice_answered`** (단계 answered)

- 대화 [bruna_mio](../04_Dialogue_Database/bruna_mio.md) — 시작 노드 갈림(mended)
- 대화 [camp_bruna_act1/greet](../04_Dialogue_Database/camp_bruna_act1.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [olune_last/voice](../04_Dialogue_Database/olune_last.md#node-voice) 선택지 3 — 선택지 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`) — 인물·적 등장 조건

**`bruna_voice_refused`** (단계 refused)

- 대화 [bruna_mio](../04_Dialogue_Database/bruna_mio.md) — 시작 노드 갈림(mended)
- 대화 [camp_bruna_act1/greet](../04_Dialogue_Database/camp_bruna_act1.md#node-greet) 선택지 5 — 선택지 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) — 인물·적 등장 조건
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`) — 인물·적 등장 조건

**`bruna_left`** (단계 left)

- 에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함)

**`bruna_goddess_released`** (단계 released)

- 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 긴 휴식 장면 조건
- 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 캠프 대화 조건
- 대화 [camp_bruna_act2/greet](../04_Dialogue_Database/camp_bruna_act2.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [olune_last](../04_Dialogue_Database/olune_last.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_rest)
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mood1` — 빛과 색이 바뀜
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남(꺼져 있어야 함)
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남
- 컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건(꺼져 있어야 함)
- 컷신 `olune_rest`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건
- 종 `bell_5` — 종이 울리는 조건
- 종 `bell_5` — 종소식 조건
- 사건 장부 `d_bruna_goddess_released` — 사건 장부
- 동료끼리의 말 `banter_god_invoice` — 동료끼리의 말

**`bruna_mantle_taken`** (단계 mantle)

- 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 긴 휴식 장면 조건
- 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 캠프 대화 조건
- 대화 [camp_bruna_act2/greet](../04_Dialogue_Database/camp_bruna_act2.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 6 — 선택지 조건
- 대화 [olune_last](../04_Dialogue_Database/olune_last.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_mantle)
- 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 7 — 선택지 조건
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남(꺼져 있어야 함)
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남
- 컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건(꺼져 있어야 함)
- 에필로그 `bruna/bruna_1` — 에필로그 장면
- 에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함)
- 종 `bell_5` — 종이 울리는 조건
- 종 `bell_5` — 종소식 조건

**`bruna_voice_embraced`** (단계 voice)

- 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 긴 휴식 장면 조건
- 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 캠프 대화 조건
- 대화 [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md) — 구역 진입 대화 조건
- 대화 [olune_last](../04_Dialogue_Database/olune_last.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [serei_olune](../04_Dialogue_Database/serei_olune.md) — 시작 노드 갈림(after_given)
- [해시계탑](../02_World_and_Maps/gnomon.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`high_priest_bruna`) — 인물·적 등장 조건
- [해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_0.md)(`chapel_brother_0`) — 인물·적 등장 조건
- [해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_1.md)(`chapel_brother_1`) — 인물·적 등장 조건
- [해시계탑](../02_World_and_Maps/gnomon.md)의 [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_2.md)(`chapel_brother_2`) — 인물·적 등장 조건
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `olune` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open` — 움직이는 배경이 나타남(꺼져 있어야 함)
- [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after` — 움직이는 배경이 나타남
- 컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md)) — 컷신 조건(꺼져 있어야 함)
- 에필로그 `bruna/bruna_2` — 에필로그 장면
- 에필로그 `bruna/bruna_3` — 에필로그 장면
- 종 `bell_5` — 종이 울리는 조건
- 종 `bell_5` — 종소식 조건

**`bruna_rang_bell`** (단계 rang)

- 에필로그 `bruna/bruna_4` — 에필로그 장면

**`bruna_put_down_bell`** (단계 putdown)

- 에필로그 `bruna/bruna_2` — 에필로그 장면

**`bruna_put_down_bell`** (단계 end_bruna_put_down_bell)

- 에필로그 `bruna/bruna_2` — 에필로그 장면

**`bruna_left`** (단계 end_bruna_left)

- 에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함)

**`dead_bruna_foe`** (단계 end_hp_fought)

- 이름의 책 `bruna_foe` — 이름의 책에 적힘
