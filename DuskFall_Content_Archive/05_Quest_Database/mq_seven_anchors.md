# 일곱 닻 (mq_seven_anchors)

> 해를 지평선에 묶은 일곱 사람. 재망토는 그들을 끊으면 해가 진다고 믿는다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Seven Anchors |
| 영어 설명 | Seven people who pin the sun to the horizon. The Ashcloaks believe cutting them will make the sun set. |
| 갈래 | 메인 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [재망토 단장 마로크](../03_NPC_Database/marok.md), [이세른 몰라스](../03_NPC_Database/isern.md) |
| 관련 인물 | [재망토 단장 마로크](../03_NPC_Database/marok.md), [이세른 몰라스](../03_NPC_Database/isern.md), [카스 엘스](../03_NPC_Database/kas.md) |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [옛 천문관](../02_World_and_Maps/old_observatory.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 끝나는 단계 | `end_cut`, `end_left` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:275` |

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
  Q(["퀘스트 시작<br/>일곱 닻"])
  p1["재망토 단장 마로크<br/>대화 marok_camp/anchors<br/>닻이 뭐예요?"]:::src
  p2["재망토 단장 마로크<br/>대화 marok_camp/son<br/>일곱째 관문에도 닻이 있어요?"]:::src
  p3["옛 천문관 살펴보기 일곱 닻 명부  anchor_roster "]:::src
  p4["옛 천문관 살펴보기 일곱 닻 명부  anchor_roster_…"]:::src
  ms_knows_seven_anchors["그 밖의 시작 1곳"]:::src
  p5["이세른 몰라스<br/>대화 isern_letter/chose<br/>당신이 당신한테 쓴 편지예요. 당신이 정해요…<br/>판정 통찰(지혜) DC 15 성공"]:::src
  p6["이세른 몰라스<br/>대화 isern_letter/restored<br/>봉인을 깨요. 알아야 고칠 수 있어요."]:::src
  s_list["일곱 닻 가운데 셋째는 이미 끊어졌다. 손등에 낙인이 생긴 그…"]
  m_knows_seven_anchors["그 밖의 1곳"]:::src
  s_list_read["옛 천문관 1층의 닻 명부를 읽었다. 첫째는 칼레단 서쪽 망루…"]
  s_marok["일곱째 관문 탑의 닻은 마로크의 아들 카스다."]
  s_cut["카스를 끊었다. 관문 마을이 깨어났고, 하늘이 내려앉았다."]
  p7["카스 엘스<br/>대화 seventh_anchor/cut<br/>끊을게요. 전할 말 있어요?"]:::src
  p8["일곱째 관문의 카스 엘스( kas )<br/> kas  죽음(death_flags)"]:::src
  s_kept["카스를 끊지 않았다. 그는 계속 해를 붙들고 있다."]
  p9["카스 엘스<br/>대화 seventh_anchor/kept<br/>아직은 못 끊어요. 더 버텨 줘요."]:::src
  n_seventh_anchor_cut{{"seventh_anchor_cut 꺼져 있음"}}
  s_hastens["끊으면 해넘이가 빨라진다 — 베스페론이 기다리는 날이."]
  p10["카스 엘스<br/>대화 seventh_anchor/father<br/>마로크가 보냈어요. 당신을 끊어 달라고."]:::src
  s_maren["셋째 닻은 이세른의 동반자 마렌이었다."]
  s_end_cut(["완료<br/>카스를 끊었다. 닻 하나가 끝났고, 해넘이가 그만큼 다가왔다."]):::done
  s_end_left(["완료<br/>남은 닻들을 그대로 두고 칼레단으로 들어섰다."]):::done
  p11["대화 calledan_threshold/cross<br/>넘는다. 저녁 들판에는 다시 못 온다."]:::src
  z1["이어지는 퀘스트<br/>반해 낙인"]:::next
  z2["이어지는 퀘스트<br/>재 망토"]:::next
  z3["이어지는 퀘스트<br/>서쪽 망루의 닻"]:::next
  z4["이어지는 퀘스트<br/>부치지 못한 편지"]:::next
  z5["이어지는 퀘스트<br/>일곱 번의 종"]:::next
  z6["이어지는 퀘스트<br/>새벽 조각"]:::next
  Q -.-> p11
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  Q ==> z1
  Q ==> z4
  m_knows_seven_anchors --> s_list
  m_knows_seven_anchors --> s_list_read
  ms_knows_seven_anchors --> Q
  n_seventh_anchor_cut --> s_kept
  p1 --> Q
  p1 --> s_list
  p1 --> s_list_read
  p10 --> s_hastens
  p11 --> s_end_left
  p2 --> Q
  p2 --> s_list
  p2 --> s_list_read
  p2 --> s_marok
  p3 --> Q
  p3 --> s_list
  p3 --> s_list_read
  p4 --> Q
  p4 --> s_list
  p4 --> s_list_read
  p5 --> Q
  p5 --> s_maren
  p6 --> Q
  p6 --> s_maren
  p7 --> s_cut
  p7 --> s_end_cut
  p7 --> s_hastens
  p8 --> s_cut
  p8 --> s_end_cut
  p8 --> s_hastens
  p9 --> s_hastens
  p9 --> s_kept
  s_end_left ==> z1
  s_end_left ==> z5
  s_end_left ==> z6
  s_hastens ==> z1
  s_kept ==> z3
  s_marok -. "marok_asked_cut" .-> p10
  s_marok ==> z2
```

## 시작 조건

**`knows_seven_anchors`**

- 대화 [marok_camp/anchors](../04_Dialogue_Database/marok_camp.md#node-anchors) 「닻이 뭐예요?」 · `data/dialogues/marok_camp.json:42`
- 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) 「일곱째 관문에도 닻이 있어요?」 · `data/dialogues/marok_camp.json:46`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster` (조건 꺼짐([동행: isern]); 살펴보기 성공) · `data/maps/old_observatory.json:221`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 성공) · `data/maps/old_observatory.json:238`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 실패) · `data/maps/old_observatory.json:238`

**`isern_memory_restored`**

- 대화 [isern_letter/chose](../04_Dialogue_Database/isern_letter.md#node-chose) 「당신이 당신한테 쓴 편지예요. 당신이 정해요.」 (통찰(지혜) DC 15 성공) · `data/dialogues/isern_letter.json:91`
- 대화 [isern_letter/restored](../04_Dialogue_Database/isern_letter.md#node-restored) 「봉인을 깨요. 알아야 고칠 수 있어요.」 · `data/dialogues/isern_letter.json:109`

**대화 태그 `knows_seven_anchors`**

- 대화 [marok_camp/anchors](../04_Dialogue_Database/marok_camp.md#node-anchors) 「닻이 뭐예요?」 · `data/dialogues/marok_camp.json:42`
- 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) 「일곱째 관문에도 닻이 있어요?」 · `data/dialogues/marok_camp.json:46`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster` (조건 꺼짐([동행: isern]); 살펴보기 성공) · `data/maps/old_observatory.json:221`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 성공) · `data/maps/old_observatory.json:238`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 실패) · `data/maps/old_observatory.json:238`

