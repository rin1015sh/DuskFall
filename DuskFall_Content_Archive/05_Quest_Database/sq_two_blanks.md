# 빈 이름표 (sq_two_blanks)

> 기다리는 방의 두 사람은 이름이 없다. 한 사람은 되찾고 싶어 하고, 한 사람은 아니다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | Blank Labels |
| 영어 설명 | Two people in the waiting room have no names. One of them wants hers back. The other doesn't. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [이름 없는 남자](../03_NPC_Database/nl_cornel.md) |
| 관련 인물 | [이름 없는 남자](../03_NPC_Database/nl_cornel.md) |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 끝나는 단계 | `named`, `unnamed` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/name_library_quests.json:6` |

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
  Q(["퀘스트 시작<br/>빈 이름표"])
  p1["이름 없는 남자<br/>대화 nl_cornel/greet"]:::src
  p2["이름 없는 남자<br/>대화 nl_cornel/choose"]:::src
  s_met["이름 없는 남자는 이름을 되찾고 싶어 하지 않는다."]
  s_told["남자는 왕의 서기였다. 판결문 하나를 태웠다."]
  p3["이름 없는 남자<br/>대화 nl_cornel/what2<br/>(손끝의 검댕을 본다)<br/>판정 통찰(지혜) DC 14 성공"]:::src
  s_named(["완료<br/>남자가 이름을 받아 들었다. 코넬이다."]):::done
  p4["이름 없는 남자<br/>대화 nl_cornel/take<br/>그 이름으로 할 일이 남았어요."]:::src
  s_unnamed(["완료<br/>남자는 이름 없이 떠나기로 했다."]):::done
  p5["이름 없는 남자<br/>대화 nl_cornel/free<br/>두고 가도 돼요."]:::src
  s_lost(["실패<br/>남자가 죽었다. 이름표는 빈 채로 남았다."]):::fail
  p6["이름의 서고의 이름 없는 남자( nl_cornel )<br/> nl_cornel  죽음"]:::src
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  p1 --> Q
  p1 --> s_met
  p2 --> Q
  p2 --> s_met
  p3 --> s_told
  p4 --> s_named
  p5 --> s_unnamed
  p6 --> s_lost
```

## 시작 조건

**`nl_cornel_met`**

- 대화 [nl_cornel/greet](../04_Dialogue_Database/nl_cornel.md#node-greet) · `data/dialogues/nl_cornel.json:10`
- 대화 [nl_cornel/choose](../04_Dialogue_Database/nl_cornel.md#node-choose) · `data/dialogues/nl_cornel.json:16`

## 단계와 풀이 길

### met

일지 글: 이름 없는 남자는 이름을 되찾고 싶어 하지 않는다.

영어: The man with no name doesn't want it back.

조건: 깃발 `nl_cornel_met`

- 대화 [nl_cornel/greet](../04_Dialogue_Database/nl_cornel.md#node-greet) → [`nl_cornel_met`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_met) · `data/dialogues/nl_cornel.json:10`
- 대화 [nl_cornel/choose](../04_Dialogue_Database/nl_cornel.md#node-choose) → [`nl_cornel_met`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_met) · `data/dialogues/nl_cornel.json:16`
- 시뮬레이션에서 켜짐: side, side_fight

### told

일지 글: 남자는 왕의 서기였다. 판결문 하나를 태웠다.

영어: He was the King's clerk. He burned a verdict.

조건: 깃발 `nl_cornel_told`

- 대화 [nl_cornel/what2](../04_Dialogue_Database/nl_cornel.md#node-what2) 「(손끝의 검댕을 본다)」 (조건 꺼짐(`nl_cornel_told`); 통찰(지혜) DC 14 성공) → [`nl_cornel_told`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_told) · `data/dialogues/nl_cornel.json:13`
- 시뮬레이션에서 켜짐: side, side_fight

### named — 완료

일지 글: 남자가 이름을 받아 들었다. 코넬이다.

영어: He took his name back. It's Cornel.

조건: 깃발 `nl_cornel_named`

- 대화 [nl_cornel/take](../04_Dialogue_Database/nl_cornel.md#node-take) 「그 이름으로 할 일이 남았어요.」 → [`nl_cornel_named`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_named) · `data/dialogues/nl_cornel.json:18`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +125(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side, side_fight

### unnamed — 완료

일지 글: 남자는 이름 없이 떠나기로 했다.

영어: He chose to go without his name.

조건: 깃발 `nl_cornel_free`

- 대화 [nl_cornel/free](../04_Dialogue_Database/nl_cornel.md#node-free) 「두고 가도 돼요.」 → [`nl_cornel_free`](../10_World_State_and_Flags/flags_klmn.md#nl_cornel_free) · `data/dialogues/nl_cornel.json:19`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +75(맵별 배율 적용)

### lost — 실패

일지 글: 남자가 죽었다. 이름표는 빈 채로 남았다.

영어: The man is dead. His label stays blank.

조건: 깃발 `dead_nl_cornel`

- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 남자](../03_NPC_Database/nl_cornel.md)(`nl_cornel`) (조건 꺼짐(`dead_nl_cornel`); `nl_cornel` 죽음) → [`dead_nl_cornel`](../10_World_State_and_Flags/flags_def.md#dead_nl_cornel) · `data/maps/name_library.json:21`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_nl_cornel`](../10_World_State_and_Flags/flags_def.md#dead_nl_cornel) | `nl_cornel_free`, `nl_cornel_met`, `nl_cornel_named`, `nl_cornel_told` |

## 결과가 바꾸는 것

**`nl_cornel_met`** (단계 met)

- 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(again)

**`nl_cornel_told`** (단계 told)

- 대화 [nl_cornel/again](../04_Dialogue_Database/nl_cornel.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)

**`nl_cornel_named`** (단계 named)

- 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(named2)
- 에필로그 `byroads/nl_verdict` — 에필로그 장면

**`nl_cornel_free`** (단계 unnamed)

- 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(free2)

**`dead_nl_cornel`** (단계 lost)

- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 남자](../03_NPC_Database/nl_cornel.md)(`nl_cornel`) — 인물·적 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/nl_verdict` — 에필로그 장면(꺼져 있어야 함)
