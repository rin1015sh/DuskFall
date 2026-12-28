# 사당의 무덤 (shrine_graves)

> 잿개울 길가 사당의 피난민 무덤에서 죽은 이들이 밤마다 일어선다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Graves of the Shrine |
| 영어 설명 | Every night the dead rise from the refugee graves at the Ashbrook shrine. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 관련 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 끝나는 단계 | `song`, `laid`, `moved` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:234` |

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
  Q(["퀘스트 시작<br/>사당의 무덤"])
  p1["브루나 오스케<br/>대화 recruit_bruna/mark<br/>치유사를 찾고 있었어요. 이 손등의 낙인 때…"]:::src
  p2["브루나 오스케<br/>대화 recruit_bruna_camp/mark<br/>치유사를 찾고 있어요. 이 손등의 낙인 때문…"]:::src
  p3["잿개울 골짜기 살펴보기 장례 기록장  shrine_regist…"]:::src
  p4["브루나 오스케<br/>대화 recruit_bruna/fight_prep<br/>같이 막을게요."]:::src
  p5["브루나 오스케<br/>대화 recruit_bruna/song_fail<br/>(노래를 따라 부른다)<br/>판정 종교(지능) DC 13 실패"]:::src
  p6["브루나 오스케<br/>대화 recruit_bruna/song_success<br/>(노래를 따라 부른다)<br/>판정 종교(지능) DC 13 성공"]:::src
  s_song(["완료<br/>브루나와 함께 장례 노래를 불렀다. 무덤이 조용히 가라앉았다."]):::done
  s_fight["브루나와 함께 일어선 죽은 이들을 막기로 했다."]
  s_laid(["완료<br/>일어선 이들을 다시 눕혔다."]):::done
  p7["잿개울 골짜기 구역 길가 사당<br/>구역의 적을 모두 처리"]:::src
  p8["브루나 오스케<br/>대화 recruit_bruna/join<br/>이제 갈 수 있겠어요?"]:::src
  p9["브루나 오스케<br/>대화 recruit_bruna_camp/cold<br/>맞아요. 내가 했어요. 변명은 안 할게요."]:::src
  p10["브루나 오스케<br/>대화 recruit_bruna_camp/join<br/>이제 같이 가요."]:::src
  n_bruna_song_sung{{"bruna_song_sung 꺼져 있음"}}
  s_moved(["완료<br/>브루나는 사당을 떠나 피난민 캠프에서 죽은 이들을 돌보고 있었…"]):::done
  p11["브루나 오스케<br/>대화 recruit_bruna_camp/sung<br/>(끊기는 자리를 이어 부른다)"]:::src
  z1["이어지는 퀘스트<br/>여섯 사람의 이름"]:::next
  z2["이어지는 퀘스트<br/>하루를 닫는 노래"]:::next
  Q -. "bruna_fight_together" .-> p7
  Q -.-> p10
  Q -.-> p11
  Q -.-> p8
  Q -.-> p9
  n_bruna_song_sung --> s_laid
  p1 --> Q
  p10 --> s_laid
  p11 --> s_moved
  p2 --> Q
  p3 --> Q
  p4 --> Q
  p4 --> s_fight
  p4 --> s_laid
  p5 --> Q
  p5 --> s_fight
  p5 --> s_laid
  p6 --> Q
  p6 --> s_song
  p7 --> s_laid
  p8 --> s_laid
  p9 --> s_laid
  s_laid ==> z1
  s_laid ==> z2
```

## 시작 조건

**`knows_dusk_handprint`**

