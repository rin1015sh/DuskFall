# bond_two — 모닥불

| 항목 | 내용 |
|---|---|
| 화자 | 모닥불 / Campfire |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 11 · 선택지 19(조건 16, 판정 0) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 19/19 실행, 줄거리 시뮬레이션이 노드 3/11 방문 |
| 원본 | `data/dialogues/bond_two.json` |
| 기획 메모(원본 note_ko) | 두 사람과 깊어지면 둘 다 묻는다. 고르거나, 모두 놓거나. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 45 | [love: two] | `data/dialogues/bond_two.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_two.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>당신의 자리 양옆에 두 사람이 앉아 있습…"]
  n1["both<br/>두 사람이 당신 머리 위로 눈을 마주칩니…"]
  n2(["with_torvan<br/>「…그래.」 토르방이 옆 사람에게 먼저 …"])
  class n2 fin
  n3(["with_tis<br/>「…나? 진짜?」 티스가 웃다가 옆을 보…"])
  class n3 fin
  n4(["with_isern<br/>이세른이 수첩을 폈다가, 아무것도 적지 …"])
  class n4 fin
  n5(["with_bruna<br/>「아, 어떡해, 미안해요, 진짜 미안해요…"])
  class n5 fin
  n6(["with_leonic<br/>레오닉이 자리에서 일어나 떠나는 사람에게…"])
  class n6 fin
  n7(["with_iren<br/>이렌이 떠나는 사람의 손을 한 번 잡았다…"])
  class n7 fin
  n8(["with_sayra<br/>「…응.」 사이라가 활을 옆으로 치워 자…"])
  class n8 fin
  n9(["with_orso<br/>오르소가 입을 열었다가 닫습니다. 농담이…"])
  class n9 fin
  n10(["none<br/>두 사람이 차례로 일어납니다. 한 사람은…"])
  class n10 fin
  n0 -->|"🔒1. 토르방, 당신이에요."| n2
  n0 -->|"🔒2. 티스, 당신이에요."| n3
  n0 -->|"🔒3. 이세른, 당신이에요."| n4
  n0 -->|"🔒4. 브루나, 당신이에요."| n5
  n0 -->|"🔒5. 레오닉, 당신이에요."| n6
  n0 -->|"🔒6. 이렌, 당신이에요."| n7
  n0 -->|"🔒7. 사이라, 당신이에요."| n8
  n0 -->|"🔒8. 오르소, 당신이에요."| n9
  n0 -->|"9. 둘 다 놓치기 싫었어요. 미안해요…"| n1
  n0 -->|"10. …아무도 고를 수 없어요. 혼자 …"| n10
  n1 -->|"🔒1. 토르방, 당신이에요."| n2
  n1 -->|"🔒2. 티스, 당신이에요."| n3
  n1 -->|"🔒3. 이세른, 당신이에요."| n4
  n1 -->|"🔒4. 브루나, 당신이에요."| n5
  n1 -->|"🔒5. 레오닉, 당신이에요."| n6
  n1 -->|"🔒6. 이렌, 당신이에요."| n7
  n1 -->|"🔒7. 사이라, 당신이에요."| n8
  n1 -->|"🔒8. 오르소, 당신이에요."| n9
  n1 -->|"9. …아무도 고를 수 없어요. 혼자 …"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_two.json:10` · 화자 모닥불

