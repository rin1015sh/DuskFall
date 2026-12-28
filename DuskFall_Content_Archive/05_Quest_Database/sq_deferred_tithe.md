# 미뤄진 헌납 (sq_deferred_tithe)

> 오드릭을 협박해 미룬 헌납 — 저녁의 집이 장부를 들고 받으러 왔다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Deferred Tithe |
| 영어 설명 | The tithe we made Odric defer — the House has come with its ledger to collect. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [오드릭 바르탄](../03_NPC_Database/odric.md) |
| 관련 인물 | [오드릭 바르탄](../03_NPC_Database/odric.md), [수금 수사 페넬](../03_NPC_Database/fenel.md) |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md), [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 끝나는 단계 | `odric`, `forged`, `orso`, `fought` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 black에서 완료 깃발이 켜짐 |
| 원본 | `data/content/quests.json:320` |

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
  Q(["퀘스트 시작<br/>미뤄진 헌납"])
  p1["오드릭 바르탄<br/>대화 tithe_night/blackmail<br/>그 장부, 지금 내 손에 있어. 올해 헌납은…<br/>판정 위협(매력) DC 14 성공"]:::src
  s_odric(["완료<br/>빚을 영주의 장부로 돌렸다. 영주는 다음 헌납을 서둘러야 한다…"]):::done
  p2["수금 수사 페넬<br/>대화 debt_collector/odric<br/>빚은 영주가 졌잖아요. 서명한 사람한테 가서…<br/>판정 설득(매력) DC 16 성공"]:::src
  s_forged(["완료<br/>위조 영수증이 통했다. 저녁의 집은 받은 셈 치고 돌아갔다."]):::done
  p3["수금 수사 페넬<br/>대화 debt_collector/forged<br/>여기 영수증이에요. 영주가 벌써 치렀어요.<br/>판정 기만(매력) DC 15 성공"]:::src
  s_orso(["완료<br/>빚 대신 오르소를 내주었다."]):::done
  p4["수금 수사 페넬<br/>대화 debt_collector/give_orso<br/> 오르소  이 사람으로 하죠. 오르소요. 반…"]:::src
  s_fought(["완료<br/>수금 수사 일행을 쓰러뜨렸다."]):::done
  p5["호박 평원 구역 debt_ambush<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  z1["이어지는 퀘스트<br/>입장료"]:::next
  Q -. "act1_odric_blackmailed" .-> p2
  Q -. "act1_odric_blackmailed" .-> p3
  Q -. "act1_odric_blackmailed" .-> p4
  Q -.-> p5
  p1 --> Q
  p2 --> s_odric
  p3 --> s_forged
  p4 --> s_orso
  p5 --> s_fought
  s_orso ==> z1
```

## 시작 조건

**`act1_odric_blackmailed`**

- 대화 [tithe_night/blackmail](../04_Dialogue_Database/tithe_night.md#node-blackmail) 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 (조건 `tithe_ledger_found`; 위협(매력) DC 14 성공) · `data/dialogues/tithe_night.json:62`

## 단계와 풀이 길

### odric — 완료

일지 글: 빚을 영주의 장부로 돌렸다. 영주는 다음 헌납을 서둘러야 한다.

영어: We shifted the debt to the lord's ledger. He'll have to hurry the next tithe.

조건: 깃발 `debt_shifted_to_odric`

- 대화 [debt_collector/odric](../04_Dialogue_Database/debt_collector.md#node-odric) 「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받아요.」 (설득(매력) DC 16 성공) → [`debt_shifted_to_odric`](../10_World_State_and_Flags/flags_def.md#debt_shifted_to_odric) · `data/dialogues/debt_collector.json:94`
- 시뮬레이션에서 켜짐: black

### forged — 완료

일지 글: 위조 영수증이 통했다. 저녁의 집은 받은 셈 치고 돌아갔다.

영어: The forged receipt worked. The House went away satisfied that it had been paid.

조건: 깃발 `debt_forged`

- 대화 [debt_collector/forged](../04_Dialogue_Database/debt_collector.md#node-forged) 「여기 영수증이에요. 영주가 벌써 치렀어요.」 (기만(매력) DC 15 성공) → [`debt_forged`](../10_World_State_and_Flags/flags_def.md#debt_forged) · `data/dialogues/debt_collector.json:111`

### orso — 완료

일지 글: 빚 대신 오르소를 내주었다.

영어: We handed over Orso in place of the debt.

조건: 깃발 `orso_given_to_house`

- 대화 [debt_collector/give_orso](../04_Dialogue_Database/debt_collector.md#node-give_orso) 「[오르소] 이 사람으로 하죠. 오르소요. 반쪽 해도 있어요.」 (조건 [동행: orso]) → [`orso_given_to_house`](../10_World_State_and_Flags/flags_opqr.md#orso_given_to_house) · `data/dialogues/debt_collector.json:128`

### fought — 완료

일지 글: 수금 수사 일행을 쓰러뜨렸다.

영어: We defeated the collector and his men.

조건: 구역 정리 `debt_ambush`

- [호박 평원](../02_World_and_Maps/amber_fields.md) 구역 debt_ambush (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:debt_ambush` · `data/maps/amber_fields.json:1899`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | `act1_odric_blackmailed` |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | `act1_odric_blackmailed` |

## 결과가 바꾸는 것

**`debt_shifted_to_odric`** (단계 odric)

- 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건

**`debt_forged`** (단계 forged)

- 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건

**`orso_given_to_house`** (단계 orso)

- 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 시작 노드 갈림(settled)
- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건
- 퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 given (완료)
- 에필로그 `orso/orso_1` — 에필로그 장면
- 에필로그 `orso/orso_2` — 에필로그 장면
- 에필로그 `love_orso` — 에필로그 묶음 love_orso(꺼져 있어야 함)

## 다른 퀘스트와의 관계

| 퀘스트 | 함께 쓰는 깃발 |
|---|---|
| [입장료](../05_Quest_Database/cq_orso.md) | `orso_given_to_house` — 퀘스트 단계 given (완료) |
