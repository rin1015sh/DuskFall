# 고양이 회의 (sq_cat_council)

> 하루장터의 그릇 가게에서 고양이 일곱 마리가 하루아침에 사라졌다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Cats' Council |
| 영어 설명 | Seven cats vanished overnight from a pottery stall in Lent Market. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [그릇 장수 밀라](../03_NPC_Database/mila.md), [후추](../03_NPC_Database/lent_market__cat_pepper.md) |
| 관련 인물 | [그릇 장수 밀라](../03_NPC_Database/mila.md), [후추](../03_NPC_Database/lent_market__cat_pepper.md), [버터](../03_NPC_Database/lent_market__cat_butter.md), [잠꾸러기](../03_NPC_Database/lent_market__cat_dozy.md), [할멈](../03_NPC_Database/lent_market__cat_granny.md), [반장갑](../03_NPC_Database/lent_market__cat_mittens.md), [세모](../03_NPC_Database/lent_market__cat_patch.md), [까망이](../03_NPC_Database/lent_market__cat_soot.md) |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 끝나는 단계 | `done` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:573` |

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
  Q(["퀘스트 시작<br/>고양이 회의"])
  p1["그릇 장수 밀라<br/>대화 sq_mila/ask<br/>찾아볼게요."]:::src
  p2["후추<br/>대화 sq_pepper/talk<br/>네가 대장이야?"]:::src
  p3["후추<br/>대화 sq_pepper/circle<br/>(고양이처럼 둥글게 앉는다)"]:::src
  s_ask["까망이, 버터, 반장갑, 세모, 잠꾸러기, 할멈을 찾는다. 대…"]
  s_roof["고양이들은 지붕 위의 후추를 대장으로 여긴다."]
  p4["버터<br/>대화 sq_cat_butter/boss<br/>누가 그랬는데?"]:::src
  p5["버터<br/>대화 sq_cat_butter/fish<br/>(물고기를 하나 내민다)"]:::src
  p6["잠꾸러기<br/>대화 sq_cat_dozy/boss<br/>누가 그랬는데?"]:::src
  p7["잠꾸러기<br/>대화 sq_cat_dozy/fish<br/>(물고기를 하나 내민다)"]:::src
  m_ct_roof["그 밖의 8곳"]:::src
  s_truth["밀라가 고양이들의 낮잠을 체질꾼에게 팔았다. 밀라와 이야기한다…"]
  s_done(["완료<br/>고양이들의 일이 정리되었다."]):::done
  p8["그릇 장수 밀라<br/>대화 sq_mila/buy<br/>되사 와요. 돈은 내가 보탤게요.<br/>판정 금화 35 지불"]:::src
  p9["그릇 장수 밀라<br/>대화 sq_mila/void<br/>체질꾼이 고양이한테서 산 거면, 계약서는 누…<br/>판정 역사(지능) DC 14 성공"]:::src
  p10["그릇 장수 밀라<br/>대화 sq_mila/sorry<br/>고양이들한테 직접 사과해요."]:::src
  p11["그릇 장수 밀라<br/>대화 sq_mila/cruel<br/>앞으로도 필요하면 조금씩 팔아요. 들키지만 …"]:::src
  s_lost(["실패<br/>밀라가 죽었다. 고양이들은 그릇 가게로 돌아오지 않는다."]):::fail
  p12["하루장터의 그릇 장수 밀라( mila )<br/> mila  죽음"]:::src
  Q -. "ct_truth" .-> p10
  Q -. "ct_truth" .-> p11
  Q -. "ct_truth" .-> p8
  Q -. "ct_truth" .-> p9
  Q -.-> p12
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  m_ct_roof --> s_roof
  p1 --> Q
  p1 --> s_ask
  p10 --> s_done
  p11 --> s_done
  p12 --> s_lost
  p2 --> Q
  p2 --> s_truth
  p3 --> Q
  p3 --> s_truth
  p4 --> s_roof
  p5 --> s_roof
  p6 --> s_roof
  p7 --> s_roof
  p8 --> s_done
  p9 --> s_done
```

## 시작 조건

**`ct_asked`**

