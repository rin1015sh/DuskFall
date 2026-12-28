# 받지 못한 품삯 (sq_wages)

> 하루장터의 일꾼 둔칸이 하루치 품삯을 받지 못했다. 이곳의 품삯은 하루다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Unpaid Wages |
| 영어 설명 | Duncan, a laborer at Lent Market, was never paid for a day's work. Here, wages are paid in days. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [느린 일꾼](../03_NPC_Database/duncan.md) |
| 관련 인물 | [느린 일꾼](../03_NPC_Database/duncan.md), [감독 바스코](../03_NPC_Database/lent_market__vasco.md) |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 끝나는 단계 | `done` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:565` |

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
  Q(["퀘스트 시작<br/>받지 못한 품삯"])
  p1["느린 일꾼<br/>대화 sq_duncan/what<br/>하루치라뇨?"]:::src
  p2["느린 일꾼<br/>대화 sq_duncan/who<br/>누가 안 줬어요?"]:::src
  s_ask["둔칸은 감독 바스코가 하루치를 주지 않았다고 한다. 장부에는 …"]
  s_won["둔칸의 이름이 적힌 하루를 받아 냈다."]
  p3["감독 바스코<br/>대화 sq_vasco/give<br/>두 명이요? 열이 되면 조합이 물어볼 텐데요…<br/>판정 설득(매력) DC 14 성공"]:::src
  p4["감독 바스코<br/>대화 sq_vasco/all<br/>둔칸의 하루. 그리고 그동안 빼돌린 것도 전…"]:::src
  p5["감독 바스코<br/>대화 sq_vasco/bribe<br/>하루하고, 입 다무는 값으로 금화 마흔."]:::src
  s_done(["완료<br/>둔칸이 하루를 되찾았다. 이제 칼레단의 형 코빈에게 가겠다고 …"]):::done
  p6["느린 일꾼<br/>대화 sq_duncan/paid<br/>(모래병을 건넨다) 당신 하루예요."]:::src
  p7["느린 일꾼<br/>대화 sq_duncan/morning<br/>(봉한 상자를 건넨다) 당신 하루가 이 안에…"]:::src
  p8["느린 일꾼<br/>대화 sq_duncan/freed"]:::src
  s_lost(["실패<br/>둔칸이 죽었다. 그의 하루는 끝내 돌려주지 못했다."]):::fail
  p9["하루장터의 느린 일꾼( duncan )<br/> duncan  죽음"]:::src
  Q -. "dn_asked" .-> p3
  Q -. "dn_asked" .-> p4
  Q -. "dn_asked" .-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  p1 --> Q
  p1 --> s_ask
  p2 --> Q
  p2 --> s_ask
  p3 --> s_won
  p4 --> s_won
  p5 --> s_won
  p6 --> s_done
  p7 --> s_done
  p8 --> s_done
  p9 --> s_lost
```

## 시작 조건

**`dn_asked`**

