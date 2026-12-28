# recruit_sayra — 사이라 벨

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 벨 / Sayra Bell |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md) |
| 태도 | friendly |
| 규모 | 노드 14 · 선택지 21(조건 5, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 9/14 방문 |
| 원본 | `data/dialogues/recruit_sayra.json` |
| 기획 메모(원본 note_ko) | [1-19] 선 루트 전용 영입 — 헌납을 막은 밤(act1_refugees_saved) + 재망토와 휴전(ashcloak_truce)이면 사이라가 캠프에 찾아옴(엔진: 플래그 스폰). 첫날은 거절하고 열 걸음 밖에서 하룻밤 지켜본다(wait_sayra — 긴 휴식에 지워짐). 이튿날 합류. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숲속 캠프](../02_World_and_Maps/camp.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 36,20) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp.json:316` |
| [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 36,20) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp_amber.json:321` |
| [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 36,20) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp_ash.json:315` |
| [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 36,20) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp_cave.json:307` |
| [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 36,20) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp_city.json:282` |
| [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 36,20) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp_crag.json:335` |
| [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 36,20) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp_march.json:335` |
| [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 36,20) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp_marsh.json:310` |
| [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 36,20) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp_snow.json:316` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wait_sayra` | [watching](#node-watching) | `data/dialogues/recruit_sayra.json:8` |
| 2 | `sayra_asked` | [morning](#node-morning) | `data/dialogues/recruit_sayra.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_sayra.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" wait_sayra "| n8
  S -->|" sayra_asked "| n9
  n0["greet<br/>모닥불 가장자리에 재로 물들인 망토를 두…<br/>⚑sayra_met"]
  n1["why<br/>「단장님 편지. 전하러. 그리고…」 말은…"]
  n2["hint<br/>「너희가 말을 잘해서. …아니, 거짓말.…"]
  n3["mark<br/>사이라가 장갑을 벗어 손등을 보여 줍니다…"]
  n4["tell_first<br/>「…언젠가는. 지금은 말고. 일단 데려가…"]
  n5["refuse<br/>「싫어.」 대답이 화살보다 빠릅니다. 사…<br/>⚑sayra_asked<br/>⚑wait_sayra"]
  n6(["if_not<br/>사이라가 입을 열었다가 그냥 닫습니다. …"])
  class n6 fin
  n7(["settle<br/>사이라는 정말로 불에서 열 걸음을 셉니다…"])
  class n7 fin
  n8(["watching<br/>사이라는 열 걸음 밖에서 꼼짝도 않고 앉…"])
  class n8 fin
  n9["morning<br/>사이라는 불에서 세 걸음 떨어진 데 앉아…"]
  n10["doubt<br/>「손은 봤어. 안 번져.」 사이라가 당신…"]
  n11["tell_after<br/>「…못 해. 아직은.」 사이라가 장갑 낀…"]
  n12(["join<br/>「좋아. 활은 내가 들게. 뭐가 됐든… …<br/>⚑sayra_recruited<br/>＋동료"])
  class n12 fin
  n13(["leave<br/>「…그래. 맞는 말이네.」 사이라가 장갑…"])
  class n13 fin
  n0 -->|"1. 여기까지 왜 왔어?"| n1
  n0 -->|"🔒2. 그 장갑, 벗어 봐."| n3
  n0 -->|"3. 언덕길에서 왜 활을 내렸어?"| n2
  n0 -->|"4. 재망토랑 불 나눠 쬘 생각 없어.…"| n13
  n1 -->|"1. 그리고?"| n3
  n1 -->|"2. (다른 걸 묻는다)"| n0
  n2 -->|"1. 그 이유, 장갑 밑에 있는 거지?"| n3
  n3 -->|"1. 같이 가자."| n5
  n3 -->|"2. 단장한테 네 입으로 말해야 하는 …"| n4
  n4 -->|"1. 그래. 열 걸음 안으로 와."| n5
  n5 -->|"1. 안 번지면?"| n6
  n5 -->|"2. 그래. 잘 봐."| n7
  n9 -->|"🔒1. 이제 같이 갈래?"| n12
  n9 -->|"🔒2. 이제 같이 갈래?"| n10
  n9 -->|"3. 단장한테 가서 본 대로 말해."| n11
  n9 -->|"4. 더 봐도 돼."| n13
  n10 -->|"1. 열 걸음 안에서 계속 봐. 틀렸다…"| n12
  n10 -->|"2. 믿기 싫으면 가."| n13
  n11 -->|"🔒1. 그럼 가까이 있어."| n12
  n11 -->|"🔒2. 그럼 가까이 있어."| n10
  n11 -->|"3. 생각해 볼게."| n13
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_sayra.json:10` · 화자 사이라 벨

> 모닥불 가장자리에 재로 물들인 망토를 두른 궁수가 서 있습니다. 활은 등에 메고 있습니다. 「[wary]헌납 막았다며. 바르탄 영주한테서 일흔 명을. …우린 그런 거 안 해. 막는 쪽이 아니라, 쏘는 쪽이라.[/wary]」

자동 판정(숨은 굴림) 통찰 DC 13 성공 → 태그 [`sayra_glove`](../10_World_State_and_Flags/flags_stuv.md#sayra_glove), 덧붙는 글:

> 사이라가 왼손 장갑을 자꾸 고쳐 낍니다. 당신은 언덕길에서도 똑같은 모습을 봤습니다.

도착 효과: 깃발 켬: [`sayra_met`](../10_World_State_and_Flags/flags_stuv.md#sayra_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기까지 왜 왔어? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 그 장갑, 벗어 봐. | `sayra_glove` | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(min, side) · 엔진 실행 | `12` |
| 3 | 언덕길에서 왜 활을 내렸어? | — | → [hint](#node-hint) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 재망토랑 불 나눠 쬘 생각 없어. 가. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `14` |

### node why

`data/dialogues/recruit_sayra.json:16` · 화자 사이라 벨

> 「[wary]단장님 편지. 전하러. [fade]그리고…[/fade][/wary]」 말은 거기서 끊기고, 사이라의 손이 장갑으로 갑니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그리고? | — | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `17` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `18` |

### node hint

`data/dialogues/recruit_sayra.json:20` · 화자 사이라 벨

> 「너희가 말을 잘해서. …아니, 거짓말. [slow]손이 말을 안 들었어.[/slow] 이유는 있고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 이유, 장갑 밑에 있는 거지? | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `21` |

### node mark

`data/dialogues/recruit_sayra.json:23` · 화자 사이라 벨

> 사이라가 장갑을 벗어 손등을 보여 줍니다. 당신의 것과 닮은 [gold]잿빛 반원[/gold]이 있습니다. 「[sad]너희랑 같은 밤에 생겼어. 언덕길에서 너희 손등 보는데 내 손이 화끈거리더라. 재망토는 낙인자를 쏴. 예외 없어. 단장님이 알면… 못 쏘실 거야. 나는. 그럼 단장님이 무너져. [tremble]시발, 차라리 쏘시면 좋겠는데.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 가자. | — | → [refuse](#node-refuse) | 구현 완료 — 줄거리 시뮬레이션(alt, king, min, seat, side, talk, x_rite, x_walk) · 엔진 실행 | `24` |
| 2 | 단장한테 네 입으로 말해야 하는 거 아니야? | — | → [tell_first](#node-tell_first) | 구현 완료 — 엔진 실행 | `25` |

### node tell_first

`data/dialogues/recruit_sayra.json:27` · 화자 사이라 벨

> 「…언젠가는. 지금은 말고. 일단 데려가 줘. 너희는 막은 사람들이잖아. 낙인자 중에 안 쏴도 되는 사람이 있는지… 가까이서 볼래. 열 걸음 안에서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래. 열 걸음 안으로 와. | — | → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `28` |

### node refuse

`data/dialogues/recruit_sayra.json:30` · 화자 사이라 벨

> 「싫어.」 대답이 화살보다 빠릅니다. 사이라는 장갑을 도로 끼고, 손가락 사이를 하나씩 눌러 맞춥니다. 「편지 전하러 온 거야. 편지 전했고. [slow]…오늘 밤은 저기 있을게. 불에서 열 걸음.[/slow] 너희 자는 거 볼 거야. 번지는지, 안 번지는지. 번지면 쏘고.」

도착 효과: 깃발 켬: [`sayra_asked`](../10_World_State_and_Flags/flags_stuv.md#sayra_asked) / 깃발 켬: [`wait_sayra`](../10_World_State_and_Flags/flags_wxyz.md#wait_sayra)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 번지면? | — | → [if_not](#node-if_not) | 구현 완료 — 줄거리 시뮬레이션(alt, king, min, seat, side, talk, x_rite, x_walk) · 엔진 실행 | `31` |
| 2 | 그래. 잘 봐. | — | → [settle](#node-settle) | 구현 완료 — 엔진 실행 | `32` |

### node if_not

`data/dialogues/recruit_sayra.json:34` · 화자 사이라 벨 · **대화 끝**

> 사이라가 입을 열었다가 그냥 닫습니다. 그런 경우는 생각해 본 적이 없는 얼굴입니다. 「[fade]…그건, 내일.[/fade]」

### node settle

`data/dialogues/recruit_sayra.json:35` · 화자 사이라 벨 · **대화 끝**

> 사이라는 정말로 불에서 열 걸음을 셉니다. 그리고 거기 앉아, 활을 무릎에 올려놓습니다. 시위는 걸지 않았습니다.

### node watching

`data/dialogues/recruit_sayra.json:36` · 화자 사이라 벨 · **대화 끝**

> 사이라는 열 걸음 밖에서 꼼짝도 않고 앉아 있습니다. 「[wary]자. 깨어 있으면 못 보잖아.[/wary]」

### node morning

`data/dialogues/recruit_sayra.json:37` · 화자 사이라 벨

> 사이라는 불에서 세 걸음 떨어진 데 앉아 있습니다. 밤사이 일곱 걸음을 옮겨 왔습니다. 눈 밑이 거뭇합니다. 「[tired]안 번졌어. 밤새 봤는데. 너도, [slow]…나도.[/slow] 한 명은 잠꼬대로 빵을 찾더라. 그런 걸 쏘라고 배웠어, 내가.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 같이 갈래? | 꺼짐([마음이 상함(호감 0 미만): sayra]) | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(min, side) · 엔진 실행 | `38` |
| 2 | 이제 같이 갈래? | [마음이 상함(호감 0 미만): sayra] | → [doubt](#node-doubt) | 구현 완료 — 엔진 실행 | `39` |
| 3 | 단장한테 가서 본 대로 말해. | — | → [tell_after](#node-tell_after) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `40` |
| 4 | 더 봐도 돼. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `41` |

### node doubt

`data/dialogues/recruit_sayra.json:43` · 화자 사이라 벨

> 「손은 봤어. 안 번져.」 사이라가 당신을 봅니다. 활을 겨눌 때의 눈입니다. 「근데 너희가 한 일도 들었거든. 낙인 때문이 아니라 그냥 그런 놈들이면, 그건 내가 뭘 봐야 알아?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 열 걸음 안에서 계속 봐. 틀렸다 싶으면 말하고. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `44` |
| 2 | 믿기 싫으면 가. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `45` |

### node tell_after

`data/dialogues/recruit_sayra.json:47` · 화자 사이라 벨

> 「[sad]…못 해. 아직은.[/sad]」 사이라가 장갑 낀 손을 겨드랑이에 끼웁니다. 「한 명으로는 안 믿으셔. 하룻밤으로도. 더 오래 보고, 그다음에. [slow]그때까지는 가까이 있어야 돼.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 가까이 있어. | 꺼짐([마음이 상함(호감 0 미만): sayra]) | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `48` |
| 2 | 그럼 가까이 있어. | [마음이 상함(호감 0 미만): sayra] | → [doubt](#node-doubt) | 구현 완료 — 엔진 실행 | `49` |
| 3 | 생각해 볼게. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `50` |

### node join

`data/dialogues/recruit_sayra.json:52` · 화자 사이라 벨 · **대화 끝**

> 「좋아. 활은 내가 들게. 뭐가 됐든… 쏠 때 쏘는 사람 하나는 있어야 하니까.」 사이라가 일어나 불가로 옵니다. 세 걸음, 두 걸음. 그러고는 불을 쬐는 법을 잊은 사람처럼 손을 어정쩡하게 내밉니다.

도착 효과: 깃발 켬: [`sayra_recruited`](../10_World_State_and_Flags/flags_stuv.md#sayra_recruited) / 동료 영입: 사이라 벨

### node leave

`data/dialogues/recruit_sayra.json:53` · 화자 사이라 벨 · **대화 끝**

> 「[sad]…그래. 맞는 말이네.[/sad]」 사이라가 장갑을 고쳐 끼고 어둠 속으로 물러납니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [if_not](#node-if_not) | greet「그 장갑, 벗어 봐.」 → mark「같이 가자.」 → refuse「안 번지면?」 | 변화 없음 |
| [settle](#node-settle) | greet「그 장갑, 벗어 봐.」 → mark「같이 가자.」 → refuse「그래. 잘 봐.」 | 변화 없음 |
| [watching](#node-watching) | 바로 | 변화 없음 |
| [join](#node-join) | morning「이제 같이 갈래?」 | 깃발 켬: [`sayra_recruited`](../10_World_State_and_Flags/flags_stuv.md#sayra_recruited)<br>동료 영입: 사이라 벨 |
| [leave](#node-leave) | morning「더 봐도 돼.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sayra_met`](../10_World_State_and_Flags/flags_stuv.md#sayra_met) | ⚠ 쓰는 곳 없음 |
| [`sayra_glove`](../10_World_State_and_Flags/flags_stuv.md#sayra_glove) | 이 대화 안에서만 쓰임 |
| [`sayra_asked`](../10_World_State_and_Flags/flags_stuv.md#sayra_asked) | 이 대화 안에서만 쓰임 |
| [`wait_sayra`](../10_World_State_and_Flags/flags_wxyz.md#wait_sayra) | 이 대화 안에서만 쓰임 |
| [`sayra_recruited`](../10_World_State_and_Flags/flags_stuv.md#sayra_recruited) | 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 시작<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 joined<br>에필로그 `sayra` — 에필로그 묶음 sayra |
