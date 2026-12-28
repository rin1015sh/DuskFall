# 별 줍는 사람 (sq_star_picker)

> 별배를 지은 노인이 배 옆구리를 잡고 있던 별쇠 못 다섯 개를 찾는다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Star Picker |
| 영어 설명 | The old man who built the starship is looking for the five star-iron rivets that held her side together. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [별 줍는 노인](../03_NPC_Database/osk.md) |
| 관련 인물 | [별 줍는 노인](../03_NPC_Database/osk.md) |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 끝나는 단계 | `done` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:575` |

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
  Q(["퀘스트 시작<br/>별 줍는 사람"])
  p1["별 줍는 노인<br/>대화 sq_osk/ask<br/>찾으면 가져올게요."]:::src
  s_ask["배가 끌려간 자국을 따라 별쇠 못 다섯 개를 찾는다. 부러졌는…"]
  s_done(["완료<br/>못 다섯 개의 일이 끝났다."]):::done
  p2["별 줍는 노인<br/>대화 sq_osk/truth<br/>넷은 부러졌어요. 하나는… 빠졌고요."]:::src
  p3["별 줍는 노인<br/>대화 sq_osk/proof<br/>하나가 빠졌어요. 하지만 넷이 먼저 부러졌어…<br/>판정 조사(지능) DC 13 성공"]:::src
  p4["별 줍는 노인<br/>대화 sq_osk/lie<br/>다섯 다 부러졌어요. 하늘이 그런 거예요.<br/>판정 기만(매력) DC 12 성공"]:::src
  p5["별 줍는 노인<br/>대화 sq_osk/keep<br/>(못을 도로 쥔다) 이건 내가 가질게요."]:::src
  s_lost(["실패<br/>노인이 죽었다. 못이 부러졌는지 빠졌는지 물을 사람이 없다."]):::fail
  p6["별배 무덤의 별 줍는 노인( osk )<br/> osk  죽음"]:::src
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  p1 --> Q
  p1 --> s_ask
  p2 --> s_done
  p3 --> s_done
  p4 --> s_done
  p5 --> s_done
  p6 --> s_lost
```

## 시작 조건

**`st_asked`**

- 대화 [sq_osk/ask](../04_Dialogue_Database/sq_osk.md#node-ask) 「찾으면 가져올게요.」 · `data/dialogues/sq_osk.json:14`

## 단계와 풀이 길

### ask

일지 글: 배가 끌려간 자국을 따라 별쇠 못 다섯 개를 찾는다. 부러졌는지, 빠졌는지가 중요하다고 한다.

영어: Follow the scar the ship left and find five star-iron rivets. What matters is whether they snapped or pulled out.

조건: 깃발 `st_asked`

- 대화 [sq_osk/ask](../04_Dialogue_Database/sq_osk.md#node-ask) 「찾으면 가져올게요.」 → [`st_asked`](../10_World_State_and_Flags/flags_stuv.md#st_asked) · `data/dialogues/sq_osk.json:14`
- 시뮬레이션에서 켜짐: side, side_fight

### done — 완료

일지 글: 못 다섯 개의 일이 끝났다.

영어: The matter of the five rivets is closed.

조건: 깃발 `st_done`

- 대화 [sq_osk/truth](../04_Dialogue_Database/sq_osk.md#node-truth) 「넷은 부러졌어요. 하나는… 빠졌고요.」 (조건 [소지품: star_rivet*5]) → [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done) · `data/dialogues/sq_osk.json:19`
- 대화 [sq_osk/proof](../04_Dialogue_Database/sq_osk.md#node-proof) 「하나가 빠졌어요. 하지만 넷이 먼저 부러졌어요. 하나로는 못 버텨요.」 (조건 [소지품: star_rivet*5]; 조사(지능) DC 13 성공) → [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done) · `data/dialogues/sq_osk.json:20`
- 대화 [sq_osk/lie](../04_Dialogue_Database/sq_osk.md#node-lie) 「다섯 다 부러졌어요. 하늘이 그런 거예요.」 (조건 [소지품: star_rivet*5]; 기만(매력) DC 12 성공) → [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done) · `data/dialogues/sq_osk.json:21`
- 대화 [sq_osk/keep](../04_Dialogue_Database/sq_osk.md#node-keep) 「(못을 도로 쥔다) 이건 내가 가질게요.」 (조건 [소지품: star_rivet*5]) → [`st_done`](../10_World_State_and_Flags/flags_stuv.md#st_done) · `data/dialogues/sq_osk.json:23`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +400(맵별 배율 적용); 경험치 +500(맵별 배율 적용); 아이템 얻음: 구름 거인 힘의 영약 ×1; 아이템 얻음: 연기 화약 화살 ×3
- 시뮬레이션에서 켜짐: side, side_fight

### lost — 실패

일지 글: 노인이 죽었다. 못이 부러졌는지 빠졌는지 물을 사람이 없다.

영어: The old man is dead. No one is left to ask whether the rivets snapped or pulled out.

조건: 깃발 `dead_osk`

- [별배 무덤](../02_World_and_Maps/starwreck.md)의 [별 줍는 노인](../03_NPC_Database/osk.md)(`osk`) (`osk` 죽음) → [`dead_osk`](../10_World_State_and_Flags/flags_def.md#dead_osk) · `data/maps/starwreck.json:29`

## 결과가 바꾸는 것

**`st_asked`** (단계 ask)

- 대화 [sq_osk](../04_Dialogue_Database/sq_osk.md) — 시작 노드 갈림(wait)

**`st_done`** (단계 done)

- 대화 [sq_osk](../04_Dialogue_Database/sq_osk.md) — 시작 노드 갈림(after_kept)
- 대화 [sq_osk](../04_Dialogue_Database/sq_osk.md) — 시작 노드 갈림(after)