- 대화 [recruit_bruna/mark](../04_Dialogue_Database/recruit_bruna.md#node-mark) 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) · `data/dialogues/recruit_bruna.json:20`
- 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) · `data/dialogues/recruit_bruna_camp.json:19`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 장례 기록장 `shrine_register` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1362`

**`bruna_fight_together`**

- 대화 [recruit_bruna/fight_prep](../04_Dialogue_Database/recruit_bruna.md#node-fight_prep) 「같이 막을게요.」 (조건 꺼짐(`bruna_fight_together`)) · `data/dialogues/recruit_bruna.json:40`
- 대화 [recruit_bruna/song_fail](../04_Dialogue_Database/recruit_bruna.md#node-song_fail) 「(노래를 따라 부른다)」 (조건 `knows_olune` 그리고 꺼짐(`bruna_fight_together`); 종교(지능) DC 13 실패) · `data/dialogues/recruit_bruna.json:49`

**`bruna_song_sung`**

- 대화 [recruit_bruna/song_success](../04_Dialogue_Database/recruit_bruna.md#node-song_success) 「(노래를 따라 부른다)」 (조건 `knows_olune` 그리고 꺼짐(`bruna_fight_together`); 종교(지능) DC 13 성공) · `data/dialogues/recruit_bruna.json:45`

## 단계와 풀이 길

### song — 완료

일지 글: 브루나와 함께 장례 노래를 불렀다. 무덤이 조용히 가라앉았다.

영어: Sang the funeral song with Bruna. The graves settled quietly.

조건: 깃발 `bruna_song_sung`

- 대화 [recruit_bruna/song_success](../04_Dialogue_Database/recruit_bruna.md#node-song_success) 「(노래를 따라 부른다)」 (조건 `knows_olune` 그리고 꺼짐(`bruna_fight_together`); 종교(지능) DC 13 성공) → [`bruna_song_sung`](../10_World_State_and_Flags/flags_abc.md#bruna_song_sung) · `data/dialogues/recruit_bruna.json:45`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, king, leave, seat, talk, x_walk

### fight

일지 글: 브루나와 함께 일어선 죽은 이들을 막기로 했다.

영어: Agreed to hold the risen dead with Bruna.

조건: 깃발 `bruna_fight_together`

- 대화 [recruit_bruna/fight_prep](../04_Dialogue_Database/recruit_bruna.md#node-fight_prep) 「같이 막을게요.」 (조건 꺼짐(`bruna_fight_together`)) → [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) · `data/dialogues/recruit_bruna.json:40`
- 대화 [recruit_bruna/song_fail](../04_Dialogue_Database/recruit_bruna.md#node-song_fail) 「(노래를 따라 부른다)」 (조건 `knows_olune` 그리고 꺼짐(`bruna_fight_together`); 종교(지능) DC 13 실패) → [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) · `data/dialogues/recruit_bruna.json:49`
- 시뮬레이션에서 켜짐: dead, fight, min_fight, side_fight, x_erase

### laid — 완료

일지 글: 일어선 이들을 다시 눕혔다.

영어: Laid the risen to rest again.

조건: (깃발 `bruna_graves_laid` 또는 (깃발 `bruna_fight_together` 그리고 깃발 `bruna_recruited` 그리고 아님 깃발 `bruna_song_sung`))

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 길가 사당 (조건 `bruna_fight_together`; 구역의 적을 모두 처리) → [`bruna_graves_laid`](../10_World_State_and_Flags/flags_abc.md#bruna_graves_laid) · `data/maps/ashbrook_vale.json:1589`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치
- 시뮬레이션에서 켜짐: dead, fight, min_fight, side_fight, x_erase
- 대화 [recruit_bruna/fight_prep](../04_Dialogue_Database/recruit_bruna.md#node-fight_prep) 「같이 막을게요.」 (조건 꺼짐(`bruna_fight_together`)) → [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) · `data/dialogues/recruit_bruna.json:40`
- 대화 [recruit_bruna/song_fail](../04_Dialogue_Database/recruit_bruna.md#node-song_fail) 「(노래를 따라 부른다)」 (조건 `knows_olune` 그리고 꺼짐(`bruna_fight_together`); 종교(지능) DC 13 실패) → [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) · `data/dialogues/recruit_bruna.json:49`
- 시뮬레이션에서 켜짐: dead, fight, min_fight, side_fight, x_erase
- 대화 [recruit_bruna/join](../04_Dialogue_Database/recruit_bruna.md#node-join) 「이제 갈 수 있겠어요?」 (조건 (`bruna_names_given` 또는 `bruna_graves_minded`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna])) → [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) · `data/dialogues/recruit_bruna.json:91`
- 대화 [recruit_bruna_camp/cold](../04_Dialogue_Database/recruit_bruna_camp.md#node-cold) 「맞아요. 내가 했어요. 변명은 안 할게요.」 (조건 [마음이 상함(호감 0 미만): bruna]) → [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) · `data/dialogues/recruit_bruna_camp.json:33`
- 대화 [recruit_bruna_camp/join](../04_Dialogue_Database/recruit_bruna_camp.md#node-join) 「이제 같이 가요.」 (조건 `bruna_names_found` 그리고 `bruna_asked` 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna])) → [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) · `data/dialogues/recruit_bruna_camp.json:35`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 영입: 브루나 오스케
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk
- `bruna_song_sung`이(가) 꺼져 있어야 한다

### moved — 완료

일지 글: 브루나는 사당을 떠나 피난민 캠프에서 죽은 이들을 돌보고 있었다. 그 일을 거들었다.

영어: Bruna had left the shrine to tend the dead at the refugee camp. Helped with the work.

조건: 깃발 `bruna_camp_funeral`

- 대화 [recruit_bruna_camp/sung](../04_Dialogue_Database/recruit_bruna_camp.md#node-sung) 「(끊기는 자리를 이어 부른다)」 → [`bruna_camp_funeral`](../10_World_State_and_Flags/flags_abc.md#bruna_camp_funeral) · `data/dialogues/recruit_bruna_camp.json:27`
- 시뮬레이션에서 켜짐: min, min_fight, side, side_fight, solo, x_rite

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`bruna_at_march`](../10_World_State_and_Flags/flags_abc.md#bruna_at_march) | `bruna_fight_together`, `bruna_song_sung` |
| [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) | `bruna_song_sung` |
| [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) | `bruna_camp_funeral` |
| [`dead_bruna`](../10_World_State_and_Flags/flags_def.md#dead_bruna) | `bruna_camp_funeral` |

## 결과가 바꾸는 것

**`bruna_song_sung`** (단계 song)

- 대화 [cloister_song/greet](../04_Dialogue_Database/cloister_song.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [cloister_song/greet](../04_Dialogue_Database/cloister_song.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) — 시작 노드 갈림(laid)
- 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

**`bruna_fight_together`** (단계 fight)

- 대화 [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) — 시작 노드 갈림(still_up)
- 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/who](../04_Dialogue_Database/recruit_bruna.md#node-who) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/graves](../04_Dialogue_Database/recruit_bruna.md#node-graves) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_b`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_c`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_d`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_e`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_f`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story4` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story5` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story6` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story7` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story8` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story9` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story10` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story11` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story12` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story13` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story14` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story15` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 아군 참전 `shrine` — 아군 참전 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 길가 사당 — 구역 정리로 세는 조건

