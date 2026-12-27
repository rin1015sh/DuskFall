# 다수결 (sq_three_mouths)

> 둘째 단의 괴물은 머리가 셋이고, 무엇이든 다수결로 정한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Majority Rule |
| 영어 설명 | The creature on the second step has three heads and settles everything by a vote. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [측량사 위다](../03_NPC_Database/gs_wida.md), [세 입](../03_NPC_Database/gs_three.md) |
| 관련 인물 | [측량사 위다](../03_NPC_Database/gs_wida.md), [세 입](../03_NPC_Database/gs_three.md) |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 끝나는 단계 | `voted`, `dead` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/giant_stair_quests.json:6` |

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
  Q(["퀘스트 시작<br/>다수결"])
  p1["측량사 위다<br/>대화 gs_wida/rope<br/>꼭대기로 가는 다른 길은 없어요?"]:::src
  p2["세 입<br/>대화 gs_chimera/greet"]:::src
  s_rope["위다의 측량 줄을 세 입이 둥지로 물고 갔다."]
  s_met["세 머리 가운데 둘을 내 편으로 만들면 된다."]
  s_voted(["완료<br/>표결이 끝났다. 둥지를 지나도 된다."]):::done
  p3["세 입<br/>대화 gs_chimera/pass<br/>그럼 표결합시다."]:::src
  n_dead_gs_three{{"dead_gs_three 꺼져 있음"}}
  s_dead(["완료<br/>세 입이 죽었다. 둥지가 조용하다."]):::done
  p4["거인의 돌계단의 세 입( three_mouths )<br/> three_mouths  죽음"]:::src
  Q -.-> p3
  Q -.-> p4
  n_dead_gs_three --> s_voted
  p1 --> Q
  p1 --> s_rope
  p2 --> Q
  p2 --> s_met
  p3 --> s_voted
  p4 --> s_dead
```

## 시작 조건

**`gs_rope_asked`**

- 대화 [gs_wida/rope](../04_Dialogue_Database/gs_wida.md#node-rope) 「꼭대기로 가는 다른 길은 없어요?」 (조건 꺼짐(`gs_rope`) 그리고 꺼짐(`gs_rope_asked`)) · `data/dialogues/gs_wida.json:16`

**`gs_three_met`**

- 대화 [gs_chimera/greet](../04_Dialogue_Database/gs_chimera.md#node-greet) · `data/dialogues/gs_chimera.json:10`

## 단계와 풀이 길

### rope

일지 글: 위다의 측량 줄을 세 입이 둥지로 물고 갔다.

영어: Threemouth carried Wida's measuring line off to its nest.

조건: 깃발 `gs_rope_asked`

- 대화 [gs_wida/rope](../04_Dialogue_Database/gs_wida.md#node-rope) 「꼭대기로 가는 다른 길은 없어요?」 (조건 꺼짐(`gs_rope`) 그리고 꺼짐(`gs_rope_asked`)) → [`gs_rope_asked`](../10_World_State_and_Flags/flags_ghij.md#gs_rope_asked) · `data/dialogues/gs_wida.json:16`
- 시뮬레이션에서 켜짐: side, side_fight

### met

일지 글: 세 머리 가운데 둘을 내 편으로 만들면 된다.

영어: Win over two heads out of three.

조건: 깃발 `gs_three_met`

- 대화 [gs_chimera/greet](../04_Dialogue_Database/gs_chimera.md#node-greet) → [`gs_three_met`](../10_World_State_and_Flags/flags_ghij.md#gs_three_met) · `data/dialogues/gs_chimera.json:10`
- 시뮬레이션에서 켜짐: side, side_fight

### voted — 완료

일지 글: 표결이 끝났다. 둥지를 지나도 된다.

영어: The vote is in. You may pass through the nest.

조건: (깃발 `gs_nest_ok` 그리고 아님 깃발 `dead_gs_three`)

- 대화 [gs_chimera/pass](../04_Dialogue_Database/gs_chimera.md#node-pass) 「그럼 표결합시다.」 (조건 `gs_vote_lion` 그리고 `gs_vote_goat`) → [`gs_nest_ok`](../10_World_State_and_Flags/flags_ghij.md#gs_nest_ok) · `data/dialogues/gs_chimera.json:22`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side
- `dead_gs_three`이(가) 꺼져 있어야 한다

### dead — 완료

일지 글: 세 입이 죽었다. 둥지가 조용하다.

영어: Threemouth is dead. The nest is quiet.

조건: 깃발 `dead_gs_three`

- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [세 입](../03_NPC_Database/gs_three.md)(`three_mouths`) (조건 꺼짐(`dead_gs_three`); `three_mouths` 죽음) → [`dead_gs_three`](../10_World_State_and_Flags/flags_def.md#dead_gs_three) · `data/maps/giant_stair.json:120`
- 시뮬레이션에서 켜짐: side_fight

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_gs_three`](../10_World_State_and_Flags/flags_def.md#dead_gs_three) | `gs_nest_ok`, `gs_three_met` |
| [`dead_gs_wida`](../10_World_State_and_Flags/flags_def.md#dead_gs_wida) | `gs_rope_asked` |
| [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) | `gs_rope_asked` |

## 결과가 바꾸는 것

**`gs_rope_asked`** (단계 rope)

- 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)

**`gs_three_met`** (단계 met)

- 대화 [gs_chimera](../04_Dialogue_Database/gs_chimera.md) — 시작 노드 갈림(again)

**`gs_nest_ok`** (단계 voted)

- 대화 [gs_chimera](../04_Dialogue_Database/gs_chimera.md) — 시작 노드 갈림(ok)
- 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건
- 에필로그 `byroads/gs_vote` — 에필로그 장면

**`dead_gs_three`** (단계 voted)

- 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [세 입](../03_NPC_Database/gs_three.md)(`three_mouths`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/gs_vote` — 에필로그 장면(꺼져 있어야 함)

**`dead_gs_three`** (단계 dead)

- 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1 — 선택지 조건
- [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [세 입](../03_NPC_Database/gs_three.md)(`three_mouths`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/gs_vote` — 에필로그 장면(꺼져 있어야 함)
