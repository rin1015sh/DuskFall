# 팔아 버린 하루 (sq_sold_day)

> 금화 삼백에 하루를 팔았다. 처음 보는 사람들이 우리를 안다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Day We Sold |
| 영어 설명 | We sold a day for three hundred gold. People we've never met know us. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [저울지기 벨로](../03_NPC_Database/vello.md) |
| 관련 인물 | [저울지기 벨로](../03_NPC_Database/vello.md), [보미](../03_NPC_Database/lent_market__sd_bomi.md), [하를](../03_NPC_Database/lent_market__sd_harl.md), [밥집 주인](../03_NPC_Database/lent_market__sd_ama.md) |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 끝나는 단계 | `kaya`, `harl_end`, `guild` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/regions/lent_market_quests.json:8` |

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
  Q(["퀘스트 시작<br/>팔아 버린 하루"])
  p1["저울지기 벨로<br/>대화 lm_vello/sell_sure 1번<br/>(병을 본다)"]:::src
  s_wake["우리 글씨로 된 쪽지가 있었다. '셋이라고 했다. 넷이다.' …"]
  p2["대화 sd_wake/note 1번<br/>(쪽지를 접어 넣는다)"]:::src
  s_bomi["보미의 어머니를 업어다 등 밑에 놓았다. 그 집 문에는 '집에…"]
  p3["보미<br/>대화 sd_bomi/sold<br/>미안. 어제 일이 기억 안 나."]:::src
  s_harl["하를의 문을 뜯고 모래 두 병을 가져갔다."]
  p4["하를<br/>대화 sd_harl/tell<br/>제가 뭘 했는지 말해 주세요."]:::src
  s_vello["조합의 빚을 걷으러 다녔다. 장부에는 세 병이라고 적혀 있다."]
  p5["저울지기 벨로<br/>대화 lm_vello/sd_ledger<br/>어제 제가 뭘 했어요?"]:::src
  s_ama["우르사와 덴도 한 병씩 빼앗겼다. 우리는 분필을 빌려 빈 쪽방…"]
  p6["밥집 주인<br/>대화 sd_ama/tell<br/>(금화 한 닢을 준다)<br/>판정 금화 1 지불"]:::src
  s_bottle["숨겨 둔 모래병을 찾았다. 카야의 것이라고 적혀 있다. 하를도…"]
  p7["대화 sd_wall/found 1번<br/>(병을 챙긴다)"]:::src
  s_kaya(["완료<br/>병을 보미에게 주었다. 카야가 하루 동안 깨어 있다."]):::done
  p8["보미<br/>대화 sd_bomi/give<br/>(병을 준다)"]:::src
  s_harl_end(["완료<br/>병을 하를에게 주었다. 카야는 아직 서 있다."]):::done
  p9["하를<br/>대화 sd_harl/kaya<br/>(카야의 모래병을 준다)"]:::src
  s_guild(["완료<br/>병을 조합에 넘기고 금화 백을 받았다."]):::done
  p10["저울지기 벨로<br/>대화 lm_vello/sd_turnin<br/>(카야의 모래병을 올려놓는다)"]:::src
  Q -. "sd_sold" .-> p2
  Q -. "sd_sold" .-> p4
  Q -. "sd_sold" .-> p5
  Q -. "sd_sold" .-> p6
  Q -. "sd_sold" .-> p7
  Q -. "sd_sold" .-> p9
  Q -.-> p3
  Q -.-> p8
  p1 --> Q
  p10 --> s_guild
  p2 --> s_wake
  p3 --> s_bomi
  p4 --> s_harl
  p5 --> s_vello
  p6 --> s_ama
  p7 --> s_bottle
  p8 --> s_kaya
  p9 --> s_harl_end
  s_ama -. "sd_c_ama" .-> p7
  s_bottle -. "sd_bottle" .-> p10
  s_bottle -. "sd_bottle" .-> p9
  s_harl -. "sd_c_harl" .-> p7
  s_vello -. "sd_c_vello" .-> p7
```

