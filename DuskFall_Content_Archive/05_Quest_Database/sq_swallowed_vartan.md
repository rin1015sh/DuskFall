# 등을 켜 둔 집 (sq_swallowed_vartan)

> 다섯째 종에 경계가 바르탄을 삼켰다. 호박 평원의 서쪽 끝, 예전에 경계가 서 있던 자리로 이제 걸어 들어갈 수 있다. 장원에 불빛 하나가 켜져 있다고 한다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The House with a Lamp Lit |
| 영어 설명 | At the fifth bell the border swallowed Vartan. At the western edge of the amber plain, where the border used to stand, we can simply walk in now. They say there's one light still lit at the manor. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | 인물이 아닌 사건·살펴보기로 시작 |
| 관련 인물 | [집사 엠릭](../03_NPC_Database/vartan_swallowed__emric.md), [오드릭 바르탄](../03_NPC_Database/odric.md) |
| 맵 | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md), [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 끝나는 단계 | `returned` |
| 실패 단계 | `lost` |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 시뮬레이션 길에서는 완료되지 않음(정적 분석만) |
| 원본 | `data/content/quests.json:559` |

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
  Q(["퀘스트 시작<br/>등을 켜 둔 집"])
  p1["맵 바르탄, 먹힌 뒤<br/>맵 방문"]:::src
  p2["종  bell_5 <br/>종 5번째"]:::src
  p3["맵 호박 평원<br/>맵 방문"]:::src
  s_lamp["집사 엠릭이 등을 넘겼다. 홀의 망령들은 불빛 아래에서 도로 …"]
  p4["집사 엠릭<br/>대화 vartan_steward/lamp<br/>(등을 받아 든다)"]:::src
  s_hall["홀의 망령들을 쓰러뜨렸다. 집사는 아직 문간에 서 있다."]
  p5["바르탄 영지 구역 바르탄 장원<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  p6["바르탄, 먹힌 뒤 구역 등을 켜 둔 장원<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화 해…"]:::src
  n_vs_lamp_carried{{"vs_lamp_carried 꺼져 있음"}}
  s_letter["2층 숨은 방에서 영주 부인의 편지를 찾았다. 첫 명단의 첫 …"]
  p7["바르탄, 먹힌 뒤 살펴보기 부치지 않은 편지  vs_mothe…"]:::src
  p8["바르탄, 먹힌 뒤 살펴보기 부치지 않은 편지  vs_mothe…"]:::src
  s_page["장부의 마지막 장을 챙겼다. 오드릭은 칼레단에 있다. 가져다주…"]
  p9["바르탄, 먹힌 뒤 살펴보기 마지막 장  vs_page_give…"]:::src
  p10["바르탄, 먹힌 뒤 살펴보기 마지막 장  vs_page_give…"]:::src
  p11["바르탄, 먹힌 뒤 살펴보기 마지막 장  vs_page_home…"]:::src
  p12["바르탄, 먹힌 뒤 살펴보기 마지막 장  vs_page_home…"]:::src
  m_vartan_last_page["그 밖의 2곳"]:::src
  s_returned(["완료<br/>마지막 장을 오드릭에게 돌려주었다. 그는 뒷면에 사슬에 묶인 …"]):::done
  p13["오드릭 바르탄<br/>대화 calledan_odric/page<br/>(장부의 마지막 장을 내민다)"]:::src
  s_lost(["실패<br/>오드릭이 죽었다. 장부의 마지막 장을 받을 사람이 없다."]):::fail
  p14["왕도 칼레단의 오드릭 바르탄( odric )<br/> odric  죽음"]:::src
  p15["바르탄 영지의 오드릭 바르탄( odric )<br/> odric  죽음"]:::src
  Q -.-> p10
  Q -.-> p11
  Q -.-> p12
  Q -.-> p14
  Q -.-> p15
  Q -.-> p4
  Q -.-> p5
  Q -.-> p6
  Q -.-> p7
  Q -.-> p8
  Q -.-> p9
  m_vartan_last_page --> s_page
  n_vs_lamp_carried --> s_hall
  p1 --> Q
  p10 --> s_page
  p11 --> s_page
  p12 --> s_page
  p13 --> s_returned
  p14 --> s_lost
  p15 --> s_lost
  p2 --> Q
  p3 --> Q
  p4 --> s_lamp
  p5 --> s_hall
  p6 --> s_hall
  p7 --> s_letter
  p8 --> s_letter
  p9 --> s_page
  s_page -. "vartan_last_page" .-> p13
```

## 시작 조건

**맵 방문 `vartan_swallowed`**

- 맵 [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) (맵 방문) · `data/maps/vartan_swallowed.json:1`

**(`bell_5` 그리고 맵 방문 `amber_fields`)**

- 종 `bell_5` (조건 (`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced` 또는 `olune_released` 또는 `olune_given_to_king` 또는 `act3_started`); 종 5번째) · `data/content/bells.json:165`

**(`bell_5` 그리고 맵 방문 `amber_fields`)**

- 맵 [호박 평원](../02_World_and_Maps/amber_fields.md) (맵 방문) · `data/maps/amber_fields.json:1`

## 단계와 풀이 길

### lamp

일지 글: 집사 엠릭이 등을 넘겼다. 홀의 망령들은 불빛 아래에서 도로 사람이 되어 섰다.

영어: Emric the steward handed over the lamp. In its light the wraiths in the hall stood still, and were people again.

조건: 깃발 `vs_lamp_carried`

- 대화 [vartan_steward/lamp](../04_Dialogue_Database/vartan_steward.md#node-lamp) 「(등을 받아 든다)」 (조건 [동행: leonic]) → [`vs_lamp_carried`](../10_World_State_and_Flags/flags_stuv.md#vs_lamp_carried) · `data/dialogues/vartan_steward.json:341`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +900(맵별 배율 적용)

### hall

일지 글: 홀의 망령들을 쓰러뜨렸다. 집사는 아직 문간에 서 있다.

영어: We put down the wraiths in the hall. The steward's still at the door.

조건: (구역 정리 `manor` 그리고 아님 깃발 `vs_lamp_carried`)

- [바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 바르탄 장원 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:manor` · `data/maps/vartan_march.json:1510`
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 구역 등을 켜 둔 장원 (구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)) → `zone_cleared:manor` · `data/maps/vartan_swallowed.json:925`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 구역 정리 경험치
- `vs_lamp_carried`이(가) 꺼져 있어야 한다

### letter

일지 글: 2층 숨은 방에서 영주 부인의 편지를 찾았다. 첫 명단의 첫 이름은 부인 자신이었다.

영어: In the hidden room upstairs we found a letter from the lord's wife. The first name on the first list was her own.

조건: 깃발 `vartan_mother_letter`

- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 부치지 않은 편지 `vs_mother_letter` (살펴보기 성공) → [`vartan_mother_letter`](../10_World_State_and_Flags/flags_stuv.md#vartan_mother_letter) · `data/maps/vartan_swallowed.json:1470`
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 부치지 않은 편지 `vs_mother_letter` (살펴보기 실패) → [`vartan_mother_letter`](../10_World_State_and_Flags/flags_stuv.md#vartan_mother_letter) · `data/maps/vartan_swallowed.json:1470`

### page

일지 글: 장부의 마지막 장을 챙겼다. 오드릭은 칼레단에 있다. 가져다주자.

영어: We have the last page of the ledger. Odric is in Calledan. It ought to go back to him.

조건: 깃발 `vartan_last_page`

- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_given` (조건 `act1_refugees_given`; 살펴보기 성공) → [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page) · `data/maps/vartan_swallowed.json:1732`
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_given` (조건 `act1_refugees_given`; 살펴보기 실패) → [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page) · `data/maps/vartan_swallowed.json:1732`
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_home` (조건 `act1_odric_blackmailed` 그리고 꺼짐(`act1_refugees_given`); 살펴보기 성공) → [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page) · `data/maps/vartan_swallowed.json:1755`
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_home` (조건 `act1_odric_blackmailed` 그리고 꺼짐(`act1_refugees_given`); 살펴보기 실패) → [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page) · `data/maps/vartan_swallowed.json:1755`
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_saved` (조건 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`act1_refugees_given`); 살펴보기 성공) → [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page) · `data/maps/vartan_swallowed.json:1778`
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_saved` (조건 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`act1_refugees_given`); 살펴보기 실패) → [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page) · `data/maps/vartan_swallowed.json:1778`

### returned — 완료

일지 글: 마지막 장을 오드릭에게 돌려주었다. 그는 뒷면에 사슬에 묶인 열 사람의 이름을 적었다.

영어: We gave Odric back his last page. On the other side he wrote the names of the ten in chains.

조건: 깃발 `odric_page_returned`

- 대화 [calledan_odric/page](../04_Dialogue_Database/calledan_odric.md#node-page) 「(장부의 마지막 장을 내민다)」 (조건 `vartan_last_page` 그리고 꺼짐(`odric_page_returned`)) → [`odric_page_returned`](../10_World_State_and_Flags/flags_opqr.md#odric_page_returned) · `data/dialogues/calledan_odric.json:46`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +500(맵별 배율 적용)

### lost — 실패

일지 글: 오드릭이 죽었다. 장부의 마지막 장을 받을 사람이 없다.

영어: Odric is dead. There's no one left to take the last page.

조건: 깃발 `dead_odric`

- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`dead_odric`); `odric` 죽음) → [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric) · `data/maps/calledan.json:3549`
- [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); `odric` 죽음) → [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric) · `data/maps/vartan_march.json:737`

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric) | `odric_page_returned` |
| [`vs_steward_rested`](../10_World_State_and_Flags/flags_stuv.md#vs_steward_rested) | `vs_lamp_carried` |

## 결과가 바꾸는 것

**`vs_lamp_carried`** (단계 lamp)

- 대화 [calledan_odric/page](../04_Dialogue_Database/calledan_odric.md#node-page) 선택지 1 — 선택지 조건
- 대화 [calledan_odric/page](../04_Dialogue_Database/calledan_odric.md#node-page) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_0f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_1f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_2f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_3f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_4f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 맵 변화 `vs_lamp_carried` — 맵 변화: link
- 사건 장부 `d_vs_lamp_carried` — 사건 장부

**`vs_lamp_carried`** (단계 hall)

- 대화 [calledan_odric/page](../04_Dialogue_Database/calledan_odric.md#node-page) 선택지 1 — 선택지 조건
- 대화 [calledan_odric/page](../04_Dialogue_Database/calledan_odric.md#node-page) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_0f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_1f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_2f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_3f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_4f` — 굳은 사람·장면 인물 등장 조건
- [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 맵 변화 `vs_lamp_carried` — 맵 변화: link
- 사건 장부 `d_vs_lamp_carried` — 사건 장부

**`vartan_mother_letter`** (단계 letter)

- 대화 [calledan_odric/page_rest](../04_Dialogue_Database/calledan_odric.md#node-page_rest) 선택지 1 — 선택지 조건
- 대화 [calledan_odric/page_lit](../04_Dialogue_Database/calledan_odric.md#node-page_lit) 선택지 1 — 선택지 조건

**`vartan_last_page`** (단계 page)

- 대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) 선택지 1 — 선택지 조건

**`odric_page_returned`** (단계 returned)

- 대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)

**`dead_odric`** (단계 lost)

- [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)
- 이름의 책 `odric` — 이름의 책에 적힘
