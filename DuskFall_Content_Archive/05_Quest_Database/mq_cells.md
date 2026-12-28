# 밀가루 열일곱 자루 (mq_cells)

> 누군가 당신을 붙잡아 초소 지하 감방에 가두었다. 먼저 여기서 나가야 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Seventeen Sacks of Flour |
| 영어 설명 | Someone took you off the road and locked you up below an old watchpost. First you need to get out. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [티스 마르로우](../03_NPC_Database/tis.md), [하다](../03_NPC_Database/tithe_cells__hada.md), [오빈](../03_NPC_Database/tithe_cells__obin.md), [젠트](../03_NPC_Database/tithe_cells__jent.md), [들보에 깔린 남자](../03_NPC_Database/tc_corin.md), [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md) |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 끝나는 단계 | `out` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/quests.json:5` |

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
  Q(["퀘스트 시작<br/>밀가루 열일곱 자루"])
  p1["맵 초소 지하 감방<br/>맵 방문"]:::src
  s_cell["감방 문을 열 방법을 찾자. 창살 하나가 녹슬었고, 옆방 사람…"]
  s_tis["옆방의 티스와 밖에 나갈 때까지만 함께 가기로 했다."]
  p2["티스 마르로우<br/>대화 tc_tis/join<br/>같이 나가자. 내 문 좀 열어 줘."]:::src
  s_ledger["장부에는 갇힌 사람들이 '밀가루 자루'로 적혀 있다. 밀 이삭…"]
  p3["초소 지하 감방 살펴보기 펼쳐진 장부  sack_ledger "]:::src
  p4["초소 지하 감방 살펴보기 펼쳐진 장부  sack_ledger "]:::src
  s_revolt["기름 창고 어귀에 죄수 셋이 의자 다리를 들고 숨어 있다. 하…"]
  p5["하다<br/>대화 tc_revolt/greet"]:::src
  s_free["수금꾼들을 몰아냈다. 하다와 두 사람은 걸어서 나갈 것이다."]
  p6["하다<br/>대화 tc_revolt/won"]:::src
  s_corin["무너진 들보 밑에서 빵집 주인 코린과 딸 베사를 꺼냈다."]
  p7["들보에 깔린 남자<br/>대화 tc_trapped/lifted<br/>(들보를 어깨로 밀어 올린다)<br/>판정 운동(근력) DC 12 성공"]:::src
  p8["들보에 깔린 남자<br/>대화 tc_trapped/together<br/>티스, 반대쪽 좀 잡아."]:::src
  p9["들보에 깔린 남자<br/>대화 tc_trapped/braced<br/>(등으로 들보를 받친다. 다치겠지만 틀림없이…"]:::src
  s_out(["완료<br/>감방에서 나왔다. 누가, 왜 사람을 모으는지는 아직 모른다."]):::done
  p10["맵 잿개울 골짜기<br/>맵 방문"]:::src
  z1["이어지는 퀘스트<br/>반해 낙인"]:::next
  z2["이어지는 퀘스트<br/>잿개울의 치유사"]:::next
  z3["이어지는 퀘스트<br/>다리 통행소의 산적"]:::next
  z4["이어지는 퀘스트<br/>움푹 땅의 회색귀"]:::next
  z5["이어지는 퀘스트<br/>잿개울 골짜기의 짐승들"]:::next
  Q -.-> p10
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p1 --> s_cell
  p10 --> s_out
  p2 --> s_tis
  p3 --> s_ledger
  p4 --> s_ledger
  p5 --> s_revolt
  p6 --> s_free
  p7 --> s_corin
  p8 --> s_corin
  p9 --> s_corin
  s_out ==> z1
  s_out ==> z2
  s_out ==> z3
  s_out ==> z4
  s_out ==> z5
```

## 시작 조건

**맵 방문 `tithe_cells`**

- 맵 [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) (맵 방문) · `data/maps/tithe_cells.json:1`

## 단계와 풀이 길

### cell

일지 글: 감방 문을 열 방법을 찾자. 창살 하나가 녹슬었고, 옆방 사람은 깨어 있다.

영어: Find a way to open the cell door. One of the bars is rusted, and someone in the next cell is awake.

조건: 맵 방문 `tithe_cells`

- 맵 [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) (맵 방문) → `map:tithe_cells` · `data/maps/tithe_cells.json:1`

### tis

일지 글: 옆방의 티스와 밖에 나갈 때까지만 함께 가기로 했다.

영어: Tis from the next cell will come along, but only until we're outside.

조건: 깃발 `tc_tis_joined`

