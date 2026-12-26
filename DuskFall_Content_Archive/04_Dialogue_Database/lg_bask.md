# lg_bask — 간수장 바스크

| 항목 | 내용 |
|---|---|
| 화자 | 간수장 바스크 / Warden Bask |
| 인물 | [간수장 바스크](../03_NPC_Database/lg_bask.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | indifferent |
| 규모 | 노드 11 · 선택지 19(조건 7, 판정 3) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 19/19 실행, 줄거리 시뮬레이션이 노드 0/11 방문 |
| 원본 | `data/dialogues/lg_bask.json` |
| 기획 메모(원본 note_ko) | 왕을 두려워하면서 판결문을 태우지 못한 사람. 판결문을 팔면 추격이 없다(배수로가 조용하다) / 명령서로 돌려세움 / 싸움. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)에게 말 걸기(칸 170,6) | 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`) | `data/maps/lightless_gaol.json:346` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_bask_turned` | [dark](#node-dark) | `data/dialogues/lg_bask.json:8` |
| 2 | `lg_dealt` | [quiet](#node-quiet) | `data/dialogues/lg_bask.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_bask.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_bask_turned "| n8
  S -->|" lg_dealt "| n7
  n0["greet<br/>간수장이 책상에 등불 하나를 놓고 앉아 …"]
  n1["tag<br/>바스크가 표찰을 들여다보다가, 당신이 대…"]
  n2["terms<br/>「내 등불이 켜져 있는 동안은 안 되네.…"]
  n3["page<br/>바스크가 제 장갑을 내려다봅니다. 엄지 …"]
  n4["turn<br/>바스크는 등불을 가만히 들여다보다가 맨손…"]
  n5["sell<br/>바스크가 반쪽짜리 판결문을 받아, 이번에…"]
  n6["sell_full<br/>바스크는 판결문을 펴서 끝까지 다 읽고 …"]
  n7(["quiet<br/>방에는 여전히 등불이 하나 켜져 있습니다…"])
  class n7 fin
  n8(["dark<br/>바스크는 불 꺼진 등을 무릎에 올려놓고 …"])
  class n8 fin
  n9(["fight<br/>바스크가 큰 등을 들고 일어서자 방 안의…<br/>⚔ 전투"])
  class n9 fight
  n10["tl_relief<br/>바스크가 벌떡 일어나 열쇠 꾸러미를 내밀…<br/>⚑tl_relief_said"]
  n0 -->|"🔒1. (앉는다) 화로에서 종이를 도로 …"| n3
  n0 -->|"2. 죄수들을 데려가겠어."| n2
  n0 -->|"🔒3. (표찰을 보인다) 순찰이다."| n1
  n0 -->|"4. (칼을 뽑는다)"| n9
  n1 -->|"1. 죄수들을 데려가려고 왔어."| n2
  n2 -->|"🔒1. (타다 만 반쪽을 꺼낸다) 반쪽이…"| n5
  n2 -->|"🔒2. (완성된 판결문을 꺼낸다) 끝까지…"| n6
  n2 -->|"🔒3. 성공: 왕의 명령서를 읽었어. '죽이면 …  설득 매력 DC 17 "| n4
  n2 -.->|"🔒3. 실패: 왕의 명령서를 읽었어. '죽이면 …"| n9
  n2 -->|"4. (칼을 뽑는다) 사람을 종이랑 바…"| n9
  n2 -->|"🔒6. 성공: 교대 신고. 인원 여섯, 이상 없…  공연 매력 DC 15 "| n10
  n2 -.->|"🔒6. 실패: 교대 신고. 인원 여섯, 이상 없…"| n9
  n3 -->|"🔒1. 성공: 왕의 명령서도 봤어. '죽이면 그…  설득 매력 DC 14 "| n4
  n3 -.->|"🔒1. 실패: 왕의 명령서도 봤어. '죽이면 그…"| n9
  n3 -->|"2. 그래서, 이제 어쩔 건데?"| n2
  n10 -->|"1. (꾸러미를 집어 든다) 등 내려.…"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_bask.json:11` · 화자 간수장 바스크

> 간수장이 책상에 등불 하나를 놓고 앉아 있습니다. 다른 간수들은 등불만 보던데, 이 사람은 고개를 들어 당신 얼굴을 똑바로 봅니다. 「등불도 없이 이 방까지 왔군. 밖에서 온 산 사람이야. 염병할, 오래도 걸렸네. 칼을 뽑을 텐가, 앉을 텐가.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (앉는다) 화로에서 종이를 도로 꺼낸 거, 당신이지. | `lg_half` | → [page](#node-page) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 죄수들을 데려가겠어. | — | → [terms](#node-terms) | 구현 완료 — 엔진 실행 | `13` |
| 3 | (표찰을 보인다) 순찰이다. | `lg_pass` | → [tag](#node-tag) | 구현 완료 — 엔진 실행 | `14` |
| 4 | (칼을 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `15` |
| 5 | (문을 닫고 나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node tag

`data/dialogues/lg_bask.json:18` · 화자 간수장 바스크

> 바스크가 표찰을 들여다보다가, 당신이 대답하기도 전에 손을 내젓습니다. 「그건 오른 거야. 스무 밤째 교대를 기다리던 놈. …오른은 잠들었나? 됐네. 하려던 말이나 하게.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 죄수들을 데려가려고 왔어. | — | → [terms](#node-terms) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `20` |

### node terms

`data/dialogues/lg_bask.json:22` · 화자 간수장 바스크

> 「내 등불이 켜져 있는 동안은 안 되네. 그게 맡은 일이야.」 바스크가 손가락으로 서랍을 두드리는데, 안에서 묵직한 돈 소리가 납니다. 「헌데 왕이 정말 무서워하는 건 죄수가 아니거든. 종이 한 장이지. 그 판결문을 넘기면 [b]오백 골드[/b]를 주고, 여섯은 못 본 걸로 하겠네. 수문도 열게. 쫓는 놈은 없을 거야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (타다 만 반쪽을 꺼낸다) 반쪽이라도 오백이지? 가져가. | `lg_half` 그리고 꺼짐(`lg_verdict`) 그리고 꺼짐(`lg_judge_free`) | → [sell](#node-sell) | 구현 완료 — 엔진 실행 | `23` |
| 2 | (완성된 판결문을 꺼낸다) 끝까지 다 쓰인 거야. 오백 내놔. | `lg_verdict` 그리고 꺼짐(`lg_judge_free`) | → [sell_full](#node-sell_full) | 구현 완료 — 엔진 실행 | `24` |
| 3 | 왕의 명령서를 읽었어. '죽이면 그 말이 옳은 것이 된다.' 왕도 알고, 당신도 알잖아. | `lg_royal_order`<br>🎲 설득(매력) DC 17 | 성공 → [turn](#node-turn)<br>실패 → [fight](#node-fight)<br>실패 대답: 「알지. 알고도 스무 밤을 이러고 앉아 있었네. 왕의 명을 나한테 읽어 준다고 내 명이 없어지나, [shake]시발.[/shake]」 바스크가 큰 등을 들고 일어서자 방 안의 그림자가 모두 한쪽으로 쓰러집니다. 아무래도 아픈 데를 찌르기만 한 것 같습니다. 「[tired]하던 대로 하세.[/tired]」 | 구현 완료 — 엔진 실행 | `25` |
| 4 | (칼을 뽑는다) 사람을 종이랑 바꾸자고? 일어나. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `26` |
| 5 | 생각 좀 해 볼게. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `27` |
| 6 | 교대 신고. 인원 여섯, 이상 없음. 밤번 인수합니다. | ([직업: fighter] 또는 [직업: paladin] 또는 [배경: soldier]) 그리고 꺼짐(`tl_relief_said`)<br>🎲 공연(매력) DC 15 | 성공 → [tl_relief](#node-tl_relief)<br>실패 → [fight](#node-fight)<br>실패 대답: 바스크가 반쯤 일어섰다가 당신 손을 보고 도로 굳습니다. 「…교대하러 온 놈이 등도 없나. 스무 밤을 기다린 말을, [shake]그따위로 흉내를 내?[/shake]」 바스크가 큰 등을 움켜쥐자 방 안의 그림자가 모두 한쪽으로 쓰러집니다. 「[stern]일어나게. 하던 대로 하세.[/stern]」 | 구현 완료 — 엔진 실행 | `28` |

### node page

`data/dialogues/lg_bask.json:30` · 화자 간수장 바스크

> 바스크가 제 장갑을 내려다봅니다. 엄지 쪽이 까맣게 그을려 있습니다. 「불쏘시개로는 아까운 글씨였네. 그뿐이야.」 그뿐이라면서도 그을린 자리를 자꾸만 문지릅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왕의 명령서도 봤어. '죽이면 그 말이 옳은 것이 된다.' 그래서 못 태운 거지. | `lg_royal_order`<br>🎲 설득(매력) DC 14 | 성공 → [turn](#node-turn)<br>실패 → [fight](#node-fight)<br>실패 대답: 장갑을 문지르던 손이 뚝 멎습니다. 「글씨가 아까웠다고 했네. 그뿐이라고 했어. [shake]남의 속을 읽지 말게.[/shake]」 바스크가 큰 등을 들고 일어서자 방 안의 그림자가 모두 한쪽으로 쓰러집니다. 「[stern]앉으라고 한 내가 미친놈이지. 하던 대로 하세.[/stern]」 | 구현 완료 — 엔진 실행 | `31` |
| 2 | 그래서, 이제 어쩔 건데? | — | → [terms](#node-terms) | 구현 완료 — 엔진 실행 | `32` |

### node turn

`data/dialogues/lg_bask.json:34` · 화자 간수장 바스크

> 바스크는 등불을 가만히 들여다보다가 맨손바닥으로 덮어 버립니다. 살 타는 냄새가 나고 방이 캄캄해집니다. 등불만 보던 눈이 이제야 어둠 속을 봅니다. 「[slow]…교대다. 다들 등 내려라.[/slow]」 그 말에 아래층에서 쇠 부딪는 소리가 하나씩 멎어 갑니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손, 물에 담가. …고마워. | — | 깃발 켬: [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) / 깃발 켬: [`lg_bask_turned`](../10_World_State_and_Flags/flags_klmn.md#lg_bask_turned) / 깃발 켬: [`lg_key_seven`](../10_World_State_and_Flags/flags_klmn.md#lg_key_seven) / 경험치 +300(맵별 배율 적용) / 평화: 세력 `lg_yard` 전체이(가) 중립이 됨 / 평화: 세력 `lg_block` 전체이(가) 중립이 됨 / 평화: 세력 `lg_upper` 전체이(가) 중립이 됨 / 대화 끝 | 구현 완료 — 엔진 실행 | `35` |

### node sell

`data/dialogues/lg_bask.json:37` · 화자 간수장 바스크

> 바스크가 반쪽짜리 판결문을 받아, 이번에는 끝까지 태웁니다. 책상 위에 재가 떨어지고 그 옆으로 돈주머니가 밀려옵니다. 「[tired]사람 여섯에 글 서른 줄이야. 잘 바꿨다고 생각하게. [slow]나는 스무 밤째 그러고 있네.[/slow][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돈을 챙긴다) | — | 금화 +500 / 깃발 켬: [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) / 깃발 켬: [`lg_sold`](../10_World_State_and_Flags/flags_klmn.md#lg_sold) / 평화: 세력 `lg_yard` 전체이(가) 중립이 됨 / 평화: 세력 `lg_block` 전체이(가) 중립이 됨 / 평화: 세력 `lg_upper` 전체이(가) 중립이 됨 / 대화 끝 | 구현 완료 — 엔진 실행 | `38` |

### node sell_full

`data/dialogues/lg_bask.json:40` · 화자 간수장 바스크

> 바스크는 판결문을 펴서 끝까지 다 읽고 나서야 불을 붙입니다. 「[slow]…모든 형을 멈춘다, 라.[/slow]」 종이가 다 타서 불이 꺼질 때까지 손을 치우지 않습니다. 분명 뜨거웠을 겁니다. 「[tired]염병. 안 읽을걸 그랬네.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돈을 챙긴다) | — | 아이템 잃음: [로엔의 판결문](../07_Item_and_Equipment_Database/magic_accessories.md#roens_verdict) ×1 / 금화 +500 / 깃발 켬: [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) / 깃발 켬: [`lg_sold`](../10_World_State_and_Flags/flags_klmn.md#lg_sold) / 평화: 세력 `lg_yard` 전체이(가) 중립이 됨 / 평화: 세력 `lg_block` 전체이(가) 중립이 됨 / 평화: 세력 `lg_upper` 전체이(가) 중립이 됨 / 대화 끝 | 구현 완료 — 엔진 실행 | `41` |

### node quiet

`data/dialogues/lg_bask.json:43` · 화자 간수장 바스크 · **대화 끝**

> 방에는 여전히 등불이 하나 켜져 있습니다. 바스크는 발소리를 들었을 텐데도 당신 쪽을 보지 않습니다. 「못 봤네. 가게.」

도착 효과: 대화 끝

### node dark

`data/dialogues/lg_bask.json:44` · 화자 간수장 바스크 · **대화 끝**

> 바스크는 불 꺼진 등을 무릎에 올려놓고 어둠 속에 앉아 있습니다. 「이상하군. [slow]어두우니까 문이 보여.[/slow]」

도착 효과: 대화 끝

### node fight

`data/dialogues/lg_bask.json:45` · 화자 간수장 바스크 · **대화 끝**

> 바스크가 큰 등을 들고 일어서자 방 안의 그림자가 모두 한쪽으로 쓰러집니다. 「말로 될 거였으면 스무 밤 전에 됐어, [shake]시발.[/shake] 하던 대로 하세.」

도착 효과: **전투 시작/적대**: 세력 `lg_upper` / 대화 끝

### node tl_relief

`data/dialogues/lg_bask.json:46` · 화자 간수장 바스크

> 바스크가 벌떡 일어나 열쇠 꾸러미를 내밀다가, 반쯤에서 손을 멈춥니다. 「[sad][tremble]…그 말을 스무 밤을 기다렸네.[/tremble] 해 줄 놈이 안 와서 여기까지 온 거야.[/sad]」 이윽고 꾸러미가 짤랑 소리를 내며 책상 위에 놓입니다.

도착 효과: 깃발 켬: [`tl_relief_said`](../10_World_State_and_Flags/flags_stuv.md#tl_relief_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (꾸러미를 집어 든다) 등 내려. 근무 끝났어. | — | → [turn](#node-turn) | 구현 완료 — 엔진 실행 | `47` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [quiet](#node-quiet) | 바로 | 대화 끝 |
| [dark](#node-dark) | 바로 | 대화 끝 |
| [fight](#node-fight) ⚔ | greet「(칼을 뽑는다)」 | **전투 시작/적대**: 세력 `lg_upper`<br>대화 끝 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 토르방 하르크 | `lg_bask_turned` | 명을 어기는 데 스무 밤이 걸렸군. 난 더 걸렸다. | `data/dialogues/lg_bask.json:9` |
| 티스 마르로우 | `lg_sold` | 오백이면 후하지. 후한 게 늘 냄새가 나. | `data/dialogues/lg_bask.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 사슬잡이 간수(`chase_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_dealt` — 맵 변화: unlock<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_yard` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gate_hall` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `first_gaol` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `guard_post` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `gaol_upper` — 출입 허락 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 출입 제한 구역 `warden_office` — 출입 허락 조건<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 bask |
| [`lg_bask_turned`](../10_World_State_and_Flags/flags_klmn.md#lg_bask_turned) | 이 대화 안에서만 쓰임 |
| [`lg_key_seven`](../10_World_State_and_Flags/flags_klmn.md#lg_key_seven) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_7` — 장치 사용 조건 |
| [`lg_sold`](../10_World_State_and_Flags/flags_klmn.md#lg_sold) | 대화 [lg_roen](../04_Dialogue_Database/lg_roen.md) — 시작 노드 갈림(sold)<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 written(꺼져 있어야 함)<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_sold (완료)<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)(꺼져 있어야 함)<br>사건 장부 `d_lg_sold` — 사건 장부 |
| [`tl_relief_said`](../10_World_State_and_Flags/flags_stuv.md#tl_relief_said) | 이 대화 안에서만 쓰임 |
