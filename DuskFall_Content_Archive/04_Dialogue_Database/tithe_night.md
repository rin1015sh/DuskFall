# tithe_night — 오드릭 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 오드릭 바르탄 / Lord Odric Vartan |
| 인물 | [오드릭 바르탄](../03_NPC_Database/odric.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 18 · 선택지 32(조건 11, 판정 6) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 32/32 실행, 줄거리 시뮬레이션이 노드 9/18 방문 |
| 원본 | `data/dialogues/tithe_night.json` |
| 기획 메모(원본 note_ko) | [1-18] 헌납의 밤 — 1막 큰 갈림길(B1-1). 오드릭 바르탄. 구함(act1_refugees_saved)·넘김(act1_refugees_given)·협박(act1_odric_blackmailed). 레오닉 동행 시 평화 해결 갈래. 동행하지 않아도 레오닉이 스스로 나온다(leonic_comes). 그림자를 말하면 줄은 풀리지만 마음을 잃는다(leonic_secret_told). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)에게 말 걸기(칸 108,94) | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | `data/maps/vartan_march.json:254` |
| 구역 진입: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 「tithe_gate」(`tithe_gate`) · 필요한 인물 `odric` · 우선순위 5 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | `data/dialogues/tithe_night.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tithe_night.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「아, 손님들. 마침 잘 왔소. 오늘 밤…"]
  n1["want<br/>「물을 것 없소. 원하는 사람은 없소. …"]
  n2["bound<br/>오드릭이 별일 아니라는 듯 어깨를 으쓱합…"]
  n3["ledger<br/>오드릭의 목소리가 뚝 낮아집니다. 「…훔…"]
  n4["leonic<br/>레오닉이 줄과 영주 사이로 나섭니다. 레…"]
  n5["leonic_comes<br/>레오닉입니다. 명단을 손에 쥔 채 줄 옆…"]
  n6(["leonic_defy<br/>레오닉이 모자를 벗습니다. 숨겨 온 뿔이…<br/>⚑act1_refugees_saved<br/>⚑leonic_defied_father<br/>☮ 평화"])
  class n6 fin
  n7["leonic_stays<br/>레오닉: 「…예. 그렇겠지요. 아버지는 …<br/>⚑leonic_stood_by_father"]
  n8["decide<br/>「그래서, 어쩌겠소. 길을 비키면 못 본…"]
  n9["told_shadow<br/>오드릭의 손에서 장갑 한 짝이 떨어집니다…<br/>⚑leonic_secret_told"]
  n10["help<br/>「이름은 이렌 경이 알고, 셈은 내가 하…"]
  n11(["given<br/>줄이 움직이기 시작합니다. 한 여자가 지…<br/>⚑act1_refugees_given<br/>금화+200<br/>☮ 평화"])
  class n11 fin
  n12(["stand_down<br/>오드릭은 줄 선 사람들을 입속으로 세어 …<br/>⚑act1_refugees_saved<br/>☮ 평화"])
  class n12 fin
  n13(["blackmail<br/>오드릭의 얼굴이 하얗게 질립니다. 「…무…<br/>⚑act1_odric_blackmailed<br/>금화+300<br/>☮ 평화"])
  class n13 fin
  n14(["fight<br/>「일 년 치를 여기서 잃을 수는 없소. …<br/>⚑act1_refugees_saved(전투 뒤)<br/>⚔ 전투"])
  class n14 fight
  n15["tl_names<br/>오드릭은 입을 열었다가, 한마디도 못 하…<br/>⚑tl_names_said"]
  n16["tl_signed<br/>오드릭의 눈이 서고 창문 쪽으로 갑니다.…<br/>⚑tl_signed_said<br/>⚑odric_doubts"]
  n17["tl_sum<br/>오드릭이 손가락으로 허공에 숫자를 적습니…<br/>⚑tl_sum_said"]
  n0 -->|"1. 한 명만 골라서 물어봐도 돼요? …"| n1
  n0 -->|"🔒2. 환자를 묶어서 보내는 요양원은 처…"| n2
  n0 -->|"🔒3. 4년째 일흔둘, 5년째 예순여덟.…"| n3
  n0 -->|"🔒4.  레오닉  (레오닉이 앞으로 나선…"| n4
  n0 -->|"🔒5. (줄 뒤에서 큰 모자를 쓴 사람이…"| n5
  n0 -->|"6. 마침 손이 비네요. 호송 일, 값…"| n10
  n0 -->|"7. 그 줄 풀어. 두 번 말 안 해."| n14
  n1 -->|"1. 그 셈에 당신 이름은 안 들어 있…"| n8
  n2 -->|"1. 보통은 약을 먹이는 거지, 아이를…"| n8
  n3 -->|"1. 안 읽으면, 내년에도 여기 줄이 …"| n8
  n4 -->|"1. 성공: 레오닉, 당신이 막아요. 당신 땅…  설득 매력 DC 12 "| n6
  n4 -.->|"1. 실패: 레오닉, 당신이 막아요. 당신 땅…"| n8
  n4 -->|"2. 레오닉, 아버지 말씀대로 해요. …"| n7
  n4 -->|"🔒3. 오드릭, 우리 얼굴을 봐서라도 레…"| n6
  n5 -->|"1. 성공: 레오닉, 당신이 막아요. 당신 땅…  설득 매력 DC 12 "| n6
  n5 -.->|"1. 실패: 레오닉, 당신이 막아요. 당신 땅…"| n8
  n5 -->|"2. 레오닉, 아버지 말씀대로 해요. …"| n7
  n7 -->|"1. (오드릭에게 돌아선다)"| n8
  n8 -->|"1. 성공: 칸을 하나 더 만들어요. 피난민을…  설득 매력 DC 18 "| n12
  n8 -.->|"1. 실패: 칸을 하나 더 만들어요. 피난민을…"| n14
  n8 -->|"🔒2. 성공: 그 장부, 지금 내 손에 있어. …  위협 매력 DC 14 "| n13
  n8 -.->|"🔒2. 실패: 그 장부, 지금 내 손에 있어. …"| n14
  n8 -->|"3. 손을 보탤게요. 값부터 듣고요."| n10
  n8 -->|"🔒4. 따님 그림자가 반 박자 늦더라고요…"| n9
  n8 -->|"5. 장부는 덮어. 칼로 하자."| n14
  n8 -->|"🔒6. 성공: 셈을 하셨다니 하나만 물을게요. …  종교 지능 DC 14 "| n15
  n8 -.->|"🔒6. 실패: 셈을 하셨다니 하나만 물을게요. …"| n10
  n8 -->|"🔒7. 저도 서명한 적 있어요. 적힌 값…"| n16
  n8 -->|"🔒8. 성공: 그럼 셈이 틀렸어요. 마흔 해 뒤…  역사 지능 DC 12 "| n17
  n8 -.->|"🔒8. 실패: 그럼 셈이 틀렸어요. 마흔 해 뒤…"| n10
  n8 -->|"🔒9. 일 년만 기다려요. 일 년이면 다…"| n12
  n9 -->|"1. 줄을 풀어요. 그럼 입 다물게요."| n12
  n9 -->|"2. …아니에요. 못 들은 걸로 해요."| n8
  n10 -->|"1. 좋아요. 이백에 하죠."| n11
  n10 -->|"2. …아니요. 그 값엔 못 하겠어요.…"| n8
  n15 -->|"1. 이제 들었죠. 그래도 숫자로 부를…"| n12
  n16 -->|"1. 값은 계속 올라요. 그래도 이 셈…"| n8
  n17 -->|"1. 그 줄 맨 앞에 누가 서겠어요, …"| n12
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tithe_night.json:10` · 화자 오드릭 바르탄

