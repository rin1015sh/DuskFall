# 서쪽 망루의 닻 (sq_first_anchor)

> 칼레단 서쪽 망루에 첫째 닻, 궁정 마법사 테반 루크가 있다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Anchor of the West Tower |
| 영어 설명 | The first anchor, court mage Teven Luk, is in Calledan's western watchtower. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [카스 엘스](../03_NPC_Database/kas.md) |
| 관련 인물 | [카스 엘스](../03_NPC_Database/kas.md), [테반 루크](../03_NPC_Database/teven.md) |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 끝나는 단계 | `cut`, `end_kept`, `end_teven_dead` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 x_rite에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:360` |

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
  Q(["퀘스트 시작<br/>서쪽 망루의 닻"])
  p1["맵 왕도 칼레단<br/>맵 방문"]:::src
  p2["카스 엘스<br/>대화 seventh_anchor/kept<br/>아직은 못 끊어요. 더 버텨 줘요."]:::src
  s_why["테반은 왕이 우는 것을 보고 자원했다."]
  p3["테반 루크<br/>대화 first_anchor/why<br/>장의사는 아니에요. 왜 이 자리에 자원했어요…"]:::src
  s_cut(["완료<br/>테반을 끊었다. '왕한테 전하게. 울어도 된다고.'"]):::done
  p4["테반 루크<br/>대화 first_anchor/cut<br/>비슷해요. 당신을 끊으러 왔어요."]:::src
  s_end_kept(["완료<br/>테반을 그대로 두었다. 그는 다시 별 없는 하늘을 본다."]):::done
  p5["테반 루크<br/>대화 first_anchor/keep<br/>줄자는 다음에요. 조금만 더 붙들고 계세요."]:::src
  s_end_teven_dead(["완료<br/>테반 루크가 죽었다. 첫째 닻이 무너졌다."]):::done
  p6["왕도 칼레단의 테반 루크( teven )<br/> teven  죽음"]:::src
  Q -.-> p3
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  p1 --> Q
  p2 --> Q
  p3 --> s_why
  p4 --> s_cut
  p5 --> s_end_kept
  p6 --> s_end_teven_dead
```

## 시작 조건

**(맵 방문 `calledan` 그리고 `seventh_anchor_kept`)**

- 맵 [왕도 칼레단](../02_World_and_Maps/calledan.md) (맵 방문) · `data/maps/calledan.json:1`

**(맵 방문 `calledan` 그리고 `seventh_anchor_kept`)**

- 대화 [seventh_anchor/kept](../04_Dialogue_Database/seventh_anchor.md#node-kept) 「아직은 못 끊어요. 더 버텨 줘요.」 · `data/dialogues/seventh_anchor.json:118`

## 단계와 풀이 길

### why

일지 글: 테반은 왕이 우는 것을 보고 자원했다.

영어: Teven volunteered after seeing the King weep.

조건: 깃발 `knows_teven_why`

- 대화 [first_anchor/why](../04_Dialogue_Database/first_anchor.md#node-why) 「장의사는 아니에요. 왜 이 자리에 자원했어요?」 → [`knows_teven_why`](../10_World_State_and_Flags/flags_klmn.md#knows_teven_why) · `data/dialogues/first_anchor.json:51`
- 시뮬레이션에서 켜짐: x_rite

### cut — 완료

일지 글: 테반을 끊었다. '왕한테 전하게. 울어도 된다고.'

영어: We cut Teven free. 'Tell the King: it's all right to weep.'

조건: 깃발 `first_anchor_cut`

- 대화 [first_anchor/cut](../04_Dialogue_Database/first_anchor.md#node-cut) 「비슷해요. 당신을 끊으러 왔어요.」 → [`first_anchor_cut`](../10_World_State_and_Flags/flags_def.md#first_anchor_cut) · `data/dialogues/first_anchor.json:73`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +500(맵별 배율 적용)
- 시뮬레이션에서 켜짐: x_rite

### end_kept — 완료

일지 글: 테반을 그대로 두었다. 그는 다시 별 없는 하늘을 본다.

영어: We left Teven as he was. He goes back to watching a starless sky.

조건: 깃발 `first_anchor_kept`

- 대화 [first_anchor/keep](../04_Dialogue_Database/first_anchor.md#node-keep) 「줄자는 다음에요. 조금만 더 붙들고 계세요.」 → [`first_anchor_kept`](../10_World_State_and_Flags/flags_def.md#first_anchor_kept) · `data/dialogues/first_anchor.json:91`

### end_teven_dead — 완료

일지 글: 테반 루크가 죽었다. 첫째 닻이 무너졌다.

영어: Teven Luk is dead. The first anchor has fallen.

조건: 깃발 `dead_teven`

- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) (조건 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`); `teven` 죽음) → [`dead_teven`](../10_World_State_and_Flags/flags_def.md#dead_teven) · `data/maps/calledan.json:1110`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`first_anchor_cut`](../10_World_State_and_Flags/flags_def.md#first_anchor_cut) | `dead_teven`, `first_anchor_kept`, `knows_teven_why` |
| [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) | `dead_teven`, `first_anchor_cut`, `first_anchor_kept`, `knows_teven_why`, `seventh_anchor_kept` |

## 결과가 바꾸는 것

**`knows_teven_why`** (단계 why)

- 종 `bell_4` — 종소식 조건

**`first_anchor_cut`** (단계 cut)

- 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건
- 대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 2 — 선택지 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_rest` — 굳은 사람·장면 인물 등장 조건

**`dead_teven`** (단계 end_teven_dead)

- 종 `bell_4` — 종소식 조건(꺼져 있어야 함)
- 이름의 책 `teven` — 이름의 책에 적힘