- 대화 [sq_mila/ask](../04_Dialogue_Database/sq_mila.md#node-ask) 「찾아볼게요.」 · `data/dialogues/sq_mila.json:14`

**`ct_truth`**

- 대화 [sq_pepper/talk](../04_Dialogue_Database/sq_pepper.md#node-talk) 「네가 대장이야?」 (조건 ([주문 보유: speak_with_animals] 또는 `animals`)) · `data/dialogues/sq_pepper.json:11`
- 대화 [sq_pepper/circle](../04_Dialogue_Database/sq_pepper.md#node-circle) 「(고양이처럼 둥글게 앉는다)」 (조건 `ct_soot` 그리고 `ct_butter` 그리고 `ct_mittens` 그리고 `ct_patch` 그리고 `ct_dozy` 그리고 `ct_granny`) · `data/dialogues/sq_pepper.json:12`

## 단계와 풀이 길

### ask

일지 글: 까망이, 버터, 반장갑, 세모, 잠꾸러기, 할멈을 찾는다. 대장 후추는 높은 데를 좋아한다. 물고기면 다들 넘어온다고 한다.

영어: Find Soot, Butter, Mittens, Patch, Dozy, and Granny. Pepper, the leader, likes high places. They'll do anything for a fish.

조건: 깃발 `ct_asked`

- 대화 [sq_mila/ask](../04_Dialogue_Database/sq_mila.md#node-ask) 「찾아볼게요.」 → [`ct_asked`](../10_World_State_and_Flags/flags_abc.md#ct_asked) · `data/dialogues/sq_mila.json:14`
- 시뮬레이션에서 켜짐: side, side_fight

### roof

일지 글: 고양이들은 지붕 위의 후추를 대장으로 여긴다.

영어: The cats look up to Pepper, who lives on the roof.

조건: 깃발 `ct_roof`

- 대화 [sq_cat_butter/boss](../04_Dialogue_Database/sq_cat_butter.md#node-boss) 「누가 그랬는데?」 (조건 ([주문 보유: speak_with_animals] 또는 `animals`)) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_butter.json:12`
- 대화 [sq_cat_butter/fish](../04_Dialogue_Database/sq_cat_butter.md#node-fish) 「(물고기를 하나 내민다)」 (조건 [소지품: fish]) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_butter.json:13`
- 대화 [sq_cat_dozy/boss](../04_Dialogue_Database/sq_cat_dozy.md#node-boss) 「누가 그랬는데?」 (조건 ([주문 보유: speak_with_animals] 또는 `animals`)) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_dozy.json:12`
- 대화 [sq_cat_dozy/fish](../04_Dialogue_Database/sq_cat_dozy.md#node-fish) 「(물고기를 하나 내민다)」 (조건 [소지품: fish]) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_dozy.json:13`
- 대화 [sq_cat_granny/boss](../04_Dialogue_Database/sq_cat_granny.md#node-boss) 「누가 그랬는데?」 (조건 ([주문 보유: speak_with_animals] 또는 `animals`)) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_granny.json:12`
- 대화 [sq_cat_granny/fish](../04_Dialogue_Database/sq_cat_granny.md#node-fish) 「(물고기를 하나 내민다)」 (조건 [소지품: fish]) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_granny.json:13`
- 대화 [sq_cat_mittens/boss](../04_Dialogue_Database/sq_cat_mittens.md#node-boss) 「누가 그랬는데?」 (조건 ([주문 보유: speak_with_animals] 또는 `animals`)) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_mittens.json:12`
- 대화 [sq_cat_mittens/fish](../04_Dialogue_Database/sq_cat_mittens.md#node-fish) 「(물고기를 하나 내민다)」 (조건 [소지품: fish]) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_mittens.json:13`
- 대화 [sq_cat_patch/boss](../04_Dialogue_Database/sq_cat_patch.md#node-boss) 「누가 그랬는데?」 (조건 ([주문 보유: speak_with_animals] 또는 `animals`)) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_patch.json:12`
- 대화 [sq_cat_patch/fish](../04_Dialogue_Database/sq_cat_patch.md#node-fish) 「(물고기를 하나 내민다)」 (조건 [소지품: fish]) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_patch.json:13`
- 대화 [sq_cat_soot/boss](../04_Dialogue_Database/sq_cat_soot.md#node-boss) 「누가 그랬는데?」 (조건 ([주문 보유: speak_with_animals] 또는 `animals`)) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_soot.json:12`
- 대화 [sq_cat_soot/fish](../04_Dialogue_Database/sq_cat_soot.md#node-fish) 「(물고기를 하나 내민다)」 (조건 [소지품: fish]) → [`ct_roof`](../10_World_State_and_Flags/flags_abc.md#ct_roof) · `data/dialogues/sq_cat_soot.json:13`

### truth

일지 글: 밀라가 고양이들의 낮잠을 체질꾼에게 팔았다. 밀라와 이야기한다.

영어: Mila sold the cats' naps to the sifters. Talk to Mila.

조건: 깃발 `ct_truth`

- 대화 [sq_pepper/talk](../04_Dialogue_Database/sq_pepper.md#node-talk) 「네가 대장이야?」 (조건 ([주문 보유: speak_with_animals] 또는 `animals`)) → [`ct_truth`](../10_World_State_and_Flags/flags_abc.md#ct_truth) · `data/dialogues/sq_pepper.json:11`
- 대화 [sq_pepper/circle](../04_Dialogue_Database/sq_pepper.md#node-circle) 「(고양이처럼 둥글게 앉는다)」 (조건 `ct_soot` 그리고 `ct_butter` 그리고 `ct_mittens` 그리고 `ct_patch` 그리고 `ct_dozy` 그리고 `ct_granny`) → [`ct_truth`](../10_World_State_and_Flags/flags_abc.md#ct_truth) · `data/dialogues/sq_pepper.json:12`
- 시뮬레이션에서 켜짐: side, side_fight

### done — 완료

일지 글: 고양이들의 일이 정리되었다.

영어: The matter of the cats is settled.

조건: 깃발 `ct_done`

- 대화 [sq_mila/buy](../04_Dialogue_Database/sq_mila.md#node-buy) 「되사 와요. 돈은 내가 보탤게요.」 (조건 `ct_truth`; 금화 35 지불) → [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done) · `data/dialogues/sq_mila.json:17`
- 대화 [sq_mila/void](../04_Dialogue_Database/sq_mila.md#node-void) 「체질꾼이 고양이한테서 산 거면, 계약서는 누가 썼죠?」 (조건 `ct_truth`; 역사(지능) DC 14 성공) → [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done) · `data/dialogues/sq_mila.json:18`
- 대화 [sq_mila/sorry](../04_Dialogue_Database/sq_mila.md#node-sorry) 「고양이들한테 직접 사과해요.」 (조건 `ct_truth`) → [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done) · `data/dialogues/sq_mila.json:20`
- 대화 [sq_mila/cruel](../04_Dialogue_Database/sq_mila.md#node-cruel) 「앞으로도 필요하면 조금씩 팔아요. 들키지만 말고.」 (조건 `ct_truth`) → [`ct_done`](../10_World_State_and_Flags/flags_abc.md#ct_done) · `data/dialogues/sq_mila.json:21`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 경험치 +250(맵별 배율 적용); 경험치 +300(맵별 배율 적용); 공동체 평판 -1: 하루장터 — 체질꾼에게서 고양이 낮잠을 되샀다; 금화 +20; 아이템 얻음: 삶은 눈자루 ×1; 아이템 얻음: 정신 저항의 영약 ×1
- 시뮬레이션에서 켜짐: side, side_fight

### lost — 실패

일지 글: 밀라가 죽었다. 고양이들은 그릇 가게로 돌아오지 않는다.

영어: Mila is dead. The cats won't come back to the pottery stall.

조건: 깃발 `dead_mila`

- [하루장터](../02_World_and_Maps/lent_market.md)의 [그릇 장수 밀라](../03_NPC_Database/mila.md)(`mila`) (`mila` 죽음) → [`dead_mila`](../10_World_State_and_Flags/flags_def.md#dead_mila) · `data/maps/lent_market.json:33`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`ct_cruel`](../10_World_State_and_Flags/flags_abc.md#ct_cruel) | `ct_roof` |

## 결과가 바꾸는 것

**`ct_asked`** (단계 ask)

- 대화 [sq_mila](../04_Dialogue_Database/sq_mila.md) — 시작 노드 갈림(wait)

**`ct_truth`** (단계 truth)

- 대화 [sq_mila](../04_Dialogue_Database/sq_mila.md) — 시작 노드 갈림(wait)
- 대화 [sq_mila/wait](../04_Dialogue_Database/sq_mila.md#node-wait) 선택지 1 — 선택지 조건

**`ct_done`** (단계 done)

- 대화 [sq_mila](../04_Dialogue_Database/sq_mila.md) — 시작 노드 갈림(after)
- 대화 [sq_pepper](../04_Dialogue_Database/sq_pepper.md) — 시작 노드 갈림(sleep)
