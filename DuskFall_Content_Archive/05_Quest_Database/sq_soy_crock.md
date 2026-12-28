# 할머니의 간장독 (sq_soy_crock)

> 피난길에 두고 온 간장독 하나. 예순 해 된 간장이 들었다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Grandmother's Crock |
| 영어 설명 | A crock of soy sauce was left behind on the road. It's sixty years old. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [간장독 할머니](../03_NPC_Database/denna.md) |
| 관련 인물 | [간장독 할머니](../03_NPC_Database/denna.md) |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 끝나는 단계 | `done` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:570` |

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
  Q(["퀘스트 시작<br/>할머니의 간장독"])
  p1["간장독 할머니<br/>대화 sq_denna/ask<br/>제가 가져올게요."]:::src
  s_ask["남서쪽 큰길 옆 부서진 수레에 간장독이 있다. 무겁고, 뛰거나…"]
  s_seek["간장은 한 국자만 있으면 된다. 캠프에서 빈 독을 찾아 온다."]
  p2["간장독 할머니<br/>대화 sq_denna/seek<br/>(캠프에서 빈 독을 찾아본다)"]:::src
  s_done(["완료<br/>간장독의 자리가 찼다."]):::done
  p3["간장독 할머니<br/>대화 sq_denna/whole<br/>(독을 자리에 내려놓는다)"]:::src
  p4["간장독 할머니<br/>대화 sq_denna/seed<br/>이 독이면 될까요?"]:::src
  p5["간장독 할머니<br/>대화 sq_denna/mended<br/>(깨진 독을 이어 붙여 내놓는다) 한 번 깨…"]:::src
  p6["간장독 할머니<br/>대화 sq_denna/swap_ok<br/>여기요. 그 독이에요. (다른 독을 내민다)<br/>판정 기만(매력) DC 13 성공"]:::src
  m_cr_done["그 밖의 1곳"]:::src
  s_lost(["실패<br/>할머니가 죽었다. 예순 해 된 간장을 이을 사람이 없다."]):::fail
  p7["호박 평원의 간장독 할머니( denna_mill )<br/> denna_mill  죽음"]:::src
  p8["바르탄 영지의 간장독 할머니( denna )<br/> denna  죽음"]:::src
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p8
  m_cr_done --> s_done
  p1 --> Q
  p1 --> s_ask
  p2 --> s_seek
  p3 --> s_done
  p4 --> s_done
  p5 --> s_done
  p6 --> s_done
  p7 --> s_lost
  p8 --> s_lost
  s_done -. "cr_done" .-> p7
```

## 시작 조건

**`cr_asked`**

