# beast_farm_wolves — 귀가 찢긴 늑대

| 항목 | 내용 |
|---|---|
| 화자 | 귀가 찢긴 늑대 / Torn-Eared Wolf |
| 인물 | [귀가 찢긴 늑대](../03_NPC_Database/_voices.md#voicebeast_farm_wolves) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | hostile |
| 규모 | 노드 6 · 선택지 7(조건 3, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 0/6 방문 |
| 원본 | `data/dialogues/beast_farm_wolves.json` |
| 기획 메모(원본 note_ko) | 불탄 농가의 늑대 둘 — 짐승의 말이나 다루는 솜씨가 있으면 싸움 없이 끝난다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 세력 `vale_wolves` | (`animals` 또는 [숙련: animal_handling] 또는 [직업: druid] 또는 [직업: ranger]) | `data/dialogues/beast_farm_wolves.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/beast_farm_wolves.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>늑대가 이빨을 드러내고 있지만 달려들지는…"]
  n1["speech<br/>「동쪽 굴. 저녁이 왔다. 새끼 넷. 하…"]
  n2(["trust<br/>늑대가 먼저 고개를 돌립니다. 그러자 헛…<br/>⚑vale_wolves_spared<br/>☮ 평화"])
  class n2 fin
  n3(["leave<br/>「강. 물고기.」 늑대가 코로 새끼 셋을…<br/>⚑vale_wolves_spared<br/>⚑den_pup_known<br/>☮ 평화"])
  class n3 fin
  n4(["fed<br/>늑대는 햄 냄새를 맡더니 한 입도 먹지 …<br/>⚑vale_wolves_spared<br/>☮ 평화"])
  class n4 fin
  n5(["bite<br/>늑대의 귀가 뒤로 납작하게 눕습니다. 두…<br/>⚔ 전투"])
  class n5 fight
  n0 -->|"🔒1. 왜 여기 있어? 여긴 불 냄새가 …"| n1
  n0 -->|"2. 성공: (몸을 낮추고 옆으로 돌아앉는다.…  동물 조련 지혜 DC 12 "| n2
  n0 -.->|"2. 실패: (몸을 낮추고 옆으로 돌아앉는다.…"| n5
  n0 -->|"🔒3. (햄을 꺼내 던져 준다)"| n4
  n0 -->|"4. (무기를 들고 헛간 쪽으로 간다)"| n5
  n1 -->|"1. 아니. 북쪽 강가에 빈 굴이 있어…"| n3
  n1 -->|"🔒2. (가진 햄을 내려놓는다)"| n4
  n1 -->|"3. (대답 대신 무기를 든다)"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/beast_farm_wolves.json:10` · 화자 귀가 찢긴 늑대

> 늑대가 이빨을 드러내고 있지만 달려들지는 않습니다. 다른 한 마리는 무너진 헛간 앞에서 꼼짝도 하지 않습니다. 가만히 들어 보니 헛간 안에서 [whisper]아주 작은 소리[/whisper]가 납니다. 아무래도 무언가를 지키고 있는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 여기 있어? 여긴 불 냄새가 나는데. | `animals` | → [speech](#node-speech) | 구현 완료 — 엔진 실행 | `11` |
| 2 | (몸을 낮추고 옆으로 돌아앉는다. 눈은 마주치지 않는다) | 🎲 동물 조련(지혜) DC 12 | 성공 → [trust](#node-trust)<br>실패 → [bite](#node-bite)<br>실패 대답: 몸을 낮추고 돌아앉는데, 옷에 밴 탄내가 늑대 쪽으로 흘러갑니다. 늑대의 귀가 뒤로 납작하게 눕습니다. 불탄 집에서 지내는 짐승이 그 냄새를 좋아할 리 없습니다. 두 마리가 헛간을 등지고 나란히 서고, 안에서 나던 작은 소리가 뚝 그칩니다. | 구현 완료 — 엔진 실행 | `12` |
| 3 | (햄을 꺼내 던져 준다) | [소지품: honeyed_ham] | → [fed](#node-fed)<br>아이템 잃음: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×1 | 구현 완료 — 엔진 실행 | `13` |
| 4 | (무기를 들고 헛간 쪽으로 간다) | — | → [bite](#node-bite) | 구현 완료 — 엔진 실행 | `14` |

### node speech

`data/dialogues/beast_farm_wolves.json:16` · 화자 귀가 찢긴 늑대

> 「[wary]동쪽 굴. 저녁이 왔다. 새끼 넷. 하나는 안 깼다. 셋을 물고 뛰었다. 저기.[/wary]」 늑대가 헛간을 돌아봤다가, 다시 당신 냄새를 맡습니다. 「[wary]너. 탄 냄새. 사람이 불을 들고 오면 문다. [drop]불을 들었나.[/drop][/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아니. 북쪽 강가에 빈 굴이 있어. 거긴 사람이 안 가. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `17` |
| 2 | (가진 햄을 내려놓는다) | [소지품: honeyed_ham] | → [fed](#node-fed)<br>아이템 잃음: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×1 | 구현 완료 — 엔진 실행 | `18` |
| 3 | (대답 대신 무기를 든다) | — | → [bite](#node-bite) | 구현 완료 — 엔진 실행 | `19` |

### node trust

`data/dialogues/beast_farm_wolves.json:21` · 화자 귀가 찢긴 늑대 · **대화 끝**

> 늑대가 먼저 고개를 돌립니다. 그러자 헛간에서 새끼 셋이 기어 나오고, 그중 한 마리는 당신 장화 끈을 물고 늘어집니다. 어미가 새끼를 하나씩 물어 북쪽으로 옮깁니다. 이제 싸울 일은 없겠습니다.

도착 효과: 깃발 켬: [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared) / 평화: 귀가 찢긴 늑대이(가) 중립이 됨

### node leave

`data/dialogues/beast_farm_wolves.json:22` · 화자 귀가 찢긴 늑대 · **대화 끝**

> 「강. 물고기.」 늑대가 코로 새끼 셋을 깨워 데리고 나갑니다. 그러다 한 번 멈춰 서서 당신을 돌아봅니다. 「동쪽 굴에 가면, 안 깬 하나가 있다. 밟지 마라.」

도착 효과: 깃발 켬: [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared) / 깃발 켬: [`den_pup_known`](../10_World_State_and_Flags/flags_def.md#den_pup_known) / 평화: 귀가 찢긴 늑대이(가) 중립이 됨

### node fed

`data/dialogues/beast_farm_wolves.json:23` · 화자 귀가 찢긴 늑대 · **대화 끝**

> 늑대는 햄 냄새를 맡더니 한 입도 먹지 않고 헛간 안으로 물고 들어갑니다. 곧 안에서 서로 먹겠다고 다투는 소리가 납니다. 이윽고 새끼 셋이 배가 동그래져서는 어미를 따라 북쪽으로 떠납니다.

도착 효과: 깃발 켬: [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared) / 평화: 귀가 찢긴 늑대이(가) 중립이 됨

### node bite

`data/dialogues/beast_farm_wolves.json:24` · 화자 귀가 찢긴 늑대 · **대화 끝**

> 늑대의 귀가 뒤로 납작하게 눕습니다. 두 마리가 헛간을 등지고 나란히 섭니다. 헛간에서 나던 작은 소리도 뚝 그쳤습니다. 이제 한 발짝도 물러서지 않을 겁니다.

도착 효과: **전투 시작/적대**: 귀가 찢긴 늑대와 그 세력

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [trust](#node-trust) | greet「(몸을 낮추고 옆으로 돌아앉는다. 눈은 마주치지…」(성공) | 깃발 켬: [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared)<br>평화: 귀가 찢긴 늑대이(가) 중립이 됨 |
| [leave](#node-leave) | greet「왜 여기 있어? 여긴 불 냄새가 나는데.」 → speech「아니. 북쪽 강가에 빈 굴이 있어. 거긴 사람이…」 | 깃발 켬: [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared)<br>깃발 켬: [`den_pup_known`](../10_World_State_and_Flags/flags_def.md#den_pup_known)<br>평화: 귀가 찢긴 늑대이(가) 중립이 됨 |
| [fed](#node-fed) | greet「(햄을 꺼내 던져 준다)」 | 깃발 켬: [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared)<br>평화: 귀가 찢긴 늑대이(가) 중립이 됨 |
| [bite](#node-bite) ⚔ | greet「(몸을 낮추고 옆으로 돌아앉는다. 눈은 마주치지…」(실패) | **전투 시작/적대**: 귀가 찢긴 늑대와 그 세력 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared) | 퀘스트 [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) — 퀘스트 단계 farm_spared<br>사건 장부 `d_vale_wolves_spared` — 사건 장부 |
| [`den_pup_known`](../10_World_State_and_Flags/flags_def.md#den_pup_known) | 대화 [beast_den_alpha/greet](../04_Dialogue_Database/beast_den_alpha.md#node-greet) 선택지 1 — 선택지 조건 |