## 단계와 풀이 길

### list

일지 글: 일곱 닻 가운데 셋째는 이미 끊어졌다. 손등에 낙인이 생긴 그 밤이다. 여섯이 남았다.

영어: The third of the seven anchors has already broken. It was the night the marks appeared. Six are left.

조건: 깃발 `knows_seven_anchors`

- 대화 [marok_camp/anchors](../04_Dialogue_Database/marok_camp.md#node-anchors) 「닻이 뭐예요?」 → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/dialogues/marok_camp.json:42`
- 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) 「일곱째 관문에도 닻이 있어요?」 → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/dialogues/marok_camp.json:46`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster` (조건 꺼짐([동행: isern]); 살펴보기 성공) → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/maps/old_observatory.json:221`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 성공) → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/maps/old_observatory.json:238`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 실패) → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/maps/old_observatory.json:238`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite

### list_read

일지 글: 옛 천문관 1층의 닻 명부를 읽었다. 첫째는 칼레단 서쪽 망루, 둘째는 일곱째 관문 탑에 있다.

영어: We read the anchor roster on the ground floor of the old observatory. The first is in Calledan's western watchtower, the second in the Seventh Gate tower.

조건: 대화 태그 `knows_seven_anchors`

- 대화 [marok_camp/anchors](../04_Dialogue_Database/marok_camp.md#node-anchors) 「닻이 뭐예요?」 → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/dialogues/marok_camp.json:42`
- 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) 「일곱째 관문에도 닻이 있어요?」 → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/dialogues/marok_camp.json:46`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster` (조건 꺼짐([동행: isern]); 살펴보기 성공) → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/maps/old_observatory.json:221`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 성공) → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/maps/old_observatory.json:238`
- [옛 천문관](../02_World_and_Maps/old_observatory.md) 살펴보기 일곱 닻 명부 `anchor_roster_isern` (조건 [동행: isern]; 살펴보기 실패) → [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) · `data/maps/old_observatory.json:238`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite

