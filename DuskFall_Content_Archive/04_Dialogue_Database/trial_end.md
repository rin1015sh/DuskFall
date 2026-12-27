# trial_end — 그늘진 제단

| 항목 | 내용 |
|---|---|
| 화자 | 그늘진 제단 / The Shaded Altar |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [해 없는 시험](../02_World_and_Maps/sunless_trial.md) |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 9(조건 0, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 0/8 방문 |
| 원본 | `data/dialogues/trial_end.json` |
| 기획 메모(원본 note_ko) | 해 없는 시험의 끝 — 넷 가운데 하나만 가져간다(tl_prize). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 구역 「올루네의 그늘」(`tl_altar`) · 조건이 맞는 동안 되풀이 · 우선순위 20 | 꺼짐(`tl_prize`) | `data/dialogues/trial_end.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/trial_end.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>북쪽 방에는 아무 장식도 없습니다. 제단…"]
  n1["words<br/>뒤에서 따라오던 발소리가 멈춥니다. 누구…"]
  n2["pick<br/>가까이 서자 물건마다 다른 냄새가 납니다…"]
  n3(["got_starsilver_greatsword<br/>별을 녹여 벼린 대검입니다. 쥐는 순간 …<br/>⚑tl_prize<br/>＋starsilver_greatsword"])
  class n3 fin
  n4(["got_devout_censer_mace<br/>철퇴 끝의 향로에서 연기가 한 줄기 오릅…<br/>⚑tl_prize<br/>＋devout_censer_mace"])
  class n4 fin
  n5(["got_gloves_of_the_spirit_fist<br/>장갑을 끼자 손이 비어 있는데도 무언가를…<br/>⚑tl_prize<br/>＋gloves_of_the_spirit_fist"])
  class n5 fin
  n6(["got_staff_of_arcane_might<br/>지팡이를 들자 벽에 적힌 글자들이 일제히…<br/>⚑tl_prize<br/>＋staff_of_arcane_might"])
  class n6 fin
  n7(["leave<br/>제단은 재촉하지 않습니다. 이곳에서는 아…"])
  class n7 fin
  n0 -->|"1. (동료를 돌아본다)"| n1
  n0 -->|"2. (제단에 다가선다)"| n2
  n0 -->|"3. (아직 고르지 않는다)"| n7
  n1 -->|"1. (제단에 다가선다)"| n2
  n2 -->|"1. (대검을 든다)"| n3
  n2 -->|"2. (철퇴를 든다)"| n4
  n2 -->|"3. (장갑을 든다)"| n5
  n2 -->|"4. (지팡이를 든다)"| n6
  n2 -->|"5. (아직 고르지 않는다)"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/trial_end.json:10` · 화자 그늘진 제단

> 북쪽 방에는 아무 장식도 없습니다. 제단 위에 네 가지 물건이 놓여 있고, 돌에는 짧은 글이 있습니다. 「[b]하나면 족하다.[/b] 나머지는 다음에 올 사람의 것이다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (동료를 돌아본다) | — | → [words](#node-words) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (제단에 다가선다) | — | → [pick](#node-pick) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (아직 고르지 않는다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node words

`data/dialogues/trial_end.json:11` · 화자 그늘진 제단

> 뒤에서 따라오던 발소리가 멈춥니다. 누구도 먼저 말하지 않습니다. 여기서는 조용한 것이 대답 같습니다.

조건부 대사 — [동행: bruna]일 때 위 글 대신:

> 브루나가 제단 앞에 무릎을 꿇습니다. 「[sad]…저, 여기 오는 게 꿈이었어요. 사제 견습 때요.[/sad] 시험에 떨어질까 봐 못 온다고 했는데. [smile]떨어질 데가 별이었네요.[/smile]」

조건부 대사 — [동행: sayra]일 때 위 글 대신:

> 사이라가 눈가리개를 고쳐 맵니다. 「여긴 눈이 필요 없네. …좋다. [slow]조금만 더 있다 가자.[/slow]」

조건부 대사 — [동행: isern]일 때 위 글 대신:

> 이세른이 손가락을 꼽습니다. 「시험이 넷인데 답이 전부 같아요. 덜 하는 쪽. [smile]제 스승님은 절대 통과 못 했을 거예요.[/smile]」

조건부 대사 — [동행: tis]일 때 위 글 대신:

> 티스가 숨을 길게 내쉽니다. 「거울 말이야. 나 거기서 한 백 가지 얼굴을 준비해 갔거든. [slow]걔가 하나도 안 속더라.[/slow]」

조건부 대사 — [동행: torvan]일 때 위 글 대신:

> 토르방이 방패를 내려놓고 앉습니다. 「넷이 서라고 하더군.」 그가 당신을 봅니다. 「[slow]쉬운 문제였다.[/slow]」

조건부 대사 — [동행: leonic]일 때 위 글 대신:

> 레오닉이 모자를 벗어 제단에 예를 갖춥니다. 「불을 켜지 않고도 길을 찾을 수 있다는 것을, [slow]저는 너무 늦게 배웠습니다.[/slow]」

조건부 대사 — [동행: iren]일 때 위 글 대신:

> 이렌이 벽에 기대어 웃습니다. 「별을 밟아 봤어요. [smile]자랑할 사람이 생기면 꼭 자랑할래요.[/smile]」

조건부 대사 — [동행: orso]일 때 위 글 대신:

> 오르소가 빈 객석에 절하듯 허리를 숙입니다. 「관객도 없고, 조명도 없고, 박수도 없고. [grin]내 평생 최고의 무대였어.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (제단에 다가선다) | — | → [pick](#node-pick) | 구현 완료 — 엔진 실행 | `11` |

### node pick

`data/dialogues/trial_end.json:12` · 화자 그늘진 제단

> 가까이 서자 물건마다 다른 냄새가 납니다. 비 온 뒤의 흙, 새벽 공기, 분필, 난로. 손이 먼저 가는 쪽이 있을 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (대검을 든다) | — | → [got_starsilver_greatsword](#node-got_starsilver_greatsword) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (철퇴를 든다) | — | → [got_devout_censer_mace](#node-got_devout_censer_mace) | 구현 완료 — 엔진 실행 | `12` |
| 3 | (장갑을 든다) | — | → [got_gloves_of_the_spirit_fist](#node-got_gloves_of_the_spirit_fist) | 구현 완료 — 엔진 실행 | `12` |
| 4 | (지팡이를 든다) | — | → [got_staff_of_arcane_might](#node-got_staff_of_arcane_might) | 구현 완료 — 엔진 실행 | `12` |
| 5 | (아직 고르지 않는다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node got_starsilver_greatsword

`data/dialogues/trial_end.json:13` · 화자 그늘진 제단 · **대화 끝**

> 별을 녹여 벼린 대검입니다. 쥐는 순간 칼날에 비친 별이 하나 늘어납니다. 당신 몫입니다. 나머지 셋은 천천히 돌 속으로 가라앉습니다.

도착 효과: 깃발 켬: [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize) / 아이템 얻음: [별은 대검](../07_Item_and_Equipment_Database/magic_weapons.md#starsilver_greatsword) ×1 / 경험치 +400(맵별 배율 적용)

### node got_devout_censer_mace

`data/dialogues/trial_end.json:14` · 화자 그늘진 제단 · **대화 끝**

> 철퇴 끝의 향로에서 연기가 한 줄기 오릅니다. 불을 붙인 사람은 없습니다. 나머지 셋은 천천히 돌 속으로 가라앉습니다.

도착 효과: 깃발 켬: [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize) / 아이템 얻음: [헌신의 향로 철퇴](../07_Item_and_Equipment_Database/magic_weapons.md#devout_censer_mace) ×1 / 경험치 +400(맵별 배율 적용)

### node got_gloves_of_the_spirit_fist

`data/dialogues/trial_end.json:15` · 화자 그늘진 제단 · **대화 끝**

> 장갑을 끼자 손이 비어 있는데도 무언가를 쥔 듯 묵직합니다. 나머지 셋은 천천히 돌 속으로 가라앉습니다.

도착 효과: 깃발 켬: [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize) / 아이템 얻음: [혼 주먹 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_spirit_fist) ×1 / 경험치 +400(맵별 배율 적용)

### node got_staff_of_arcane_might

`data/dialogues/trial_end.json:16` · 화자 그늘진 제단 · **대화 끝**

> 지팡이를 들자 벽에 적힌 글자들이 일제히 당신 쪽으로 기웁니다. 나머지 셋은 천천히 돌 속으로 가라앉습니다.

도착 효과: 깃발 켬: [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize) / 아이템 얻음: [비전 위력 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#staff_of_arcane_might) ×1 / 경험치 +400(맵별 배율 적용)

### node leave

`data/dialogues/trial_end.json:17` · 화자 그늘진 제단 · **대화 끝**

> 제단은 재촉하지 않습니다. 이곳에서는 아무것도 저물지 않으니까요.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [got_starsilver_greatsword](#node-got_starsilver_greatsword) | greet「(제단에 다가선다)」 → pick「(대검을 든다)」 | 깃발 켬: [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize)<br>아이템 얻음: [별은 대검](../07_Item_and_Equipment_Database/magic_weapons.md#starsilver_greatsword) ×1<br>경험치 +400(맵별 배율 적용) |
| [got_devout_censer_mace](#node-got_devout_censer_mace) | greet「(제단에 다가선다)」 → pick「(철퇴를 든다)」 | 깃발 켬: [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize)<br>아이템 얻음: [헌신의 향로 철퇴](../07_Item_and_Equipment_Database/magic_weapons.md#devout_censer_mace) ×1<br>경험치 +400(맵별 배율 적용) |
| [got_gloves_of_the_spirit_fist](#node-got_gloves_of_the_spirit_fist) | greet「(제단에 다가선다)」 → pick「(장갑을 든다)」 | 깃발 켬: [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize)<br>아이템 얻음: [혼 주먹 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_spirit_fist) ×1<br>경험치 +400(맵별 배율 적용) |
| [got_staff_of_arcane_might](#node-got_staff_of_arcane_might) | greet「(제단에 다가선다)」 → pick「(지팡이를 든다)」 | 깃발 켬: [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize)<br>아이템 얻음: [비전 위력 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#staff_of_arcane_might) ×1<br>경험치 +400(맵별 배율 적용) |
| [leave](#node-leave) | greet「(아직 고르지 않는다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tl_prize`](../10_World_State_and_Flags/flags_stuv.md#tl_prize) | 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 단계 prize (완료) |