- 대화 [sq_denna/ask](../04_Dialogue_Database/sq_denna.md#node-ask) 「제가 가져올게요.」 · `data/dialogues/sq_denna.json:15`

## 단계와 풀이 길

### ask

일지 글: 남서쪽 큰길 옆 부서진 수레에 간장독이 있다. 무겁고, 뛰거나 떨어지면 깨진다.

영어: The crock is by a broken cart next to the main road, southwest of the camp. It's heavy, and it'll break if you jump or fall with it.

조건: 깃발 `cr_asked`

- 대화 [sq_denna/ask](../04_Dialogue_Database/sq_denna.md#node-ask) 「제가 가져올게요.」 → [`cr_asked`](../10_World_State_and_Flags/flags_abc.md#cr_asked) · `data/dialogues/sq_denna.json:15`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### seek

일지 글: 간장은 한 국자만 있으면 된다. 캠프에서 빈 독을 찾아 온다.

영어: One ladle of soy is enough. Find an empty crock somewhere in the camp.

조건: 깃발 `cr_seek`

- 대화 [sq_denna/seek](../04_Dialogue_Database/sq_denna.md#node-seek) 「(캠프에서 빈 독을 찾아본다)」 (조건 [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock])) → [`cr_seek`](../10_World_State_and_Flags/flags_abc.md#cr_seek) · `data/dialogues/sq_denna.json:21`

### done — 완료

일지 글: 간장독의 자리가 찼다.

영어: There's a crock in its place again.

조건: 깃발 `cr_done`

- 대화 [sq_denna/whole](../04_Dialogue_Database/sq_denna.md#node-whole) 「(독을 자리에 내려놓는다)」 (조건 [소지품: soy_crock]) → [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) · `data/dialogues/sq_denna.json:19`
- 대화 [sq_denna/seed](../04_Dialogue_Database/sq_denna.md#node-seed) 「이 독이면 될까요?」 (조건 [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock]) 그리고 [소지품: plain_crock]) → [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) · `data/dialogues/sq_denna.json:22`
- 대화 [sq_denna/mended](../04_Dialogue_Database/sq_denna.md#node-mended) 「(깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었어요.」 (조건 [주문 보유: mending] 그리고 [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock])) → [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) · `data/dialogues/sq_denna.json:23`
- 대화 [sq_denna/swap_ok](../04_Dialogue_Database/sq_denna.md#node-swap_ok) 「여기요. 그 독이에요. (다른 독을 내민다)」 (조건 [소지품: plain_crock] 그리고 꺼짐([소지품: soy_crock]); 기만(매력) DC 13 성공) → [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) · `data/dialogues/sq_denna.json:24`
- 대화 [sq_denna/flee](../04_Dialogue_Database/sq_denna.md#node-flee) 「(독을 두고 도망치듯 나온다)」 (조건 [소지품: plain_crock] 그리고 꺼짐([소지품: soy_crock]); 기만(매력) DC 13 실패) → [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) · `data/dialogues/sq_denna.json:26`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용); 경험치 +60(맵별 배율 적용); 공동체 평판 +2: 순례자들 — 깨뜨린 독을 고쳐다 줬다; 공동체 평판 +2: 순례자들 — 깨뜨린 독을 숨기지 않았다; 공동체 평판 +2: 순례자들 — 할머니의 간장독을 날라 줬다; 아이템 얻음: 무거운 보급 꾸러미 ×1; 아이템 얻음: 보급 꾸러미 ×1; 아이템 얻음: 예순 해 된 간장 한 병 ×1
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### lost — 실패

일지 글: 할머니가 죽었다. 예순 해 된 간장을 이을 사람이 없다.

영어: Grandmother is dead. No one is left to keep the sixty-year-old soy going.

조건: 깃발 `dead_denna`

- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [간장독 할머니](../03_NPC_Database/denna.md)(`denna_mill`) (조건 `act1_refugees_saved` 그리고 `cr_done`; `denna_mill` 죽음) → [`dead_denna`](../10_World_State_and_Flags/flags_def.md#dead_denna) · `data/maps/amber_fields.json:794`
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [간장독 할머니](../03_NPC_Database/denna.md)(`denna`) (`denna` 죽음) → [`dead_denna`](../10_World_State_and_Flags/flags_def.md#dead_denna) · `data/maps/vartan_march.json:538`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| `item:soy_crock` | `cr_seek` |

## 결과가 바꾸는 것

**`cr_asked`** (단계 ask)

- 대화 [sq_denna](../04_Dialogue_Database/sq_denna.md) — 시작 노드 갈림(wait)

**`cr_done`** (단계 done)

- 대화 [sq_denna](../04_Dialogue_Database/sq_denna.md) — 시작 노드 갈림(after_lie)
- 대화 [sq_denna](../04_Dialogue_Database/sq_denna.md) — 시작 노드 갈림(after)
- 대화 [sq_well/down](../04_Dialogue_Database/sq_well.md#node-down) 선택지 1 — 선택지 조건
- 대화 [sq_well/down](../04_Dialogue_Database/sq_well.md#node-down) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_well/fedgreet](../04_Dialogue_Database/sq_well.md#node-fedgreet) 선택지 1 — 선택지 조건
- 대화 [sq_well/fedgreet](../04_Dialogue_Database/sq_well.md#node-fedgreet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [호박 평원](../02_World_and_Maps/amber_fields.md)의 [간장독 할머니](../03_NPC_Database/denna.md)(`denna_mill`) — 인물·적 등장 조건
