# goblin_toll — 고블린 두목 그루샥

| 항목 | 내용 |
|---|---|
| 화자 | 고블린 두목 그루샥 / Grushak, Goblin Boss |
| 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [goblin_a](../03_NPC_Database/test_arena__goblin_a.md) |
| 상태 | **구현 완료** |
| 맵 | [무너진 초소](../02_World_and_Maps/fallen_watch.md), [시험 동굴](../02_World_and_Maps/test_arena.md) |
| 태도 | hostile |
| 규모 | 노드 17 · 선택지 21(조건 6, 판정 4) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 6/17 방문 |
| 원본 | `data/dialogues/goblin_toll.json` |
| 기획 메모(원본 note_ko) | [1-02] 공터의 회색귀 고블린 선발대 두목 그루샥(기존 대화 개정). 통행세 → 굶주림 → 식량 약속 평화 해결. 기존 플래그 goblin_toll_passed·knows_cave_chest 유지. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [무너진 초소](../02_World_and_Maps/fallen_watch.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)에게 말 걸기(칸 14,22) | 조건 없음(항상) | `data/maps/fallen_watch.json:305` |
| [시험 동굴](../02_World_and_Maps/test_arena.md)의 [goblin_a](../03_NPC_Database/test_arena__goblin_a.md)에게 말 걸기(칸 12,3) | 조건 없음(항상) | `data/maps/test_arena.json:204` |
| [시험 동굴](../02_World_and_Maps/test_arena.md) 주인 있는 상자 `chest`를 건드림 | 조건 없음(항상) | `data/maps/test_arena.json:154` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `goblin_toll_passed` | [settled](#node-settled) | `data/dialogues/goblin_toll.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/goblin_toll.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" goblin_toll_passed "| n12
  n0["greet<br/>「멈춰! 이 길 우리 거다. 지나가려면 …"]
  n1["origin<br/>「해 지는 쪽. 거기 우리 굴이 있었다.…"]
  n2["origin2<br/>「해 안 지는 저녁. 들어가면 안 나온다…"]
  n3["hungry<br/>「…배고픈 게 죄냐. 동굴 상자에 먹을 …<br/>⚑knows_cave_chest"]
  n4(["deal<br/>「반? 진짜 반? …약속이다, 키 큰 것…<br/>⚑goblin_toll_passed<br/>⚑goblins_fed_watch<br/>☮ 평화<br/>☮ 평화"])
  class n4 fin
  n5(["fed<br/>고블린들이 두 손으로 빵을 받아 듭니다.…<br/>⚑goblin_toll_passed<br/>⚑goblins_fed_watch<br/>☮ 평화<br/>☮ 평화"])
  class n5 fin
  n6(["let_pass<br/>「…좋다. 오늘만이다. 내일 오면 또 받…<br/>⚑goblin_toll_passed<br/>☮ 평화"])
  class n6 fin
  n7(["flee<br/>고블린들이 슬금슬금 물러납니다. 그런데 …<br/>⚑goblin_toll_passed<br/>⚑knows_cave_ledge<br/>☮ 평화"])
  class n7 fin
  n8["secret<br/>고블린의 머릿속을 들여다보니 온통 한 가…<br/>⚑knows_cave_chest"]
  n9(["paid<br/>「히히. 진짜 금이다. 지나가라. 신발은…<br/>금화-20<br/>⚑goblin_toll_passed<br/>☮ 평화"])
  class n9 fin
  n10(["angry<br/>「말 많다! 말은 못 먹는다! 쳐라!」<br/>⚔ 전투"])
  class n10 fight
  n11(["fight<br/>「좋다! 이긴 쪽이 진 쪽 짐 다 먹는다…<br/>⚔ 전투"])
  class n11 fight
  n12(["settled<br/>「지나가라니까. 두 번 말하면 배고프다.…"])
  class n12 fin
  n13["tl_lift<br/>고블린 셋이 상자를 봤다가 당신 팔을 봤…<br/>⚑tl_lift_said"]
  n14["tl_grave<br/>그루샥이 들고 있던 활을 내립니다. 「피…<br/>⚑tl_grave_said"]
  n15["tl_short<br/>그루샥이 당신을 위아래로 훑어봅니다. 그…<br/>⚑tl_short_said"]
  n16(["tl_short_paid<br/>「히히. 키 작은 것끼리는 속이는 거 아…<br/>금화-9<br/>⚑goblin_toll_passed<br/>☮ 평화"])
  class n16 fin
  n0 -->|"1. 성공: 우리끼리 싸워 봐야 둘 다 손해야…  설득 매력 DC 20 기본 15, 태도 hostile 보정 "| n6
  n0 -.->|"1. 실패: 우리끼리 싸워 봐야 둘 다 손해야…"| n10
  n0 -->|"🔒2. 성공: 덤불에 숨은 놈까지 다 해도 몇 …  위협 매력 DC 12 "| n7
  n0 -.->|"🔒2. 실패: 덤불에 숨은 놈까지 다 해도 몇 …"| n10
  n0 -->|"🔒3. 너희, 며칠 굶었지?"| n3
  n0 -->|"🔒4. (속마음 읽기) 네가 정말 원하는…"| n8
  n0 -->|"5. 어디서 왔어? 이 근처 고블린은 …"| n1
  n0 -->|"6. 자, 20닢. 세어 봐. (금화 …"| n9
  n0 -->|"7. 금화 대신 칼을 주지."| n11
  n0 -->|"🔒8. 성공: (통행세 상자를 한 팔로 들어 올…  운동 근력 DC 12 "| n13
  n0 -.->|"🔒8. 실패: (통행세 상자를 한 팔로 들어 올…"| n10
  n0 -->|"🔒9. 저 돌무더기, 새로 쌓은 거네. …"| n14
  n0 -->|"🔒10. 나도 키 큰 것들 사이에서 살아.…"| n15
  n1 -->|"1. 저녁이 먹었다니?"| n2
  n1 -->|"2. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. 성공: 상자를 열면 반은 너희 거야. 대…  설득 매력 DC 10 "| n4
  n3 -.->|"1. 실패: 상자를 열면 반은 너희 거야. 대…"| n10
  n3 -->|"2. 내 식량 나눠 줄게. 지금, 여기…"| n5
  n3 -->|"3. (다른 걸 묻는다)"| n0
  n8 -->|"1. (머릿속에서 빠져나온다)"| n0
  n13 -->|"1. (상자를 내려놓는다) 그럼 비켜 …"| n7
  n14 -->|"1. 그래서 길을 막은 거야? 먹을 게…"| n3
  n15 -->|"1. (금화를 꺼낸다)"| n16
  n15 -->|"2. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/goblin_toll.json:10` · 화자 고블린 두목 그루샥

> 「[shout]멈춰![/shout] 이 길 우리 거다. 지나가려면 금화 20닢. 없으면 신발.」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`goblin_bluffing`](../10_World_State_and_Flags/flags_ghij.md#goblin_bluffing), 덧붙는 글:

> 큰소리를 치는데 말끝이 떨립니다. 자꾸 덤불 쪽을 돌아보지만 거기서 대답하는 놈은 없습니다. 아무래도 보이는 것만큼 수가 많지는 않은 모양입니다.

자동 판정(숨은 굴림) 생존 DC 10 성공 → 태그 [`goblin_starving`](../10_World_State_and_Flags/flags_ghij.md#goblin_starving), 덧붙는 글:

> 당신은 고블린의 갈비뼈가 그대로 드러난 것을 알아차립니다. 활을 쥔 손보다 배를 움켜쥔 손에 힘이 더 들어가 있습니다. 분명 며칠은 굶었을 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우리끼리 싸워 봐야 둘 다 손해야. 그냥 보내 줘. | 🎲 설득(매력) DC 20(기본 15, 태도 hostile 보정) | 성공 → [let_pass](#node-let_pass)<br>실패 → [angry](#node-angry)<br>실패 대답: 「손해? 우리는 벌써 손해다. 그냥 보내면 오늘도 못 먹는다. 싸우면 너희 짐이라도 먹는다. [shout]쳐라![/shout]」 | 구현 완료 — 엔진 실행 | `11` |
| 2 | 덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비켜. | `goblin_bluffing`<br>🎲 위협(매력) DC 12 | 성공 → [flee](#node-flee)<br>실패 → [angry](#node-angry)<br>성공하면 배경 목표 달성(영감): `intimidate_foe`<br>실패 대답: 그루샥이 발끈해서 활을 치켜듭니다. 「몇 안 돼도 이빨은 다 있다! 비키면 또 걷는다. 이제 안 걷는다. [shout]쳐라![/shout]」 | 구현 완료 — 엔진 실행 | `12` |
| 3 | 너희, 며칠 굶었지? | `goblin_starving` | → [hungry](#node-hungry) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, seat, side, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 4 | (속마음 읽기) 네가 정말 원하는 게 뭐지? | `thoughts` | → [secret](#node-secret) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 어디서 왔어? 이 근처 고블린은 아닌 것 같은데. | — | → [origin](#node-origin) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `15` |
| 6 | 자, 20닢. 세어 봐. (금화 20닢) | 금화 20 필요 | → [paid](#node-paid) | 구현 완료 — 엔진 실행 | `16` |
| 7 | 금화 대신 칼을 주지. | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, min_fight, side_fight, x_erase) · 엔진 실행 | `17` |
| 8 | (통행세 상자를 한 팔로 들어 올린다) 이거 몇이서 날랐어? | ([직업: barbarian] 또는 [종족: half_orc] 또는 [종족: dragonborn]) 그리고 꺼짐(`tl_lift_said`)<br>🎲 운동(근력) DC 12 | 성공 → [tl_lift](#node-tl_lift)<br>실패 → [angry](#node-angry)<br>실패 대답: 상자가 무릎까지 올라왔다가 손에서 미끄러져 쿵 떨어집니다. 고블린 하나가 킥킥 웃고, 그루샥의 귀가 쫑긋 섭니다. 「못 든다! 우리는 셋이서 들었다. 우리가 세다! [shout]쳐라![/shout]」 | 구현 완료 — 엔진 실행 | `18` |
| 9 | 저 돌무더기, 새로 쌓은 거네. 이름을 알려 주면 내가 불러 줄게. | ([직업: cleric] 또는 [직업: paladin] 또는 [배경: acolyte]) 그리고 꺼짐(`tl_grave_said`) | → [tl_grave](#node-tl_grave) | 구현 완료 — 엔진 실행 | `19` |
| 10 | 나도 키 큰 것들 사이에서 살아. 하루 종일 무릎만 보면서. | ([종족: gnome] 또는 [종족: halfling] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_short_said`) | → [tl_short](#node-tl_short) | 구현 완료 — 엔진 실행 | `20` |

### node origin

`data/dialogues/goblin_toll.json:22` · 화자 고블린 두목 그루샥

> 「[sad]해 지는 쪽. 거기 우리 굴이 있었다. 회색귀 굴. 저녁이 와서 먹었다. 굴도, 버섯밭도, 할매 동생도. 그래서 걸었다. 여기까지.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저녁이 먹었다니? | — | → [origin2](#node-origin2) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `23` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `24` |

### node origin2

`data/dialogues/goblin_toll.json:26` · 화자 고블린 두목 그루샥

> 「해 안 지는 저녁. 들어가면 안 나온다. 서서 굳는다. 니브 할매가 그랬다. 할매는 서쪽 움푹 땅에 있다. 나머지 애들이랑.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `27` |

### node hungry

`data/dialogues/goblin_toll.json:29` · 화자 고블린 두목 그루샥

> 「[sad][shake]…배고픈 게 죄냐.[/shake] 동굴 상자에 먹을 거 있다. 열쇠는 절벽 위 큰 놈이 목에 걸었다. 우리 배 다 합쳐도 그놈 배 하나다. 못 이긴다.[/sad]」

도착 효과: 깃발 켬: [`knows_cave_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_chest)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 상자를 열면 반은 너희 거야. 대신 길을 비켜. | 🎲 설득(매력) DC 10 | 성공 → [deal](#node-deal)<br>실패 → [angry](#node-angry)<br>실패 대답: 「반 준다는 말, 키 큰 것들 다 한다. 상자 열면 다 들고 간다. [shake]말은 못 먹는다.[/shake] 네 짐은 먹는다. [shout]쳐라![/shout]」 | 구현 완료 — 엔진 실행 | `30` |
| 2 | 내 식량 나눠 줄게. 지금, 여기서. | — | → [fed](#node-fed) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk) · 엔진 실행 | `31` |
| 3 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `32` |

### node deal

`data/dialogues/goblin_toll.json:34` · 화자 고블린 두목 그루샥 · **대화 끝**

> 「[surprise]반? 진짜 반? …약속이다, 키 큰 것. 약속 깨면 우리가 네 신발을 먹는다.[/surprise]」

도착 효과: 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) / 깃발 켬: [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) / 평화: 세력 `cave_goblins` 전체이(가) 중립이 됨 / 평화: 회색귀 두목 그루샥이(가) 중립이 됨

### node fed

`data/dialogues/goblin_toll.json:35` · 화자 고블린 두목 그루샥 · **대화 끝**

> 고블린들이 두 손으로 빵을 받아 듭니다. 그중 한 마리가 울음을 터뜨리자 그루샥이 녀석의 뒤통수를 때립니다. 「울지 마, 멍청아. …지나가라. 서쪽 움푹 땅에 가면 할매한테 그루샥이 보냈다고 해. 그럼 안 찌른다. 아마.」

도착 효과: 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) / 깃발 켬: [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) / 평화: 세력 `cave_goblins` 전체이(가) 중립이 됨 / 평화: 회색귀 두목 그루샥이(가) 중립이 됨 / 경험치 +50(맵별 배율 적용)

### node let_pass

`data/dialogues/goblin_toll.json:36` · 화자 고블린 두목 그루샥 · **대화 끝**

> 「…좋다. 오늘만이다. 내일 오면 또 받는다.」

도착 효과: 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) / 평화: 회색귀 두목 그루샥이(가) 중립이 됨

### node flee

`data/dialogues/goblin_toll.json:37` · 화자 고블린 두목 그루샥 · **대화 끝**

> 고블린들이 슬금슬금 물러납니다. 그런데 한 놈이 동굴 쪽 바위 턱을 힐끔 올려다보다가 그루샥에게 발등을 밟힙니다. 거기 뭔가 있는 모양입니다. 「[wary]안 봤다. 아무것도 안 봤다. 가라.[/wary]」

도착 효과: 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) / 깃발 켬: [`knows_cave_ledge`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_ledge) / 평화: 회색귀 두목 그루샥이(가) 중립이 됨

### node secret

`data/dialogues/goblin_toll.json:38` · 화자 고블린 두목 그루샥

> 고블린의 머릿속을 들여다보니 온통 한 가지 생각뿐입니다. 「[whisper]배고프다. 배고프다.[/whisper] 동굴 안 상자에 먹을 거. 냄새가 난다. 열쇠가 없다. [whisper]배고프다.[/whisper]」

도착 효과: 깃발 켬: [`knows_cave_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_chest)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (머릿속에서 빠져나온다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `39` |

### node paid

`data/dialogues/goblin_toll.json:41` · 화자 고블린 두목 그루샥 · **대화 끝**

> 「[grin]히히. 진짜 금이다. 지나가라. 신발은 봐준다.[/grin]」

도착 효과: 금화 -20 / 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) / 평화: 회색귀 두목 그루샥이(가) 중립이 됨

### node angry

`data/dialogues/goblin_toll.json:42` · 화자 고블린 두목 그루샥 · **대화 끝**

> 「말 많다! 말은 못 먹는다! [shout]쳐라![/shout]」

도착 효과: **전투 시작/적대**: 회색귀 두목 그루샥와 그 세력

### node fight

`data/dialogues/goblin_toll.json:43` · 화자 고블린 두목 그루샥 · **대화 끝**

> 「[grin]좋다! 이긴 쪽이 진 쪽 짐 다 먹는다![/grin]」

도착 효과: **전투 시작/적대**: 회색귀 두목 그루샥와 그 세력

### node settled

`data/dialogues/goblin_toll.json:44` · 화자 고블린 두목 그루샥 · **대화 끝**

> 「지나가라니까. 두 번 말하면 배고프다.」

### node tl_lift

`data/dialogues/goblin_toll.json:45` · 화자 고블린 두목 그루샥

> 고블린 셋이 상자를 봤다가 당신 팔을 봤다가 합니다. 그루샥은 침을 꿀꺽 삼킵니다. 「[surprise]…셋이서. 쉬면서.[/surprise]」

도착 효과: 깃발 켬: [`tl_lift_said`](../10_World_State_and_Flags/flags_stuv.md#tl_lift_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (상자를 내려놓는다) 그럼 비켜 줄 거지? | — | → [flee](#node-flee) | 구현 완료 — 엔진 실행 | `46` |

### node tl_grave

`data/dialogues/goblin_toll.json:48` · 화자 고블린 두목 그루샥

> 그루샥이 들고 있던 활을 내립니다. 「피크. 빵 제일 작은 거 먹던 놈.」 당신이 돌무더기 앞에서 그 이름을 불러 주자, 고블린들이 하나둘 귀를 접습니다. 「[sad][slow]…그놈 배고파서 죽었다.[/slow] 우리도 배고프다.[/sad]」

도착 효과: 깃발 켬: [`tl_grave_said`](../10_World_State_and_Flags/flags_stuv.md#tl_grave_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래서 길을 막은 거야? 먹을 게 없어서? | — | → [hungry](#node-hungry) | 구현 완료 — 엔진 실행 | `49` |

### node tl_short

`data/dialogues/goblin_toll.json:51` · 화자 고블린 두목 그루샥

> 그루샥이 당신을 위아래로 훑어봅니다. 그러더니 손가락을 꼽아 셈을 하는데, 두 번이나 틀립니다. 「[wary]…너도냐. 목 아프지. 반값. 키 작은 값. 열 닢.[/wary]」

도착 효과: 깃발 켬: [`tl_short_said`](../10_World_State_and_Flags/flags_stuv.md#tl_short_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금화를 꺼낸다) | 금화 10 필요 | → [tl_short_paid](#node-tl_short_paid) | 구현 완료 — 엔진 실행 | `52` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `53` |

### node tl_short_paid

`data/dialogues/goblin_toll.json:55` · 화자 고블린 두목 그루샥 · **대화 끝**

> 「[grin]히히. 키 작은 것끼리는 속이는 거 아니다. 한 닢은 도로 가져가라.[/grin]」

도착 효과: 금화 -9 / 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) / 평화: 회색귀 두목 그루샥이(가) 중립이 됨

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [deal](#node-deal) | greet「너희, 며칠 굶었지?」 → hungry「상자를 열면 반은 너희 거야. 대신 길을 비켜.」(성공) | 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed)<br>깃발 켬: [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch)<br>평화: 세력 `cave_goblins` 전체이(가) 중립이 됨<br>평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [fed](#node-fed) | greet「너희, 며칠 굶었지?」 → hungry「내 식량 나눠 줄게. 지금, 여기서.」 | 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed)<br>깃발 켬: [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch)<br>평화: 세력 `cave_goblins` 전체이(가) 중립이 됨<br>평화: 회색귀 두목 그루샥이(가) 중립이 됨<br>경험치 +50(맵별 배율 적용) |
| [let_pass](#node-let_pass) | greet「우리끼리 싸워 봐야 둘 다 손해야. 그냥 보내 …」(성공) | 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed)<br>평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [flee](#node-flee) | greet「덤불에 숨은 놈까지 다 해도 몇 안 되잖아. 비…」(성공) | 깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed)<br>깃발 켬: [`knows_cave_ledge`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_ledge)<br>평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [paid](#node-paid) | greet「자, 20닢. 세어 봐. (금화 20닢)」 | 금화 -20<br>깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed)<br>평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [angry](#node-angry) ⚔ | greet「우리끼리 싸워 봐야 둘 다 손해야. 그냥 보내 …」(실패) | **전투 시작/적대**: 회색귀 두목 그루샥와 그 세력 |
| [fight](#node-fight) ⚔ | greet「금화 대신 칼을 주지.」 | **전투 시작/적대**: 회색귀 두목 그루샥와 그 세력 |
| [settled](#node-settled) | 바로 | 변화 없음 |
| [tl_short_paid](#node-tl_short_paid) | greet「나도 키 큰 것들 사이에서 살아. 하루 종일 무…」 → tl_short「(금화를 꺼낸다)」 | 금화 -9<br>깃발 켬: [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed)<br>평화: 회색귀 두목 그루샥이(가) 중립이 됨 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`goblin_bluffing`](../10_World_State_and_Flags/flags_ghij.md#goblin_bluffing) | 이 대화 안에서만 쓰임 |
| [`goblin_starving`](../10_World_State_and_Flags/flags_ghij.md#goblin_starving) | 이 대화 안에서만 쓰임 |
| [`knows_cave_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_chest) | [무너진 초소](../02_World_and_Maps/fallen_watch.md) 맵 변화 `knows_cave_chest` — 맵 변화: mark<br>퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 시작<br>퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 단계 chest |
| [`goblin_toll_passed`](../10_World_State_and_Flags/flags_ghij.md#goblin_toll_passed) | 퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 시작<br>퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 단계 toll |
| [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) | 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 1 — 선택지 조건<br>퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 단계 fed<br>퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 단계 peace (완료)<br>퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 단계 cave (완료)(꺼져 있어야 함)<br>퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 시작<br>사건 장부 `d_goblins_fed_watch` — 사건 장부 |
| [`knows_cave_ledge`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_ledge) | [무너진 초소](../02_World_and_Maps/fallen_watch.md) 맵 변화 `knows_cave_ledge` — 맵 변화: mark<br>퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 시작<br>퀘스트 [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) — 퀘스트 단계 ledge |
| [`tl_lift_said`](../10_World_State_and_Flags/flags_stuv.md#tl_lift_said) | 이 대화 안에서만 쓰임 |
| [`tl_grave_said`](../10_World_State_and_Flags/flags_stuv.md#tl_grave_said) | 이 대화 안에서만 쓰임 |
| [`tl_short_said`](../10_World_State_and_Flags/flags_stuv.md#tl_short_said) | 이 대화 안에서만 쓰임 |
