# 조용한 종 (sq_quiet_bells)

> 귀먹은 종지기가 저녁 종을 맞게 치고 있는지 궁금해한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Quiet Bells |
| 영어 설명 | A deaf bell ringer wants to know whether he's ringing the supper bells right. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [종지기 그렌](../03_NPC_Database/gren.md) |
| 관련 인물 | [종지기 그렌](../03_NPC_Database/gren.md) |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 끝나는 단계 | `done` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/quests.json:577` |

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
  Q(["퀘스트 시작<br/>조용한 종"])
  p1["종지기 그렌<br/>대화 sq_gren/bowl<br/>(종 앞의 물그릇을 가리킨다) 물결로 보면 …<br/>판정 자연(지능) DC 11 성공"]:::src
  p2["종지기 그렌<br/>대화 sq_gren/ask<br/>해 볼게요."]:::src
  s_ask["종 넷을 낮은 소리부터 차례로 친다. 종 앞의 물그릇을 보면 …"]
  s_hint["낮은 종은 물결의 겹이 적다. 겹이 적은 종부터 친다."]
  s_right["저녁 종이 맞게 울렸다. 그렌에게 말한다."]
  p3["종골 물체·장치  supper_bell_d <br/>장치 작동(순서 2.0/4.0번째)"]:::src
  p4["종골 물체·장치  supper_bell_c <br/>장치 작동(순서 4.0/4.0번째)"]:::src
  p5["종골 물체·장치  supper_bell_b <br/>장치 작동(순서 1.0/4.0번째)"]:::src
  p6["종골 물체·장치  supper_bell_a <br/>장치 작동(순서 3.0/4.0번째)"]:::src
  s_done(["완료<br/>종지기는 이제 물결을 보며 종을 친다."]):::done
  p7["종지기 그렌<br/>대화 sq_gren/gift<br/>다들 듣고 있어요."]:::src
  s_lost(["실패<br/>그렌이 죽었다. 저녁 종은 울리지 않는다."]):::fail
  p8["종골의 종지기 그렌( gren )<br/> gren  죽음"]:::src
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  p1 --> Q
  p1 --> s_ask
  p1 --> s_hint
  p2 --> Q
  p2 --> s_ask
  p3 --> s_right
  p4 --> s_right
  p5 --> s_right
  p6 --> s_right
  p7 --> s_done
  p8 --> s_lost
```

## 시작 조건

**`qb_asked`**

- 대화 [sq_gren/bowl](../04_Dialogue_Database/sq_gren.md#node-bowl) 「(종 앞의 물그릇을 가리킨다) 물결로 보면 되겠네요.」 (자연(지능) DC 11 성공) · `data/dialogues/sq_gren.json:13`
- 대화 [sq_gren/ask](../04_Dialogue_Database/sq_gren.md#node-ask) 「해 볼게요.」 · `data/dialogues/sq_gren.json:14`

## 단계와 풀이 길

### ask

일지 글: 종 넷을 낮은 소리부터 차례로 친다. 종 앞의 물그릇을 보면 알 수 있을지도 모른다.

영어: Ring the four bells in order, starting with the lowest. The bowls of water in front of them may help.

조건: 깃발 `qb_asked`

- 대화 [sq_gren/bowl](../04_Dialogue_Database/sq_gren.md#node-bowl) 「(종 앞의 물그릇을 가리킨다) 물결로 보면 되겠네요.」 (자연(지능) DC 11 성공) → [`qb_asked`](../10_World_State_and_Flags/flags_opqr.md#qb_asked) · `data/dialogues/sq_gren.json:13`
- 대화 [sq_gren/ask](../04_Dialogue_Database/sq_gren.md#node-ask) 「해 볼게요.」 → [`qb_asked`](../10_World_State_and_Flags/flags_opqr.md#qb_asked) · `data/dialogues/sq_gren.json:14`
- 시뮬레이션에서 켜짐: side, side_fight

### hint

일지 글: 낮은 종은 물결의 겹이 적다. 겹이 적은 종부터 친다.

영어: A low bell makes fewer rings in the water. Start with the one that makes the fewest.

조건: 깃발 `qb_hint`

- 대화 [sq_gren/bowl](../04_Dialogue_Database/sq_gren.md#node-bowl) 「(종 앞의 물그릇을 가리킨다) 물결로 보면 되겠네요.」 (자연(지능) DC 11 성공) → [`qb_hint`](../10_World_State_and_Flags/flags_opqr.md#qb_hint) · `data/dialogues/sq_gren.json:13`

### right

일지 글: 저녁 종이 맞게 울렸다. 그렌에게 말한다.

영어: The supper bells rang true. Talk to Gren.

조건: 깃발 `qb_right`

- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `supper_bell_d` (장치 작동(순서 2.0/4.0번째)) → [`qb_right`](../10_World_State_and_Flags/flags_opqr.md#qb_right) · `data/maps/drowned_bells.json:187`
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `supper_bell_c` (장치 작동(순서 4.0/4.0번째)) → [`qb_right`](../10_World_State_and_Flags/flags_opqr.md#qb_right) · `data/maps/drowned_bells.json:203`
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `supper_bell_b` (장치 작동(순서 1.0/4.0번째)) → [`qb_right`](../10_World_State_and_Flags/flags_opqr.md#qb_right) · `data/maps/drowned_bells.json:219`
- [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `supper_bell_a` (장치 작동(순서 3.0/4.0번째)) → [`qb_right`](../10_World_State_and_Flags/flags_opqr.md#qb_right) · `data/maps/drowned_bells.json:235`

### done — 완료

일지 글: 종지기는 이제 물결을 보며 종을 친다.

영어: The bell ringer watches the ripples now.

조건: 깃발 `qb_done`

- 대화 [sq_gren/gift](../04_Dialogue_Database/sq_gren.md#node-gift) 「다들 듣고 있어요.」 → [`qb_done`](../10_World_State_and_Flags/flags_opqr.md#qb_done) · `data/dialogues/sq_gren.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +150(맵별 배율 적용); 공동체 평판 +3: 물말뚝 마을 — 저녁 종을 바로잡았다; 금화 +30; 아이템 얻음: 충격 수류탄 ×1

### lost — 실패

일지 글: 그렌이 죽었다. 저녁 종은 울리지 않는다.

영어: Gren is dead. The supper bells don't ring.

조건: 깃발 `dead_gren`

- [종골](../02_World_and_Maps/drowned_bells.md)의 [종지기 그렌](../03_NPC_Database/gren.md)(`gren`) (`gren` 죽음) → [`dead_gren`](../10_World_State_and_Flags/flags_def.md#dead_gren) · `data/maps/drowned_bells.json:21`

## 결과가 바꾸는 것

**`qb_asked`** (단계 ask)

- 대화 [sq_gren](../04_Dialogue_Database/sq_gren.md) — 시작 노드 갈림(wait)

**`qb_right`** (단계 right)

- 대화 [sq_gren](../04_Dialogue_Database/sq_gren.md) — 시작 노드 갈림(done)

**`qb_done`** (단계 done)

- 대화 [sq_gren](../04_Dialogue_Database/sq_gren.md) — 시작 노드 갈림(after)
