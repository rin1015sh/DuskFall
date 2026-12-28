# ashcloak_ambush — 재망토 부관 사이라

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 부관 사이라 / Sayra, Ashcloak Lieutenant |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
| 태도 | hostile |
| 규모 | 노드 12 · 선택지 21(조건 7, 판정 6) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 8/12 방문 |
| 원본 | `data/dialogues/ashcloak_ambush.json` |
| 기획 메모(원본 note_ko) | [1-12] 언덕길 매복. 재망토 부관 사이라 벨. 베스페론의 이름이 처음 나옴(knows_vesperon_name). B1-3: 휴전·물러남·전투. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [언덕길](../02_World_and_Maps/ember_road.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 40,29) | 조건 없음(항상) | `data/maps/ember_road.json:562` |
| 구역 진입: [언덕길](../02_World_and_Maps/ember_road.md) 구역 「바위 협로」(`ambush`) · 필요한 인물 `sayra` | 조건 없음(항상) | `data/dialogues/ashcloak_ambush.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`ashcloak_truce` 또는 `ashcloak_fled`) | [settled](#node-settled) | `data/dialogues/ashcloak_ambush.json:17` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ashcloak_ambush.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( ashcloak_truce  또는  ashcloak_fled )"| n10
  n0["greet<br/>「거기 서. 소매 걷어. 손등.」 바위 …<br/>⚑sayra_met"]
  n1["heraldry<br/>「응. 상복이야. 15년째 장례 중이거든…"]
  n2["torvan<br/>토르방이 당신 앞으로 나섭니다. 토르방:…<br/>⚑torvan_knew_ashcloak"]
  n3["why<br/>「몰라? 그게 제일 위험해. 15년 전에…<br/>⚑knows_vesperon_name"]
  n4["vesperon<br/>「미친 왕. 에셀모어의 마지막 왕. 해를…"]
  n5["isern<br/>이세른이 허리를 굽혀 펜을 줍는데, 그 …<br/>⚑isern_flinched"]
  n6["decide<br/>「할 말 있으면 지금 해. 없으면… 빨리…"]
  n7(["truce<br/>사이라가 제일 먼저 시위를 풉니다. 「……<br/>⚑ashcloak_truce<br/>☮ 평화"])
  class n7 fin
  n8(["withdraw<br/>기사 하나가 먼저 활을 내립니다. 사이라…<br/>⚑ashcloak_fled<br/>⚑knows_vesperon_name<br/>☮ 평화"])
  class n8 fin
  n9(["fight<br/>시위가 끝까지 당겨집니다. 사이라의 손이…<br/>⚑ashcloak_slain(전투 뒤)<br/>⚑knows_vesperon_name<br/>⚔ 전투"])
  class n9 fight
  n10(["settled<br/>「얘기 끝났잖아. 가. 활 다시 올라가기…"])
  class n10 fin
  n11["mera<br/>활시위가 천천히 풀립니다. 바위 위에서 …"]
  n0 -->|"🔒1. 메라가 안부 전하래요. 죽 남았다…"| n11
  n0 -->|"2. 왜 우릴 죽이려는 거예요? 우린 …"| n3
  n0 -->|"🔒3. 재로 물들인 망토면… 에셀모어 기…"| n1
  n0 -->|"🔒4.  토르방  그 망토. 일곱째 관문…"| n2
  n0 -->|"5. 성공: 활 내려. 다섯으로는 우리 못 막…  위협 매력 DC 16 "| n8
  n0 -.->|"5. 실패: 활 내려. 다섯으로는 우리 못 막…"| n9
  n0 -->|"6. 내려와. 아니면 내가 올라가서 벤…"| n9
  n1 -->|"1. 그 장례가 우리랑 무슨 상관인데요…"| n3
  n2 -->|"1. 우린 몰라요. 둘만 아는 얘기 말…"| n3
  n3 -->|"1. 베스페론이 누군데요?"| n4
  n3 -->|"2. 그래서 우릴 어쩔 건데요?"| n6
  n4 -->|"🔒1. 이세른, 괜찮아요? 펜 떨어뜨렸어…"| n5
  n4 -->|"2. 왕이 골랐다고 칼… 아니, 화살을…"| n6
  n5 -->|"1. 들었죠, 계속하래요. 그래서 우린…"| n6
  n6 -->|"1. 성공: 우릴 쏘면 이게 끝난다고, 정말 …  설득 매력 DC 15 "| n7
  n6 -.->|"1. 실패: 우릴 쏘면 이게 끝난다고, 정말 …"| n9
  n6 -->|"🔒2. 성공: 당신도 쏘기 싫잖아요. 활 내리고…  설득 매력 DC 12 "| n7
  n6 -.->|"🔒2. 실패: 당신도 쏘기 싫잖아요. 활 내리고…"| n9
  n6 -->|"🔒3. 성공: 저는 이 힘을 안 썼어요. 쓰라고…  설득 매력 DC 12 "| n7
  n6 -.->|"🔒3. 실패: 저는 이 힘을 안 썼어요. 쓰라고…"| n9
  n6 -->|"4. 성공: 활 내려. 지금.  위협 매력 DC 16 "| n8
  n6 -.->|"4. 실패: 활 내려. 지금."| n9
  n6 -->|"5. 말은 됐어. 쏠 거면 쏴."| n9
  n6 -->|"🔒6. 활이 무겁죠. 내려도 돼요."| n7
  n11 -->|"1. 성공: 죽 식기 전에 같이 내려가요.  설득 매력 DC 10 "| n7
  n11 -.->|"1. 실패: 죽 식기 전에 같이 내려가요."| n6
  n11 -->|"2. 죽 나눠 먹을 사이인데, 왜 쏘려…"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ashcloak_ambush.json:26` · 화자 재망토 부관 사이라

