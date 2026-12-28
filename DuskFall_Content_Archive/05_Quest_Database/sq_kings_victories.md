# 왕이 이긴 싸움들 (sq_kings_victories)

> 이름의 서고에 있는 책 속에서 왕의 옛 싸움들을 다시 겪는다. 기록관 에벤은 책에 적지 않은 이야기를 안다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Victories of the King |
| 영어 설명 | Inside a book in the Library of Names, the King's old battles can be fought again. Eben the Chronicler knows what he left out. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [기록관 에벤](../03_NPC_Database/ma_eben.md) |
| 관련 인물 | [기록관 에벤](../03_NPC_Database/ma_eben.md), [긴 겨울](../03_NPC_Database/ma_white.md), [늪의 어머니](../03_NPC_Database/ma_black.md), [거짓말하는 숲](../03_NPC_Database/ma_green.md), [모래 위의 천둥](../03_NPC_Database/ma_blue.md), [성을 먹은 불](../03_NPC_Database/ma_red.md), [재의 왕자](../03_NPC_Database/ma_balor.md), [계약을 쓴 자](../03_NPC_Database/ma_pit.md) |
| 맵 | [기억의 투기장](../02_World_and_Maps/memory_arena.md) |
| 끝나는 단계 | `wrote`, `left` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/regions/memory_arena_quests.json:5` |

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
  Q(["퀘스트 시작<br/>왕이 이긴 싸움들"])
  p1["기록관 에벤<br/>대화 ma_eben/greet"]:::src
  s_met["싸울 장을 고르면 상대가 나타난다. 이기면 에벤이 숨긴 이야기…"]
  s_fire["불 거인 형제의 장을 넘겼다."]
  p2["기억의 투기장 맵 변화  dead_ma_fire_a <br/>맵 변화 연결(ma_brothers 2개 모…"]:::src
  p3["기억의 투기장 맵 변화  dead_ma_fire_b <br/>맵 변화 연결(ma_brothers 2개 모…"]:::src
  s_white["긴 겨울의 장을 넘겼다."]
  p4["기억의 투기장의 긴 겨울( ma_white )<br/> ma_white  죽음"]:::src
  s_black["늪의 어머니의 장을 넘겼다."]
  p5["기억의 투기장의 늪의 어머니( ma_black )<br/> ma_black  죽음"]:::src
  s_green["거짓말하는 숲의 장을 넘겼다."]
  p6["기억의 투기장의 거짓말하는 숲( ma_green )<br/> ma_green  죽음"]:::src
  s_blue["모래 위의 천둥의 장을 넘겼다."]
  p7["기억의 투기장의 모래 위의 천둥( ma_blue )<br/> ma_blue  죽음"]:::src
  s_red["성을 먹은 불의 장을 넘겼다."]
  p8["기억의 투기장의 성을 먹은 불( ma_red )<br/> ma_red  죽음"]:::src
  s_balor["재의 왕자의 장을 넘겼다."]
  p9["기억의 투기장의 재의 왕자( ma_balor )<br/> ma_balor  죽음"]:::src
  s_pit["계약을 쓴 자의 장을 넘겼다."]
  p10["기억의 투기장의 계약을 쓴 자( ma_pit )<br/> ma_pit  죽음"]:::src
  s_blank["여덟 장을 모두 넘겼다. 마지막 장은 비어 있다."]
  p11["기억의 투기장 맵 변화  dead_ma_white <br/>맵 변화 연결(ma_pages 8개 모두)"]:::src
  p12["기억의 투기장 맵 변화  dead_ma_black <br/>맵 변화 연결(ma_pages 8개 모두)"]:::src
  p13["기억의 투기장 맵 변화  dead_ma_green <br/>맵 변화 연결(ma_pages 8개 모두)"]:::src
  p14["기억의 투기장 맵 변화  dead_ma_blue <br/>맵 변화 연결(ma_pages 8개 모두)"]:::src
  m_ma_won_8["그 밖의 4곳"]:::src
  s_wrote(["완료<br/>마지막 장에 진 싸움을 적었다. 책이 끝났다."]):::done
  p15["기록관 에벤<br/>대화 ma_eben/wrote<br/>(적는다 — '그리고 날이 저물었다.')"]:::src
  s_left(["완료<br/>마지막 장을 비워 두기로 했다. 책은 펼쳐진 채로 남는다."]):::done
  p16["기록관 에벤<br/>대화 ma_eben/blank<br/>비워 둬요. 아직 안 끝났으니까."]:::src
  s_lost(["실패<br/>에벤이 죽었다. 마지막 장은 비어 있다."]):::fail
  p17["기억의 투기장의 기록관 에벤( ma_eben )<br/> ma_eben  죽음"]:::src
  Q -.-> p10
  Q -.-> p17
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  m_ma_won_8 --> s_blank
  p1 --> Q
  p1 --> s_met
  p10 --> s_pit
  p11 --> s_blank
  p12 --> s_blank
  p13 --> s_blank
  p14 --> s_blank
  p15 --> s_wrote
  p16 --> s_left
  p17 --> s_lost
  p2 --> s_fire
  p3 --> s_fire
  p4 --> s_white
  p5 --> s_black
  p6 --> s_green
  p7 --> s_blue
  p8 --> s_red
  p9 --> s_balor
  s_black -. "dead_ma_black" .-> p12
  s_blank -. "ma_won_8" .-> p15
  s_blank -. "ma_won_8" .-> p16
  s_blue -. "dead_ma_blue" .-> p14
  s_green -. "dead_ma_green" .-> p13
  s_white -. "dead_ma_white" .-> p11
```

