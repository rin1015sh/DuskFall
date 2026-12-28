# recruit_iren_camp — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md) |
| 태도 | friendly |
| 규모 | 노드 9 · 선택지 15(조건 4, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 3/9 방문 |
| 원본 | `data/dialogues/recruit_iren_camp.json` |
| 기획 메모(원본 note_ko) | [C-이렌-1 뒤] 호송을 마친 밤, 이렌이 야영지로 찾아온다. 마음이 상했으면(cool) 이백 냥의 무게를 묻고, 답이 가벼우면 하룻밤 더 생각한다(wait_iren). 돌려보내면(iren_went_home) 저녁의 집 쉼터 계단에 선다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숲속 캠프](../02_World_and_Maps/camp.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 13,21) | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | `data/maps/camp.json:317` |
| [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 13,21) | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | `data/maps/camp_amber.json:322` |
| [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 13,21) | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | `data/maps/camp_ash.json:316` |
| [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 13,21) | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | `data/maps/camp_cave.json:308` |
| [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 13,21) | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | `data/maps/camp_city.json:283` |
| [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 13,21) | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | `data/maps/camp_crag.json:336` |
| [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 13,21) | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | `data/maps/camp_march.json:336` |
| [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 13,21) | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | `data/maps/camp_marsh.json:311` |
| [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 13,21) | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | `data/maps/camp_snow.json:317` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wait_iren` | [waiting](#node-waiting) | `data/dialogues/recruit_iren_camp.json:8` |
| 2 | `iren_weighed` | [morning](#node-morning) | `data/dialogues/recruit_iren_camp.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_iren_camp.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" wait_iren "| n4
  S -->|" iren_weighed "| n5
  n0["greet<br/>이렌이 모닥불에서 가장 먼 자리에 앉아 …"]
  n1["why<br/>「여쭤본 분이 당신뿐이라서요.」 이렌은 …"]
  n2["price<br/>이렌은 고개를 젓지도, 끄덕이지도 않습니…"]
  n3(["light<br/>「그렇구나.」 이렌은 정말로 몰랐던 것을…<br/>⚑wait_iren<br/>⚑iren_weighed"])
  class n3 fin
  n4(["waiting<br/>이렌은 눈을 뜬 채 불을 보고 있습니다.…"])
  class n4 fin
  n5["morning<br/>이렌이 담요를 네모나게 개어 놓고 당신을…"]
  n6(["join<br/>이렌이 숨을 들이쉽니다. 이번에는 끝까지…<br/>⚑iren_recruited<br/>＋동료"])
  class n6 fin
  n7(["home<br/>「…네. 그게 맞을 거예요.」 이렌이 일…<br/>⚑iren_went_home"])
  class n7 fin
  n8(["leave<br/>「네. 여기 있을게요. 조용히요.」"])
  class n8 fin
  n0 -->|"1. 왜 온 거예요?"| n1
  n0 -->|"🔒2. 같이 가요. 이번엔 걸어야 할 줄…"| n2
  n0 -->|"🔒3. 같이 가요. 이번엔 걸어야 할 줄…"| n6
  n0 -->|"4. 저녁의 집으로 돌아가요. 여기 있…"| n7
  n0 -->|"5. 불 쬐고 있어요. 나중에 얘기해요…"| n8
  n1 -->|"🔒1. 같이 가요. 이번엔 걸어야 할 줄…"| n2
  n1 -->|"🔒2. 같이 가요. 이번엔 걸어야 할 줄…"| n6
  n1 -->|"3. 저녁의 집으로 돌아가요. 여기 있…"| n7
  n1 -->|"4. 불 쬐고 있어요. 나중에 얘기해요…"| n8
  n2 -->|"1. 무거워요. 생각보다 훨씬."| n6
  n2 -->|"2. 가벼워요. 벌써 반은 썼어요."| n3
  n2 -->|"3. 그건 당신이 상관할 일이 아니에요…"| n3
  n5 -->|"1. 그래요. 같이 가요."| n6
  n5 -->|"2. 저녁의 집으로 돌아가요."| n7
  n5 -->|"3. 아직 모르겠어요."| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_iren_camp.json:10` · 화자 이렌 콜

> 이렌이 모닥불에서 가장 먼 자리에 앉아 있습니다. 언제 왔는지 아무도 못 봤습니다. 「[whisper]깨울 생각은 아니었어요. 예순아홉 분은 넘으셨어요. 다들 안 아프대요.[/whisper] 그런데 하스킨 씨 손을 놓은 뒤로, 제 손이 따뜻해요. 이게 왜 이러는지 여쭤볼 분이 없어서요.」

조건부 대사 — `iren_convoy_complete`일 때 위 글 대신:

> 이렌이 모닥불에서 가장 먼 자리에 앉아 있습니다. 언제 왔는지 아무도 못 봤습니다. 「[whisper]깨울 생각은 아니었어요. 일흔 분 다 넘으셨어요.[/whisper] 넘으면 안 아프다고 제가 그랬잖아요. 하스킨 씨는 안 아파졌는데, 얼굴은 울던 그대로예요. [sad]그것까지는 제가 말씀을 안 드렸어요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 온 거예요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `11` |
| 2 | 같이 가요. 이번엔 걸어야 할 줄도 없잖아요. | [마음이 상함(호감 0 미만): iren] | → [price](#node-price) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 같이 가요. 이번엔 걸어야 할 줄도 없잖아요. | 꺼짐([마음이 상함(호감 0 미만): iren]) | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(dead) · 엔진 실행 | `13` |
| 4 | 저녁의 집으로 돌아가요. 여기 있을 사람이 아니에요. | — | → [home](#node-home) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 불 쬐고 있어요. 나중에 얘기해요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node why

`data/dialogues/recruit_iren_camp.json:17` · 화자 이렌 콜

> 「여쭤본 분이 당신뿐이라서요.」 이렌은 자기 손바닥을 들여다봅니다. 「원장님은 늘 정해 주셨고, 저는 그게 편했어요. 그런데 오늘은 손을 잡으면서 자꾸 생각이 났어요. 이분은 어떻게 하고 싶으실까. [tremble]십 년 동안 한 번도 안 여쭤봤더라고요.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 가요. 이번엔 걸어야 할 줄도 없잖아요. | [마음이 상함(호감 0 미만): iren] | → [price](#node-price) | 구현 완료 — 엔진 실행 | `18` |
| 2 | 같이 가요. 이번엔 걸어야 할 줄도 없잖아요. | 꺼짐([마음이 상함(호감 0 미만): iren]) | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `19` |
| 3 | 저녁의 집으로 돌아가요. 여기 있을 사람이 아니에요. | — | → [home](#node-home) | 구현 완료 — 엔진 실행 | `20` |
| 4 | 불 쬐고 있어요. 나중에 얘기해요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `21` |

### node price

`data/dialogues/recruit_iren_camp.json:23` · 화자 이렌 콜

> 이렌은 고개를 젓지도, 끄덕이지도 않습니다. 「이백 냥이요. 받으셨잖아요. 나쁘다는 말이 아니에요. 저는 이백 냥이 어떤 건지 잘 몰라서요. [slow]그건, 무거워요?[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무거워요. 생각보다 훨씬. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `24` |
| 2 | 가벼워요. 벌써 반은 썼어요. | — | → [light](#node-light) | 구현 완료 — 엔진 실행 | `25` |
| 3 | 그건 당신이 상관할 일이 아니에요. | — | → [light](#node-light) | 구현 완료 — 엔진 실행 | `26` |

### node light

`data/dialogues/recruit_iren_camp.json:28` · 화자 이렌 콜 · **대화 끝**

> 「그렇구나.」 이렌은 정말로 몰랐던 것을 배운 얼굴입니다. 「그럼 오늘은 같이 못 가겠어요. 저는 이제 막 무거워졌거든요. [sad]한 밤만 더 여기 있어도 될까요. 돌아가는 길이 어두워서요.[/sad]」

도착 효과: 깃발 켬: [`wait_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_iren) / 깃발 켬: [`iren_weighed`](../10_World_State_and_Flags/flags_ghij.md#iren_weighed)

### node waiting

`data/dialogues/recruit_iren_camp.json:29` · 화자 이렌 콜 · **대화 끝**

> 이렌은 눈을 뜬 채 불을 보고 있습니다. 「[whisper]아직 밤이에요. 조금만 더 생각할게요.[/whisper]」

### node morning

`data/dialogues/recruit_iren_camp.json:30` · 화자 이렌 콜

> 이렌이 담요를 네모나게 개어 놓고 당신을 기다리고 있습니다. 「하룻밤 생각했어요. 안 무거운 분 옆에도, 무거운 사람이 하나는 있어야 할 것 같아서요. 제가 할게요, 그거.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래요. 같이 가요. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `31` |
| 2 | 저녁의 집으로 돌아가요. | — | → [home](#node-home) | 구현 완료 — 엔진 실행 | `32` |
| 3 | 아직 모르겠어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `33` |

### node join

`data/dialogues/recruit_iren_camp.json:35` · 화자 이렌 콜 · **대화 끝**

> 이렌이 숨을 들이쉽니다. 이번에는 끝까지 들이쉬고, 내쉽니다. 「[smile]경계 안까지 같이 갈게요. 원장님께 소개해 드릴게요. 낙인을 거둬 주실 거예요.[/smile] …그리고 저도, 여쭤볼 게 생겼어요. 원장님께요.」

도착 효과: 깃발 켬: [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) / 동료 영입: 이렌 콜

### node home

`data/dialogues/recruit_iren_camp.json:36` · 화자 이렌 콜 · **대화 끝**

> 「…네. 그게 맞을 거예요.」 이렌이 일어나 옷자락의 재를 텁니다. 「불, 고마웠어요. 여기 불은 줄어드네요. [sad]보고 있으니까 좀 무섭고, 좋았어요.[/sad]」

도착 효과: 깃발 켬: [`iren_went_home`](../10_World_State_and_Flags/flags_ghij.md#iren_went_home)

### node leave

`data/dialogues/recruit_iren_camp.json:37` · 화자 이렌 콜 · **대화 끝**

> 「네. 여기 있을게요. 조용히요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [light](#node-light) | greet「같이 가요. 이번엔 걸어야 할 줄도 없잖아요.」 → price「가벼워요. 벌써 반은 썼어요.」 | 깃발 켬: [`wait_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_iren)<br>깃발 켬: [`iren_weighed`](../10_World_State_and_Flags/flags_ghij.md#iren_weighed) |
| [waiting](#node-waiting) | 바로 | 변화 없음 |
| [join](#node-join) | morning「그래요. 같이 가요.」 | 깃발 켬: [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited)<br>동료 영입: 이렌 콜 |
| [home](#node-home) | morning「저녁의 집으로 돌아가요.」 | 깃발 켬: [`iren_went_home`](../10_World_State_and_Flags/flags_ghij.md#iren_went_home) |
| [leave](#node-leave) | morning「아직 모르겠어요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`wait_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_iren) | 이 대화 안에서만 쓰임 |
| [`iren_weighed`](../10_World_State_and_Flags/flags_ghij.md#iren_weighed) | 이 대화 안에서만 쓰임 |
| [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) | 대화 [abbess_serei/greet](../04_Dialogue_Database/abbess_serei.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [bond_iren_2](../04_Dialogue_Database/bond_iren_2.md) — 긴 휴식 장면 조건<br>대화 [bond_iren_2](../04_Dialogue_Database/bond_iren_2.md) — 캠프 대화 조건<br>대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) — 구역 진입 대화 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_guard`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `iren_recruited` — 맵 변화: unlock<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `cloister` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `chapel` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `abbess_hall` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `dormitory` — 출입 허락 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 시작<br>에필로그 `iren` — 에필로그 묶음 iren<br>에필로그 `iren/iren_11` — 에필로그 장면 |
| [`iren_went_home`](../10_World_State_and_Flags/flags_ghij.md#iren_went_home) | [숲속 캠프](../02_World_and_Maps/camp.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함) |