> 「[stern]거기 서. 소매 걷어. 손등.[/stern]」 바위 위에서 활시위 당기는 소리가 들립니다. 당신의 손등을 본 궁수가 짧게 숨을 내쉽니다. 「[tired]…역시. 반쪽 해네. 미안한데, 너희는 여기까지야.[/tired]」

자동 판정(숨은 굴림) 통찰 DC 13 성공 → 태그 [`ashcloak_reluctant`](../10_World_State_and_Flags/flags_abc.md#ashcloak_reluctant), 덧붙는 글:

> 시위는 팽팽한데 목소리는 몹시 지쳐 있습니다. 미안하다고 할 때마다 활끝이 조금씩 처지는 것도 보입니다.

자동 판정(숨은 굴림) 역사 DC 15 성공 → 태그 [`ashcloak_heraldry`](../10_World_State_and_Flags/flags_abc.md#ashcloak_heraldry), 덧붙는 글:

> 당신은 재로 물들인 저 망토를 알아봅니다. 사라진 왕국 에셀모어의 기사들이 입는 상복입니다.

도착 효과: 깃발 켬: [`sayra_met`](../10_World_State_and_Flags/flags_stuv.md#sayra_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 메라가 안부 전하래요. 죽 남았다고. | `kiln_message` | → [mera](#node-mera) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `26` |
| 2 | 왜 우릴 죽이려는 거예요? 우린 이게 뭔지도 몰라요. | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(min, side) · 엔진 실행 | `26` |
| 3 | 재로 물들인 망토면… 에셀모어 기사들이죠? | `ashcloak_heraldry` | → [heraldry](#node-heraldry) | 구현 완료 — 엔진 실행 | `26` |
| 4 | [토르방] 그 망토. 일곱째 관문에서 봤다. | [동행: torvan] | → [torvan](#node-torvan) | 구현 완료 — 엔진 실행 | `26` |
| 5 | 활 내려. 다섯으로는 우리 못 막아. | 🎲 위협(매력) DC 16 | 성공 → [withdraw](#node-withdraw)<br>실패 → [fight](#node-fight)<br>실패 대답: 사이라가 아래를 훑어봅니다. 세어 보는 눈입니다. 「[stern]다섯으로 모자란 거 알아. 알고 왔어. [slow]우린 이기러 온 게 아니야.[/slow] 베스페론한테 넘기느니 여기서 끝내. 셋 세면 쏜다. [drop]하나.[/drop][/stern]」 | 구현 완료 — 줄거리 시뮬레이션(min_fight, side_fight, x_erase)* · 엔진 실행 | `26` |
| 6 | 내려와. 아니면 내가 올라가서 벤다. | — | → [fight](#node-fight)<br>대답(도착 글 대신): 바위 위에서 시위 다섯이 한꺼번에 당겨집니다. 「[stern]올라오긴 어딜. 거기서 여기까지 서른 걸음이야. 반도 못 와. …베스페론한테 넘기느니 여기서 끝내. 셋 세면 쏜다. [drop]하나.[/drop][/stern]」 | 구현 완료 — 줄거리 시뮬레이션(min_fight, side_fight, x_erase)* · 엔진 실행 | `26` |

### node heraldry

`data/dialogues/ashcloak_ambush.json:27` · 화자 재망토 부관 사이라

> 「[tired]응. 상복이야. 15년째 장례 중이거든. 끝나질 않아서… 아직 못 벗었어.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 장례가 우리랑 무슨 상관인데요? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `34` |

### node torvan

`data/dialogues/ashcloak_ambush.json:43` · 화자 재망토 부관 사이라

> 토르방이 당신 앞으로 나섭니다. 토르방: 「[stern]일곱째 관문. 그날 명령 들고 온 놈들. [b]그 망토였다.[/b][/stern]」 겨누고 있던 사이라의 활끝이 흔들립니다. 「[surprise]…관문 경비병? 살아 있었어? 그럼 너는 알겠네. 우리가 왜 이러는지.[/surprise]」

도착 효과: 깃발 켬: [`torvan_knew_ashcloak`](../10_World_State_and_Flags/flags_stuv.md#torvan_knew_ashcloak)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우린 몰라요. 둘만 아는 얘기 말고, 설명을 해 줘요. | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `56` |

### node why

`data/dialogues/ashcloak_ambush.json:65` · 화자 재망토 부관 사이라

> 「[stern]몰라? 그게 제일 위험해. 15년 전에도 그랬어. 일곱이 그걸 지녔는데 뭔지는 하나도 몰랐고, 그날 해가 멈췄어. [gold]베스페론[/gold] 왕이 고른 일곱이었어. 그 왕이 지금 또 고르고 있어. …[drop]너희를.[/drop][/stern]」

도착 효과: 깃발 켬: [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 베스페론이 누군데요? | — | → [vesperon](#node-vesperon) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `78` |
| 2 | 그래서 우릴 어쩔 건데요? | — | → [decide](#node-decide) | 구현 완료 — 줄거리 시뮬레이션(min, side) · 엔진 실행 | `85` |

### node vesperon

`data/dialogues/ashcloak_ambush.json:94` · 화자 재망토 부관 사이라

> 「[angry]미친 왕. 에셀모어의 마지막 왕. 해를 지평선에 못 박은 놈.[/angry]」 당신의 얼굴을 살피던 사이라가 활을 조금 내립니다. 「[surprise]…진짜 처음 듣는 얼굴이네. 하, 젠장.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이세른, 괜찮아요? 펜 떨어뜨렸어요. | [동행: isern] | → [isern](#node-isern) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_rite, x_walk) · 엔진 실행 | `101` |
| 2 | 왕이 골랐다고 칼… 아니, 화살을 우리가 맞아요? | — | → [decide](#node-decide) | 구현 완료 — 줄거리 시뮬레이션(dead, solo) · 엔진 실행 | `111` |

### node isern

`data/dialogues/ashcloak_ambush.json:120` · 화자 재망토 부관 사이라

> 이세른이 허리를 굽혀 펜을 줍는데, 그 손이 떨리고 있습니다. 이세른: 「괜찮아요. 정확히는 손이 미끄러졌을 뿐이고, 저 사람의 이야기와는 아무 관계도 없는 일이에요. …계속하세요.」

도착 효과: 깃발 켬: [`isern_flinched`](../10_World_State_and_Flags/flags_ghij.md#isern_flinched)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 들었죠, 계속하래요. 그래서 우린 어떻게 되는데요? | — | → [decide](#node-decide) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_rite, x_walk) · 엔진 실행 | `133` |

### node decide

`data/dialogues/ashcloak_ambush.json:142` · 화자 재망토 부관 사이라

> 「[stern]할 말 있으면 지금 해. 없으면… 빨리 끝낼게.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우릴 쏘면 이게 끝난다고, 정말 그렇게 믿어요? | 🎲 설득(매력) DC 15 | 성공 → [truce](#node-truce)<br>실패 → [fight](#node-fight)<br>실패 대답: 시위가 끝까지 당겨집니다. 「믿냐고? 아니. 근데 15년 전엔 아무도 안 쐈고, 해가 멈췄어. [shake]빌어먹을.[/shake] …베스페론한테 넘기느니 여기서 끝내. 셋 세면 쏜다. [drop]하나.[/drop]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, seat, side, solo, talk, x_rite, x_walk)* · 엔진 실행 | `149` |
| 2 | 당신도 쏘기 싫잖아요. 활 내리고 다른 길을 같이 찾아요. | `ashcloak_reluctant`<br>🎲 설득(매력) DC 12 | 성공 → [truce](#node-truce)<br>실패 → [fight](#node-fight)<br>실패 대답: 활끝이 내려올 듯하다가, 다시 올라옵니다. 「[sad]쏘기 싫지. 싫다고 안 쏘면… 그다음은 누가 책임져. 다른 길 같은 거, 15년 찾았어. 없어. 베스페론한테 넘기느니 여기서 끝내. 셋 세면 쏜다. [tremble]하나.[/tremble][/sad]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, seat, side, solo, talk, x_rite, x_walk)* · 엔진 실행 | `163` |
| 3 | 저는 이 힘을 안 썼어요. 쓰라고 부를 때도요. 앞으로도 안 써요. | `mark_refused_1`<br>🎲 설득(매력) DC 12 | 성공 → [truce](#node-truce)<br>실패 → [fight](#node-fight)<br>실패 대답: 사이라가 당신의 손등을 봅니다. 눈을 떼지 못합니다. 「[sad]지금은 그렇겠지. 네가 거짓말한다는 게 아니야. 근데 그게 계속 부르면? 나는… 됐어. 베스페론한테 넘기느니 여기서 끝내. 셋 세면 쏜다. [drop]하나.[/drop][/sad]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, seat, side, solo, talk, x_rite, x_walk)* · 엔진 실행 | `180` |
| 4 | 활 내려. 지금. | 🎲 위협(매력) DC 16 | 성공 → [withdraw](#node-withdraw)<br>실패 → [fight](#node-fight)<br>실패 대답: 아무도 활을 내리지 않습니다. 사이라의 손도 이제 떨리지 않습니다. 「[stern]명령은 단장님만 해. 너 말고. …베스페론한테 넘기느니 여기서 끝내. 셋 세면 쏜다. [drop]하나.[/drop][/stern]」 | 구현 완료 — 줄거리 시뮬레이션(dead, fight)* · 엔진 실행 | `197` |
| 5 | 말은 됐어. 쏠 거면 쏴. | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(dead, fight)* · 엔진 실행 | `211` |
| 6 | 활이 무겁죠. 내려도 돼요. | `suggested` | → [truce](#node-truce) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, min, seat, side, solo, talk, x_rite, x_walk)* · 엔진 실행 | `219` |

### node truce

`data/dialogues/ashcloak_ambush.json:222` · 화자 재망토 부관 사이라 · **대화 끝**

> 사이라가 제일 먼저 시위를 풉니다. 「[tired]…내려. 다들 내려.[/tired]」 그 말에 바위 위 여기저기서 참았던 숨을 내쉽니다. 「[stern]오늘은 안 쏴. 근데 그게 번지는 거 보이면, 다음엔 말 안 걸어. 단장님한테 너희 얘기 해 둘게. 마로크 엘스. 경계 안에서 만나게 될 거야. 아마.[/stern]」

도착 효과: 깃발 켬: [`ashcloak_truce`](../10_World_State_and_Flags/flags_abc.md#ashcloak_truce) / 평화: 사이라 벨이(가) 중립이 됨 / 경험치 +150(맵별 배율 적용)

### node withdraw

`data/dialogues/ashcloak_ambush.json:243` · 화자 재망토 부관 사이라 · **대화 끝**

> 기사 하나가 먼저 활을 내립니다. 사이라가 그쪽을 노려보지만 말리지는 않습니다. 「[stern]…내려. 다 내려. 착각하지 마. 너희가 센 게 아니라 우리가 지친 거야. 그 손, [gold]베스페론[/gold]이 고른 손이야. 안 끝났어.[/stern]」

도착 효과: 깃발 켬: [`ashcloak_fled`](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled) / 깃발 켬: [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) / 평화: 사이라 벨이(가) 중립이 됨

### node fight

`data/dialogues/ashcloak_ambush.json:264` · 화자 재망토 부관 사이라 · **대화 끝**

> 시위가 끝까지 당겨집니다. 사이라의 손이 내내 떨리고 있었는데, 이제 떨리지 않습니다. 「[angry]빌어먹을. …베스페론한테 넘기느니 여기서 끝내. 셋 세면 쏜다. [drop]하나.[/drop][/angry]」

도착 효과: 전투 결과 깃발(사이라 벨이 죽으면): [`ashcloak_slain`](../10_World_State_and_Flags/flags_abc.md#ashcloak_slain) / 깃발 켬: [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) / **전투 시작/적대**: 사이라 벨와 그 세력

### node settled

`data/dialogues/ashcloak_ambush.json:288` · 화자 재망토 부관 사이라 · **대화 끝**

> 「[stern]얘기 끝났잖아. 가. 활 다시 올라가기 전에.[/stern]」

### node mera

`data/dialogues/ashcloak_ambush.json:296` · 화자 재망토 부관 사이라

> 활시위가 천천히 풀립니다. 바위 위에서 누군가 웃음을 참는 소리도 들립니다. 「…그 아주머니는 아무한테나 물을 줘.」 사이라가 숨을 길게 내쉽니다. 「아니, 아무한테나는 아니지. 사람은 볼 줄 아니까. …말해 봐. 짧게.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 죽 식기 전에 같이 내려가요. | 🎲 설득(매력) DC 10 | 성공 → [truce](#node-truce)<br>실패 → [decide](#node-decide)<br>실패 대답: 사이라가 언덕 아래를 한번 내려다봅니다. 그러고는 고개를 젓습니다. 「[sad]그러고 싶은데. …네 손등 봤잖아. 못 본 척하고 옆에 앉아서 죽을 어떻게 먹어. 할 말 더 있으면 지금 해. 없으면… 빨리 끝낼게.[/sad]」 | 구현 완료 — 엔진 실행 | `296` |
| 2 | 죽 나눠 먹을 사이인데, 왜 쏘려는 거예요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `296` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [truce](#node-truce) | greet「메라가 안부 전하래요. 죽 남았다고.」 → mera「죽 식기 전에 같이 내려가요.」(성공) | 깃발 켬: [`ashcloak_truce`](../10_World_State_and_Flags/flags_abc.md#ashcloak_truce)<br>평화: 사이라 벨이(가) 중립이 됨<br>경험치 +150(맵별 배율 적용) |
| [withdraw](#node-withdraw) | greet「활 내려. 다섯으로는 우리 못 막아.」(성공) | 깃발 켬: [`ashcloak_fled`](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled)<br>깃발 켬: [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name)<br>평화: 사이라 벨이(가) 중립이 됨 |
| [fight](#node-fight) ⚔ | greet「활 내려. 다섯으로는 우리 못 막아.」(실패) | 전투 결과 깃발(사이라 벨이 죽으면): [`ashcloak_slain`](../10_World_State_and_Flags/flags_abc.md#ashcloak_slain)<br>깃발 켬: [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name)<br>**전투 시작/적대**: 사이라 벨와 그 세력 |
| [settled](#node-settled) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sayra_met`](../10_World_State_and_Flags/flags_stuv.md#sayra_met) | ⚠ 쓰는 곳 없음 |
| [`ashcloak_reluctant`](../10_World_State_and_Flags/flags_abc.md#ashcloak_reluctant) | 이 대화 안에서만 쓰임 |
| [`ashcloak_heraldry`](../10_World_State_and_Flags/flags_abc.md#ashcloak_heraldry) | 이 대화 안에서만 쓰임 |
| [`torvan_knew_ashcloak`](../10_World_State_and_Flags/flags_stuv.md#torvan_knew_ashcloak) | 대화 [torvan_bors/order](../04_Dialogue_Database/torvan_bors.md#node-order) 선택지 1 — 선택지 조건 |
| [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name) | 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 5 — 선택지 조건<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 name<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 시작<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 ambush |
| [`isern_flinched`](../10_World_State_and_Flags/flags_ghij.md#isern_flinched) | 대화 [camp_isern_act1/calc](../04_Dialogue_Database/camp_isern_act1.md#node-calc) 선택지 1 — 선택지 조건 |
| [`ashcloak_truce`](../10_World_State_and_Flags/flags_abc.md#ashcloak_truce) | 대화 [eve_of_border/greet](../04_Dialogue_Database/eve_of_border.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_truce)<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 6 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)(`crater_ally_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md)(`crater_ally_1`) — 인물·적 등장 조건<br>[숲속 캠프](../02_World_and_Maps/camp.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 truce<br>사건 장부 `d_ashcloak_truce` — 사건 장부 |
| [`ashcloak_fled`](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled) | 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) — 구역 진입 대화 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 7 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)(`hunt_scout_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)(`hunt_scout_1`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md)(`hunt_scout_2`) — 인물·적 등장 조건<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 fled |
| [`ashcloak_slain`](../10_World_State_and_Flags/flags_abc.md#ashcloak_slain) | 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) — 구역 진입 대화 조건<br>대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [kiln_couple](../04_Dialogue_Database/kiln_couple.md) — 시작 노드 갈림(after_slain)<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 1 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_1`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_2`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_3`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md)(`hunt_avenger_4`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_0`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_1`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_2`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_3`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [재 망토](../05_Quest_Database/mq_ashcloak.md) — 퀘스트 단계 slain<br>사건 장부 `d_ashcloak_slain` — 사건 장부 |