## 시작 조건

**`ma_eben_met`**

- 대화 [ma_eben/greet](../04_Dialogue_Database/ma_eben.md#node-greet) · `data/dialogues/ma_eben.json:10`

## 단계와 풀이 길

### met

일지 글: 싸울 장을 고르면 상대가 나타난다. 이기면 에벤이 숨긴 이야기를 해 준다.

영어: Choose a page and the enemy will appear. Win, and Eben will tell you what he left out.

조건: 깃발 `ma_eben_met`

- 대화 [ma_eben/greet](../04_Dialogue_Database/ma_eben.md#node-greet) → [`ma_eben_met`](../10_World_State_and_Flags/flags_klmn.md#ma_eben_met) · `data/dialogues/ma_eben.json:10`
- 시뮬레이션에서 켜짐: side, side_fight

### fire

일지 글: 불 거인 형제의 장을 넘겼다.

영어: You turned the page of the fire giant brothers.

조건: 깃발 `ma_fire_done`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_a` (조건 `dead_ma_fire_a`; 맵 변화 연결(ma_brothers 2개 모두)) → [`ma_fire_done`](../10_World_State_and_Flags/flags_klmn.md#ma_fire_done) · `data/maps/memory_arena.json:577`
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_b` (조건 `dead_ma_fire_b`; 맵 변화 연결(ma_brothers 2개 모두)) → [`ma_fire_done`](../10_World_State_and_Flags/flags_klmn.md#ma_fire_done) · `data/maps/memory_arena.json:578`
- 시뮬레이션에서 켜짐: side, side_fight

### white

일지 글: 긴 겨울의 장을 넘겼다.

영어: You turned the page of Longwinter.

조건: 깃발 `dead_ma_white`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [긴 겨울](../03_NPC_Database/ma_white.md)(`ma_white`) (조건 `ma_call_white` 그리고 꺼짐(`dead_ma_white`); `ma_white` 죽음) → [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white) · `data/maps/memory_arena.json:85`
- 시뮬레이션에서 켜짐: side, side_fight

### black

일지 글: 늪의 어머니의 장을 넘겼다.

영어: You turned the page of the Mother of the Mire.

조건: 깃발 `dead_ma_black`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [늪의 어머니](../03_NPC_Database/ma_black.md)(`ma_black`) (조건 `ma_call_black` 그리고 꺼짐(`dead_ma_black`); `ma_black` 죽음) → [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black) · `data/maps/memory_arena.json:95`
- 시뮬레이션에서 켜짐: side, side_fight

### green

일지 글: 거짓말하는 숲의 장을 넘겼다.

영어: You turned the page of the Lying Wood.

조건: 깃발 `dead_ma_green`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [거짓말하는 숲](../03_NPC_Database/ma_green.md)(`ma_green`) (조건 `ma_call_green` 그리고 꺼짐(`dead_ma_green`); `ma_green` 죽음) → [`dead_ma_green`](../10_World_State_and_Flags/flags_def.md#dead_ma_green) · `data/maps/memory_arena.json:105`

### blue

일지 글: 모래 위의 천둥의 장을 넘겼다.

영어: You turned the page of Thunder on the Sand.

조건: 깃발 `dead_ma_blue`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [모래 위의 천둥](../03_NPC_Database/ma_blue.md)(`ma_blue`) (조건 `ma_call_blue` 그리고 꺼짐(`dead_ma_blue`); `ma_blue` 죽음) → [`dead_ma_blue`](../10_World_State_and_Flags/flags_def.md#dead_ma_blue) · `data/maps/memory_arena.json:115`

### red

일지 글: 성을 먹은 불의 장을 넘겼다.

영어: You turned the page of the Fire That Ate the Castle.

조건: 깃발 `dead_ma_red`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [성을 먹은 불](../03_NPC_Database/ma_red.md)(`ma_red`) (조건 `ma_call_red` 그리고 꺼짐(`dead_ma_red`); `ma_red` 죽음) → [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red) · `data/maps/memory_arena.json:125`

### balor

일지 글: 재의 왕자의 장을 넘겼다.

영어: You turned the page of the Prince of Ash.

조건: 깃발 `dead_ma_balor`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [재의 왕자](../03_NPC_Database/ma_balor.md)(`ma_balor`) (조건 `ma_call_balor` 그리고 꺼짐(`dead_ma_balor`); `ma_balor` 죽음) → [`dead_ma_balor`](../10_World_State_and_Flags/flags_def.md#dead_ma_balor) · `data/maps/memory_arena.json:135`

### pit

일지 글: 계약을 쓴 자의 장을 넘겼다.

영어: You turned the page of the One Who Wrote the Contract.

조건: 깃발 `dead_ma_pit`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [계약을 쓴 자](../03_NPC_Database/ma_pit.md)(`ma_pit`) (조건 `ma_call_pit` 그리고 꺼짐(`dead_ma_pit`); `ma_pit` 죽음) → [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit) · `data/maps/memory_arena.json:145`

### blank

일지 글: 여덟 장을 모두 넘겼다. 마지막 장은 비어 있다.

영어: You've turned all eight pages. The last one is blank.

조건: 깃발 `ma_won_8`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_white` (조건 `dead_ma_white`; 맵 변화 연결(ma_pages 8개 모두)) → [`ma_won_8`](../10_World_State_and_Flags/flags_klmn.md#ma_won_8) · `data/maps/memory_arena.json:521`
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_black` (조건 `dead_ma_black`; 맵 변화 연결(ma_pages 8개 모두)) → [`ma_won_8`](../10_World_State_and_Flags/flags_klmn.md#ma_won_8) · `data/maps/memory_arena.json:529`
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_green` (조건 `dead_ma_green`; 맵 변화 연결(ma_pages 8개 모두)) → [`ma_won_8`](../10_World_State_and_Flags/flags_klmn.md#ma_won_8) · `data/maps/memory_arena.json:537`
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_blue` (조건 `dead_ma_blue`; 맵 변화 연결(ma_pages 8개 모두)) → [`ma_won_8`](../10_World_State_and_Flags/flags_klmn.md#ma_won_8) · `data/maps/memory_arena.json:545`
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_red` (조건 `dead_ma_red`; 맵 변화 연결(ma_pages 8개 모두)) → [`ma_won_8`](../10_World_State_and_Flags/flags_klmn.md#ma_won_8) · `data/maps/memory_arena.json:553`
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_balor` (조건 `dead_ma_balor`; 맵 변화 연결(ma_pages 8개 모두)) → [`ma_won_8`](../10_World_State_and_Flags/flags_klmn.md#ma_won_8) · `data/maps/memory_arena.json:561`
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_pit` (조건 `dead_ma_pit`; 맵 변화 연결(ma_pages 8개 모두)) → [`ma_won_8`](../10_World_State_and_Flags/flags_klmn.md#ma_won_8) · `data/maps/memory_arena.json:569`
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `ma_fire_done` (조건 `ma_fire_done`; 맵 변화 연결(ma_pages 8개 모두)) → [`ma_won_8`](../10_World_State_and_Flags/flags_klmn.md#ma_won_8) · `data/maps/memory_arena.json:579`

### wrote — 완료

일지 글: 마지막 장에 진 싸움을 적었다. 책이 끝났다.

영어: The defeat is written on the last page. The book is finished.

조건: 깃발 `ma_wrote`

- 대화 [ma_eben/wrote](../04_Dialogue_Database/ma_eben.md#node-wrote) 「(적는다 — '그리고 날이 저물었다.')」 (조건 `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`)) → [`ma_wrote`](../10_World_State_and_Flags/flags_klmn.md#ma_wrote) · `data/dialogues/ma_eben.json:35`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +500(맵별 배율 적용); 금화 +1000

### left — 완료

일지 글: 마지막 장을 비워 두기로 했다. 책은 펼쳐진 채로 남는다.

영어: You left the last page blank. The book stays open.

조건: 깃발 `ma_left_blank`

- 대화 [ma_eben/blank](../04_Dialogue_Database/ma_eben.md#node-blank) 「비워 둬요. 아직 안 끝났으니까.」 (조건 `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`)) → [`ma_left_blank`](../10_World_State_and_Flags/flags_klmn.md#ma_left_blank) · `data/dialogues/ma_eben.json:36`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +500(맵별 배율 적용); 금화 +1000

### lost — 실패

일지 글: 에벤이 죽었다. 마지막 장은 비어 있다.

영어: Eben is dead. The last page stays blank.

조건: 깃발 `dead_ma_eben`

- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) (조건 (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`); `ma_eben` 죽음) → [`dead_ma_eben`](../10_World_State_and_Flags/flags_def.md#dead_ma_eben) · `data/maps/memory_arena.json:155`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_ma_eben`](../10_World_State_and_Flags/flags_def.md#dead_ma_eben) | `ma_eben_met`, `ma_left_blank`, `ma_wrote` |
| [`ma_left_blank`](../10_World_State_and_Flags/flags_klmn.md#ma_left_blank) | `ma_wrote` |
| [`ma_wrote`](../10_World_State_and_Flags/flags_klmn.md#ma_wrote) | `dead_ma_eben`, `ma_eben_met`, `ma_left_blank` |

## 결과가 바꾸는 것

**`ma_eben_met`** (단계 met)

- 대화 [ma_eben](../04_Dialogue_Database/ma_eben.md) — 시작 노드 갈림(again)

**`ma_fire_done`** (단계 fire)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 2 — 선택지 조건
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 2 — 선택지 조건
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 2 — 선택지 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `ma_fire_done` — 맵 변화: link

**`dead_ma_white`** (단계 white)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 3 — 선택지 조건
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 3 — 선택지 조건
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 3 — 선택지 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [긴 겨울](../03_NPC_Database/ma_white.md)(`ma_white`) — 인물·적 등장 조건(꺼져 있어야 함)
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_white` — 맵 변화: link
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_0` — 물이 빠지는 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_1` — 물이 빠지는 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_2` — 물이 빠지는 조건

**`dead_ma_black`** (단계 black)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 4 — 선택지 조건
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 4 — 선택지 조건
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 4 — 선택지 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [늪의 어머니](../03_NPC_Database/ma_black.md)(`ma_black`) — 인물·적 등장 조건(꺼져 있어야 함)
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_black` — 맵 변화: link
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_0` — 물이 빠지는 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_1` — 물이 빠지는 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_2` — 물이 빠지는 조건

**`dead_ma_green`** (단계 green)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 5 — 선택지 조건
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 5 — 선택지 조건
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 5 — 선택지 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [거짓말하는 숲](../03_NPC_Database/ma_green.md)(`ma_green`) — 인물·적 등장 조건(꺼져 있어야 함)
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_green` — 맵 변화: link

**`dead_ma_blue`** (단계 blue)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 6 — 선택지 조건
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 6 — 선택지 조건
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 6 — 선택지 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [모래 위의 천둥](../03_NPC_Database/ma_blue.md)(`ma_blue`) — 인물·적 등장 조건(꺼져 있어야 함)
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_blue` — 맵 변화: link

**`dead_ma_red`** (단계 red)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 7 — 선택지 조건
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 7 — 선택지 조건
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 7 — 선택지 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [성을 먹은 불](../03_NPC_Database/ma_red.md)(`ma_red`) — 인물·적 등장 조건(꺼져 있어야 함)
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_red` — 맵 변화: link
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_0` — 물이 빠지는 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_1` — 물이 빠지는 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_2` — 물이 빠지는 조건

**`dead_ma_balor`** (단계 balor)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 8 — 선택지 조건
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 8 — 선택지 조건
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 8 — 선택지 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [재의 왕자](../03_NPC_Database/ma_balor.md)(`ma_balor`) — 인물·적 등장 조건(꺼져 있어야 함)
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_balor` — 맵 변화: link

**`dead_ma_pit`** (단계 pit)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 9 — 선택지 조건
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 9 — 선택지 조건
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 9 — 선택지 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [계약을 쓴 자](../03_NPC_Database/ma_pit.md)(`ma_pit`) — 인물·적 등장 조건(꺼져 있어야 함)
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건
- [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_pit` — 맵 변화: link

**`ma_won_8`** (단계 blank)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 1 — 선택지 조건
- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 10 — 선택지 조건(꺼져 있어야 함)
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 1 — 선택지 조건
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 10 — 선택지 조건(꺼져 있어야 함)
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 1 — 선택지 조건
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 10 — 선택지 조건(꺼져 있어야 함)

**`ma_wrote`** (단계 wrote)

- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/ma_book_closed` — 에필로그 장면
- 에필로그 `byroads/ma_book_open` — 에필로그 장면(꺼져 있어야 함)

**`ma_left_blank`** (단계 left)

- 대화 [ma_eben](../04_Dialogue_Database/ma_eben.md) — 시작 노드 갈림(writing)
- 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 에필로그 `byroads/ma_book_open` — 에필로그 장면

**`dead_ma_eben`** (단계 lost)

- [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)
