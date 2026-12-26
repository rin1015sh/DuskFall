# 감시탑의 비문 (watch_inscription)

> 무너진 감시탑에 사라진 왕국 글자로 쓴 비문이 있다. 엘프 학자가 그것을 베끼고 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Watchtower Inscription |
| 영어 설명 | The fallen watchtower bears an inscription in a lost kingdom's script. An elven scholar is copying it. |
| 갈래 | 1막 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 맵 | [무너진 초소](../02_World_and_Maps/fallen_watch.md), [언덕길](../02_World_and_Maps/ember_road.md) |
| 끝나는 단계 | `cave` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/quests.json:154` |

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
  Q(["퀘스트 시작<br/>감시탑의 비문"])
  p1["맵 무너진 초소<br/>맵 방문"]:::src
  s_rune["비문 끝에 덧새긴 문양이 손등의 낙인과 같다."]
  p2["이세른 몰라스<br/>대화 recruit_isern/greet"]:::src
  s_scholar["이세른은 처음 보는 글자라면서 막힘없이 읽는다."]
  p3["이세른 몰라스<br/>대화 recruit_isern/greet"]:::src
  s_joined["이세른이 동행한다. 동굴 벽의 더 오래된 글을 보고 싶어 한다…"]
  p4["이세른 몰라스<br/>대화 recruit_isern/impressed<br/>그 셋째 줄, 경고문이 아니라 순찰 기록이에…<br/>판정 역사(지능) DC 14 성공"]:::src
  p5["이세른 몰라스<br/>대화 recruit_isern/rune<br/>비문 끝의 문양, 제 손에 있는 거랑 같아요…"]:::src
  p6["이세른 몰라스<br/>대화 recruit_isern/join<br/>동굴 벽에 더 오래된 글이 있다던데요. 거긴…<br/>판정 설득(매력) DC 12 성공"]:::src
  s_cave(["완료<br/>동굴 벽의 경고문: '절벽 위 큰 놈은 열쇠를 목에 건다.' …"]):::done
  p7["무너진 초소 구역 고블린 동굴<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  z1["이어지는 퀘스트<br/>부치지 못한 편지"]:::next
  z2["이어지는 퀘스트<br/>무너진 감시탑의 고블린"]:::next
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p6
  Q -.-> p7
  p1 --> Q
  p2 --> s_rune
  p3 --> s_scholar
  p4 --> s_joined
  p5 --> s_joined
  p6 --> s_joined
  p7 --> s_cave
  s_cave ==> z2
  s_joined ==> z1
  s_rune -. "inscription_dusk_rune" .-> p5
```

## 시작 조건

**맵 방문 `fallen_watch`**

- 맵 [무너진 초소](../02_World_and_Maps/fallen_watch.md) (맵 방문) · `data/maps/fallen_watch.json:1`

## 단계와 풀이 길

### rune

일지 글: 비문 끝에 덧새긴 문양이 손등의 낙인과 같다.

영어: The symbol carved at the end matches the mark on the hand.

조건: 대화 태그 `inscription_dusk_rune`

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) → [`inscription_dusk_rune`](../10_World_State_and_Flags/flags_ghij.md#inscription_dusk_rune) · `data/dialogues/recruit_isern.json:30`

### scholar

일지 글: 이세른은 처음 보는 글자라면서 막힘없이 읽는다.

영어: Isern says she's never seen the script, yet she reads it without pause.

조건: 대화 태그 `isern_knows_script`

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) → [`isern_knows_script`](../10_World_State_and_Flags/flags_ghij.md#isern_knows_script) · `data/dialogues/recruit_isern.json:20`

### joined

일지 글: 이세른이 동행한다. 동굴 벽의 더 오래된 글을 보고 싶어 한다.

영어: Isern travels with us. She wants to see the older writing on the cave wall.

조건: 깃발 `isern_recruited`

- 대화 [recruit_isern/impressed](../04_Dialogue_Database/recruit_isern.md#node-impressed) 「그 셋째 줄, 경고문이 아니라 순찰 기록이에요.」 (역사(지능) DC 14 성공) → [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) · `data/dialogues/recruit_isern.json:132`
- 대화 [recruit_isern/rune](../04_Dialogue_Database/recruit_isern.md#node-rune) 「비문 끝의 문양, 제 손에 있는 거랑 같아요.」 (조건 `inscription_dusk_rune`) → [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) · `data/dialogues/recruit_isern.json:172`
- 대화 [recruit_isern/join](../04_Dialogue_Database/recruit_isern.md#node-join) 「동굴 벽에 더 오래된 글이 있다던데요. 거긴 혼자 못 들어가잖아요.」 (설득(매력) DC 12 성공) → [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) · `data/dialogues/recruit_isern.json:234`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 영입: 이세른 몰라스
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk

### cave — 완료

일지 글: 동굴 벽의 경고문: '절벽 위 큰 놈은 열쇠를 목에 건다.' 이세른이 보고 싶다던 더 오래된 글이 이것이다.

영어: The warning on the cave wall: 'The big one on the cliff wears the key.' This is the older writing Isern wanted to see.

조건: 구역 정리 `cave`

- [무너진 초소](../02_World_and_Maps/fallen_watch.md) 구역 고블린 동굴 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:cave` · `data/maps/fallen_watch.json:87`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치

## 결과가 바꾸는 것

**`inscription_dusk_rune`** (단계 rune)

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 3 — 선택지 조건

**`isern_knows_script`** (단계 scholar)

- 대화 [recruit_isern/greet](../04_Dialogue_Database/recruit_isern.md#node-greet) 선택지 4 — 선택지 조건

**`isern_recruited`** (단계 joined)

- [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함)
- 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 시작
- 에필로그 `isern` — 에필로그 묶음 isern

**`zone_cleared:cave`** (단계 cave)

- 퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 단계 cave (완료)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [부치지 못한 편지](../05_Quest_Database/cq_isern.md) | `isern_recruited` — 퀘스트 시작 |
| [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) | `zone_cleared:cave` — 퀘스트 단계 cave (완료) |