> 당신의 자리 양옆에 두 사람이 앉아 있습니다. 서로 이야기를 마친 얼굴입니다. 화를 내는 사람은 없습니다. 그래서 더 피할 데가 없습니다. 둘 다 당신의 대답을 기다립니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 토르방, 당신이에요. | [love: torvan] 그리고 [here: torvan] | → [with_torvan](#node-with_torvan) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 티스, 당신이에요. | [love: tis] 그리고 [here: tis] | → [with_tis](#node-with_tis) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 이세른, 당신이에요. | [love: isern] 그리고 [here: isern] | → [with_isern](#node-with_isern) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 브루나, 당신이에요. | [love: bruna] 그리고 [here: bruna] | → [with_bruna](#node-with_bruna) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 레오닉, 당신이에요. | [love: leonic] 그리고 [here: leonic] | → [with_leonic](#node-with_leonic) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 이렌, 당신이에요. | [love: iren] 그리고 [here: iren] | → [with_iren](#node-with_iren) | 구현 완료 — 엔진 실행 | `10` |
| 7 | 사이라, 당신이에요. | [love: sayra] 그리고 [here: sayra] | → [with_sayra](#node-with_sayra) | 구현 완료 — 엔진 실행 | `10` |
| 8 | 오르소, 당신이에요. | [love: orso] 그리고 [here: orso] | → [with_orso](#node-with_orso) | 구현 완료 — 엔진 실행 | `10` |
| 9 | 둘 다 놓치기 싫었어요. 미안해요. | — | → [both](#node-both) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `10` |
| 10 | …아무도 고를 수 없어요. 혼자 있을게요. | — | → [none](#node-none) | 구현 완료 — 엔진 실행 | `10` |

### node both

`data/dialogues/bond_two.json:11` · 화자 모닥불

> 두 사람이 당신 머리 위로 눈을 마주칩니다. 고맙다는 눈도, 용서한다는 눈도 아닙니다. 그래도 솔직한 말이었다는 것은 알아주는 것 같습니다. 대답은 여전히 필요합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 토르방, 당신이에요. | [love: torvan] 그리고 [here: torvan] | → [with_torvan](#node-with_torvan) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 티스, 당신이에요. | [love: tis] 그리고 [here: tis] | → [with_tis](#node-with_tis) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 이세른, 당신이에요. | [love: isern] 그리고 [here: isern] | → [with_isern](#node-with_isern) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 브루나, 당신이에요. | [love: bruna] 그리고 [here: bruna] | → [with_bruna](#node-with_bruna) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `11` |
| 5 | 레오닉, 당신이에요. | [love: leonic] 그리고 [here: leonic] | → [with_leonic](#node-with_leonic) | 구현 완료 — 엔진 실행 | `11` |
| 6 | 이렌, 당신이에요. | [love: iren] 그리고 [here: iren] | → [with_iren](#node-with_iren) | 구현 완료 — 엔진 실행 | `11` |
| 7 | 사이라, 당신이에요. | [love: sayra] 그리고 [here: sayra] | → [with_sayra](#node-with_sayra) | 구현 완료 — 엔진 실행 | `11` |
| 8 | 오르소, 당신이에요. | [love: orso] 그리고 [here: orso] | → [with_orso](#node-with_orso) | 구현 완료 — 엔진 실행 | `11` |
| 9 | …아무도 고를 수 없어요. 혼자 있을게요. | — | → [none](#node-none) | 구현 완료 — 엔진 실행 | `11` |

### node with_torvan

`data/dialogues/bond_two.json:12` · 화자 모닥불 · **대화 끝**

> 「…그래.」 토르방이 옆 사람에게 먼저 고개를 숙입니다. 그러고 나서야 당신 곁에 앉습니다. 「미안한 건 내 몫으로 해 둬라.」

도착 효과: {"type": "love_only", "who": "torvan", "ko": "{\"type\": \"love_only\", \"who\": \"torvan\"}"} / {"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"}

### node with_tis

`data/dialogues/bond_two.json:13` · 화자 모닥불 · **대화 끝**

> 「[smile]…나? 진짜?[/smile]」 티스가 웃다가 옆을 보고 입을 다뭅니다. 「이건 자랑 안 할게. 한 번만 할게. 내일.」

도착 효과: {"type": "love_only", "who": "tis", "ko": "{\"type\": \"love_only\", \"who\": \"tis\"}"} / {"type": "favor", "who": "tis", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 3}"}

### node with_isern

`data/dialogues/bond_two.json:14` · 화자 모닥불 · **대화 끝**

> 이세른이 수첩을 폈다가, 아무것도 적지 않고 덮습니다. 다만 당신의 소매 끝을 잡고 놓지 않습니다.

도착 효과: {"type": "love_only", "who": "isern", "ko": "{\"type\": \"love_only\", \"who\": \"isern\"}"} / {"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"}

### node with_bruna

`data/dialogues/bond_two.json:15` · 화자 모닥불 · **대화 끝**

> 「아, 어떡해, 미안해요, 진짜 미안해요.」 브루나가 떠나는 사람의 신발부터 챙깁니다. 「밤에 추운데. 이거 신고 가요, 말려 놨어요.」

도착 효과: {"type": "love_only", "who": "bruna", "ko": "{\"type\": \"love_only\", \"who\": \"bruna\"}"} / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}

### node with_leonic

`data/dialogues/bond_two.json:16` · 화자 모닥불 · **대화 끝**

> 레오닉이 자리에서 일어나 떠나는 사람에게 깊이 허리를 숙입니다. 예의상이 아닌 것이 등에서 보입니다.

도착 효과: {"type": "love_only", "who": "leonic", "ko": "{\"type\": \"love_only\", \"who\": \"leonic\"}"} / {"type": "favor", "who": "leonic", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 3}"}

### node with_iren

`data/dialogues/bond_two.json:17` · 화자 모닥불 · **대화 끝**

> 이렌이 떠나는 사람의 손을 한 번 잡았다 놓습니다. 아무 말도 하지 않습니다. 돌아와 앉은 그의 숨은 한참 고르지 않습니다.

도착 효과: {"type": "love_only", "who": "iren", "ko": "{\"type\": \"love_only\", \"who\": \"iren\"}"} / {"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"}

### node with_sayra

`data/dialogues/bond_two.json:18` · 화자 모닥불 · **대화 끝**

> 「…응.」 사이라가 활을 옆으로 치워 자리를 만듭니다. 떠나는 사람의 뒷모습은 끝까지 지켜봐 줍니다. 그것이 그가 아는 예의입니다.

도착 효과: {"type": "love_only", "who": "sayra", "ko": "{\"type\": \"love_only\", \"who\": \"sayra\"}"} / {"type": "favor", "who": "sayra", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 3}"}

### node with_orso

`data/dialogues/bond_two.json:19` · 화자 모닥불 · **대화 끝**

> 오르소가 입을 열었다가 닫습니다. 농담이 없는 오르소는 처음 봅니다. 「…노래는, 오늘은 안 할게. 그게 맞지?」

도착 효과: {"type": "love_only", "who": "orso", "ko": "{\"type\": \"love_only\", \"who\": \"orso\"}"} / {"type": "favor", "who": "orso", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 3}"}

### node none

`data/dialogues/bond_two.json:20` · 화자 모닥불 · **대화 끝**

> 두 사람이 차례로 일어납니다. 한 사람은 모포를, 한 사람은 물주머니를 당신 곁에 두고 갑니다. 모닥불 앞에 남은 것은 당신 혼자입니다.

도착 효과: {"type": "love_only", "ko": "{\"type\": \"love_only\"}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [with_torvan](#node-with_torvan) | greet「토르방, 당신이에요.」 | {"type": "love_only", "who": "torvan", "ko": "{\"type\": \"love_only\", \"who\": \"torvan\"}"}<br>{"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"} |
| [with_tis](#node-with_tis) | greet「티스, 당신이에요.」 | {"type": "love_only", "who": "tis", "ko": "{\"type\": \"love_only\", \"who\": \"tis\"}"}<br>{"type": "favor", "who": "tis", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 3}"} |
| [with_isern](#node-with_isern) | greet「이세른, 당신이에요.」 | {"type": "love_only", "who": "isern", "ko": "{\"type\": \"love_only\", \"who\": \"isern\"}"}<br>{"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"} |
| [with_bruna](#node-with_bruna) | greet「브루나, 당신이에요.」 | {"type": "love_only", "who": "bruna", "ko": "{\"type\": \"love_only\", \"who\": \"bruna\"}"}<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} |
| [with_leonic](#node-with_leonic) | greet「레오닉, 당신이에요.」 | {"type": "love_only", "who": "leonic", "ko": "{\"type\": \"love_only\", \"who\": \"leonic\"}"}<br>{"type": "favor", "who": "leonic", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 3}"} |
| [with_iren](#node-with_iren) | greet「이렌, 당신이에요.」 | {"type": "love_only", "who": "iren", "ko": "{\"type\": \"love_only\", \"who\": \"iren\"}"}<br>{"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"} |
| [with_sayra](#node-with_sayra) | greet「사이라, 당신이에요.」 | {"type": "love_only", "who": "sayra", "ko": "{\"type\": \"love_only\", \"who\": \"sayra\"}"}<br>{"type": "favor", "who": "sayra", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 3}"} |
| [with_orso](#node-with_orso) | greet「오르소, 당신이에요.」 | {"type": "love_only", "who": "orso", "ko": "{\"type\": \"love_only\", \"who\": \"orso\"}"}<br>{"type": "favor", "who": "orso", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 3}"} |
| [none](#node-none) | greet「…아무도 고를 수 없어요. 혼자 있을게요.」 | {"type": "love_only", "ko": "{\"type\": \"love_only\"}"} |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