**`bruna_graves_laid`** (단계 laid)

- 대화 [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) — 시작 노드 갈림(laid)
- 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 4 — 선택지 조건
- 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

**`bruna_fight_together`** (단계 laid)

- 대화 [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) — 시작 노드 갈림(still_up)
- 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/who](../04_Dialogue_Database/recruit_bruna.md#node-who) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/graves](../04_Dialogue_Database/recruit_bruna.md#node-graves) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_b`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_c`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_d`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_e`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_f`) — 인물·적 등장 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story4` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story5` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story6` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story7` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story8` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story9` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story10` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story11` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story12` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story13` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story14` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story15` — 바닥 이야기 장면이 나타남
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 아군 참전 `shrine` — 아군 참전 조건
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 길가 사당 — 구역 정리로 세는 조건

**`bruna_recruited`** (단계 laid)

- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_b`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_c`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_d`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_e`) — 인물·적 등장 조건(꺼져 있어야 함)
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_f`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) — 인물·적 등장 조건(꺼져 있어야 함)
- 퀘스트 [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) — 퀘스트 단계 joined (완료)
- 퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 시작
- 에필로그 `bruna` — 에필로그 묶음 bruna

**`bruna_song_sung`** (단계 laid)

- 대화 [cloister_song/greet](../04_Dialogue_Database/cloister_song.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [cloister_song/greet](../04_Dialogue_Database/cloister_song.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) — 시작 노드 갈림(laid)
- 대화 [recruit_bruna/greet](../04_Dialogue_Database/recruit_bruna.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) | `bruna_recruited` — 퀘스트 단계 joined (완료) |
| [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) | `bruna_recruited` — 퀘스트 시작 |