## 시작 조건

**`sd_sold`**

- 대화 [lm_vello/sell_sure](../04_Dialogue_Database/lm_vello.md#node-sell_sure) 선택지 1 「(병을 본다)」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`sd_sold`)) · `data/dialogues/lm_vello.json:15`

## 단계와 풀이 길

### wake

일지 글: 우리 글씨로 된 쪽지가 있었다. '셋이라고 했다. 넷이다.' 장마당 사람들이 어제의 우리를 보았을 것이다.

영어: There was a note in our own hand: 'I told them three. It's four.' People in the square must have seen us yesterday.

조건: 깃발 `sd_note`

- 대화 [sd_wake/note](../04_Dialogue_Database/sd_wake.md#node-note) 선택지 1 「(쪽지를 접어 넣는다)」 → [`sd_note`](../10_World_State_and_Flags/flags_stuv.md#sd_note) · `data/dialogues/sd_wake.json:72`

### bomi

일지 글: 보미의 어머니를 업어다 등 밑에 놓았다. 그 집 문에는 '집에 없음'이라고 적었다.

영어: We carried Bomi's mother to the lamp, and wrote 'not home' on her door.

조건: 깃발 `sd_c_bomi`

- 대화 [sd_bomi/sold](../04_Dialogue_Database/sd_bomi.md#node-sold) 「미안. 어제 일이 기억 안 나.」 → [`sd_c_bomi`](../10_World_State_and_Flags/flags_stuv.md#sd_c_bomi) · `data/dialogues/sd_bomi.json:62`

### harl

일지 글: 하를의 문을 뜯고 모래 두 병을 가져갔다.

영어: We broke down Harl's door and took two bottles of sand.

조건: 깃발 `sd_c_harl`

- 대화 [sd_harl/tell](../04_Dialogue_Database/sd_harl.md#node-tell) 「제가 뭘 했는지 말해 주세요.」 → [`sd_c_harl`](../10_World_State_and_Flags/flags_stuv.md#sd_c_harl) · `data/dialogues/sd_harl.json:50`

### vello

일지 글: 조합의 빚을 걷으러 다녔다. 장부에는 세 병이라고 적혀 있다.

영어: We were collecting debts for the Guild. The ledger says three bottles.

조건: 깃발 `sd_c_vello`

- 대화 [lm_vello/sd_ledger](../04_Dialogue_Database/lm_vello.md#node-sd_ledger) 「어제 제가 뭘 했어요?」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 `sd_sold`) → [`sd_c_vello`](../10_World_State_and_Flags/flags_stuv.md#sd_c_vello) · `data/dialogues/lm_vello.json:16`

### ama

일지 글: 우르사와 덴도 한 병씩 빼앗겼다. 우리는 분필을 빌려 빈 쪽방 쪽으로 갔다.

영어: Ursa and Den lost a bottle each. We borrowed some chalk and went off toward the empty room.

조건: 깃발 `sd_c_ama`

- 대화 [sd_ama/tell](../04_Dialogue_Database/sd_ama.md#node-tell) 「(금화 한 닢을 준다)」 (금화 1 지불) → [`sd_c_ama`](../10_World_State_and_Flags/flags_stuv.md#sd_c_ama) · `data/dialogues/sd_ama.json:58`

### bottle

일지 글: 숨겨 둔 모래병을 찾았다. 카야의 것이라고 적혀 있다. 하를도 두 병을 잃었고, 조합은 한 병이 빈다.

영어: We found the bottle we'd hidden. The label says it's Kaya's. Harl is out two, though, and the Guild is one short.

조건: 깃발 `sd_bottle`

- 대화 [sd_wall/found](../04_Dialogue_Database/sd_wall.md#node-found) 선택지 1 「(병을 챙긴다)」 (조건 `sd_c_vello` 그리고 `sd_c_harl` 그리고 `sd_c_ama`) → [`sd_bottle`](../10_World_State_and_Flags/flags_stuv.md#sd_bottle) · `data/dialogues/sd_wall.json:108`

### kaya — 완료

일지 글: 병을 보미에게 주었다. 카야가 하루 동안 깨어 있다.

영어: We gave Bomi the bottle. Kaya is awake, for a day.

조건: 깃발 `sd_given_kaya`

- 대화 [sd_bomi/give](../04_Dialogue_Database/sd_bomi.md#node-give) 「(병을 준다)」 → [`sd_given_kaya`](../10_World_State_and_Flags/flags_stuv.md#sd_given_kaya) · `data/dialogues/sd_bomi.json:111`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용)

### harl_end — 완료

일지 글: 병을 하를에게 주었다. 카야는 아직 서 있다.

영어: We gave Harl the bottle. Kaya is still standing there.

조건: 깃발 `sd_given_harl`

- 대화 [sd_harl/kaya](../04_Dialogue_Database/sd_harl.md#node-kaya) 「(카야의 모래병을 준다)」 (조건 `sd_bottle` 그리고 꺼짐(`sd_done`)) → [`sd_given_harl`](../10_World_State_and_Flags/flags_stuv.md#sd_given_harl) · `data/dialogues/sd_harl.json:162`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용)

### guild — 완료

일지 글: 병을 조합에 넘기고 금화 백을 받았다.

영어: We turned the bottle in to the Guild for a hundred gold.

조건: 깃발 `sd_given_guild`

- 대화 [lm_vello/sd_turnin](../04_Dialogue_Database/lm_vello.md#node-sd_turnin) 「(카야의 모래병을 올려놓는다)」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 `sd_bottle` 그리고 꺼짐(`sd_done`)) → [`sd_given_guild`](../10_World_State_and_Flags/flags_stuv.md#sd_given_guild) · `data/dialogues/lm_vello.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +100

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | `sd_c_vello`, `sd_given_guild`, `sd_sold` |
| [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | `sd_c_vello`, `sd_given_guild`, `sd_sold` |
| [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) | `sd_c_vello`, `sd_given_guild`, `sd_sold` |
| [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done) | `sd_bottle`, `sd_given_guild`, `sd_given_harl` |

## 결과가 바꾸는 것

**`sd_c_bomi`** (단계 bomi)

- 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(wait)

**`sd_c_harl`** (단계 harl)

- 대화 [sd_harl](../04_Dialogue_Database/sd_harl.md) — 시작 노드 갈림(after)
- 대화 [sd_wall/wall](../04_Dialogue_Database/sd_wall.md#node-wall) 선택지 1 — 선택지 조건

**`sd_c_vello`** (단계 vello)

- 대화 [sd_wall/wall](../04_Dialogue_Database/sd_wall.md#node-wall) 선택지 1 — 선택지 조건

**`sd_c_ama`** (단계 ama)

- 대화 [sd_ama](../04_Dialogue_Database/sd_ama.md) — 시작 노드 갈림(after)
- 대화 [sd_wall/wall](../04_Dialogue_Database/sd_wall.md#node-wall) 선택지 1 — 선택지 조건

**`sd_bottle`** (단계 bottle)

- 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건
- 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(bottle)
- 대화 [sd_harl/after](../04_Dialogue_Database/sd_harl.md#node-after) 선택지 2 — 선택지 조건
- 대화 [sd_wall](../04_Dialogue_Database/sd_wall.md) — 자리 대화 조건(꺼져 있어야 함)

**`sd_given_kaya`** (단계 kaya)

- 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(happy)
- [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sd_kaya_still` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sd_kaya` — 굳은 사람·장면 인물 등장 조건

**`sd_given_harl`** (단계 harl_end)

- 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(cold)
- 대화 [sd_harl](../04_Dialogue_Database/sd_harl.md) — 시작 노드 갈림(done)

**`sd_given_guild`** (단계 guild)

- 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(cold)
