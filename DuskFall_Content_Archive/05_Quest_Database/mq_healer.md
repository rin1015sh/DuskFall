# 잿개울의 치유사 (mq_healer)

> 죽어 가던 상인이 잿개울 길가 사당에 사람도 고치고 죽은 것도 눕히는 사제가 있다고 했다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Healer of Ashbrook |
| 영어 설명 | The dying merchant said a priest at the Ashbrook roadside shrine mends the living and lays the dead. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [쓰러진 상인 하몬](../03_NPC_Database/hamon.md), [브루나 오스케](../03_NPC_Database/bruna.md) |
| 관련 인물 | [쓰러진 상인 하몬](../03_NPC_Database/hamon.md), [브루나 오스케](../03_NPC_Database/bruna.md) |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 끝나는 단계 | `met`, `met_record` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:39` |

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
  Q(["퀘스트 시작<br/>잿개울의 치유사"])
  p1["쓰러진 상인 하몬<br/>대화 dying_merchant/wound<br/>정신 차려요. 손 치워 봐요, 상처 좀 볼게…"]:::src
  p2["쓰러진 상인 하몬<br/>대화 dying_merchant/mark<br/>이거 뭐예요? 우리 손등에 있는 거."]:::src
  p3["잿개울 골짜기 살펴보기 마차에 꽂힌 쪽지  hamon_note…"]:::src
  p4["맵 잿개울 골짜기<br/>맵 방문"]:::src
  p5["브루나 오스케<br/>대화 recruit_bruna/mark<br/>치유사를 찾고 있었어요. 이 손등의 낙인 때…"]:::src
  p6["브루나 오스케<br/>대화 recruit_bruna_camp/mark<br/>치유사를 찾고 있어요. 이 손등의 낙인 때문…"]:::src
  p7["잿개울 골짜기 살펴보기 장례 기록장  shrine_regist…"]:::src
  s_go["잿개울 골짜기를 지나 길가 사당을 찾자."]
  s_met(["완료<br/>사제 브루나를 만났다. 그도 낙인을 고칠 수 없다."]):::done
  s_met_record(["완료<br/>사당의 장례 기록장에서 '저녁 손자국'이라는 말을 찾았다. 고…"]):::done
  z1["이어지는 퀘스트<br/>반해 낙인"]:::next
  z2["이어지는 퀘스트<br/>사당의 무덤"]:::next
  Q ==> z1
  Q ==> z2
  p1 --> Q
  p1 --> s_go
  p2 --> Q
  p2 --> s_go
  p3 --> Q
  p3 --> s_go
  p4 --> Q
  p5 --> Q
  p5 --> s_met
  p5 --> s_met_record
  p6 --> Q
  p6 --> s_met
  p6 --> s_met_record
  p7 --> Q
  p7 --> s_met
  p7 --> s_met_record
```

## 시작 조건

**`heard_ashbrook_healer`**

- 대화 [dying_merchant/wound](../04_Dialogue_Database/dying_merchant.md#node-wound) 「정신 차려요. 손 치워 봐요, 상처 좀 볼게요.」 · `data/dialogues/dying_merchant.json:126`
- 대화 [dying_merchant/mark](../04_Dialogue_Database/dying_merchant.md#node-mark) 「이거 뭐예요? 우리 손등에 있는 거.」 · `data/dialogues/dying_merchant.json:148`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 마차에 꽂힌 쪽지 `hamon_note` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1191`

**맵 방문 `ashbrook_vale`**

- 맵 [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) (맵 방문) · `data/maps/ashbrook_vale.json:1`

**대화 태그 `knows_dusk_handprint`**

- 대화 [recruit_bruna/mark](../04_Dialogue_Database/recruit_bruna.md#node-mark) 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) · `data/dialogues/recruit_bruna.json:20`
- 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) · `data/dialogues/recruit_bruna_camp.json:19`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 장례 기록장 `shrine_register` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1391`

## 단계와 풀이 길

### go

일지 글: 잿개울 골짜기를 지나 길가 사당을 찾자.

영어: Cross Ashbrook Vale and find the roadside shrine.

조건: 깃발 `heard_ashbrook_healer`

- 대화 [dying_merchant/wound](../04_Dialogue_Database/dying_merchant.md#node-wound) 「정신 차려요. 손 치워 봐요, 상처 좀 볼게요.」 → [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer) · `data/dialogues/dying_merchant.json:126`
- 대화 [dying_merchant/mark](../04_Dialogue_Database/dying_merchant.md#node-mark) 「이거 뭐예요? 우리 손등에 있는 거.」 → [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer) · `data/dialogues/dying_merchant.json:148`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 마차에 꽂힌 쪽지 `hamon_note` (살펴보기 성공) → [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer) · `data/maps/ashbrook_vale.json:1191`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### met — 완료

일지 글: 사제 브루나를 만났다. 그도 낙인을 고칠 수 없다.

영어: Met the priest Bruna. He can't cure the mark either.

조건: 깃발 `knows_dusk_handprint`

- 대화 [recruit_bruna/mark](../04_Dialogue_Database/recruit_bruna.md#node-mark) 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/dialogues/recruit_bruna.json:20`
- 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/dialogues/recruit_bruna_camp.json:19`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 장례 기록장 `shrine_register` (살펴보기 성공) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/maps/ashbrook_vale.json:1391`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### met_record — 완료

일지 글: 사당의 장례 기록장에서 '저녁 손자국'이라는 말을 찾았다. 고칠 줄 아는 이는 적혀 있지 않다.

영어: In the shrine's funeral register we found the words 'evening handprint'. It names no one who can cure it.

조건: 대화 태그 `knows_dusk_handprint`

- 대화 [recruit_bruna/mark](../04_Dialogue_Database/recruit_bruna.md#node-mark) 「치유사를 찾고 있었어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/dialogues/recruit_bruna.json:20`
- 대화 [recruit_bruna_camp/mark](../04_Dialogue_Database/recruit_bruna_camp.md#node-mark) 「치유사를 찾고 있어요. 이 손등의 낙인 때문에.」 (조건 꺼짐(`knows_dusk_handprint`)) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/dialogues/recruit_bruna_camp.json:19`
- [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 장례 기록장 `shrine_register` (살펴보기 성공) → [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint) · `data/maps/ashbrook_vale.json:1391`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

## 결과가 바꾸는 것

**`heard_ashbrook_healer`** (단계 go)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 healer_hint

**`knows_dusk_handprint`** (단계 met)

- 대화 [recruit_bruna/laid](../04_Dialogue_Database/recruit_bruna.md#node-laid) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint_record
- 퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작

**`knows_dusk_handprint`** (단계 met_record)

- 대화 [recruit_bruna/laid](../04_Dialogue_Database/recruit_bruna.md#node-laid) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 handprint_record
- 퀘스트 [사당의 무덤](../05_Quest_Database/shrine_graves.md) — 퀘스트 시작

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `heard_ashbrook_healer` — 퀘스트 단계 healer_hint<br>`knows_dusk_handprint` — 퀘스트 단계 handprint<br>`knows_dusk_handprint` — 퀘스트 단계 handprint_record |
| [사당의 무덤](../05_Quest_Database/shrine_graves.md) | `knows_dusk_handprint` — 퀘스트 시작 |