- 대화 [tc_tis/join](../04_Dialogue_Database/tc_tis.md#node-join) 「같이 나가자. 내 문 좀 열어 줘.」 → [`tc_tis_joined`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_joined) · `data/dialogues/tc_tis.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 동료 영입: 티스 마르로우
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### ledger

일지 글: 장부에는 갇힌 사람들이 '밀가루 자루'로 적혀 있다. 밀 이삭 셋을 묶은 도장이 찍혀 있다.

영어: The ledger lists the prisoners as 'sacks of flour'. The seal shows three ears of wheat, bound together.

조건: 대화 태그 `tc_ledger`

- [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 살펴보기 펼쳐진 장부 `sack_ledger` (살펴보기 성공) → [`tc_ledger`](../10_World_State_and_Flags/flags_stuv.md#tc_ledger) · `data/maps/tithe_cells.json:545`
- [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 살펴보기 펼쳐진 장부 `sack_ledger` (살펴보기 실패) → [`tc_ledger`](../10_World_State_and_Flags/flags_stuv.md#tc_ledger) · `data/maps/tithe_cells.json:545`

### revolt

일지 글: 기름 창고 어귀에 죄수 셋이 의자 다리를 들고 숨어 있다. 하다, 오빈, 젠트. 계단은 그 방 너머다.

영어: Three prisoners are hiding by the oil store with chair legs in their hands: Hada, Obin and Jent. The stairs are past that room.

조건: 깃발 `tc_revolt_met`

- 대화 [tc_revolt/greet](../04_Dialogue_Database/tc_revolt.md#node-greet) → [`tc_revolt_met`](../10_World_State_and_Flags/flags_stuv.md#tc_revolt_met) · `data/dialogues/tc_revolt.json:11`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### free

일지 글: 수금꾼들을 몰아냈다. 하다와 두 사람은 걸어서 나갈 것이다.

영어: The collectors are beaten. Hada and the other two will walk out of here.

조건: 깃발 `tc_rebels_free`

- 대화 [tc_revolt/won](../04_Dialogue_Database/tc_revolt.md#node-won) → [`tc_rebels_free`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_free) · `data/dialogues/tc_revolt.json:18`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### corin

일지 글: 무너진 들보 밑에서 빵집 주인 코린과 딸 베사를 꺼냈다.

영어: Pulled Corin the baker and his daughter Bessa out from under a fallen beam.

조건: 깃발 `tc_freed_corin`

- 대화 [tc_trapped/lifted](../04_Dialogue_Database/tc_trapped.md#node-lifted) 「(들보를 어깨로 밀어 올린다)」 (운동(근력) DC 12 성공) → [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin) · `data/dialogues/tc_trapped.json:11`
- 대화 [tc_trapped/together](../04_Dialogue_Database/tc_trapped.md#node-together) 「티스, 반대쪽 좀 잡아.」 (조건 [동행: tis]) → [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin) · `data/dialogues/tc_trapped.json:12`
- 대화 [tc_trapped/braced](../04_Dialogue_Database/tc_trapped.md#node-braced) 「(등으로 들보를 받친다. 다치겠지만 틀림없이 된다)」 → [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin) · `data/dialogues/tc_trapped.json:13`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### out — 완료

일지 글: 감방에서 나왔다. 누가, 왜 사람을 모으는지는 아직 모른다.

영어: Out of the cells. Who is gathering people, and why, is still a mystery.

조건: 맵 방문 `ashbrook_vale`

- 맵 [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) (맵 방문) → `map:ashbrook_vale` · `data/maps/ashbrook_vale.json:1`

## 결과가 바꾸는 것

**`tc_tis_joined`** (단계 tis)

- 대화 [tc_revolt/greet](../04_Dialogue_Database/tc_revolt.md#node-greet) — 조건부 대사
- [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [달려온 수금꾼](../03_NPC_Database/_groups.md#tithe_cellschaser_a)(`chaser_c`) — 인물·적 등장 조건
- [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_b)(`collector_b`) — 인물·적 등장 조건

**`tc_ledger`** (단계 ledger)

- 대화 [tc_revolt/won](../04_Dialogue_Database/tc_revolt.md#node-won) 선택지 1 — 선택지 조건

**`tc_revolt_met`** (단계 revolt)

- 대화 [tc_revolt](../04_Dialogue_Database/tc_revolt.md) — 시작 노드 갈림(again)

**`tc_rebels_free`** (단계 free)

- 대화 [tc_revolt](../04_Dialogue_Database/tc_revolt.md) — 시작 노드 갈림(bye)
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [하다](../03_NPC_Database/vartan_march__hada.md)(`hada`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오빈](../03_NPC_Database/vartan_march__obin.md)(`obin`) — 인물·적 등장 조건
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [젠트](../03_NPC_Database/vartan_march__jent.md)(`jent`) — 인물·적 등장 조건

**`tc_freed_corin`** (단계 corin)

- 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 — 선택지 조건
- 대화 [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md) — 시작 노드 갈림(saved)
- 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 — 선택지 조건
- [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)(`corin`) — 인물·적 등장 조건(꺼져 있어야 함)
- [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md)(`bessa`) — 인물·적 등장 조건(꺼져 있어야 함)
- 사건 장부 `d_tc_freed` — 사건 장부

**`map:ashbrook_vale`** (단계 out)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 시작
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 marked
- 퀘스트 [잿개울의 치유사](../05_Quest_Database/mq_healer.md) — 퀘스트 시작
- 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 시작
- 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 시작
- 퀘스트 [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) — 퀘스트 시작

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `map:ashbrook_vale` — 퀘스트 단계 marked<br>`map:ashbrook_vale` — 퀘스트 시작 |
| [잿개울의 치유사](../05_Quest_Database/mq_healer.md) | `map:ashbrook_vale` — 퀘스트 시작 |
| [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) | `map:ashbrook_vale` — 퀘스트 시작 |
| [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | `map:ashbrook_vale` — 퀘스트 시작 |
| [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) | `map:ashbrook_vale` — 퀘스트 시작 |
