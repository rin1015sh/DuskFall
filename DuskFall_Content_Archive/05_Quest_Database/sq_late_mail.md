# 늦은 편지 (sq_late_mail)

> 고갯길 쉼터의 우편지기가 관문 마을 앞으로 온 편지를 열다섯 해째 지킨다. 올해 자루는 와이번이 채 갔다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Late Mail |
| 영어 설명 | The mail keeper at the High Pass has guarded letters for the gate village for fifteen years. A wyvern took this year's bag. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [우편지기 도린](../03_NPC_Database/hp_dorrin.md) |
| 관련 인물 | [우편지기 도린](../03_NPC_Database/hp_dorrin.md) |
| 맵 | [고갯길](../02_World_and_Maps/high_pass.md) |
| 끝나는 단계 | `done`, `sent` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/high_pass_quests.json:5` |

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
  Q(["퀘스트 시작<br/>늦은 편지"])
  p1["우편지기 도린<br/>대화 hp_dorrin/promise<br/>자루를 찾아올게요."]:::src
  s_bag["돌다리 건너 둥지 바위에서 우편 자루를 찾는다. 갈색 가죽에 …"]
  s_got["자루를 찾았다. 쉼터의 도린에게 가져간다."]
  p2["고갯길 살펴보기 찢어진 우편 자루  mail_bag "]:::src
  p3["고갯길 살펴보기 찢어진 우편 자루  mail_bag "]:::src
  s_done(["완료<br/>도린이 편지를 열여섯째 칸에 꽂았다."]):::done
  p4["우편지기 도린<br/>대화 hp_dorrin/shelve<br/>계속 쌓아 둬요. 찾으러 올 거예요."]:::src
  s_sent(["완료<br/>도린이 편지를 부친 사람들에게 돌려보냈다. 봉투마다 「아직 기…"]):::done
  p5["우편지기 도린<br/>대화 hp_dorrin/send<br/>돌려보내요. 부친 사람들도 알아야죠."]:::src
  s_lost(["실패<br/>도린이 죽었다. 편지를 지킬 사람이 없다."]):::fail
  p6["고갯길의 우편지기 도린( dorrin )<br/> dorrin  죽음"]:::src
  n_hp_bag_back{{"hp_bag_back 꺼져 있음"}}
  Q -.-> p2
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  n_hp_bag_back --> s_lost
  p1 --> Q
  p1 --> s_bag
  p2 --> s_got
  p3 --> s_got
  p4 --> s_done
  p5 --> s_sent
  p6 --> s_lost
```

## 시작 조건

**`hp_asked`**

- 대화 [hp_dorrin/promise](../04_Dialogue_Database/hp_dorrin.md#node-promise) 「자루를 찾아올게요.」 · `data/dialogues/hp_dorrin.json:13`

## 단계와 풀이 길

### bag

일지 글: 돌다리 건너 둥지 바위에서 우편 자루를 찾는다. 갈색 가죽에 빨간 끈이다.

영어: Find the mailbag on Nest Rock, across the stone bridge. It's brown leather with a red cord.

조건: 깃발 `hp_asked`

- 대화 [hp_dorrin/promise](../04_Dialogue_Database/hp_dorrin.md#node-promise) 「자루를 찾아올게요.」 → [`hp_asked`](../10_World_State_and_Flags/flags_ghij.md#hp_asked) · `data/dialogues/hp_dorrin.json:13`

### got

일지 글: 자루를 찾았다. 쉼터의 도린에게 가져간다.

영어: Found the bag. Take it back to Dorrin at the pass house.

조건: 대화 태그 `hp_bag`

- [고갯길](../02_World_and_Maps/high_pass.md) 살펴보기 찢어진 우편 자루 `mail_bag` (살펴보기 성공) → [`hp_bag`](../10_World_State_and_Flags/flags_ghij.md#hp_bag) · `data/maps/high_pass.json:103`
- [고갯길](../02_World_and_Maps/high_pass.md) 살펴보기 찢어진 우편 자루 `mail_bag` (살펴보기 실패) → [`hp_bag`](../10_World_State_and_Flags/flags_ghij.md#hp_bag) · `data/maps/high_pass.json:103`

### done — 완료

일지 글: 도린이 편지를 열여섯째 칸에 꽂았다.

영어: Dorrin filed the letters on the sixteenth shelf.

조건: 깃발 `hp_kept`

- 대화 [hp_dorrin/shelve](../04_Dialogue_Database/hp_dorrin.md#node-shelve) 「계속 쌓아 둬요. 찾으러 올 거예요.」 → [`hp_kept`](../10_World_State_and_Flags/flags_ghij.md#hp_kept) · `data/dialogues/hp_dorrin.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 최상급 치유 물약 ×2
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### sent — 완료

일지 글: 도린이 편지를 부친 사람들에게 돌려보냈다. 봉투마다 「아직 기다리는 중」이라고 적어서.

영어: Dorrin sent the letters back to the people who wrote them, with "still waiting" on every envelope.

조건: 깃발 `hp_sent`

- 대화 [hp_dorrin/send](../04_Dialogue_Database/hp_dorrin.md#node-send) 「돌려보내요. 부친 사람들도 알아야죠.」 → [`hp_sent`](../10_World_State_and_Flags/flags_ghij.md#hp_sent) · `data/dialogues/hp_dorrin.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용); 금화 +80; 아이템 얻음: 최상급 치유 물약 ×2

### lost — 실패

일지 글: 도린이 죽었다. 편지를 지킬 사람이 없다.

영어: Dorrin is dead. There's no one left to keep the letters.

조건: (깃발 `dead_hp_dorrin` 그리고 아님 깃발 `hp_bag_back`)

- [고갯길](../02_World_and_Maps/high_pass.md)의 [우편지기 도린](../03_NPC_Database/hp_dorrin.md)(`dorrin`) (조건 꺼짐(`dead_hp_dorrin`); `dorrin` 죽음) → [`dead_hp_dorrin`](../10_World_State_and_Flags/flags_def.md#dead_hp_dorrin) · `data/maps/high_pass.json:25`
- `hp_bag_back`이(가) 꺼져 있어야 한다

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_hp_dorrin`](../10_World_State_and_Flags/flags_def.md#dead_hp_dorrin) | `hp_asked`, `hp_bag_back`, `hp_kept`, `hp_sent` |

## 결과가 바꾸는 것

**`hp_asked`** (단계 bag)

- 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(wait)

**`hp_bag`** (단계 got)

- 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(found)
- 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(wait)(꺼져 있어야 함)

**`hp_kept`** (단계 done)

- 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(kept)

**`hp_sent`** (단계 sent)

- 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(sent)

**`dead_hp_dorrin`** (단계 lost)

- [고갯길](../02_World_and_Maps/high_pass.md)의 [우편지기 도린](../03_NPC_Database/hp_dorrin.md)(`dorrin`) — 인물·적 등장 조건(꺼져 있어야 함)

**`hp_bag_back`** (단계 lost)

- 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(found)(꺼져 있어야 함)
