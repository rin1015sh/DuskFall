# gw_mother — 어미버섯

| 항목 | 내용 |
|---|---|
| 화자 | 어미버섯 / The Mother Cap |
| 인물 | [어미버섯](../03_NPC_Database/mother_cap.md) |
| 상태 | **구현 완료** |
| 맵 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 태도 | hostile |
| 규모 | 노드 9 · 선택지 19(조건 3, 판정 4) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 19/19 실행, 줄거리 시뮬레이션이 노드 4/9 방문 |
| 원본 | `data/dialogues/gw_mother.json` |
| 기획 메모(원본 note_ko) | 우두머리. 재움(심지 → 지팡이)·살려 둠(꿈 하나 → 갓)·태움(싸움). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)에게 말 걸기(칸 308,12) | 꺼짐(`gw_mother_asleep`) | `data/maps/greyear_warren.json:15` |
| 구역 진입: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 구역 「어미버섯 굴」(`mother_cap`) · 필요한 인물 `mother_cap` | 꺼짐(`gw_mother_asleep`) 그리고 꺼짐(`gw_mother_spared`) 그리고 꺼짐(`gw_mother_burned`) | `data/dialogues/gw_mother.json:9` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `gw_mother_spared` | [full](#node-full) | `data/dialogues/gw_mother.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gw_mother.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" gw_mother_spared "| n6
  n0["greet<br/>굴 한가운데에서 커다란 붉은 갓이 숨을 …"]
  n1["why<br/>「너희 왕의 저녁이 저 애들을 바스러뜨리…"]
  n2["three<br/>숨 쉬듯 움직이던 갓이 멎습니다. 「…그…"]
  n3["gone<br/>붉은 갓이 조금 처집니다. 「알아. 발끝…"]
  n4["sleep<br/>붉은 갓이 천천히 오므라듭니다. 주름 사…"]
  n5["spare<br/>무엇을 내줄지는 당신이 고를 수 없습니다…"]
  n6["full<br/>갓이 아까보다 훨씬 느긋하게 숨을 쉽니다…"]
  n7(["fight<br/>숨 쉬던 갓이 딱 멎습니다. 「그럼 전부…<br/>⚔ 전투"])
  class n7 fight
  n8["tl_taste<br/>갓이 숨을 멈춥니다. 당신이 제대로 짚은…<br/>⚑tl_taste_said<br/>⚑gw_dreams_running_out"]
  n0 -->|"1. 애들은 왜 붙들고 있어?"| n1
  n0 -->|"🔒2. 새끼들은 벌써 데려갔어. 네 품은…"| n3
  n0 -->|"3. (불을 켠다)"| n7
  n1 -->|"🔒1. 꿈이 셋밖에 안 남았다던데. '조…"| n2
  n1 -->|"2. 그럼 계속 지켜 줘. 대신 내 꿈…"| n5
  n1 -->|"3. 성공: 놔. 하나도 남김없이. 안 놓으면…  위협 매력 DC 17 "| n4
  n1 -.->|"3. 실패: 놔. 하나도 남김없이. 안 놓으면…"| n7
  n1 -->|"4. 말은 됐어. 여기서 끝내자."| n7
  n1 -->|"🔒5. 뿌리 끝이 하얗게 말랐네. 배부른…"| n8
  n2 -->|"1. 성공: 홀씨로 돌아가서 자. 겨울 나는 …  자연 지능 DC 14 "| n4
  n2 -.->|"1. 실패: 홀씨로 돌아가서 자. 겨울 나는 …"| n7
  n2 -->|"2. 내 꿈을 하나 줄게. 저 셋은 남…"| n5
  n2 -->|"3. 그러니까 지금 끝내야지. 하나라도…"| n7
  n3 -->|"1. 성공: 애들도 없는데 뭐 하러 버텨. 홀…  자연 지능 DC 13 "| n4
  n3 -.->|"1. 실패: 애들도 없는데 뭐 하러 버텨. 홀…"| n7
  n3 -->|"2. 성공: 지켜 준 건 고마워. 이제 쉬어도…  설득 매력 DC 14 "| n4
  n3 -.->|"2. 실패: 지켜 준 건 고마워. 이제 쉬어도…"| n7
  n3 -->|"3. 굶어. 우리 건 한 조각도 못 줘…"| n7
  n6 -->|"2. 마음이 바뀌었어. (불을 켠다)"| n7
  n8 -->|"1. 그래서, 얼마나 남았어? 저 애들…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gw_mother.json:12` · 화자 어미버섯

> 굴 한가운데에서 커다란 붉은 갓이 숨을 쉬듯 부풀었다 가라앉습니다. 목소리는 귀가 아니라 꿈속에서처럼 들려옵니다. 니브를 닮았다가, 아이 같았다가, 당신이 아는 누군가의 목소리가 됩니다. 「[wave]깨어 있는 것들이구나.[/wave] 오랜만이야. [wave]깨어 있는 꿈은 맛이 세지.[/wave]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 애들은 왜 붙들고 있어? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | 새끼들은 벌써 데려갔어. 네 품은 비었어. | `gw_kids_moved` | → [gone](#node-gone) | 구현 완료 — 엔진 실행 | `14` |
| 3 | (불을 켠다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `15` |

### node why

`data/dialogues/gw_mother.json:17` · 화자 어미버섯

> 「[wary]너희 왕의 저녁이 저 애들을 바스러뜨리려 했어. 나는 뿌리를 감았지. 열다섯 해 동안 귀털 하나 안 상했어. 그 대신 꿈을 조금 먹었고. 공정하지 않니? 너희가 나를 태우면 저 애들은 오늘부터 닳기 시작해.[/wary]」 그런데 말하는 동안 뿌리 끝 몇 가닥이 슬며시 갓 밑으로 들어갑니다. 당신에게 보이고 싶지 않은 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 꿈이 셋밖에 안 남았다던데. '조금' 먹었다고? | `gw_dreams_running_out` | → [three](#node-three) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `18` |
| 2 | 그럼 계속 지켜 줘. 대신 내 꿈을 하나 두고 갈게. | — | → [spare](#node-spare) | 구현 완료 — 엔진 실행 | `19` |
| 3 | 놔. 하나도 남김없이. 안 놓으면 뿌리부터 태운다. | 🎲 위협(매력) DC 17 | 성공 → [sleep](#node-sleep)<br>실패 → [fight](#node-fight)<br>실패 대답: 「[angry]태워 봐. 불이 나한테 먼저 닿을까, 저 애들한테 먼저 닿을까? 너는 못 해. [drop]그러니 너희 꿈도 두고 가.[/drop][/angry]」 이제는 아이 목소리도, 니브의 목소리도 아닙니다. 천장의 홀씨주머니가 한꺼번에 열립니다. | 구현 완료 — 엔진 실행 | `20` |
| 4 | 말은 됐어. 여기서 끝내자. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `21` |
| 5 | 뿌리 끝이 하얗게 말랐네. 배부른 게 아니라 굶고 있잖아. | ([직업: druid] 또는 [직업: ranger] 또는 [직업: warlock]) 그리고 꺼짐(`tl_taste_said`) | → [tl_taste](#node-tl_taste) | 구현 완료 — 엔진 실행 | `22` |

### node three

`data/dialogues/gw_mother.json:24` · 화자 어미버섯

> 숨 쉬듯 움직이던 갓이 멎습니다. 「[slow]…그래. 셋.[/slow] 그다음엔 걷게 되겠지. 저 바깥 것들처럼. 나도 이러려던 게 아니야. 배가 고팠고, [fade]저 애들은 따뜻했어.[/fade]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 홀씨로 돌아가서 자. 겨울 나는 버섯처럼. 그러면 안 고파. | 🎲 자연(지능) DC 14 | 성공 → [sleep](#node-sleep)<br>실패 → [fight](#node-fight)<br>실패 대답: 「자라고? 배고픈 채로 잠든 버섯은 봄에 안 깨. 그냥 썩어. 나는 [shake]썩기 싫어.[/shake] [drop]너희 꿈을 두고 가.[/drop]」 아이 목소리도, 니브의 목소리도 아닙니다. 천장의 홀씨주머니가 한꺼번에 열립니다. | 구현 완료 — 엔진 실행 | `25` |
| 2 | 내 꿈을 하나 줄게. 저 셋은 남겨 둬. | — | → [spare](#node-spare) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `26` |
| 3 | 그러니까 지금 끝내야지. 하나라도 남았을 때. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `27` |

### node gone

`data/dialogues/gw_mother.json:29` · 화자 어미버섯

> 붉은 갓이 조금 처집니다. 「[sad]알아. 발끝이 시리더라. 그럼 이제 나와 배고픔뿐이네. 너희 넷은 얼마나 꿀까.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 애들도 없는데 뭐 하러 버텨. 홀씨로 돌아가서 자. | 🎲 자연(지능) DC 13 | 성공 → [sleep](#node-sleep)<br>실패 → [fight](#node-fight)<br>실패 대답: 「[angry]애들이 없으니까 버티는 거야. 이렇게 비어서는 잠도 안 와. [drop]너희가 채워 줘.[/drop][/angry]」 이제는 아이 목소리도, 니브의 목소리도 아닙니다. 천장의 홀씨주머니가 한꺼번에 열립니다. | 구현 완료 — 엔진 실행 | `30` |
| 2 | 지켜 준 건 고마워. 이제 쉬어도 돼. | 🎲 설득(매력) DC 14 | 성공 → [sleep](#node-sleep)<br>실패 → [fight](#node-fight)<br>실패 대답: 「[angry]고맙다고? 고마우면서 다 데려갔잖아. 고마운 걸로는 배가 안 차. [drop]너희가 남아.[/drop][/angry]」 이제는 아이 목소리도, 니브의 목소리도 아닙니다. 천장의 홀씨주머니가 한꺼번에 열립니다. | 구현 완료 — 엔진 실행 | `31` |
| 3 | 굶어. 우리 건 한 조각도 못 줘. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `32` |

### node sleep

`data/dialogues/gw_mother.json:34` · 화자 어미버섯

> 붉은 갓이 천천히 오므라듭니다. 주름 사이에서 쏟아진 홀씨가 바닥에 눈처럼 쌓입니다. 어디선가 아이 목소리로 한 번 웃더니, 굴이 조용해집니다. 갓이 있던 자리에는 단단한 심지 하나가 남았습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (심지를 거둔다) | — | 평화: 세력 `gw_mother` 전체이(가) 중립이 됨 / 깃발 켬: [`gw_mother_asleep`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_asleep) / 아이템 얻음: [홀씨 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#spore_staff) ×1 / 경험치 +150(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `35` |

### node spare

`data/dialogues/gw_mother.json:37` · 화자 어미버섯

> 무엇을 내줄지는 당신이 고를 수 없습니다. 가느다란 뿌리가 이마에 닿았다가 떨어집니다. 그러자 기억 속 어딘가 한 자리가 비었습니다. 거기 있던 것이 [fade]따뜻했다는 것[/fade]만 알겠습니다. 「[smile][wave]…맛있어라.[/wave] 열 해는 가겠다.[/smile]」 작은 갓 하나가 툭 떨어져 당신 발치로 굴러 옵니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (갓을 집어 든다) | — | 평화: 세력 `gw_mother` 전체이(가) 중립이 됨 / 깃발 켬: [`gw_mother_spared`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_spared) / 아이템 얻음: [꿈의 갓](../07_Item_and_Equipment_Database/magic_accessories.md#dreaming_cap) ×1 / 경험치 +150(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `38` |

### node full

`data/dialogues/gw_mother.json:40` · 화자 어미버섯

> 갓이 아까보다 훨씬 느긋하게 숨을 쉽니다. 배가 부른 모양입니다. 「열 해. 약속은 지켜.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돌아선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `41` |
| 2 | 마음이 바뀌었어. (불을 켠다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `42` |

### node fight

`data/dialogues/gw_mother.json:44` · 화자 어미버섯 · **대화 끝**

> 숨 쉬던 갓이 딱 멎습니다. 「[angry][drop]그럼 전부 두고 가.[/drop][/angry]」 이제는 아이 목소리도, 니브의 목소리도 아닙니다. 천장에 매달린 홀씨주머니가 한꺼번에 열립니다.

도착 효과: **전투 시작/적대**: 세력 `gw_mother` / 대화 끝

### node tl_taste

`data/dialogues/gw_mother.json:45` · 화자 어미버섯

> 갓이 숨을 멈춥니다. 당신이 제대로 짚은 모양입니다. 「[sad]…너는 읽을 줄 아는구나. 꿈은 배가 차지 않아. 아무리 먹어도.[/sad]」

도착 효과: 깃발 켬: [`tl_taste_said`](../10_World_State_and_Flags/flags_stuv.md#tl_taste_said) / 깃발 켬: [`gw_dreams_running_out`](../10_World_State_and_Flags/flags_ghij.md#gw_dreams_running_out)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래서, 얼마나 남았어? 저 애들 꿈. | — | → [three](#node-three) | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [fight](#node-fight) ⚔ | greet「(불을 켠다)」 | **전투 시작/적대**: 세력 `gw_mother`<br>대화 끝 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 이세른 몰라스 | `gw_mother_spared` | 방금 무엇을 내주었는지 기억나요? …그렇군요. 잃기 전에 목록을 만들어 두었어야 했는데, 잃고 나면 무엇을 적어야 하는지부터 모르게 되니까요. | `data/dialogues/gw_mother.json:10` |
| 이렌 콜 | `gw_mother_asleep` | 배가 고픈 게 죄는 아니잖아요. 그래도… 재워 줘서 다행이에요. 자는 동안은 안 고플 테니까요. | `data/dialogues/gw_mother.json:10` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gw_mother_asleep`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_asleep) | 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)(`mother_cap`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 시작<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 asleep (완료) |
| [`gw_mother_spared`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_spared) | 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 버섯 걸음이(`mother_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 시작<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 spared (완료)<br>사건 장부 `d_gw_mother_spared` — 사건 장부 |
| [`tl_taste_said`](../10_World_State_and_Flags/flags_stuv.md#tl_taste_said) | 이 대화 안에서만 쓰임 |
| [`gw_dreams_running_out`](../10_World_State_and_Flags/flags_ghij.md#gw_dreams_running_out) | 퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 three |
