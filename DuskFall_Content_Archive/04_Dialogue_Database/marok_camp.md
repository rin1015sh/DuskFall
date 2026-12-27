# marok_camp — 재망토 단장 마로크

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 단장 마로크 / Commander Marok Els |
| 인물 | [재망토 단장 마로크](../03_NPC_Database/marok.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 19 · 선택지 32(조건 10, 판정 5) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 32/32 실행, 줄거리 시뮬레이션이 노드 8/19 방문 |
| 원본 | `data/dialogues/marok_camp.json` |
| 기획 메모(원본 note_ko) | [2-06] 재망토 야영지. 단장 마로크 엘스. 일곱 닻(진실 8의 반쪽)·아들 카스(일곱째 관문의 닻)·새벽 조각·동맹. 1막 B1-3에 따라 갈래. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)에게 말 걸기(칸 82,13) | 조건 없음(항상) | `data/maps/amber_fields.json:923` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/marok_camp.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>재로 물든 천막들 사이에서, 늙은 기사가…"]
  n1["sayra<br/>마로크가 고개를 들다가 사이라를 봅니다.…"]
  n2["accepts<br/>마로크가 움켜쥐었던 돌을 내려놓습니다. …<br/>⚑sayra_marok_accepts"]
  n3["exiled<br/>「…가라. 맹세대로면 쏴야 하는데 손이 …<br/>⚑sayra_exiled"]
  n4["vengeance<br/>지도 위를 오가던 마로크의 손이 멈춥니다…"]
  n5["forgave<br/>마로크가 도로 자리에 앉습니다. 「…우리…<br/>⚑marok_forgave"]
  n6(["fight<br/>「너 같은 개자식한테 죽으라고 키운 애가…<br/>⚔ 전투"])
  class n6 fight
  n7["anchors<br/>「일곱 사람. 해를 지평선에 묶은 말뚝이…<br/>⚑knows_seven_anchors"]
  n8["son<br/>「있다. 관문 탑 꼭대기. 카스 엘스.」…<br/>⚑knows_seven_anchors<br/>⚑marok_asked_cut"]
  n9["torvan<br/>토르방: 「명령서. 당신 서명이었다.」 …<br/>⚑torvan_met_marok"]
  n10["truce<br/>「사이라가 자네들 얘기를 했네. 말로 활…<br/>⚑has_dawn_shard<br/>＋dawn_shard<br/>⚑ashcloak_allied"]
  n11["allied<br/>「물러선 놈들끼리라. …좋네. 수도에서 …<br/>⚑ashcloak_allied"]
  n12["wary<br/>「말은 잘하는군. 그날 물러선 게 뜻이었…"]
  n13(["leave<br/>마로크는 벌써 지도에서 다음 돌을 옮기고…"])
  class n13 fin
  n14["kas_cut<br/>마로크가 지도에서 돌 하나를 치우고, 그…"]
  n15["kas_word<br/>마로크가 고개를 끄덕이려다 맙니다. 손바…"]
  n16["tl_wind<br/>마로크가 지도에서 눈을 떼고 당신 얼굴을…<br/>⚑tl_wind_said<br/>＋arrow_of_fire"]
  n17["tl_muster<br/>당신의 말에 천막 밖의 기사 하나가 저도…<br/>⚑tl_muster_said"]
  n18["tl_rite<br/>당신은 사이라의 이름을 세 번 부릅니다.…<br/>⚑tl_rite_said"]
  n0 -->|"🔒1. 사이라 일로 왔어요. 언덕길에서……"| n4
  n0 -->|"2. 닻이 뭐예요?"| n7
  n0 -->|"3. 일곱째 관문에도 닻이 있어요?"| n8
  n0 -->|"🔒4. (토르방이 앞으로 나선다)"| n9
  n0 -->|"🔒5. (사이라가 앞으로 나선다)"| n1
  n0 -->|"🔒6. 사이라가 그랬어요. 경계 안에서 …"| n10
  n0 -->|"🔒7. 성공: 언덕길에선 서로 물러섰잖아요. 이…  설득 매력 DC 17 "| n11
  n0 -.->|"🔒7. 실패: 언덕길에선 서로 물러섰잖아요. 이…"| n12
  n0 -->|"🔒8. 관문 탑에 올라갔다 왔어요. 카스…"| n14
  n0 -->|"9. 나중에 올게요."| n13
  n0 -->|"🔒10. 천막 입구를 다 동쪽으로 냈네요.…"| n16
  n0 -->|"🔒11. 단장. 신고합니다."| n17
  n1 -->|"🔒1. 성공: 숨기려면 숨길 수 있었어요. 제 …  설득 매력 DC 12 "| n2
  n1 -.->|"🔒1. 실패: 숨기려면 숨길 수 있었어요. 제 …"| n3
  n1 -->|"2. 성공: 번지지 않는 한 사이라는 사이라예…  설득 매력 DC 16 "| n2
  n1 -.->|"2. 실패: 번지지 않는 한 사이라는 사이라예…"| n3
  n1 -->|"3. 허락받으러 온 거 아니에요. 사이…"| n3
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. 성공: 사이라가 먼저 겨눴어요. 그래도,…  설득 매력 DC 20 "| n5
  n4 -.->|"1. 실패: 사이라가 먼저 겨눴어요. 그래도,…"| n6
  n4 -->|"2. 할 말 없어. 칼 뽑아."| n6
  n4 -->|"🔒3. 성공: 여기서 그 이름을 부르게 해 주세…  종교 지능 DC 14 "| n18
  n4 -.->|"🔒3. 실패: 여기서 그 이름을 부르게 해 주세…"| n6
  n5 -->|"1. 닻이 뭐예요?"| n7
  n7 -->|"1. 일곱째 관문에도 닻이 있어요?"| n8
  n7 -->|"2. (다른 걸 묻는다)"| n0
  n8 -->|"1. (다른 걸 묻는다)"| n0
  n9 -->|"1. (다른 걸 묻는다)"| n0
  n10 -->|"1. (다른 걸 묻는다)"| n0
  n11 -->|"1. (다른 걸 묻는다)"| n0
  n12 -->|"1. (다른 걸 묻는다)"| n0
  n14 -->|"1. '말 안 해도 알 거다'라고 했어…"| n15
  n15 -->|"1. …"| n0
  n16 -->|"1. …"| n0
  n17 -->|"1. …"| n0
  n18 -->|"1. …"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/marok_camp.json:9` · 화자 재망토 단장 마로크

> 재로 물든 천막들 사이에서, 늙은 기사가 지도 위에 돌을 하나씩 올려놓고 있습니다. 당신이 들어서자 고개를 듭니다. 「반쪽 해. 너희가 그 낙인자들인가. 앉아라. 오늘은 활 안 겨눈다.」

조건부 대사 — `ashcloak_allied`일 때 위 글 대신:

> 마로크가 지도 위의 돌 하나를 손가락으로 누른 채 고개를 듭니다. 「왔나. 앉게. 물을 게 있으면 지금 묻고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사이라 일로 왔어요. 언덕길에서… 우리가 죽였어요. | `ashcloak_slain` | → [vengeance](#node-vengeance) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 닻이 뭐예요? | — | → [anchors](#node-anchors) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite) · 엔진 실행 | `11` |
| 3 | 일곱째 관문에도 닻이 있어요? | — | → [son](#node-son) | 구현 완료 — 엔진 실행 | `12` |
| 4 | (토르방이 앞으로 나선다) | [동행: torvan] 그리고 `knows_marok_order` | → [torvan](#node-torvan) | 구현 완료 — 줄거리 시뮬레이션(black, fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `13` |
| 5 | (사이라가 앞으로 나선다) | [동행: sayra] 그리고 꺼짐(`sayra_marok_accepts`) 그리고 꺼짐(`sayra_exiled`) | → [sayra](#node-sayra) | 구현 완료 — 엔진 실행 | `14` |
| 6 | 사이라가 그랬어요. 경계 안에서 당신을 찾으라고. | `ashcloak_truce` 그리고 꺼짐(`ashcloak_allied`) | → [truce](#node-truce) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `15` |
| 7 | 언덕길에선 서로 물러섰잖아요. 이번엔 같은 쪽에 서요. | `ashcloak_fled` 그리고 꺼짐(`ashcloak_allied`)<br>🎲 설득(매력) DC 17 | 성공 → [allied](#node-allied)<br>실패 → [wary](#node-wary) | 구현 완료 — 엔진 실행 | `16` |
| 8 | 관문 탑에 올라갔다 왔어요. 카스를 끊었어요. | `seventh_anchor_cut` | → [kas_cut](#node-kas_cut) | 구현 완료 — 엔진 실행 | `17` |
| 9 | 나중에 올게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `18` |
| 10 | 천막 입구를 다 동쪽으로 냈네요. 잠깐 자다가도 보이게. | ([직업: ranger] 또는 [배경: outlander] 또는 [숙련: survival]) 그리고 꺼짐(`tl_wind_said`) | → [tl_wind](#node-tl_wind) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite) · 엔진 실행 | `19` |
| 11 | 단장. 신고합니다. | ([직업: fighter] 또는 [직업: paladin] 또는 [배경: soldier]) 그리고 꺼짐(`tl_muster_said`) | → [tl_muster](#node-tl_muster) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite) · 엔진 실행 | `20` |

### node sayra

`data/dialogues/marok_camp.json:22` · 화자 재망토 단장 마로크

> 마로크가 고개를 들다가 사이라를 봅니다. 「[surprise]사이라. 살아 있었구나. 편지는—[/surprise]」 사이라가 말없이 왼손 장갑을 벗습니다. 손등에 [gold]잿빛 반원[/gold]이 있습니다. 사이라: 「[sad]단장님. …저도예요.[/sad]」 지도 위의 돌을 움켜쥔 마로크의 손마디가 하얗게 질립니다. 「[sad][slow]너도냐.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숨기려면 숨길 수 있었어요. 제 발로 와서 당신한테 제일 먼저 보인 거예요. | `sayra_will_tell`<br>🎲 설득(매력) DC 12 | 성공 → [accepts](#node-accepts)<br>실패 → [exiled](#node-exiled)<br>실패 대답: 마로크가 사이라의 손등에서 눈을 돌립니다. 「[stern]제 발로 왔으니 더 못 할 짓이다. 맹세대로면 쏴야 하는데 손이 안 움직인다. …[drop]가라.[/drop] 이 야영지에 다시 오지 마라.[/stern]」 그러고는 등을 돌립니다. 사이라가 그 등에 대고 대답합니다. 사이라: 「[sad][tremble]…네. 단장님.[/tremble][/sad]」 | 구현 완료 — 엔진 실행 | `23` |
| 2 | 번지지 않는 한 사이라는 사이라예요. 당신이 딸처럼 키운 사람이요. | 🎲 설득(매력) DC 16 | 성공 → [accepts](#node-accepts)<br>실패 → [exiled](#node-exiled)<br>실패 대답: 딸이라는 말에 마로크의 턱이 굳습니다. 「[shake]그 말은 꺼내지 마라.[/shake] 번지고 나면 늦다. 맹세대로면 지금 쏴야 하는데, 손이 안 움직인다. …가라. 이 야영지에 다시 오지 마라.」 그러고는 등을 돌립니다. 사이라가 그 등에 대고 대답합니다. 사이라: 「[sad][tremble]…네. 단장님.[/tremble][/sad]」 | 구현 완료 — 엔진 실행 | `24` |
| 3 | 허락받으러 온 거 아니에요. 사이라는 우리랑 가요. | — | → [exiled](#node-exiled)<br>대답(도착 글 대신): 「[stern]허락한 적 없다. 맹세대로면 쏴야 하는데 손이 안 움직인다. 그러니 [drop]데려가라.[/drop] 이 야영지에 다시 오지 마라.[/stern]」 마로크가 등을 돌립니다. 사이라가 그 등에 대고 대답합니다. 사이라: 「[sad][tremble]…네. 단장님.[/tremble][/sad]」 | 구현 완료 — 엔진 실행 | `25` |

### node accepts

`data/dialogues/marok_camp.json:27` · 화자 재망토 단장 마로크

> 마로크가 움켜쥐었던 돌을 내려놓습니다. 「[sad]번지지 않는 한. …번지지 않는 한, [slow]너는 사이라다.[/slow][/sad]」 목소리가 갈라지지만 그는 멈추지 않습니다. 천막 밖까지 들리게 말합니다. 「[stern]낙인은 쏜다. 그 맹세는 내가 세웠다. [b]오늘 내가 어긴다.[/b] 밖에 다들 들었나.[/stern]」

도착 효과: 깃발 켬: [`sayra_marok_accepts`](../10_World_State_and_Flags/flags_stuv.md#sayra_marok_accepts)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `28` |

### node exiled

`data/dialogues/marok_camp.json:30` · 화자 재망토 단장 마로크

> 「[stern]…가라. 맹세대로면 쏴야 하는데 손이 안 움직인다. 이 야영지에 다시 오지 마라.[/stern]」 마로크가 등을 돌립니다. 사이라가 그 등에 대고 대답합니다. 사이라: 「[sad][tremble]…네. 단장님.[/tremble][/sad]」

도착 효과: 깃발 켬: [`sayra_exiled`](../10_World_State_and_Flags/flags_stuv.md#sayra_exiled)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `31` |

### node vengeance

`data/dialogues/marok_camp.json:33` · 화자 재망토 단장 마로크

> 지도 위를 오가던 마로크의 손이 멈춥니다. 「[sad]열네 살에 나를 따라왔다. 딸 같은 아이였다.[/sad]」 그가 천천히 일어섭니다. 천막 밖에서는 기사들이 칼에 손을 얹습니다. 「[stern]할 말이 있으면 해라. [drop]짧게.[/drop][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사이라가 먼저 겨눴어요. 그래도, 미안해요. | 🎲 설득(매력) DC 20 | 성공 → [forgave](#node-forgave)<br>실패 → [fight](#node-fight)<br>실패 대답: 「먼저 겨눴겠지. 그 애는 늘 셋을 셌다. 쏘기 싫어서. [shake]그 셋을 세는 동안 너희는 뭘 했나.[/shake]」 마로크가 지도를 쓸어 버리자 돌들이 바닥으로 쏟아집니다. 「[shout]재망토! 칼 뽑아라.[/shout]」 | 구현 완료 — 엔진 실행 | `34` |
| 2 | 할 말 없어. 칼 뽑아. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `35` |
| 3 | 여기서 그 이름을 부르게 해 주세요. 그다음엔 베셔도 돼요. | ([직업: cleric] 또는 [직업: paladin] 또는 [직업: druid] 또는 [배경: acolyte]) 그리고 꺼짐(`tl_rite_said`)<br>🎲 종교(지능) DC 14 | 성공 → [tl_rite](#node-tl_rite)<br>실패 → [fight](#node-fight)<br>실패 대답: 당신은 기도를 시작하지만, 상복 입은 이들의 말은 다릅니다. 첫 구절에서 기사들의 얼굴이 굳습니다. 「그만. 우리 애들은 그렇게 안 보낸다. [shake]그 이름, 네 입에 올리지 마라.[/shake]」 마로크의 팔에 쓸려 지도 위의 돌들이 바닥으로 쏟아집니다. 「[shout]재망토! 칼 뽑아라.[/shout]」 | 구현 완료 — 엔진 실행 | `36` |

### node forgave

`data/dialogues/marok_camp.json:38` · 화자 재망토 단장 마로크

> 마로크가 도로 자리에 앉습니다. 「[tired]…우리가 늘 먼저 겨눴지. 그래. 그게 우리 방식이었다. 죽인 사람 앞에 고개 숙이러 온 놈은 15년 동안 없었다. 앉아라. [slow]사이라 몫까지 들어라.[/slow][/tired]」

도착 효과: 깃발 켬: [`marok_forgave`](../10_World_State_and_Flags/flags_klmn.md#marok_forgave)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 닻이 뭐예요? | — | → [anchors](#node-anchors) | 구현 완료 — 엔진 실행 | `39` |

### node fight

`data/dialogues/marok_camp.json:41` · 화자 재망토 단장 마로크 · **대화 끝**

> 「[shake]너 같은 개자식한테 죽으라고 키운 애가 아니다.[/shake]」 마로크가 탁자를 밀치자 지도 위의 돌들이 바닥으로 쏟아집니다. 「[shout]재망토! 칼 뽑아라.[/shout]」

도착 효과: **전투 시작/적대**: 재망토 단장 마로크와 그 세력

### node anchors

`data/dialogues/marok_camp.json:42` · 화자 재망토 단장 마로크

> 「[gold]일곱 사람.[/gold] 해를 지평선에 묶은 말뚝이다. 왕이 골랐고, 천문원이 박았다. 하나는 끊어졌다. 너희 손등에 해 조각이 박힌 그 밤에. 여섯을 마저 끊으면 해가 진다. 우린 15년을 그걸로 버텼다.」

조건부 대사 — `ashcloak_allied`일 때 위 글 대신:

> 「[gold]일곱 사람[/gold]일세. 해를 지평선에 묶은 말뚝이지. 왕이 골랐고, 천문원이 박았네. 하나는 끊어졌어. 자네들 손등에 해 조각이 박힌 그 밤에. 여섯을 마저 끊으면 해가 지네. 우린 15년을 그걸로 버텼어.」

도착 효과: 깃발 켬: [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 일곱째 관문에도 닻이 있어요? | — | → [son](#node-son) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite) · 엔진 실행 | `43` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `44` |

### node son

`data/dialogues/marok_camp.json:46` · 화자 재망토 단장 마로크

> 「있다. 관문 탑 꼭대기. [b]카스 엘스.[/b]」 마로크가 지도 위의 돌 하나를 손에 쥡니다. 「[sad]…내 아들이다. 왕을 믿고 자원했지. 15년째 그 자리 앞까지 올라갔다가 내려온다. [slow]난 못 끊는다.[/slow] 너희가 해 다오.[/sad]」

조건부 대사 — `ashcloak_allied`일 때 위 글 대신:

> 「있네. 관문 탑 꼭대기. [b]카스 엘스.[/b]」 마로크가 지도 위의 돌 하나를 손에 쥡니다. 「[sad]…내 아들일세. 왕을 믿고 자원했지. 15년째 그 자리 앞까지 올라갔다가 내려오네. [slow]난 못 끊어.[/slow] 자네들이 해 주게.[/sad]」

도착 효과: 깃발 켬: [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) / 깃발 켬: [`marok_asked_cut`](../10_World_State_and_Flags/flags_klmn.md#marok_asked_cut)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite) · 엔진 실행 | `47` |

### node torvan

`data/dialogues/marok_camp.json:49` · 화자 재망토 단장 마로크

> 토르방: 「[stern]명령서. 당신 서명이었다.[/stern]」 마로크: 「일곱째 관문 경비병인가. …그날 안쪽에 내 아들이 있었다.」 토르방: 「[sad][b]딸이 있었다.[/b][/sad]」 마로크: 「문은.」 토르방: 「[stern]닫았다. 명령대로.[/stern]」 두 사람은 그 이상 아무것도 묻지 않습니다.

도착 효과: 깃발 켬: [`torvan_met_marok`](../10_World_State_and_Flags/flags_stuv.md#torvan_met_marok)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black, fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `50` |

### node truce

`data/dialogues/marok_camp.json:52` · 화자 재망토 단장 마로크

> 「사이라가 자네들 얘기를 했네. 말로 활을 내리게 했다고.」 마로크가 작은 함을 열어 보입니다. 안에 [gold]호박빛 조각[/gold] 하나가 들어 있습니다. 「셋째 닻이 끊어질 때 떨어진 해 조각이네. 멈춘 사람 [b]하나[/b]를 깨우지. 깨울 사람이 있으면 쓰게. 마지막 저녁엔 같이 서세. 수도에서.」

도착 효과: 깃발 켬: [`has_dawn_shard`](../10_World_State_and_Flags/flags_ghij.md#has_dawn_shard) / 아이템 얻음: [새벽 조각](../07_Item_and_Equipment_Database/item_misc.md#dawn_shard) ×1 / 깃발 켬: [`ashcloak_allied`](../10_World_State_and_Flags/flags_abc.md#ashcloak_allied)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `53` |

### node allied

`data/dialogues/marok_camp.json:55` · 화자 재망토 단장 마로크

> 「물러선 놈들끼리라. …좋네. 수도에서 보세. 자네들 그 표식이 번지지 않는다면.」

도착 효과: 깃발 켬: [`ashcloak_allied`](../10_World_State_and_Flags/flags_abc.md#ashcloak_allied)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `56` |

### node wary

`data/dialogues/marok_camp.json:58` · 화자 재망토 단장 마로크

> 「[stern]말은 잘하는군. 그날 물러선 게 뜻이었나, 겁이었나. 난 모른다. 모르는 놈하고는 등을 안 맞댄다.[/stern]」 마로크는 다시 지도로 눈을 돌립니다. 그 이야기는 끝났다는 뜻일 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `59` |

### node leave

`data/dialogues/marok_camp.json:61` · 화자 재망토 단장 마로크 · **대화 끝**

> 마로크는 벌써 지도에서 다음 돌을 옮기고 있습니다. 「해 조심하고.」

### node kas_cut

`data/dialogues/marok_camp.json:62` · 화자 재망토 단장 마로크

> 마로크가 지도에서 돌 하나를 치우고, 그 빈자리를 손바닥으로 덮습니다. 「[sad]…고맙다. [slow]그 아이가, 무슨 말을 하던가.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | '말 안 해도 알 거다'라고 했어요. | — | → [kas_word](#node-kas_word) | 구현 완료 — 엔진 실행 | `63` |

### node kas_word

`data/dialogues/marok_camp.json:65` · 화자 재망토 단장 마로크

> 마로크가 고개를 끄덕이려다 맙니다. 손바닥은 아직 지도 위 그 자리를 덮고 있습니다. 천막 밖에서 기사들이 하나씩 등을 돌려 섭니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `65` |

### node tl_wind

`data/dialogues/marok_camp.json:66` · 화자 재망토 단장 마로크

> 마로크가 지도에서 눈을 떼고 당신 얼굴을 봅니다. 「스무 해 버릇이다. 젊은 놈들은 바람 때문인 줄 안다.」 그러고는 발치에 있던 화살통을 당신 쪽으로 밀어 줍니다. 「눈이 좋은 놈한테 주려고 남겨 둔 거다.」

조건부 대사 — `ashcloak_allied`일 때 위 글 대신:

> 마로크가 지도에서 눈을 떼고 당신 얼굴을 봅니다. 「스무 해 버릇일세. 젊은 놈들은 바람 때문인 줄 알지.」 그러고는 발치에 있던 화살통을 당신 쪽으로 밀어 줍니다. 「눈이 좋은 사람한테 주려고 남겨 둔 걸세. 가져가게.」

도착 효과: 깃발 켬: [`tl_wind_said`](../10_World_State_and_Flags/flags_stuv.md#tl_wind_said) / 아이템 얻음: [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) ×4

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite) · 엔진 실행 | `67` |

### node tl_muster

`data/dialogues/marok_camp.json:69` · 화자 재망토 단장 마로크

> 당신의 말에 천막 밖의 기사 하나가 저도 모르게 발뒤꿈치를 붙입니다. 마로크가 코로 숨을 내쉽니다. 웃은 것 같기도 합니다. 「[smile]쉬어. …그 말 들은 지 오래됐군. 여기 놈들은 이제 신고도 안 해. 다들 죽을 날만 세니까.[/smile]」

도착 효과: 깃발 켬: [`tl_muster_said`](../10_World_State_and_Flags/flags_stuv.md#tl_muster_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite) · 엔진 실행 | `70` |

### node tl_rite

`data/dialogues/marok_camp.json:72` · 화자 재망토 단장 마로크

> 당신은 사이라의 이름을 세 번 부릅니다. 세 번째에는 재망토 기사들이 함께 부릅니다. 칼자루를 쥐고 있던 마로크의 손이 스르르 미끄러져 내립니다.

도착 효과: 깃발 켬: [`tl_rite_said`](../10_World_State_and_Flags/flags_stuv.md#tl_rite_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [forgave](#node-forgave) | 구현 완료 — 엔진 실행 | `73` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [fight](#node-fight) ⚔ | greet「사이라 일로 왔어요. 언덕길에서… 우리가 죽였어…」 → vengeance「사이라가 먼저 겨눴어요. 그래도, 미안해요.」(실패) | **전투 시작/적대**: 재망토 단장 마로크와 그 세력 |
| [leave](#node-leave) | greet「나중에 올게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sayra_marok_accepts`](../10_World_State_and_Flags/flags_stuv.md#sayra_marok_accepts) | 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건<br>대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 6 — 선택지 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 accepted<br>에필로그 `sayra/sayra_4` — 에필로그 장면 |
| [`sayra_exiled`](../10_World_State_and_Flags/flags_stuv.md#sayra_exiled) | 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건<br>대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 5 — 선택지 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 exiled<br>에필로그 `sayra/sayra_6` — 에필로그 장면<br>사건 장부 `d_sayra_exiled` — 사건 장부 |
| [`marok_forgave`](../10_World_State_and_Flags/flags_klmn.md#marok_forgave) | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 forgave |
| [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors) | 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 anchors<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 시작<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 list<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 list_read |
| [`marok_asked_cut`](../10_World_State_and_Flags/flags_klmn.md#marok_asked_cut) | 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 asked<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 marok |
| [`torvan_met_marok`](../10_World_State_and_Flags/flags_stuv.md#torvan_met_marok) | 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 4 — 선택지 조건 |
| [`has_dawn_shard`](../10_World_State_and_Flags/flags_ghij.md#has_dawn_shard) | 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건<br>대화 [torvan_rine/greet](../04_Dialogue_Database/torvan_rine.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [torvan_rine_alone/greet](../04_Dialogue_Database/torvan_rine_alone.md#node-greet) 선택지 1 — 선택지 조건<br>퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 시작<br>퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 marok<br>퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 crater |
| [`ashcloak_allied`](../10_World_State_and_Flags/flags_abc.md#ashcloak_allied) | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)(`crater_ally_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)(`crater_ally_1`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 allied<br>에필로그 `regions/ashcloaks` — 에필로그 장면<br>사건 장부 `d_ashcloak_allied` — 사건 장부 |
| [`tl_wind_said`](../10_World_State_and_Flags/flags_stuv.md#tl_wind_said) | 이 대화 안에서만 쓰임 |
| [`tl_muster_said`](../10_World_State_and_Flags/flags_stuv.md#tl_muster_said) | 이 대화 안에서만 쓰임 |
| [`tl_rite_said`](../10_World_State_and_Flags/flags_stuv.md#tl_rite_said) | 이 대화 안에서만 쓰임 |
