# gnomon_gate — 점등인 카일렌 모르

| 항목 | 내용 |
|---|---|
| 화자 | 점등인 카일렌 모르 / Kailen Mor, the Lamplighter |
| 인물 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | hostile |
| 규모 | 노드 17 · 선택지 24(조건 9, 판정 5) · 끝 8 |
| 실행 확인 | 엔진에서 선택지 24/24 실행, 줄거리 시뮬레이션이 노드 8/17 방문 |
| 원본 | `data/dialogues/gnomon_gate.json` |
| 기획 메모(원본 note_ko) | [3-06]·[C-레오닉-3] 해시계탑 정문 광장. 점등인 카일렌 모르(문지기 보스)와 오드릭 바르탄. 레오닉의 마지막 선택. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md)에게 말 걸기(칸 133,64) | 조건 없음(항상) | `data/maps/calledan.json:1466` |
| 구역 진입: [왕도 칼레단](../02_World_and_Maps/calledan.md) 구역 「lamp_front」(`lamp_front`) · 필요한 인물 `lamplighter` · 조건이 맞는 동안 되풀이 | 꺼짐(`gate_open`) | `data/dialogues/gnomon_gate.json:194` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `gate_open` | [settled](#node-settled) | `data/dialogues/gnomon_gate.json:12` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gnomon_gate.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" gate_open "| n12
  n0["greet<br/>정문 앞 가장 큰 등 아래에 점등인이 서…"]
  n1["leonic<br/>오드릭 바르탄: 「레오닉. 네가 저자와 …"]
  n2["odric_refuses<br/>오드릭 바르탄: 「셈도 할 줄 모르는 아…"]
  n3["opened<br/>오드릭이 딸에게 사슬 열쇠를 건넵니다. …<br/>⚑leonic_opened_land"]
  n4(["kept<br/>레오닉이 모자를 고쳐 씁니다. 레오닉: …<br/>⚑gate_open<br/>⚑leonic_kept_tithe<br/>☮ 평화"])
  class n4 fin
  n5["lamp_out<br/>레오닉이 가장 큰 등으로 걸어가 맨손으로…<br/>⚑leonic_lamp_out"]
  n6(["house_door<br/>수사들이 정문의 빗장을 풉니다. 점등인은…<br/>⚑gate_open<br/>☮ 평화"])
  class n6 fin
  n7(["lamp_down<br/>점등인의 손에서 등이 흔들립니다. 「…해…<br/>⚑gate_open<br/>⚑lamplighter_yielded<br/>☮ 평화"])
  class n7 fin
  n8(["tunnel<br/>당신은 그루샥이 그려 준 지도를 폅니다.…"])
  class n8 fin
  n9(["fight<br/>점등인이 등을 들어 올립니다. 그러자 광…<br/>⚔ 전투"])
  class n9 fight
  n10(["not_yet<br/>점등인이 등불을 조금 낮춥니다. 「다녀오…"])
  class n10 fin
  n11["lamps<br/>점등인의 눈이 당신을 따라 꺼진 등으로 …"]
  n12(["settled<br/>점등인은 옆으로 비켜선 채 꺼진 등들을 …"])
  class n12 fin
  n13["price<br/>점등인은 인사도 없이 값부터 말합니다. …"]
  n14(["night_paid<br/>갑자기 하품이 나옵니다. 당신만이 아니라…<br/>⚑gate_open<br/>⚑gate_night_paid<br/>☮ 평화"])
  class n14 fin
  n15["names<br/>오드릭이 종이를 꺼냅니다. 앞면에는 헌납…"]
  n16["names_alone<br/>수사들이 사슬을 당기자 오드릭이 그 앞을…<br/>⚑odric_freed_ten"]
  n0 -->|"🔒1. 아직이에요. (성벽 아래로 물러나…"| n10
  n0 -->|"🔒2. (오드릭에게) 뒷면에 적은 이름들…"| n16
  n0 -->|"🔒3.  레오닉  (레오닉이 앞으로 나선…"| n1
  n0 -->|"4. 문 여는 값이 있을 것 아니에요.…"| n13
  n0 -->|"🔒5. (함께 온 수사들에게 고갯짓한다)…"| n6
  n0 -->|"6. 성공: 카일렌 모르. 궁정 점등관. 해 …  설득 매력 DC 20 "| n7
  n0 -.->|"6. 실패: 카일렌 모르. 궁정 점등관. 해 …"| n9
  n0 -->|"🔒7. 성공: 레오닉은 계약을 끝냈어요. 빌린 …  설득 매력 DC 18 "| n7
  n0 -.->|"🔒7. 실패: 레오닉은 계약을 끝냈어요. 빌린 …"| n9
  n0 -->|"🔒8. (정문은 두고 하수로로 간다. 그…"| n8
  n0 -->|"9. (꺼진 등에 적힌 번호를 읽는다.…"| n11
  n0 -->|"10. 비켜. 안 비키면 베고 지나간다."| n9
  n1 -->|"🔒1. (오드릭에게) 열 명 이름, 직접…"| n15
  n1 -->|"2. 성공: (오드릭에게) 영지는 레오닉한테 …  설득 매력 DC 16 "| n3
  n1 -.->|"2. 실패: (오드릭에게) 영지는 레오닉한테 …"| n2
  n1 -->|"🔒3. 성공: (오드릭에게) 당신도 저 열을 더…  설득 매력 DC 12 "| n3
  n1 -.->|"🔒3. 실패: (오드릭에게) 당신도 저 열을 더…"| n2
  n1 -->|"🔒4. 레오닉, 아버지가 하던 대로 해요…"| n4
  n1 -->|"5. 레오닉, 저 등이 당신을 묶은 불…"| n5
  n1 -->|"6. (부녀 사이에서 물러난다)"| n0
  n2 -->|"1. 성공: 들으셨죠. 저게 영주의 셈이에요.  설득 매력 DC 14 "| n3
  n2 -.->|"1. 실패: 들으셨죠. 저게 영주의 셈이에요."| n9
  n3 -->|"1. (점등인을 본다)"| n0
  n5 -->|"1. (레오닉 앞을 막아서고, 반쯤 흐…"| n9
  n11 -->|"1. (서른부터. 순서를 기억해 둔다)"| n0
  n13 -->|"1. (하룻밤을 내준다) 어차피 잠도 …"| n14
  n13 -->|"2. 잠은 못 줘요. 위에서 쓸 거라서…"| n0
  n15 -->|"1. (묶인 사람들을 본다. 이제 이름…"| n3
  n16 -->|"1. (빈 사슬을 넘어 점등인 앞에 선…"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gnomon_gate.json:21` · 화자 점등인 카일렌 모르

> 정문 앞 가장 큰 등 아래에 점등인이 서 있습니다. 그 곁에는 오드릭 바르탄과 저녁의 집 수사 둘, 그리고 사슬에 묶인 바르탄 사람 열 명이 있습니다. 땅이 먹혀 가는 영주가 왕에게 마지막 헌납을 하러 온 것입니다. 「기다렸습니다, 반쪽 해의 손님들. 이 문은 해 질 녘에만 열립니다. 그런데 해가 지지를 않는군요.」

조건부 대사 — (`leonic_opened_land` 또는 `odric_freed_ten`)일 때 위 글 대신:

> 정문 앞 가장 큰 등 아래에 점등인이 서 있습니다. 바닥에는 빈 사슬이 늘어져 있고, 풀려난 열 사람은 성벽 쪽에 모여 서로의 손목을 문질러 주고 있습니다. 「헌납은 물리셨군요. 그래도 문은 문입니다. 해 질 녘에만 열립니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아직이에요. (성벽 아래로 물러나 마지막 밤을 보낸다) | 꺼짐(`last_night_seen`) | → [not_yet](#node-not_yet) | 구현 완료 — 엔진 실행 | `21` |
| 2 | (오드릭에게) 뒷면에 적은 이름들, 갖고 있죠? 지금 꺼내요. | `odric_wrote_names` 그리고 꺼짐([동행: leonic]) 그리고 꺼짐(`odric_freed_ten`) | → [names_alone](#node-names_alone) | 구현 완료 — 엔진 실행 | `21` |
| 3 | [레오닉] (레오닉이 앞으로 나선다) | [동행: leonic] | → [leonic](#node-leonic) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `21` |
| 4 | 문 여는 값이 있을 것 아니에요. 얼마예요? | — | → [price](#node-price) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `21` |
| 5 | (함께 온 수사들에게 고갯짓한다) 저녁의 집이 왔어요. 문을 열어 주세요. | `act3_with_house` | → [house_door](#node-house_door) | 구현 완료 — 엔진 실행 | `21` |
| 6 | 카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 사람. 그게 당신이죠. | 🎲 설득(매력) DC 20 | 성공 → [lamp_down](#node-lamp_down)<br>실패 → [fight](#node-fight)<br>실패 대답: 옛 이름을 들은 점등인의 손이 잠깐 멈춥니다. 그러나 등은 흔들리지 않습니다. 「그런 사람이 있었지요. 등을 켜던 사람입니다. 저는 사람을 켭니다.」 그가 등을 들어 올리자 광장의 그림자가 모두 당신들 쪽으로 눕습니다. 「앞에 계신 분부터 켜 드리지요.」 | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `21` |
| 7 | 레오닉은 계약을 끝냈어요. 빌린 눈도 없이 그 문을 언제까지 지킬 거예요? | `leonic_pact_broken`<br>🎲 설득(매력) DC 18 | 성공 → [lamp_down](#node-lamp_down)<br>실패 → [fight](#node-fight)<br>실패 대답: 점등인이 고개를 천천히 돌려 당신들을 한 사람씩 봅니다. 「눈이라면 여기 여러 쌍이 와 계십니다. 하나를 돌려드렸다고 문이 어두워지지는 않습니다.」 그가 등을 들어 올리자 광장의 그림자가 모두 당신들 쪽으로 눕습니다. 「앞에 계신 분부터 켜 드리지요.」 | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `21` |
| 8 | (정문은 두고 하수로로 간다. 그루샥이 그려 준 지도가 있다) | `greyear_tunnel_map` | → [tunnel](#node-tunnel) | 구현 완료 — 엔진 실행 | `21` |
| 9 | (꺼진 등에 적힌 번호를 읽는다. 서른에서 서른여섯까지) | — | → [lamps](#node-lamps) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `21` |
| 10 | 비켜. 안 비키면 베고 지나간다. | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, min_fight, side_fight, x_erase)* · 엔진 실행 | `21` |

### node leonic

`data/dialogues/gnomon_gate.json:22` · 화자 점등인 카일렌 모르

> 오드릭 바르탄: 「[stern]레오닉. 네가 저자와 맺은 계약 이야기는 들었다. 그사이에도 영지는 먹히고 있다. 이천이 사는 땅이.[/stern]」 레오닉은 모자챙을 꽉 쥐고 있습니다. 레오닉: 「[sad]…압니다, 아버지. [slow]그래서 왔습니다.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (오드릭에게) 열 명 이름, 직접 적었잖아요. 따님한테 보여 줘요. | `odric_wrote_names` | → [names](#node-names) | 구현 완료 — 엔진 실행 | `22` |
| 2 | (오드릭에게) 영지는 레오닉한테 맡기세요. 이천 명을 살릴 셈이 있대요. | 🎲 설득(매력) DC 16 | 성공 → [opened](#node-opened)<br>실패 → [odric_refuses](#node-odric_refuses) | 구현 완료 — 엔진 실행 | `22` |
| 3 | (오드릭에게) 당신도 저 열을 더는 세고 싶지 않잖아요. 레오닉한테 넘기고, 여기서 기다려요. | (`odric_waits` 또는 `odric_shaken`)<br>🎲 설득(매력) DC 12 | 성공 → [opened](#node-opened)<br>실패 → [odric_refuses](#node-odric_refuses)<br>실패 대답: 오드릭 바르탄: 「[stern]세고 싶지 않다고 해서 셈이 틀린 것은 아니다. 내가 놓으면 저 아이가 세야 해. [slow]그 짓을 물려주란 말인가.[/slow][/stern]」 그 말에 레오닉이 한 걸음 나섭니다. 레오닉: 「[stern]송구합니다만 아버지, 셈은 제가 더 잘합니다. [b]이천 명을 다 살리는[/b] 셈을요.[/stern]」 오드릭은 딸을 바라볼 뿐 대꾸하지 못합니다. | 구현 완료 — 엔진 실행 | `22` |
| 4 | 레오닉, 아버지가 하던 대로 해요. 이번엔 당신이 고르고요. | `leonic_dark` | → [kept](#node-kept) | 구현 완료 — 엔진 실행 | `22` |
| 5 | 레오닉, 저 등이 당신을 묶은 불이죠. 꺼요. 당신 손으로. | — | → [lamp_out](#node-lamp_out) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `22` |
| 6 | (부녀 사이에서 물러난다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `22` |

### node odric_refuses

`data/dialogues/gnomon_gate.json:23` · 화자 점등인 카일렌 모르

> 오드릭 바르탄: 「[stern]셈도 할 줄 모르는 아이에게 이천 명을 맡기라는 말인가.[/stern]」 그 말에 레오닉이 한 걸음 나섭니다. 레오닉: 「[stern]송구합니다만 아버지, 셈은 제가 더 잘합니다. [b]이천 명을 다 살리는[/b] 셈을요.[/stern]」 오드릭은 대꾸할 말을 찾습니다. 하지만 찾지 못한 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 들으셨죠. 저게 영주의 셈이에요. | 🎲 설득(매력) DC 14 | 성공 → [opened](#node-opened)<br>실패 → [fight](#node-fight)<br>실패 대답: 오드릭은 딸을 보다가 고개를 젓습니다. 오드릭 바르탄: 「[stern]말로는 땅이 안 멈춘다. 그 셈이 맞는지 틀리는지 알게 될 때는, 이천이 이미 없을 거다.[/stern]」 점등인이 등을 들어 올리자 광장의 그림자가 모두 당신들 쪽으로 눕습니다. 「말씀은 여기까지 듣겠습니다. 앞에 계신 분부터 켜 드리지요.」 | 구현 완료 — 엔진 실행 | `30` |

### node opened

`data/dialogues/gnomon_gate.json:45` · 화자 점등인 카일렌 모르

> 오드릭이 딸에게 사슬 열쇠를 건넵니다. 손이 떨리는지 열쇠끼리 부딪쳐 소리가 납니다. 오드릭 바르탄: 「[sad][slow]…네 땅이다.[/slow] 네 셈대로 해라.[/sad]」 레오닉은 모자를 벗어 아버지 손에 쥐여 줍니다. 레오닉: 「[smile]예의상이 아니라, 진심으로 드리는 말씀입니다. 들어가 계십시오, 아버지. [b]이건 제 일입니다.[/b][/smile]」

도착 효과: 깃발 켬: [`leonic_opened_land`](../10_World_State_and_Flags/flags_klmn.md#leonic_opened_land)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (점등인을 본다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `58` |

### node kept

`data/dialogues/gnomon_gate.json:67` · 화자 점등인 카일렌 모르 · **대화 끝**

> 레오닉이 모자를 고쳐 씁니다. 레오닉: 「[stern]아버지, 열은 적습니다. [slow]이번에는 제가 고르겠습니다.[/slow][/stern]」 굳어 있던 오드릭의 입가가 풀립니다. 오드릭 바르탄: 「[smile]그래. 그래야 내 딸이지.[/smile]」 묶인 사람 하나가 울기 시작합니다. 점등인이 레오닉에게 고개를 숙이자, 레오닉보다 레오닉의 그림자가 먼저 답례합니다.

도착 효과: 깃발 켬: [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open) / 깃발 켬: [`leonic_kept_tithe`](../10_World_State_and_Flags/flags_klmn.md#leonic_kept_tithe) / 평화: 점등인 카일렌 모르이(가) 중립이 됨

### node lamp_out

`data/dialogues/gnomon_gate.json:68` · 화자 점등인 카일렌 모르

> 레오닉이 가장 큰 등으로 걸어가 맨손으로 불꽃을 움켜쥡니다. 레오닉: 「[stern]열두 살 때 켜 주신 불이죠. [drop]이제 끄겠습니다.[/drop][/stern]」 불이 꺼지고, 점등인의 몸이 반쯤 흐려집니다. 그와 함께 레오닉의 무릎도 꺾입니다. 숨이 가쁜 것이 보입니다. 레오닉: 「[tired][tremble]…예의상, 괜찮다고 하겠습니다.[/tremble][/tired]」

도착 효과: 깃발 켬: [`leonic_lamp_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_lamp_out) / 점등인 카일렌 모르의 HP를 50%로 깎고 시작

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (레오닉 앞을 막아서고, 반쯤 흐려진 점등인에게 칼을 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `85` |

### node house_door

`data/dialogues/gnomon_gate.json:94` · 화자 점등인 카일렌 모르 · **대화 끝**

> 수사들이 정문의 빗장을 풉니다. 점등인은 말리지 않고 지켜보다가 들고 있던 등불을 내립니다. 「…저녁의 집이 여신다면, 열린 것입니다. 올라가십시오. 꼭대기에서 왕께서 기다리십니다.」

도착 효과: 깃발 켬: [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open) / 평화: 점등인 카일렌 모르이(가) 중립이 됨

### node lamp_down

`data/dialogues/gnomon_gate.json:111` · 화자 점등인 카일렌 모르 · **대화 끝**

> 점등인의 손에서 등이 흔들립니다. 「[sad]…해 질 녘마다. 예, 그랬지요. 궁의 등은 서른여덟, 아니요, 서른일곱 개였습니다. 마지막 해넘이 날 서른여섯 개를 켰는데— 하나를 못 켰습니다. 해가 지지 않아서요.[/sad]」 그는 15년 동안 들고 있던 등을 바닥에 내려놓고, 옆으로 비켜섭니다.

도착 효과: 깃발 켬: [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open) / 깃발 켬: [`lamplighter_yielded`](../10_World_State_and_Flags/flags_klmn.md#lamplighter_yielded) / 평화: 점등인 카일렌 모르이(가) 중립이 됨 / 경험치 +800(맵별 배율 적용)

### node tunnel

`data/dialogues/gnomon_gate.json:136` · 화자 점등인 카일렌 모르 · **대화 끝**

> 당신은 그루샥이 그려 준 지도를 폅니다. 광장 남쪽 물 관리청의 지하에서 탑 아래까지 굵은 선이 이어져 있습니다. 버섯을 그려 놓은 옆에는 '이쪽, 먹지 마'라고 적혀 있습니다.

### node fight

`data/dialogues/gnomon_gate.json:144` · 화자 점등인 카일렌 모르 · **대화 끝**

> 점등인이 등을 들어 올립니다. 그러자 광장의 그림자가 모두 당신들 쪽으로 눕습니다. 「말씀은 여기까지 듣겠습니다. 앞에 계신 분부터 켜 드리지요.」

도착 효과: **전투 시작/적대**: 점등인 카일렌 모르와 그 세력

### node not_yet

`data/dialogues/gnomon_gate.json:157` · 화자 점등인 카일렌 모르 · **대화 끝**

> 점등인이 등불을 조금 낮춥니다. 「다녀오십시오. 문은 여기 있습니다. 종도 하룻밤은 참아 주겠지요. …마지막 밤은 길게 보내시기를 권합니다. 짧게 보낸 분들이 제게 그 이야기를 많이 하셨습니다.」

### node lamps

`data/dialogues/gnomon_gate.json:165` · 화자 점등인 카일렌 모르

> 점등인의 눈이 당신을 따라 꺼진 등으로 옮겨 갑니다. 등을 들지 않은 손이 저도 모르게 심지를 돋우는 시늉을 합니다. 「[wary]…손대지 마십시오. 순서가 있습니다. 해가 지면, 서른부터. 해가 지면.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (서른부터. 순서를 기억해 둔다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `172` |

### node settled

`data/dialogues/gnomon_gate.json:181` · 화자 점등인 카일렌 모르 · **대화 끝**

> 점등인은 옆으로 비켜선 채 꺼진 등들을 바라보고 있습니다. 「…문은 열려 있습니다.」

### node price

`data/dialogues/gnomon_gate.json:189` · 화자 점등인 카일렌 모르

> 점등인은 인사도 없이 값부터 말합니다. 「하룻밤입니다. 아껴 두신 쉼을 제게 주십시오. 짧은 쉼은 지금 전부, 다음 긴 밤은 반만. 그러면 싸우지 않고 문을 열어 드립니다. 위에서 후회하시겠지만, 그건 문값에 들어 있지 않습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (하룻밤을 내준다) 어차피 잠도 안 올 거예요. | — | → [night_paid](#node-night_paid) | 구현 완료 — 엔진 실행 | `189` |
| 2 | 잠은 못 줘요. 위에서 쓸 거라서요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `189` |

### node night_paid

`data/dialogues/gnomon_gate.json:190` · 화자 점등인 카일렌 모르 · **대화 끝**

> 갑자기 하품이 나옵니다. 당신만이 아니라 일행 모두가 한꺼번에 하품을 합니다. 점등인의 등불이 그만큼 밝아집니다. 「[tired]…열다섯 해 만에 졸리는군요. 올라가십시오. 눈은 감지 마시고요.[/tired]」

도착 효과: 깃발 켬: [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open) / 깃발 켬: [`gate_night_paid`](../10_World_State_and_Flags/flags_ghij.md#gate_night_paid) / 낙인 거래: `owe_rest` / 평화: 점등인 카일렌 모르이(가) 중립이 됨

### node names

`data/dialogues/gnomon_gate.json:191` · 화자 점등인 카일렌 모르

> 오드릭이 종이를 꺼냅니다. 앞면에는 헌납이, 뒷면에는 이름 열 개가 적혀 있습니다. 그는 레오닉에게 뒷면이 보이게 내밉니다. 오드릭 바르탄: 「[slow]이쪽이 앞이다.[/slow] 네 어머니 셈으로는.」 레오닉이 열 줄을 다 읽을 때까지 광장에서 입을 여는 사람이 없습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (묶인 사람들을 본다. 이제 이름을 안다) | — | → [opened](#node-opened) | 구현 완료 — 엔진 실행 | `191` |

### node names_alone

`data/dialogues/gnomon_gate.json:192` · 화자 점등인 카일렌 모르

> 수사들이 사슬을 당기자 오드릭이 그 앞을 막아섭니다. 오드릭 바르탄: 「[stern]읽어 줄까.[/stern]」 그는 열 사람의 이름을 소리 내어 읽으면서, 이름 하나마다 고리 하나를 풉니다. 말리려고 손을 뻗던 수사도 다음 이름이 들리자 손을 거둡니다. 오드릭 바르탄: 「[tired]…셈이 끝났다. [drop]영이다.[/drop][/tired]」

도착 효과: 깃발 켬: [`odric_freed_ten`](../10_World_State_and_Flags/flags_opqr.md#odric_freed_ten) / 경험치 +600(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (빈 사슬을 넘어 점등인 앞에 선다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `192` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [kept](#node-kept) | greet「 레오닉  (레오닉이 앞으로 나선다)」 → leonic「레오닉, 아버지가 하던 대로 해요. 이번엔 당신…」 | 깃발 켬: [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open)<br>깃발 켬: [`leonic_kept_tithe`](../10_World_State_and_Flags/flags_klmn.md#leonic_kept_tithe)<br>평화: 점등인 카일렌 모르이(가) 중립이 됨 |
| [house_door](#node-house_door) | greet「(함께 온 수사들에게 고갯짓한다) 저녁의 집이 …」 | 깃발 켬: [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open)<br>평화: 점등인 카일렌 모르이(가) 중립이 됨 |
| [lamp_down](#node-lamp_down) | greet「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의…」(성공) | 깃발 켬: [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open)<br>깃발 켬: [`lamplighter_yielded`](../10_World_State_and_Flags/flags_klmn.md#lamplighter_yielded)<br>평화: 점등인 카일렌 모르이(가) 중립이 됨<br>경험치 +800(맵별 배율 적용) |
| [tunnel](#node-tunnel) | greet「(정문은 두고 하수로로 간다. 그루샥이 그려 준…」 | 변화 없음 |
| [fight](#node-fight) ⚔ | greet「카일렌 모르. 궁정 점등관. 해 질 녘마다 궁의…」(실패) | **전투 시작/적대**: 점등인 카일렌 모르와 그 세력 |
| [not_yet](#node-not_yet) | greet「아직이에요. (성벽 아래로 물러나 마지막 밤을 …」 | 변화 없음 |
| [settled](#node-settled) | 바로 | 변화 없음 |
| [night_paid](#node-night_paid) | greet「문 여는 값이 있을 것 아니에요. 얼마예요?」 → price「(하룻밤을 내준다) 어차피 잠도 안 올 거예요.」 | 깃발 켬: [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open)<br>깃발 켬: [`gate_night_paid`](../10_World_State_and_Flags/flags_ghij.md#gate_night_paid)<br>낙인 거래: `owe_rest`<br>평화: 점등인 카일렌 모르이(가) 중립이 됨 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`leonic_opened_land`](../10_World_State_and_Flags/flags_klmn.md#leonic_opened_land) | 대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md) — 시작 노드 갈림(greet)<br>대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) — 조건부 대사<br>대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `vartan_bound_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 lord (완료)<br>에필로그 `leonic/leonic_3` — 에필로그 장면<br>에필로그 `leonic/leonic_4` — 에필로그 장면 |
| [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#calledangate_shade_0)(`gate_shade_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#calledangate_shade_0)(`gate_shade_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#calledangate_shade_0)(`gate_shade_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#calledangate_shade_0)(`gate_shade_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 이동 → 해시계탑 — 맵 이동 칸 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood13` — 빛과 색이 바뀜<br>컷신 `calledan_gate`([왕도 칼레단](../02_World_and_Maps/calledan.md)) — 컷신 조건(꺼져 있어야 함) |
| [`leonic_kept_tithe`](../10_World_State_and_Flags/flags_klmn.md#leonic_kept_tithe) | 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 son (완료)<br>에필로그 `leonic/leonic_5` — 에필로그 장면<br>에필로그 `leonic/leonic_6` — 에필로그 장면 |
| [`leonic_lamp_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_lamp_out) | 대화 [lamplighter_bells/leonic](../04_Dialogue_Database/lamplighter_bells.md#node-leonic) — 조건부 대사<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 lamp_out (완료)<br>에필로그 `leonic/leonic_1` — 에필로그 장면<br>에필로그 `leonic/leonic_2` — 에필로그 장면 |
| [`lamplighter_yielded`](../10_World_State_and_Flags/flags_klmn.md#lamplighter_yielded) | 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 lamp |
| [`gate_night_paid`](../10_World_State_and_Flags/flags_ghij.md#gate_night_paid) | ⚠ 쓰는 곳 없음 |
| [`odric_freed_ten`](../10_World_State_and_Flags/flags_opqr.md#odric_freed_ten) | 대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) — 조건부 대사<br>사건 장부 `d_odric_freed_ten` — 사건 장부 |