- 대화 [sq_duncan/what](../04_Dialogue_Database/sq_duncan.md#node-what) 「하루치라뇨?」 · `data/dialogues/sq_duncan.json:11`
- 대화 [sq_duncan/who](../04_Dialogue_Database/sq_duncan.md#node-who) 「누가 안 줬어요?」 · `data/dialogues/sq_duncan.json:12`

## 단계와 풀이 길

### ask

일지 글: 둔칸은 감독 바스코가 하루치를 주지 않았다고 한다. 장부에는 준 것으로 되어 있다.

영어: Duncan says Vasco the foreman never paid him. The ledger says he did.

조건: 깃발 `dn_asked`

- 대화 [sq_duncan/what](../04_Dialogue_Database/sq_duncan.md#node-what) 「하루치라뇨?」 → [`dn_asked`](../10_World_State_and_Flags/flags_def.md#dn_asked) · `data/dialogues/sq_duncan.json:11`
- 대화 [sq_duncan/who](../04_Dialogue_Database/sq_duncan.md#node-who) 「누가 안 줬어요?」 → [`dn_asked`](../10_World_State_and_Flags/flags_def.md#dn_asked) · `data/dialogues/sq_duncan.json:12`

### won

일지 글: 둔칸의 이름이 적힌 하루를 받아 냈다.

영어: Got back the day with Duncan's name on it.

조건: 깃발 `dn_won`

- 대화 [sq_vasco/give](../04_Dialogue_Database/sq_vasco.md#node-give) 「두 명이요? 열이 되면 조합이 물어볼 텐데요.」 (조건 `dn_asked`; 설득(매력) DC 14 성공) → [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won) · `data/dialogues/sq_vasco.json:13`
- 대화 [sq_vasco/all](../04_Dialogue_Database/sq_vasco.md#node-all) 「둔칸의 하루. 그리고 그동안 빼돌린 것도 전부.」 (조건 `dn_asked` 그리고 [소지품: foreman_ledger]) → [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won) · `data/dialogues/sq_vasco.json:15`
- 대화 [sq_vasco/bribe](../04_Dialogue_Database/sq_vasco.md#node-bribe) 「하루하고, 입 다무는 값으로 금화 마흔.」 (조건 `dn_asked` 그리고 [소지품: foreman_ledger]) → [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won) · `data/dialogues/sq_vasco.json:16`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +40(맵별 배율 적용); 경험치 +80(맵별 배율 적용); 공동체 평판 +4: lent_market — 빼돌린 하루를 돌려받아 줌; 금화 +40; 아이템 얻음: 이름이 적힌 하루 ×1

### done — 완료

일지 글: 둔칸이 하루를 되찾았다. 이제 칼레단의 형 코빈에게 가겠다고 한다.

영어: Duncan has his day back. Now he wants to go to his brother Corbin in Calledan.

조건: 깃발 `dn_done`

- 대화 [sq_duncan/paid](../04_Dialogue_Database/sq_duncan.md#node-paid) 「(모래병을 건넨다) 당신 하루예요.」 (조건 [소지품: wage_day]) → [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done) · `data/dialogues/sq_duncan.json:16`
- 대화 [sq_duncan/morning](../04_Dialogue_Database/sq_duncan.md#node-morning) 「(봉한 상자를 건넨다) 당신 하루가 이 안에 섞여 있어요.」 (조건 [소지품: sealed_box] 그리고 `rw_choice`) → [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done) · `data/dialogues/sq_duncan.json:17`
- 대화 [sq_duncan/freed](../04_Dialogue_Database/sq_duncan.md#node-freed) → [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done) · `data/dialogues/sq_duncan.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +100(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### lost — 실패

일지 글: 둔칸이 죽었다. 그의 하루는 끝내 돌려주지 못했다.

영어: Duncan is dead. He never got his day back.

조건: 깃발 `dead_duncan`

- [하루장터](../02_World_and_Maps/lent_market.md)의 [느린 일꾼](../03_NPC_Database/duncan.md)(`duncan`) (`duncan` 죽음) → [`dead_duncan`](../10_World_State_and_Flags/flags_def.md#dead_duncan) · `data/maps/lent_market.json:189`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | `dn_won` |
| [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | `dn_won` |
| [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) | `dn_won` |

## 결과가 바꾸는 것

**`dn_asked`** (단계 ask)

- 대화 [sq_odette/ask](../04_Dialogue_Database/sq_odette.md#node-ask) 선택지 3 — 선택지 조건
- 대화 [sq_vasco/greet](../04_Dialogue_Database/sq_vasco.md#node-greet) 선택지 1 — 선택지 조건

**`dn_won`** (단계 won)

- 대화 [sq_vasco](../04_Dialogue_Database/sq_vasco.md) — 시작 노드 갈림(won)
- 대화 [sq_vasco/greet](../04_Dialogue_Database/sq_vasco.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_vasco/dun](../04_Dialogue_Database/sq_vasco.md#node-dun) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_vasco/name](../04_Dialogue_Database/sq_vasco.md#node-name) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_vasco/deny](../04_Dialogue_Database/sq_vasco.md#node-deny) 선택지 1 — 선택지 조건(꺼져 있어야 함)

**`dn_done`** (단계 done)

- 대화 [sq_corbin/duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) 선택지 1 — 선택지 조건
- 대화 [sq_corbin/duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_corbin/duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [sq_duncan](../04_Dialogue_Database/sq_duncan.md) — 시작 노드 갈림(done)
