# sq_magpie — 까치

| 항목 | 내용 |
|---|---|
| 화자 | 까치 / The Magpie |
| 인물 | [까치](../03_NPC_Database/ashbrook_vale__magpie_mother.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 5(조건 3, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 3/6 방문 |
| 원본 | `data/dialogues/sq_magpie.json` |
| 기획 메모(원본 note_ko) | 왼짝 장화 — 새끼를 둥지에 돌려주면 bt_nest(모기가 장화를 준다). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [까치](../03_NPC_Database/ashbrook_vale__magpie_mother.md)에게 말 걸기(칸 9,50) | 조건 없음(항상) | `data/maps/ashbrook_vale.json:550` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `bt_nest` | [thanks](#node-thanks) | `data/dialogues/sq_magpie.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [peck](#node-peck) | `data/dialogues/sq_magpie.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" bt_nest "| n4
  n0["peck<br/>바위 꼭대기에 나뭇가지와 천 조각과 숟가…"]
  n1(["home<br/>새끼가 형제들 사이로 비집고 들어갑니다.…<br/>⚑bt_nest<br/>금화+1"])
  class n1 fin
  n2(["talk<br/>「하나! 하나 없다! 셋이었다! 세다가 …<br/>⚑bt_kid_hint"])
  class n2 fin
  n3(["spoon<br/>은숟가락입니다. 손잡이에 불탄 농가의 문…<br/>⚑bt_spoon<br/>＋grave_silver"])
  class n3 fin
  n4["thanks<br/>까치가 당신을 알아보고 고개를 까딱합니다…"]
  n5(["leave<br/>까치는 당신이 내려가는 내내 욕처럼 들리…"])
  class n5 fin
  n0 -->|"🔒1. (새끼를 빈자리에 내려놓는다)"| n1
  n0 -->|"🔒2. 하나 떨어뜨렸죠? 고블린 아이가 …"| n2
  n0 -->|"🔒3. (둥지의 숟가락을 슬쩍한다)"| n3
  n0 -->|"4. (쪼이기 전에 내려간다)"| n5
  n4 -->|"1. (내려간다)"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node peck

`data/dialogues/sq_magpie.json:10` · 화자 까치

> 바위 꼭대기에 나뭇가지와 천 조각과 숟가락으로 지은 둥지가 있습니다. 까치가 날개를 펴고 당신의 이마를 노립니다. 둥지 안에는 새끼가 둘, 그리고 빈자리가 하나 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (새끼를 빈자리에 내려놓는다) | [소지품: magpie_chick] | → [home](#node-home)<br>아이템 잃음: [까치 새끼](../07_Item_and_Equipment_Database/item_misc.md#magpie_chick) ×1 | 구현 완료 — 엔진 실행 | `10` |
| 2 | 하나 떨어뜨렸죠? 고블린 아이가 데리고 있어요. | [주문 보유: speak_with_animals] 그리고 꺼짐(`bt_nest`) | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (둥지의 숟가락을 슬쩍한다) | 꺼짐(`bt_spoon`) | → [spoon](#node-spoon) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | (쪼이기 전에 내려간다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node home

`data/dialogues/sq_magpie.json:11` · 화자 까치 · **대화 끝**

> 새끼가 형제들 사이로 비집고 들어갑니다. 까치는 셋을 하나씩 부리로 세어 보고, 처음부터 다시 셉니다. [b]셋입니다.[/b] 까치가 당신의 머리 위를 한 바퀴 돌더니, 둥지에서 반짝이는 것 하나를 물어다 발치에 떨어뜨립니다. 동전이군요.

도착 효과: 깃발 켬: [`bt_nest`](../10_World_State_and_Flags/flags_abc.md#bt_nest) / 금화 +1 / 경험치 +40(맵별 배율 적용)

### node talk

`data/dialogues/sq_magpie.json:12` · 화자 까치 · **대화 끝**

> 「[surprise]하나! 하나 없다! 셋이었다! 세다가 졸았다![/surprise] 초록 작은 것, 하나 있다? 초록 작은 것, [b]먹나?[/b]」 안 먹는다고 하자 까치가 날개를 접습니다. 「데려와. 반짝이 준다. [slow]하나 준다.[/slow]」

도착 효과: 깃발 켬: [`bt_kid_hint`](../10_World_State_and_Flags/flags_abc.md#bt_kid_hint)

### node spoon

`data/dialogues/sq_magpie.json:13` · 화자 까치 · **대화 끝**

> 은숟가락입니다. 손잡이에 불탄 농가의 문장과 같은 [b]사과 무늬[/b]가 새겨져 있군요. 당신의 이마에는 부리 자국이 두 개 생겼습니다.

도착 효과: 깃발 켬: [`bt_spoon`](../10_World_State_and_Flags/flags_abc.md#bt_spoon) / 아이템 얻음: [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) ×1

### node thanks

`data/dialogues/sq_magpie.json:14` · 화자 까치

> 까치가 당신을 알아보고 고개를 까딱합니다. 둥지에서 입 셋이 한꺼번에 벌어집니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (내려간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node leave

`data/dialogues/sq_magpie.json:15` · 화자 까치 · **대화 끝**

> 까치는 당신이 내려가는 내내 욕처럼 들리는 소리를 냅니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [home](#node-home) | peck「(새끼를 빈자리에 내려놓는다)」 | 깃발 켬: [`bt_nest`](../10_World_State_and_Flags/flags_abc.md#bt_nest)<br>금화 +1<br>경험치 +40(맵별 배율 적용) |
| [talk](#node-talk) | peck「하나 떨어뜨렸죠? 고블린 아이가 데리고 있어요.」 | 깃발 켬: [`bt_kid_hint`](../10_World_State_and_Flags/flags_abc.md#bt_kid_hint) |
| [spoon](#node-spoon) | peck「(둥지의 숟가락을 슬쩍한다)」 | 깃발 켬: [`bt_spoon`](../10_World_State_and_Flags/flags_abc.md#bt_spoon)<br>아이템 얻음: [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) ×1 |
| [leave](#node-leave) | thanks「(내려간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bt_nest`](../10_World_State_and_Flags/flags_abc.md#bt_nest) | 대화 [sq_midge/again](../04_Dialogue_Database/sq_midge.md#node-again) 선택지 1 — 선택지 조건<br>대화 [sq_midge/again](../04_Dialogue_Database/sq_midge.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 nest |
| [`bt_kid_hint`](../10_World_State_and_Flags/flags_abc.md#bt_kid_hint) | ⚠ 쓰는 곳 없음 |
| [`bt_spoon`](../10_World_State_and_Flags/flags_abc.md#bt_spoon) | 이 대화 안에서만 쓰임 |
