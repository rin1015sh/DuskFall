# lg_pavel — 빵장수 파벨

| 항목 | 내용 |
|---|---|
| 화자 | 빵장수 파벨 / Pavel the Baker |
| 인물 | [빵장수 파벨](../03_NPC_Database/lg_pavel.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 10 · 선택지 19(조건 3, 판정 4) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 19/19 실행, 줄거리 시뮬레이션이 노드 0/10 방문 |
| 원본 | `data/dialogues/lg_pavel.json` |
| 기획 메모(원본 note_ko) | 밀고한 사람. 모르고 풀면 배수로에서 간수 둘이 앞을 막는다. 알고 설득하면 광장에 선다. 단서: 명부의 잉크, 물그릇. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)에게 말 걸기(칸 36,6) | 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`) | `data/maps/lightless_gaol.json:65` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_met_pavel` | [again](#node-again) | `data/dialogues/lg_pavel.json:8` |
| 2 | `lg_pavel_left` | [left](#node-left) | `data/dialogues/lg_pavel.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_pavel.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_met_pavel "| n7
  S -->|" lg_pavel_left "| n9
  n0["greet<br/>얼굴이 둥근 죄수가 벌떡 일어나 당신 쪽…"]
  n1["why<br/>「별거 아니에요. 가게 앞에서 저녁이 길…"]
  n2["bowl<br/>웃던 얼굴이 그대로 굳어 버립니다. 「……"]
  n3["turned<br/>파벨은 물통을 뒤집어 놓고 한 번 만져 …"]
  n4["shame<br/>파벨은 물통을 와락 끌어안습니다. 이가 …"]
  n5(["leave<br/>파벨은 당신을 붙잡지 않습니다. 「…그래…<br/>⚑lg_pavel_left<br/>⚑lg_pavel_known"])
  class n5 fin
  n6["go<br/>「고마워요. 정말 고마워요.」 파벨은 그…"]
  n7["again<br/>「족쇄는요? 풀리겠지요?」"]
  n8["stay<br/>당신이 물통을 쳐다보자 파벨이 얼른 내려…"]
  n9["left<br/>파벨은 벽을 보고 돌아앉아 있습니다. 물…"]
  n0 -->|"1. 왜 갇혔어요?"| n1
  n0 -->|"2. 성공: (물그릇을 본다)  통찰 지혜 DC 15 "| n2
  n0 -.->|"2. 실패: (물그릇을 본다)"| n1
  n0 -->|"🔒3. 명부에 당신 이름만 잉크 색이 다…"| n2
  n0 -->|"4. 배수로로 가요. 풀어 줄게요."| n6
  n1 -->|"1. 성공: (그 눈이 가는 데를 본다)  통찰 지혜 DC 15 "| n2
  n1 -.->|"1. 실패: (그 눈이 가는 데를 본다)"| n6
  n1 -->|"2. 나중에 들을게요. 배수로에서 만나…"| n6
  n2 -->|"1. 성공: 이번엔 거꾸로 해요. 간수들을 반…  설득 매력 DC 14 "| n3
  n2 -.->|"1. 실패: 이번엔 거꾸로 해요. 간수들을 반…"| n4
  n2 -->|"2. 나가서 다섯 사람한테 직접 말해요…"| n3
  n2 -->|"3. 그럼 계속 여기 있어. 나머지 다…"| n5
  n4 -->|"1. 그럼 나가서 다섯 사람한테 직접 …"| n3
  n4 -->|"2. 아니. 넌 두고 갈 거야."| n5
  n7 -->|"🔒1. 성공: (왜 물통을 안고 있는지 본다)  통찰 지혜 DC 15 "| n2
  n7 -.->|"🔒1. 실패: (왜 물통을 안고 있는지 본다)"| n8
  n7 -->|"🔒2. 명부에 당신 이름만 잉크 색이 다…"| n2
  n9 -->|"1. 마음이 바뀌었어요. 나와서 다섯 …"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_pavel.json:10` · 화자 빵장수 파벨

> 얼굴이 둥근 죄수가 벌떡 일어나 당신 쪽으로 달려옵니다. 「살려 주러 왔어요? [tremble]나, 나부터요.[/tremble] 나부터 풀어 줘요. 말은 나가서 하고.」 그런데 다른 죄수들보다 혈색이 좋고, 물그릇에도 물이 가득합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 갇혔어요? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (물그릇을 본다) | 🎲 통찰(지혜) DC 15 | 성공 → [bowl](#node-bowl)<br>실패 → [why](#node-why)<br>실패 대답: 물그릇에는 맑은 물이 가득합니다. 더 들여다보기 전에 파벨이 웃으면서 그 앞을 막아섭니다. 「[smile]아, 물이요? 목마르면 드세요. 나야 뭐, 별것도 아닌 걸로 들어왔는데. 가게 앞에서 저녁이 길다고 했거든요. 빵이 안 식는다고. 농담이었어요.[/smile]」 그러는 동안에도 눈은 당신 등 뒤의 복도를 보고 있습니다. | 구현 완료 — 엔진 실행 | `10` |
| 3 | 명부에 당신 이름만 잉크 색이 다르던데요. | `lg_pavel_ink` | → [bowl](#node-bowl) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 배수로로 가요. 풀어 줄게요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `10` |

### node why

`data/dialogues/lg_pavel.json:11` · 화자 빵장수 파벨

> 「[smile]별거 아니에요. 가게 앞에서 저녁이 길다고 했지요. 빵이 안 식는다고. 농담이었어요.[/smile]」 파벨은 웃으면서 슬쩍 물그릇 앞으로 옮겨 섭니다. 그러면서도 눈은 당신 등 뒤의 복도를 보고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그 눈이 가는 데를 본다) | 🎲 통찰(지혜) DC 15 | 성공 → [bowl](#node-bowl)<br>실패 → [go](#node-go)<br>실패 대답: 당신도 뒤를 돌아보지만 복도는 캄캄하고 발소리도 나지 않습니다. 「[wary]아, 아무것도 아니에요. 간수가 올까 봐요. 풀어 주는 거지요? 고마워요. 정말 고마워요.[/wary]」 파벨은 물통을 품에 꼭 안습니다. 나가겠다는 사람이 물통은 왜 챙기는지 모르겠습니다. | 구현 완료 — 엔진 실행 | `11` |
| 2 | 나중에 들을게요. 배수로에서 만나요. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `11` |

### node bowl

`data/dialogues/lg_pavel.json:12` · 화자 빵장수 파벨

> 웃던 얼굴이 그대로 굳어 버립니다. 「[fear]…이름을 다섯 대면 보내 준다고 했어요. 그래서 댔어요. [fade]하벨, 시에나, 미로, 도르나, 베라.[/fade][/fear]」 목소리는 이름을 댈수록 점점 작아집니다. 「[sad]그런데 나는 아직 여기잖아요. 누가 나가면 신호를 하래요. [b]물통을 두 번[/b] 치라고.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이번엔 거꾸로 해요. 간수들을 반대편으로 부르세요. | 🎲 설득(매력) DC 14 | 성공 → [turned](#node-turned)<br>실패 → [shame](#node-shame) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 나가서 다섯 사람한테 직접 말해요. 그게 조건이에요. | — | → [turned](#node-turned) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 그럼 계속 여기 있어. 나머지 다섯은 우리가 데려갈 테니까. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node turned

`data/dialogues/lg_pavel.json:13` · 화자 빵장수 파벨

> 파벨은 물통을 뒤집어 놓고 한 번 만져 보더니, 발로 저만치 밀어 버립니다. 「[sad]…말할게요. 미로한테 먼저. [slow]그 애가 제일 작았으니까.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 발목 이리 줘요. 족쇄부터 풀게요. | — | 깃발 켬: [`lg_met_pavel`](../10_World_State_and_Flags/flags_klmn.md#lg_met_pavel) / 깃발 켬: [`lg_pavel_turned`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_turned) / 깃발 켬: [`lg_pavel_known`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_known) / 경험치 +120(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node shame

`data/dialogues/lg_pavel.json:14` · 화자 빵장수 파벨

> 파벨은 물통을 와락 끌어안습니다. 이가 딱딱 부딪치는 소리까지 들립니다. 「못 해요. 들키면, 들키면 나는… [tremble]아, 시발, 나 빵장수예요. 빵 굽는 사람이라고요.[/tremble] 그래도 풀어는 줄 거지요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 나가서 다섯 사람한테 직접 말해요. 그건 할 수 있죠? | — | → [turned](#node-turned) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 아니. 넌 두고 갈 거야. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node leave

`data/dialogues/lg_pavel.json:15` · 화자 빵장수 파벨 · **대화 끝**

> 파벨은 당신을 붙잡지 않습니다. 「[fade]…그래요. 그게 맞지요.[/fade]」 멀어지면서 귀를 기울여 보지만, 물통 치는 소리는 끝까지 나지 않습니다.

도착 효과: 깃발 켬: [`lg_pavel_left`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_left) / 깃발 켬: [`lg_pavel_known`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_known) / 대화 끝

### node go

`data/dialogues/lg_pavel.json:16` · 화자 빵장수 파벨

> 「고마워요. 정말 고마워요.」 파벨은 그러면서 물통을 품에 꼭 안습니다. 나가겠다는 사람이 물통은 왜 챙기는지 모르겠습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (족쇄를 살핀다) | — | 깃발 켬: [`lg_met_pavel`](../10_World_State_and_Flags/flags_klmn.md#lg_met_pavel) / 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node again

`data/dialogues/lg_pavel.json:17` · 화자 빵장수 파벨

> 「족쇄는요? 풀리겠지요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (왜 물통을 안고 있는지 본다) | 꺼짐(`lg_pavel_known`)<br>🎲 통찰(지혜) DC 15 | 성공 → [bowl](#node-bowl)<br>실패 → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `17` |
| 2 | 명부에 당신 이름만 잉크 색이 다르더군요. | `lg_pavel_ink` 그리고 꺼짐(`lg_pavel_known`) | → [bowl](#node-bowl) | 구현 완료 — 엔진 실행 | `17` |
| 3 | (기다리라고 손짓한다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `17` |

### node stay

`data/dialogues/lg_pavel.json:18` · 화자 빵장수 파벨

> 당신이 물통을 쳐다보자 파벨이 얼른 내려놓습니다. 「[wary]그냥, 버릇이에요.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돌아선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `18` |

### node left

`data/dialogues/lg_pavel.json:19` · 화자 빵장수 파벨

> 파벨은 벽을 보고 돌아앉아 있습니다. 물통은 문밖에 나와 있는데, 스스로 내놓은 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 마음이 바뀌었어요. 나와서 다섯 사람한테 직접 말해요. | — | → [turned](#node-turned) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나친다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `19` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | again「(왜 물통을 안고 있는지 본다)」(성공) → bowl「그럼 계속 여기 있어. 나머지 다섯은 우리가 데…」 | 깃발 켬: [`lg_pavel_left`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_left)<br>깃발 켬: [`lg_pavel_known`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_known)<br>대화 끝 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_met_pavel`](../10_World_State_and_Flags/flags_klmn.md#lg_met_pavel) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_pavel` — 장치 사용 조건 |
| [`lg_pavel_turned`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_turned) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`betray_1`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`lg_pavel_known`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_known) | 이 대화 안에서만 쓰임 |
| [`lg_pavel_left`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_left) | 이 대화 안에서만 쓰임 |