> 「아, 손님들. 마침 잘 왔소. 오늘 밤은 이 영지의 한 해가 걸린 밤이니 소란은 삼가 주시오. 이 사람들은 저녁의 집으로 가오. [slow]아프지 않은 곳으로.[/slow]」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`odric_lying`](../10_World_State_and_Flags/flags_opqr.md#odric_lying), 덧붙는 글:

> 줄 선 사람들은 기침 소리 하나 내지 않습니다. 다들 소매를 길게 내려 놓았는데, 걸을 때마다 그 밑으로 [red]손목을 묶은 끈[/red]이 보입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 명만 골라서 물어봐도 돼요? 가고 싶으냐고. | — | → [want](#node-want) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, min, seat, side, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 환자를 묶어서 보내는 요양원은 처음 보네요. | `odric_lying` | → [bound](#node-bound) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 4년째 일흔둘, 5년째 예순여덟. 올해 일흔은 잿개울 사람들로 채우고요? | `tithe_ledger_found` | → [ledger](#node-ledger) | 구현 완료 — 엔진 실행 | `13` |
| 4 | [레오닉] (레오닉이 앞으로 나선다) | [동행: leonic] | → [leonic](#node-leonic) | 구현 완료 — 엔진 실행 | `14` |
| 5 | (줄 뒤에서 큰 모자를 쓴 사람이 걸어온다) | 꺼짐([동행: leonic]) 그리고 `leonic_asked` 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) 그리고 꺼짐(`leonic_recruited`) | → [leonic_comes](#node-leonic_comes) | 구현 완료 — 엔진 실행 | `15` |
| 6 | 마침 손이 비네요. 호송 일, 값은 얼마예요? | — | → [help](#node-help) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `16` |
| 7 | 그 줄 풀어. 두 번 말 안 해. | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(min_fight, side_fight) · 엔진 실행 | `17` |

### node want

`data/dialogues/tithe_night.json:19` · 화자 오드릭 바르탄

> 「물을 것 없소. [slow]원하는 사람은 없소.[/slow] 하지만 경계가 오면 이 사람들은 어차피 삼켜지고, 그때는 내 영지 사람 이천도 함께 삼켜지오. 일흔을 보내면 일 년을 버오. 나는 셈을 할 줄 아는 영주요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 셈에 당신 이름은 안 들어 있네요. | — | → [decide](#node-decide)<br>대답(도착 글 대신): 「셈에 이름은 넣지 않소. 내 이름도, [slow]저 사람들 이름도.[/slow]」 오드릭은 줄 쪽을 보지 않고 말합니다. 「그래서, 어쩌겠소. 길을 비키면 못 본 것으로 하고, 손을 보태면 값을 치르겠소. 그 밖의 칸은 내 장부에 없소.」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, min, seat, side, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `20` |

### node bound

`data/dialogues/tithe_night.json:22` · 화자 오드릭 바르탄

> 오드릭이 별일 아니라는 듯 어깨를 으쓱합니다. 「묶지 않으면 도망을 치니 묶은 거요. 하나가 달아나면 처음부터 다시 세어야 하오. 아이가 쓴 약을 싫어한다고 약을 안 먹이지는 않지 않소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 보통은 약을 먹이는 거지, 아이를 파는 게 아니죠. | — | → [decide](#node-decide)<br>대답(도착 글 대신): 「판다. 그 말이 편하면 그렇게 부르시오. 뭐라고 부르든 [b]일흔[/b]은 일흔이고, 일 년은 일 년이오. 그래서, 어쩌겠소. 길을 비키면 못 본 것으로 하고, 손을 보태면 값을 치르겠소. 그 밖의 칸은 내 장부에 없소.」 | 구현 완료 — 엔진 실행 | `23` |

### node ledger

`data/dialogues/tithe_night.json:25` · 화자 오드릭 바르탄

> 오드릭의 목소리가 뚝 낮아집니다. 「[angry]…훔쳐 봤군. 숫자가 정확한 걸 보니 다 읽었고. 사람들 앞에서도 읽겠소? 그러면 내 영지는 내일 불타오. [slow]불타고 나면, 저녁이 오고.[/slow][/angry]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 읽으면, 내년에도 여기 줄이 서겠죠. | — | → [decide](#node-decide)<br>대답(도착 글 대신): 「서겠지. 내후년에도 설 거요. [b]줄이 서는 동안은[/b] 이 땅이 남아 있다는 뜻이오. 그래서, 어쩌겠소. 길을 비키면 못 본 것으로 하고, 손을 보태면 값을 치르겠소. 그 밖의 칸은 내 장부에 없소.」 | 구현 완료 — 엔진 실행 | `26` |

### node leonic

`data/dialogues/tithe_night.json:28` · 화자 오드릭 바르탄

> 레오닉이 줄과 영주 사이로 나섭니다. 레오닉: 「[sad]아버지. 해마다 이분들을, [tremble]아버지께서 보내신 것이었습니까.[/tremble][/sad]」 오드릭은 딸 쪽을 보지도 않습니다. 「[stern]들어가 있어라, 레오닉. 어른의 일이다.[/stern]」 레오닉: 「[stern]저는 스물셋입니다, 아버지.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 레오닉, 당신이 막아요. 당신 땅이기도 하잖아요. | 🎲 설득(매력) DC 12 | 성공 → [leonic_defy](#node-leonic_defy)<br>실패 → [decide](#node-decide)<br>실패 대답: 레오닉은 입을 열었다가, 아버지의 옆얼굴을 보고 도로 다뭅니다. 레오닉: 「…송구합니다. 저는, 이천 분을 두고 무어라 말씀드려야 할지… [fade]아직 모르겠습니다.[/fade]」 오드릭이 당신에게로 돌아섭니다. 「들었소? 그래서, 어쩌겠소. 길을 비키면 못 본 것으로 하고, 손을 보태면 값을 치르겠소. 그 밖의 칸은 내 장부에 없소.」 | 구현 완료 — 엔진 실행 | `29` |
| 2 | 레오닉, 아버지 말씀대로 해요. 이천 명이 걸렸어요. | — | → [leonic_stays](#node-leonic_stays) | 구현 완료 — 엔진 실행 | `30` |
| 3 | 오드릭, 우리 얼굴을 봐서라도 레오닉 말을 끝까지 들어 줘요. | `charmed` | → [leonic_defy](#node-leonic_defy) | 구현 완료 — 엔진 실행 | `31` |

### node leonic_comes

`data/dialogues/tithe_night.json:33` · 화자 오드릭 바르탄

> 레오닉입니다. 명단을 손에 쥔 채 줄 옆을 걸어오며, 한 사람 한 사람의 얼굴을 봅니다. 레오닉: 「[sad]점이 찍힌 분들이, 모두 여기 계시는군요. 아버지. 해마다 이분들을, [tremble]아버지께서 보내신 것이었습니까.[/tremble][/sad]」 오드릭은 딸 쪽을 보지도 않습니다. 「[stern]들어가 있어라, 레오닉. 어른의 일이다.[/stern]」 레오닉: 「[stern]저는 스물셋입니다, 아버지.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 레오닉, 당신이 막아요. 당신 땅이기도 하잖아요. | 🎲 설득(매력) DC 12 | 성공 → [leonic_defy](#node-leonic_defy)<br>실패 → [decide](#node-decide)<br>실패 대답: 레오닉은 입을 열었다가, 아버지의 옆얼굴을 보고 도로 다뭅니다. 레오닉: 「…송구합니다. 저는, 이천 분을 두고 무어라 말씀드려야 할지… [fade]아직 모르겠습니다.[/fade]」 오드릭이 당신에게로 돌아섭니다. 「들었소? 그래서, 어쩌겠소. 길을 비키면 못 본 것으로 하고, 손을 보태면 값을 치르겠소. 그 밖의 칸은 내 장부에 없소.」 | 구현 완료 — 엔진 실행 | `34` |
| 2 | 레오닉, 아버지 말씀대로 해요. 이천 명이 걸렸어요. | — | → [leonic_stays](#node-leonic_stays) | 구현 완료 — 엔진 실행 | `35` |

### node leonic_defy

`data/dialogues/tithe_night.json:37` · 화자 오드릭 바르탄 · **대화 끝**

> 레오닉이 모자를 벗습니다. 숨겨 온 뿔이 드러나자 경비병 몇이 눈을 피합니다. 레오닉: 「[stern]경비대. [drop]줄을 푸십시오.[/drop][/stern]」 늘 붙이던 완곡한 말이 이번에는 하나도 없습니다. 오드릭의 손이 허공에서 멎습니다. 「[surprise]…네가. [shake]네가 나를.[/shake] …풀어 줘라. 일 년 안에 경계가 오면, 그건 네 몫으로 적겠다, 레오닉.[/surprise]」

도착 효과: 깃발 켬: [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) / 깃발 켬: [`leonic_defied_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_defied_father) / 평화: 오드릭 바르탄이(가) 중립이 됨 / 경험치 +250(맵별 배율 적용)

### node leonic_stays

`data/dialogues/tithe_night.json:38` · 화자 오드릭 바르탄

> 레오닉: 「…예. 그렇겠지요. [fade]아버지는 영지를 지켜 내신 분이니까요.[/fade]」 레오닉이 모자를 더 깊이 눌러씁니다. 저렇게 챙을 내리면 줄 선 사람들은 보이지 않을 겁니다.

도착 효과: 깃발 켬: [`leonic_stood_by_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_stood_by_father)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (오드릭에게 돌아선다) | — | → [decide](#node-decide) | 구현 완료 — 엔진 실행 | `39` |

### node decide

`data/dialogues/tithe_night.json:41` · 화자 오드릭 바르탄

> 「그래서, 어쩌겠소. 길을 비키면 못 본 것으로 하고, 손을 보태면 값을 치르겠소. 그 밖의 칸은 내 장부에 없소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지키는 걸로요. | 🎲 설득(매력) DC 18 | 성공 → [stand_down](#node-stand_down)<br>실패 → [fight](#node-fight)<br>실패 대답: 「[stern]창으로 막아지는 저녁이었으면 벌써 막았소. 저 손에 무기를 들려 주면 [b]일흔을 잃고, 일 년도 잃소.[/b] 그런 셈은 하지 않소. 경비대![/stern]」 오드릭이 뒤로 물러서며 덧붙입니다. 「줄은 다치지 않게 하시오. 일흔에서 하나라도 축나면 셈이 어긋나오.」 | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, min, seat, side, solo, talk, x_erase, x_walk)* · 엔진 실행 | `42` |
| 2 | 그 장부, 지금 내 손에 있어. 올해 헌납은 없어. | `tithe_ledger_found`<br>🎲 위협(매력) DC 14 | 성공 → [blackmail](#node-blackmail)<br>실패 → [fight](#node-fight)<br>실패 대답: 「[angry]당신 손에 있다. 그러면 [b]거기서 거두면[/b] 되는 일이군. 장부는 이 뜰을 나가지 못하오. 경비대![/angry]」 오드릭이 뒤로 물러서며 덧붙입니다. 「줄은 다치지 않게 하시오. 일흔에서 하나라도 축나면 셈이 어긋나오.」 | 구현 완료 — 줄거리 시뮬레이션(black, fight, x_erase)* · 엔진 실행 | `43` |
| 3 | 손을 보탤게요. 값부터 듣고요. | — | → [help](#node-help) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `44` |
| 4 | 따님 그림자가 반 박자 늦더라고요. 이 사람들 앞에서 이유를 말해 볼까요? | `leonic_pact_glimpsed` 그리고 꺼짐([동행: leonic]) 그리고 꺼짐(`leonic_recruited`) | → [told_shadow](#node-told_shadow) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `45` |
| 5 | 장부는 덮어. 칼로 하자. | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(fight, x_erase)* · 엔진 실행 | `46` |
| 6 | 셈을 하셨다니 하나만 물을게요. 저 줄에 선 사람, 이름 하나만 대 보세요. | ([직업: paladin] 또는 [직업: cleric] 또는 [배경: noble]) 그리고 꺼짐(`tl_names_said`)<br>🎲 종교(지능) DC 14 | 성공 → [tl_names](#node-tl_names)<br>실패 → [help](#node-help)<br>실패 대답: 「[slow]이름을 알면 셈을 못 하오.[/slow] 그래서 이름은 이렌 경이 알고, 셈은 내가 하오.」 막힘없이 나온 대답입니다. 「당신들에게 사려는 건 발이오. 호송대와 함께 경계까지 가 주면 금화 이백, 그리고 이 영지의 친구라는 이름을 드리겠소.」 | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `47` |
| 7 | 저도 서명한 적 있어요. 적힌 값이 다인 계약은 없더라고요. 뒷면은 읽어 봤어요? | [직업: warlock] 그리고 꺼짐(`tl_signed_said`) | → [tl_signed](#node-tl_signed) | 구현 완료 — 엔진 실행 | `48` |
| 8 | 그럼 셈이 틀렸어요. 마흔 해 뒤엔 이 땅에 보낼 사람이 없어요. | `odric_doubts` 그리고 꺼짐(`tl_sum_said`)<br>🎲 역사(지능) DC 12 | 성공 → [tl_sum](#node-tl_sum)<br>실패 → [help](#node-help)<br>실패 대답: 「마흔 해라. 나는 [b]내년[/b]을 세고 있소. 내년이 없으면 마흔 해 뒤도 없소.」 오드릭은 더 들을 것 없다는 듯 손을 젓습니다. 「당신들에게 사려는 건 셈이 아니라 발이오. 호송대와 함께 경계까지 가 주면 금화 이백, 그리고 이 영지의 친구라는 이름을 드리겠소.」 | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `49` |
| 9 | 일 년만 기다려요. 일 년이면 다른 길이 나와요. | `suggested` | → [stand_down](#node-stand_down) | 구현 완료 — 줄거리 시뮬레이션(alt, king, min, seat, side, solo, talk, x_walk)* · 엔진 실행 | `50` |

### node told_shadow

`data/dialogues/tithe_night.json:52` · 화자 오드릭 바르탄

> 오드릭의 손에서 장갑 한 짝이 떨어집니다. 줍지 않습니다. 「[fear]…그 이야기는 하지 마시오.[/fear]」 목소리가 갈라집니다. 경비병들이 서로를 봅니다. 몇은 이미 들었습니다. 「[slow]그 애 이야기는. …원하는 것이 이 줄이오? 이 줄이면 되오?[/slow]」

도착 효과: 깃발 켬: [`leonic_secret_told`](../10_World_State_and_Flags/flags_klmn.md#leonic_secret_told) / 동료 관계(본 일의 표식): 기만(`deceit`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 줄을 풀어요. 그럼 입 다물게요. | — | → [stand_down](#node-stand_down) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `53` |
| 2 | …아니에요. 못 들은 걸로 해요. | — | → [decide](#node-decide) | 구현 완료 — 엔진 실행 | `54` |

### node help

`data/dialogues/tithe_night.json:56` · 화자 오드릭 바르탄

> 「이름은 이렌 경이 알고, 셈은 내가 하오. 당신들에게 사려는 건 발이오. 호송대와 함께 경계까지 가 주면 금화 이백, 그리고 이 영지의 친구라는 이름을 드리겠소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 좋아요. 이백에 하죠. | — | → [given](#node-given) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `57` |
| 2 | …아니요. 그 값엔 못 하겠어요. 어떤 값에도요. | — | → [decide](#node-decide)<br>대답(도착 글 대신): 「값이 없는 것은 장부에 적을 수가 없소. 거절로 알겠소.」 오드릭은 기분이 상한 것 같지도 않습니다. 「그래서, 어쩌겠소. 길을 비키면 못 본 것으로 하겠소. 마음이 바뀌어 손을 보태면 값은 그대로요. 그 밖의 칸은 내 장부에 없소.」 | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `58` |

### node given

`data/dialogues/tithe_night.json:60` · 화자 오드릭 바르탄 · **대화 끝**

> 줄이 움직이기 시작합니다. 한 여자가 지나가면서 당신의 얼굴을 빤히 봅니다. 외워 두려는 것 같습니다. 그러고는 앞을 봅니다.

도착 효과: 깃발 켬: [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) / 금화 +200 / 평화: 오드릭 바르탄이(가) 중립이 됨

### node stand_down

`data/dialogues/tithe_night.json:61` · 화자 오드릭 바르탄 · **대화 끝**

> 오드릭은 줄 선 사람들을 입속으로 세어 나가다가 그만둡니다. 「[stern]…일 년이오. 일 년 안에 다른 길을 가져오시오. 못 가져오면, 그때는 [drop]당신들이 이 줄 맨 앞에 서는 거요.[/drop][/stern]」

도착 효과: 깃발 켬: [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) / 평화: 오드릭 바르탄이(가) 중립이 됨 / 경험치 +250(맵별 배율 적용)

### node blackmail

`data/dialogues/tithe_night.json:62` · 화자 오드릭 바르탄 · **대화 끝**

> 오드릭의 얼굴이 하얗게 질립니다. 「…[tremble]무엇을 원하시오.[/tremble]」 당신의 요구를 다 듣고 나서야 그는 다시 셈을 하기 시작합니다. 「[tired]좋소. 올해 헌납은 없소. 금화 삼백과 서고 열쇠를 드리겠소. 대신 당신은 그 장부를 잊으시오. 일 년이오. 그 뒤의 일은 나도 모르오.[/tired]」

도착 효과: 깃발 켬: [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) / 금화 +300 / 평화: 오드릭 바르탄이(가) 중립이 됨

### node fight

`data/dialogues/tithe_night.json:63` · 화자 오드릭 바르탄 · **대화 끝**

> 「[stern]일 년 치를 여기서 잃을 수는 없소. [b]경비대![/b][/stern]」 오드릭이 뒤로 물러서며 덧붙입니다. 「줄은 다치지 않게 하시오. 일흔에서 하나라도 축나면 셈이 어긋나오.」

도착 효과: 전투 결과 깃발(오드릭 바르탄이 쓰러지거나 물러나면): [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) / **전투 시작/적대**: 오드릭 바르탄와 그 세력

### node tl_names

`data/dialogues/tithe_night.json:64` · 화자 오드릭 바르탄

> 오드릭은 입을 열었다가, 한마디도 못 하고 다뭅니다. 그때 줄 끝에서 한 여자가 제 이름을 말합니다. 그 옆 사람도 제 이름을 말합니다. 이름이 줄을 따라 하나씩 앞으로 올라오는 동안, 영주는 한 번도 말을 끊지 못합니다.

도착 효과: 깃발 켬: [`tl_names_said`](../10_World_State_and_Flags/flags_stuv.md#tl_names_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 들었죠. 그래도 숫자로 부를 거예요? | — | → [stand_down](#node-stand_down) | 구현 완료 — 엔진 실행 | `65` |

### node tl_signed

`data/dialogues/tithe_night.json:67` · 화자 오드릭 바르탄

> 오드릭의 눈이 서고 창문 쪽으로 갑니다. 「[fear]…뒷면. '[red]저녁이 땅을 비켜 가는 해마다 하나씩 더한다.[/red]' 그러면 내년은 열하나. 그다음은 열둘.[/fear]」 그는 줄을 처음부터 다시 셉니다. 그런데 이번에는 끝까지 세지 못합니다.

도착 효과: 깃발 켬: [`tl_signed_said`](../10_World_State_and_Flags/flags_stuv.md#tl_signed_said) / 깃발 켬: [`odric_doubts`](../10_World_State_and_Flags/flags_opqr.md#odric_doubts)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 값은 계속 올라요. 그래도 이 셈이 맞아요? | — | → [decide](#node-decide)<br>대답(도착 글 대신): 「[wary]맞소. …올해까지는, [fade]맞소.[/fade][/wary]」 셈하는 사람의 대답치고는 자신이 없습니다. 오드릭은 서고 창문에서 눈을 떼고 목소리를 가다듬습니다. 「그래서, 어쩌겠소. 길을 비키면 못 본 것으로 하고, 손을 보태면 값을 치르겠소. 그 밖의 칸은… 내 장부에 없소.」 | 구현 완료 — 엔진 실행 | `68` |

### node tl_sum

`data/dialogues/tithe_night.json:70` · 화자 오드릭 바르탄

> 오드릭이 손가락으로 허공에 숫자를 적습니다. 지우고, 다시 적어 봅니다. 「[surprise]…마흔한 해요. [slow]내 딸이 예순넷이 되는 해.[/slow][/surprise]」 그러고도 믿기지 않는지, 지운 자리를 한 번 더 문지릅니다.

도착 효과: 깃발 켬: [`tl_sum_said`](../10_World_State_and_Flags/flags_stuv.md#tl_sum_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 줄 맨 앞에 누가 서겠어요, 그때는. | — | → [stand_down](#node-stand_down) | 구현 완료 — 엔진 실행 | `71` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leonic_defy](#node-leonic_defy) | greet「 레오닉  (레오닉이 앞으로 나선다)」 → leonic「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요…」(성공) | 깃발 켬: [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved)<br>깃발 켬: [`leonic_defied_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_defied_father)<br>평화: 오드릭 바르탄이(가) 중립이 됨<br>경험치 +250(맵별 배율 적용) |
| [given](#node-given) | greet「마침 손이 비네요. 호송 일, 값은 얼마예요?」 → help「좋아요. 이백에 하죠.」 | 깃발 켬: [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given)<br>금화 +200<br>평화: 오드릭 바르탄이(가) 중립이 됨 |
| [stand_down](#node-stand_down) | greet「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」 → want「그 셈에 당신 이름은 안 들어 있네요.」 → decide「칸을 하나 더 만들어요. 피난민을 무장시켜서 경…」(성공) | 깃발 켬: [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved)<br>평화: 오드릭 바르탄이(가) 중립이 됨<br>경험치 +250(맵별 배율 적용) |
| [blackmail](#node-blackmail) | greet「한 명만 골라서 물어봐도 돼요? 가고 싶으냐고.」 → want「그 셈에 당신 이름은 안 들어 있네요.」 → decide「그 장부, 지금 내 손에 있어. 올해 헌납은 없…」(성공) | 깃발 켬: [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed)<br>금화 +300<br>평화: 오드릭 바르탄이(가) 중립이 됨 |
| [fight](#node-fight) ⚔ | greet「그 줄 풀어. 두 번 말 안 해.」 | 전투 결과 깃발(오드릭 바르탄이 쓰러지거나 물러나면): [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved)<br>**전투 시작/적대**: 오드릭 바르탄와 그 세력 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`odric_lying`](../10_World_State_and_Flags/flags_opqr.md#odric_lying) | 이 대화 안에서만 쓰임 |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건<br>대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 캠프 대화 조건<br>대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 캠프 대화 조건<br>대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 캠프 대화 조건<br>대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 긴 휴식 장면 조건<br>대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 캠프 대화 조건<br>대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건<br>대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(seventy)<br>대화 [calledan_odric/lost](../04_Dialogue_Database/calledan_odric.md#node-lost) 선택지 1 — 선택지 조건<br>대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 6 — 선택지 조건<br>대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건<br>대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건<br>대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_saved)<br>대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 2 — 선택지 조건<br>대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완의 누이 리스](../03_NPC_Database/amber_fields__lis_mill.md)(`lis_mill`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완](../03_NPC_Database/amber_fields__rowan_mill.md)(`rowan_mill`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [간장독 할머니](../03_NPC_Database/denna.md)(`denna_mill`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 오세](../03_NPC_Database/ose.md)(`ose`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [과부 이다](../03_NPC_Database/ida.md)(`ida`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [피난민](../03_NPC_Database/amber_fields__mill_refugee_0.md)(`mill_refugee_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [피난민](../03_NPC_Database/amber_fields__mill_refugee_1.md)(`mill_refugee_1`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `story3` — 바닥 이야기 장면이 나타남<br>[호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `story4` — 바닥 이야기 장면이 나타남(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`inn_halda`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숲속 캠프](../02_World_and_Maps/camp.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md)(`tithe_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md)(`tithe_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md)(`tithe_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md)(`tithe_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md)(`tithe_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>컷신 `vartan_tithe`([바르탄 영지](../02_World_and_Maps/vartan_march.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) — 퀘스트 단계 saved (완료)<br>퀘스트 [경계를 넘어](../05_Quest_Database/mq_crossing.md) — 퀘스트 시작<br>에필로그 `regions/mill` — 에필로그 장면<br>종 `bell_2` — 종소식 조건<br>사건 장부 `d_act1_refugees_saved` — 사건 장부<br>마을 사람 말 `gossip_vartan_march_2` — 마을 사람 말(꺼져 있어야 함) |
| [`leonic_defied_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_defied_father) | 대화 [camp_leonic_act1/greet](../04_Dialogue_Database/camp_leonic_act1.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_defied)<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 defied<br>사건 장부 `d_leonic_defied_father` — 사건 장부<br>동료끼리의 말 `banter_hat_off` — 동료끼리의 말 |
| [`leonic_stood_by_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_stood_by_father) | 대화 [camp_leonic_act1/greet](../04_Dialogue_Database/camp_leonic_act1.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_stood)<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 stood<br>사건 장부 `d_leonic_stood_by_father` — 사건 장부<br>동료끼리의 말 `banter_bad_customer` — 동료끼리의 말 |
| [`leonic_secret_told`](../10_World_State_and_Flags/flags_klmn.md#leonic_secret_told) | 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 1 — 선택지 조건<br>대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 단계 told |
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 2 — 선택지 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건<br>대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 캠프 대화 조건<br>대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 캠프 대화 조건<br>대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 캠프 대화 조건<br>대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 긴 휴식 장면 조건<br>대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 캠프 대화 조건<br>대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건<br>대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(thanks)<br>대화 [camp_bruna_act1/greet](../04_Dialogue_Database/camp_bruna_act1.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건<br>대화 [eve_of_border/greet](../04_Dialogue_Database/eve_of_border.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [iren_convoy](../04_Dialogue_Database/iren_convoy.md) — 구역 진입 대화 조건<br>대화 [iren_tithe/greet](../04_Dialogue_Database/iren_tithe.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건<br>대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_given)<br>대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 2 — 선택지 조건<br>대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 6 — 선택지 조건<br>대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 7 — 선택지 조건<br>대화 [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_0.md)(`house_monk_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_1.md)(`house_monk_1`) — 인물·적 등장 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 여섯째 줄 `shelter_row_six` — 살펴보기 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md)(`tithe_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md)(`tithe_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md)(`tithe_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md)(`tithe_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md)(`tithe_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_0.md)(`bound_refugee_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md)(`bound_refugee_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_2.md)(`bound_refugee_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_3.md)(`bound_refugee_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md)(`bound_refugee_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_5.md)(`bound_refugee_5`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_5.md)(`bound_refugee_6`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_0.md)(`bound_refugee_7`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md)(`bound_refugee_8`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_2.md)(`bound_refugee_9`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_3.md)(`bound_refugee_10`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md)(`bound_refugee_11`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 묶인 줄(북쪽) `rope_north` — 살펴보기 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 묶인 줄(가운데) `rope_middle` — 살펴보기 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 묶인 줄(남쪽) `rope_south` — 살펴보기 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_given` — 살펴보기 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_home` — 살펴보기 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_saved` — 살펴보기 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 빈 캠프 `vs_camp_saved` — 살펴보기 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 빈 캠프 `vs_camp_given` — 살펴보기 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 멈춘 저녁 `vs_camp_home` — 살펴보기 조건(꺼져 있어야 함)<br>컷신 `vartan_tithe`([바르탄 영지](../02_World_and_Maps/vartan_march.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) — 퀘스트 단계 given (완료)<br>퀘스트 [경계를 넘어](../05_Quest_Database/mq_crossing.md) — 퀘스트 시작<br>종 `bell_2` — 종소식 조건<br>사건 장부 `d_act1_refugees_given` — 사건 장부 |
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 캠프 대화 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 캠프 대화 조건<br>대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 캠프 대화 조건<br>대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 캠프 대화 조건<br>대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 캠프 대화 조건<br>대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 긴 휴식 장면 조건<br>대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 캠프 대화 조건<br>대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) — 구역 진입 대화 조건<br>대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(ledger)<br>대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) — 구역 진입 대화 조건<br>대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) — 긴 휴식 장면 조건<br>대화 [eve_of_border/greet](../04_Dialogue_Database/eve_of_border.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [isern_observatory_door](../04_Dialogue_Database/isern_observatory_door.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건<br>대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) — 시작 노드 갈림(after_saved)<br>대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 2 — 선택지 조건<br>대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md)(`debt_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md)(`debt_1`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md)(`debt_2`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md)(`debt_3`) — 인물·적 등장 조건<br>[옛 천문관](../02_World_and_Maps/old_observatory.md) 맵 변화 `act1_odric_blackmailed` — 맵 변화: mark, unlock<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md)(`tithe_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md)(`tithe_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md)(`tithe_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md)(`tithe_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md)(`tithe_guard_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md) 맵 변화 `act1_odric_blackmailed` — 맵 변화: mark, unlock<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md) 화면 `story5` — 바닥 이야기 장면이 나타남<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_0` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_1` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_2` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_3` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_4` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_5` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_6` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_home_7` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_home` — 살펴보기 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_saved` — 살펴보기 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 빈 캠프 `vs_camp_saved` — 살펴보기 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 멈춘 저녁 `vs_camp_home` — 살펴보기 조건<br>컷신 `vartan_tithe`([바르탄 영지](../02_World_and_Maps/vartan_march.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) — 퀘스트 단계 blackmail (완료)<br>퀘스트 [경계를 넘어](../05_Quest_Database/mq_crossing.md) — 퀘스트 시작<br>퀘스트 [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) — 퀘스트 시작<br>종 `bell_2` — 종소식 조건<br>사건 장부 `d_act1_odric_blackmailed` — 사건 장부 |
| [`tl_names_said`](../10_World_State_and_Flags/flags_stuv.md#tl_names_said) | 이 대화 안에서만 쓰임 |
| [`tl_signed_said`](../10_World_State_and_Flags/flags_stuv.md#tl_signed_said) | 이 대화 안에서만 쓰임 |
| [`odric_doubts`](../10_World_State_and_Flags/flags_opqr.md#odric_doubts) | 이 대화 안에서만 쓰임 |
| [`tl_sum_said`](../10_World_State_and_Flags/flags_stuv.md#tl_sum_said) | 이 대화 안에서만 쓰임 |