### marok

일지 글: 일곱째 관문 탑의 닻은 마로크의 아들 카스다.

영어: The anchor atop the Seventh Gate tower is Marok's son, Kas.

조건: 깃발 `marok_asked_cut`

- 대화 [marok_camp/son](../04_Dialogue_Database/marok_camp.md#node-son) 「일곱째 관문에도 닻이 있어요?」 → [`marok_asked_cut`](../10_World_State_and_Flags/flags_klmn.md#marok_asked_cut) · `data/dialogues/marok_camp.json:46`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite

### cut

일지 글: 카스를 끊었다. 관문 마을이 깨어났고, 하늘이 내려앉았다.

영어: We cut Kas free. The gate village woke, and the sky sank.

조건: 깃발 `seventh_anchor_cut`

- 대화 [seventh_anchor/cut](../04_Dialogue_Database/seventh_anchor.md#node-cut) 「끊을게요. 전할 말 있어요?」 → [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) · `data/dialogues/seventh_anchor.json:96`
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) (조건 꺼짐(`seventh_anchor_cut`); `kas` 죽음(death_flags)) → [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) · `data/maps/seventh_gate.json:429`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk

### kept

일지 글: 카스를 끊지 않았다. 그는 계속 해를 붙들고 있다.

영어: We didn't cut Kas. He goes on holding the sun.

조건: (깃발 `seventh_anchor_kept` 그리고 아님 깃발 `seventh_anchor_cut`)

- 대화 [seventh_anchor/kept](../04_Dialogue_Database/seventh_anchor.md#node-kept) 「아직은 못 끊어요. 더 버텨 줘요.」 → [`seventh_anchor_kept`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_kept) · `data/dialogues/seventh_anchor.json:118`
- 시뮬레이션에서 켜짐: x_rite
- `seventh_anchor_cut`이(가) 꺼져 있어야 한다

### hastens

일지 글: 끊으면 해넘이가 빨라진다 — 베스페론이 기다리는 날이.

영어: Cutting brings the sunset — Vesperon's day — sooner.

조건: 깃발 `knows_cut_hastens`

- 대화 [seventh_anchor/father](../04_Dialogue_Database/seventh_anchor.md#node-father) 「마로크가 보냈어요. 당신을 끊어 달라고.」 (조건 (`marok_asked_cut` 또는 `knows_marok_order`)) → [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) · `data/dialogues/seventh_anchor.json:58`
- 대화 [seventh_anchor/cut](../04_Dialogue_Database/seventh_anchor.md#node-cut) 「끊을게요. 전할 말 있어요?」 → [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) · `data/dialogues/seventh_anchor.json:100`
- 대화 [seventh_anchor/kept](../04_Dialogue_Database/seventh_anchor.md#node-kept) 「아직은 못 끊어요. 더 버텨 줘요.」 → [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) · `data/dialogues/seventh_anchor.json:122`
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) (조건 꺼짐(`seventh_anchor_cut`); `kas` 죽음(death_flags)) → [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) · `data/maps/seventh_gate.json:429`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### maren

일지 글: 셋째 닻은 이세른의 동반자 마렌이었다.

영어: The third anchor was Isern's companion, Maren.

조건: 깃발 `isern_memory_restored`

- 대화 [isern_letter/chose](../04_Dialogue_Database/isern_letter.md#node-chose) 「당신이 당신한테 쓴 편지예요. 당신이 정해요.」 (통찰(지혜) DC 15 성공) → [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored) · `data/dialogues/isern_letter.json:91`
- 대화 [isern_letter/restored](../04_Dialogue_Database/isern_letter.md#node-restored) 「봉인을 깨요. 알아야 고칠 수 있어요.」 → [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored) · `data/dialogues/isern_letter.json:109`
- 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite, x_walk

### end_cut — 완료

일지 글: 카스를 끊었다. 닻 하나가 끝났고, 해넘이가 그만큼 다가왔다.

영어: We cut Kas. One anchor ended — and the sunset drew that much closer.

조건: 깃발 `seventh_anchor_cut`

- 대화 [seventh_anchor/cut](../04_Dialogue_Database/seventh_anchor.md#node-cut) 「끊을게요. 전할 말 있어요?」 → [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) · `data/dialogues/seventh_anchor.json:96`
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) (조건 꺼짐(`seventh_anchor_cut`); `kas` 죽음(death_flags)) → [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) · `data/maps/seventh_gate.json:429`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +300(맵별 배율 적용)
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk

### end_left — 완료

일지 글: 남은 닻들을 그대로 두고 칼레단으로 들어섰다.

영어: We left the remaining anchors as they were and entered Calledan.

조건: 깃발 `act3_started`

- 대화 [calledan_threshold/cross](../04_Dialogue_Database/calledan_threshold.md#node-cross) 「넘는다. 저녁 들판에는 다시 못 온다.」 (조건 `knows_wick`) → [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) · `data/dialogues/calledan_threshold.json:64`
- 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`isern_letter_burned`](../10_World_State_and_Flags/flags_ghij.md#isern_letter_burned) | `isern_memory_restored` |
| [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) | `knows_cut_hastens`, `seventh_anchor_kept` |

## 결과가 바꾸는 것

**`knows_seven_anchors`** (단계 list)

- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 anchors

**`knows_seven_anchors`** (단계 list_read)

- 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 anchors

**`marok_asked_cut`** (단계 marok)

- 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 1 — 선택지 조건
- 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 asked

**`seventh_anchor_cut`** (단계 cut)

- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [gd_ruo](../04_Dialogue_Database/gd_ruo.md) — 시작 노드 갈림(open)
- 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(awake)
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 8 — 선택지 조건
- 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)
- 대화 [sky_sinks](../04_Dialogue_Database/sky_sinks.md) — 구역 진입 대화 조건
- 대화 [torvan_faces](../04_Dialogue_Database/torvan_faces.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 시작 노드 갈림(greet_cut)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 무너진 망루 `tower_shut` — 살펴보기 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [성문 밑에서 굶던 이](../03_NPC_Database/_groups.md#seventh_gatesquare_wraith_4)(`square_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_0`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_1`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_2`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_3`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `mother` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `carter` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `baker` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `clothseller` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_w` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_e` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_0` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_1` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_2` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_mira` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 그 밖에 36곳 — [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut)

**`seventh_anchor_kept`** (단계 kept)

- [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `seventh_anchor_kept` — 맵 변화: break
- 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 시작
- 에필로그 `regions/gate_evening` — 에필로그 장면
- 종 `bell_4` — 종이 울리는 조건
- 종 `bell_4` — 종소식 조건
- 사건 장부 `d_seventh_anchor_kept` — 사건 장부

**`seventh_anchor_cut`** (단계 kept)

- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [gd_ruo](../04_Dialogue_Database/gd_ruo.md) — 시작 노드 갈림(open)
- 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(awake)
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 8 — 선택지 조건
- 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)
- 대화 [sky_sinks](../04_Dialogue_Database/sky_sinks.md) — 구역 진입 대화 조건
- 대화 [torvan_faces](../04_Dialogue_Database/torvan_faces.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 시작 노드 갈림(greet_cut)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 무너진 망루 `tower_shut` — 살펴보기 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [성문 밑에서 굶던 이](../03_NPC_Database/_groups.md#seventh_gatesquare_wraith_4)(`square_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_0`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_1`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_2`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_3`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `mother` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `carter` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `baker` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `clothseller` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_w` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_e` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_0` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_1` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_2` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_mira` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 그 밖에 36곳 — [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut)

**`knows_cut_hastens`** (단계 hastens)

- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 hastens

**`isern_memory_restored`** (단계 maren)

- 대화 [bond_isern_1/greet](../04_Dialogue_Database/bond_isern_1.md#node-greet) — 조건부 대사
- 대화 [bond_isern_1/ask](../04_Dialogue_Database/bond_isern_1.md#node-ask) — 조건부 대사
- 대화 [bond_isern_1/spark](../04_Dialogue_Database/bond_isern_1.md#node-spark) — 조건부 대사
- 대화 [bond_isern_1/pal](../04_Dialogue_Database/bond_isern_1.md#node-pal) — 조건부 대사
- 대화 [bond_isern_2/heart](../04_Dialogue_Database/bond_isern_2.md#node-heart) — 조건부 대사
- 대화 [bond_isern_2/yes](../04_Dialogue_Database/bond_isern_2.md#node-yes) — 조건부 대사
- 대화 [bond_isern_2/no](../04_Dialogue_Database/bond_isern_2.md#node-no) — 조건부 대사
- 대화 [bond_isern_2/taken](../04_Dialogue_Database/bond_isern_2.md#node-taken) — 조건부 대사
- 대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 긴 휴식 장면 조건
- 대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 캠프 대화 조건
- 대화 [bond_isern_3/greet](../04_Dialogue_Database/bond_isern_3.md#node-greet) — 조건부 대사
- 대화 [bond_isern_3/pal](../04_Dialogue_Database/bond_isern_3.md#node-pal) — 조건부 대사
- 대화 [bond_isern_3/love](../04_Dialogue_Database/bond_isern_3.md#node-love) — 조건부 대사
- 대화 [bond_isern_3/good](../04_Dialogue_Database/bond_isern_3.md#node-good) — 조건부 대사
- 대화 [bond_isern_3/over](../04_Dialogue_Database/bond_isern_3.md#node-over) — 조건부 대사
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7 — 선택지 조건
- 대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 5 — 선택지 조건
- 대화 [camp_isern_act2/student](../04_Dialogue_Database/camp_isern_act2.md#node-student) — 조건부 대사
- 대화 [camp_isern_act2/daily](../04_Dialogue_Database/camp_isern_act2.md#node-daily) — 조건부 대사
- 대화 [camp_isern_act3/maren](../04_Dialogue_Database/camp_isern_act3.md#node-maren) — 조건부 대사
- 대화 [camp_isern_act3/chalk](../04_Dialogue_Database/camp_isern_act3.md#node-chalk) — 조건부 대사
- 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) — 조건부 대사
- 대화 [camp_last_night/isern_1](../04_Dialogue_Database/camp_last_night.md#node-isern_1) — 조건부 대사
- 대화 [camp_last_night/isern_2](../04_Dialogue_Database/camp_last_night.md#node-isern_2) — 조건부 대사
- 대화 [camp_last_night/isern_3](../04_Dialogue_Database/camp_last_night.md#node-isern_3) — 조건부 대사
- 대화 [clash_leonic_isern](../04_Dialogue_Database/clash_leonic_isern.md) — 캠프 대화 조건
- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(isern)(꺼져 있어야 함)
- 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(isern)
- 대화 [isern_letter](../04_Dialogue_Database/isern_letter.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [isern_maren/isern](../04_Dialogue_Database/isern_maren.md#node-isern) 선택지 1 — 선택지 조건
- 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) — 조건부 대사(꺼져 있어야 함)
- 대화 [isern_maren/heir](../04_Dialogue_Database/isern_maren.md#node-heir) — 조건부 대사(꺼져 있어야 함)
- 대화 [osrel](../04_Dialogue_Database/osrel.md) — 구역 진입 대화 조건
- 대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) — 조건부 대사(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_a` — 장치 사용 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_b` — 장치 사용 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_c` — 장치 사용 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_d` — 장치 사용 조건
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 물체·장치 `obs_board_e` — 장치 사용 조건
- 그 밖에 5곳 — [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored)

**`seventh_anchor_cut`** (단계 end_cut)

- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [gd_ruo](../04_Dialogue_Database/gd_ruo.md) — 시작 노드 갈림(open)
- 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(awake)
- 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 8 — 선택지 조건
- 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)
- 대화 [sky_sinks](../04_Dialogue_Database/sky_sinks.md) — 구역 진입 대화 조건
- 대화 [torvan_faces](../04_Dialogue_Database/torvan_faces.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건
- 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 시작 노드 갈림(greet_cut)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 무너진 망루 `tower_shut` — 살펴보기 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [성문 밑에서 굶던 이](../03_NPC_Database/_groups.md#seventh_gatesquare_wraith_4)(`square_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_0`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_1`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_2`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_3`) — 인물·적 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) — 인물·적 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `mother` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `carter` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `baker` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `clothseller` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_w` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_e` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_0` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_1` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_2` — 굳은 사람·장면 인물 등장 조건
- [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_mira` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 그 밖에 36곳 — [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut)

**`act3_started`** (단계 end_left)

- 대화 [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_bruna_act3](../04_Dialogue_Database/camp_bruna_act3.md) — 캠프 대화 조건
- 대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_iren_act3](../04_Dialogue_Database/camp_iren_act3.md) — 캠프 대화 조건
- 대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_isern_act3](../04_Dialogue_Database/camp_isern_act3.md) — 캠프 대화 조건
- 대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_leonic_act3](../04_Dialogue_Database/camp_leonic_act3.md) — 캠프 대화 조건
- 대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_orso_act3](../04_Dialogue_Database/camp_orso_act3.md) — 캠프 대화 조건
- 대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) — 캠프 대화 조건(꺼져 있어야 함)
- 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 캠프 대화 조건
- 대화 [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) — 긴 휴식 장면 조건
- 대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건(꺼져 있어야 함)
- 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 act3
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 시작
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 gate
- 퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 end_gate (완료)
- 퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 end_unused (완료)
- 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 시작
- 종 `bell_5` — 종이 울리는 조건
- 동료끼리의 말 `banter_calledan_shadow` — 동료끼리의 말
- 동료끼리의 말 `banter_last_street` — 동료끼리의 말
- 동료끼리의 말 `banter_quiet_city` — 동료끼리의 말

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | `act3_started` — 퀘스트 단계 act3<br>`knows_cut_hastens` — 퀘스트 단계 hastens<br>`knows_seven_anchors` — 퀘스트 단계 anchors |
| [재 망토](../05_Quest_Database/mq_ashcloak.md) | `marok_asked_cut` — 퀘스트 단계 asked |
| [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) | `seventh_anchor_kept` — 퀘스트 시작 |
| [부치지 못한 편지](../05_Quest_Database/cq_isern.md) | `isern_memory_restored` — 퀘스트 단계 restored |
| [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) | `act3_started` — 퀘스트 단계 end_gate (완료)<br>`act3_started` — 퀘스트 단계 gate<br>`act3_started` — 퀘스트 시작 |
| [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) | `act3_started` — 퀘스트 단계 end_unused (완료) |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | `act3_started` — 퀘스트 시작 |
