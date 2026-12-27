# orso_relics — 오르소 케인

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 케인 / Orso Kane |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 5(조건 1, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 2/5 방문 |
| 원본 | `data/dialogues/orso_relics.json` |
| 기획 메모(원본 note_ko) | [C-오르소-1] 바르탄 장원 유물 창고. 헌납된 이들의 물건 11년 치. 챙기기(orso_took_loot) / 피난민 캠프에 돌려주기(orso_returned_relics) / 두기(orso_left_relics). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 「relic_vault」(`relic_vault`) · 필요한 인물 `orso` | ([동행: orso] 또는 `orso_freed`) | `data/dialogues/orso_relics.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/orso_relics.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>창고 선반마다 이름표가 붙은 상자가 빼곡…"]
  n1["tis<br/>상자 하나를 집어 든 티스가 이름표를 보…"]
  n2(["took<br/>「역시 동업자, 말이 통하네. 이름표야 …<br/>⚑orso_took_loot<br/>금화+250"])
  class n2 fin
  n3(["returned<br/>「돌려준다고? 이걸? 공짜로?」 오르소가…<br/>⚑orso_returned_relics"])
  class n3 fin
  n4(["left<br/>「아깝다. 아까워 죽겠는데… 이상하게 손…<br/>⚑orso_left_relics"])
  class n4 fin
  n0 -->|"🔒1.  티스  (티스가 상자 하나의 이…"| n1
  n0 -->|"2. 다 가져가자. 주인들은 안 돌아와…"| n2
  n0 -->|"3. 피난민 캠프에 돌려주자. 가족이 …"| n3
  n0 -->|"4. 손대지 말자. 이름표가 붙어 있잖…"| n4
  n1 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/orso_relics.json:10` · 화자 오르소 케인

> 창고 선반마다 이름표가 붙은 상자가 빼곡합니다. 상자 안에는 반지와 편지, 털실 모자 같은 것이 들어 있습니다. 오르소가 휘파람을 붑니다. 「[grin]이야, 11년 치! 영주님 금고 이자보다 낫겠는데. 자, 동업자, 어떻게 나눌까? 반반? 아니면 내가 감정 수수료 얹어서 6할?[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [티스] (티스가 상자 하나의 이름표를 본다) | [동행: tis] | → [tis](#node-tis) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 다 가져가자. 주인들은 안 돌아와. | — | → [took](#node-took) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 피난민 캠프에 돌려주자. 가족이 있을 거야. | — | → [returned](#node-returned) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `13` |
| 4 | 손대지 말자. 이름표가 붙어 있잖아. | — | → [left](#node-left) | 구현 완료 — 엔진 실행 | `14` |

### node tis

`data/dialogues/orso_relics.json:16` · 화자 오르소 케인

> 상자 하나를 집어 든 티스가 이름표를 보고 그대로 굳어 버립니다. 티스: 「[surprise][tremble]…'바렌'.[/tremble] 이다 아줌마 남편이야. 이 반지.[/surprise]」 오르소도 휘파람을 그칩니다. 「아는 사람이야? 그럼 이건 빼 줄게. 나도 그 정도 예의는 있어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `17` |

### node took

`data/dialogues/orso_relics.json:19` · 화자 오르소 케인 · **대화 끝**

> 「[grin]역시 동업자, 말이 통하네. 이름표야 떼면 그만이고, 편지는 불쏘시개, [fade]반지는—[/fade][/grin]」 신이 나서 상자를 열던 오르소의 손이 멎습니다. 안에 든 것은 아주 작은 털실 모자입니다. 오르소는 그것만 선반에 도로 올려놓습니다. 「…이건 안 팔려. 가자.」

도착 효과: 깃발 켬: [`orso_took_loot`](../10_World_State_and_Flags/flags_opqr.md#orso_took_loot) / 금화 +250

### node returned

`data/dialogues/orso_relics.json:20` · 화자 오르소 케인 · **대화 끝**

> 「[surprise][b]돌려준다고? 이걸? 공짜로?[/b][/surprise]」 오르소가 펄쩍 뛰더니, 이름표를 하나씩 뒤집어 보면서 말이 느려집니다. 「…하긴, 이름 붙은 물건은 잘 안 팔려. 그래, 그래, 돌려주자고. 대신 내가 들고 간다. 박수는 나한테 오게.」

도착 효과: 깃발 켬: [`orso_returned_relics`](../10_World_State_and_Flags/flags_opqr.md#orso_returned_relics) / 경험치 +150(맵별 배율 적용)

### node left

`data/dialogues/orso_relics.json:21` · 화자 오르소 케인 · **대화 끝**

> 「[tired]아깝다. 아까워 죽겠는데… 이상하게 손이 안 가긴 하네. 남이 턴 집을 또 터는 건, 뭐랄까, 앙코르도 없는데 다시 나가는 거지. 품위가 없어.[/tired]」

도착 효과: 깃발 켬: [`orso_left_relics`](../10_World_State_and_Flags/flags_opqr.md#orso_left_relics)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [took](#node-took) | greet「다 가져가자. 주인들은 안 돌아와.」 | 깃발 켬: [`orso_took_loot`](../10_World_State_and_Flags/flags_opqr.md#orso_took_loot)<br>금화 +250 |
| [returned](#node-returned) | greet「피난민 캠프에 돌려주자. 가족이 있을 거야.」 | 깃발 켬: [`orso_returned_relics`](../10_World_State_and_Flags/flags_opqr.md#orso_returned_relics)<br>경험치 +150(맵별 배율 적용) |
| [left](#node-left) | greet「손대지 말자. 이름표가 붙어 있잖아.」 | 깃발 켬: [`orso_left_relics`](../10_World_State_and_Flags/flags_opqr.md#orso_left_relics) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`orso_took_loot`](../10_World_State_and_Flags/flags_opqr.md#orso_took_loot) | 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건<br>대화 [camp_orso_act2/greet](../04_Dialogue_Database/camp_orso_act2.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [recruit_orso_camp/greet](../04_Dialogue_Database/recruit_orso_camp.md#node-greet) — 조건부 대사<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 took |
| [`orso_returned_relics`](../10_World_State_and_Flags/flags_opqr.md#orso_returned_relics) | 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건<br>대화 [camp_orso_act1/greet](../04_Dialogue_Database/camp_orso_act1.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [recruit_orso_camp/greet](../04_Dialogue_Database/recruit_orso_camp.md#node-greet) — 조건부 대사<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 returned |
| [`orso_left_relics`](../10_World_State_and_Flags/flags_opqr.md#orso_left_relics) | 퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 left |
