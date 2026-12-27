# nl_belic — 채권관 벨리크

| 항목 | 내용 |
|---|---|
| 화자 | 채권관 벨리크 / Belic, Officer of Debts |
| 인물 | [채권관 벨리크](../03_NPC_Database/nl_belic.md) |
| 상태 | **구현 완료** |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 태도 | indifferent |
| 규모 | 노드 17 · 선택지 28(조건 6, 판정 0) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 28/28 실행, 줄거리 시뮬레이션이 노드 7/17 방문 |
| 원본 | `data/dialogues/nl_belic.json` |
| 기획 메모(원본 note_ko) | 이름의 서고 — 해가 멈춰 만기가 한 건도 오지 않은 채권관. 해가 지기를 누구보다 바란다. 싸우거나, 매수되거나, 규칙·법으로 몰아낼 수 있다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)에게 말 걸기(칸 23,6) | 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`) | `data/maps/name_library.json:17` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `nl_names_free` | [robbed](#node-robbed) | `data/dialogues/nl_belic.json:5` |
| 2 | `nl_belic_met` | [again](#node-again) | `data/dialogues/nl_belic.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nl_belic.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" nl_names_free "| n13
  S -->|" nl_belic_met "| n11
  n0["greet<br/>뿔 달린 거구가 작은 안경을 고쳐 쓰고 …<br/>⚑nl_belic_met"]
  n1["why<br/>「영혼은 요즘 거래가 없습니다. 아무도 …"]
  n2["due<br/>「'다음 해가 뜰 때'입니다.」 악마가 …"]
  n3["then<br/>「전부 제 것이 됩니다. 삼천 명이 한날…<br/>⚑nl_belic_plan"]
  n4["trick<br/>「속이다니요. 약정서에 다 있습니다.」 …"]
  n5["stop<br/>「그러시겠지요.」 악마가 서랍을 닫습니다…"]
  n6["void<br/>벨리크가 안경을 벗습니다. 이마에 땀이 …<br/>⚑nl_belic_scared"]
  n7(["bribe<br/>「현명하십니다.」 자루는 묵직합니다. 벨…<br/>금화+1000<br/>⚑nl_bribed"])
  class n7 fin
  n8(["auditor<br/>「잠깐, 잠깐만요. 잠깐만요!」 등 뒤에…"])
  class n8 fin
  n9["loan<br/>「물론입니다.」 악마의 얼굴이 환해집니다…"]
  n10(["sign<br/>펜이 종이를 긁는데, 글씨가 써지자마자 …<br/>금화+500<br/>⚑nl_signed"])
  class n10 fin
  n11["again<br/>「다시 오셨군요. 오늘도 어제입니다.」 …"]
  n12(["repay<br/>「…만기 전에요?」 벨리크는 정말로 놀란…<br/>⚑nl_repaid"])
  class n12 fin
  n13["robbed<br/>벨리크가 빈 병 하나를 거꾸로 들고 있습…<br/>⚑nl_belic_met"]
  n14(["flee<br/>벨리크가 옆방의 문을 봅니다. 문틈에서 …<br/>⚑nl_evicted"])
  class n14 fin
  n15(["war<br/>「서면으로 해 주시면 좋았을 텐데요.」 …<br/>⚔ 전투"])
  class n15 fight
  n16(["leave<br/>「번호표는 꼭 뽑아 가십시오.」"])
  class n16 fin
  n0 -->|"1. 이름을 왜 받아요?"| n1
  n0 -->|"2. 왜 부를 일이 없죠?"| n2
  n0 -->|"3. 나도 빌릴 수 있어요?"| n9
  n0 -->|"4. (물러난다)"| n16
  n1 -->|"1. 기한이 언제인데요?"| n2
  n1 -->|"2. 사람들을 속였잖아요."| n4
  n2 -->|"1. 해가 뜨면, 그 이름들은…?"| n3
  n2 -->|"2. 사람들을 속였잖아요."| n4
  n3 -->|"1. 그렇게는 안 돼요."| n5
  n3 -->|"🔒2. 이름의 책은 열다섯 해 전에 끝났…"| n6
  n4 -->|"1. (약정서를 살펴보겠다고 한다)"| n16
  n4 -->|"2. 기한이 언제인데요?"| n2
  n5 -->|"🔒1. 이름의 책은 열다섯 해 전에 끝났…"| n6
  n5 -->|"2. (무기를 든다)"| n15
  n5 -->|"3. 방법을 찾아보죠."| n16
  n6 -->|"1. (돈을 받는다)"| n7
  n6 -->|"2. 좋은 생각이네요. 감사관한테 가 …"| n8
  n6 -->|"3. (무기를 든다)"| n15
  n9 -->|"🔒1. (서명한다)"| n10
  n9 -->|"2. (작은 글씨를 읽어 보겠다고 한다…"| n16
  n11 -->|"1. 해가 뜨면 그 이름들은 어떻게 되…"| n3
  n11 -->|"🔒2. 이름의 책은 열다섯 해 전에 끝났…"| n6
  n11 -->|"🔒3. 나도 빌릴 수 있어요?"| n9
  n11 -->|"🔒4. 빌린 돈을 갚을게요."| n12
  n11 -->|"5. (무기를 든다)"| n15
  n11 -->|"6. (물러난다)"| n16
  n13 -->|"1. (무기를 든다)"| n15
  n13 -->|"2. 감사관한테 뭐라고 할 거예요?"| n14
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nl_belic.json:10` · 화자 채권관 벨리크

> 뿔 달린 거구가 작은 안경을 고쳐 쓰고 일어나 정중히 허리를 굽힙니다. 「어서 오십시오. 이름 대부계입니다. 번호표는 뽑으셨습니까? [tired]…뽑지 않으셔도 됩니다. 다음 번호가 사백열둘인데, 부를 일이 없군요.[/tired]」

도착 효과: 깃발 켬: [`nl_belic_met`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이름을 왜 받아요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 왜 부를 일이 없죠? | — | → [due](#node-due) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 나도 빌릴 수 있어요? | — | → [loan](#node-loan) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node why

`data/dialogues/nl_belic.json:11` · 화자 채권관 벨리크

> 「영혼은 요즘 [slow]거래가 없습니다.[/slow] 아무도 죽지를 않으니까요. 본사에서는 '유연하게 대처하라'고만 합니다.」 악마가 한숨을 쉽니다. 유황 냄새가 조금 납니다. 「이름은 가볍고, 쌓아 두기 좋고, [b]다들 거저인 줄 압니다.[/b]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 기한이 언제인데요? | — | → [due](#node-due) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 사람들을 속였잖아요. | — | → [trick](#node-trick) | 구현 완료 — 엔진 실행 | `11` |

### node due

`data/dialogues/nl_belic.json:12` · 화자 채권관 벨리크

> 「'다음 해가 뜰 때'입니다.」 악마가 창도 없는 벽을 봅니다. 「열다섯 해입니다. 만기가 한 건도 오지 않았습니다. [tired]저는 삼천 건의 서류를 들고 내일을 기다립니다.[/tired] 해를 풀려는 분들이 있다더군요. [grin]진심으로 응원합니다.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 해가 뜨면, 그 이름들은…? | — | → [then](#node-then) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 사람들을 속였잖아요. | — | → [trick](#node-trick) | 구현 완료 — 엔진 실행 | `12` |

### node then

`data/dialogues/nl_belic.json:13` · 화자 채권관 벨리크

> 「전부 제 것이 됩니다. [slow]삼천 명이 한날한시에요.[/slow]」 벨리크가 안경을 닦습니다. 「아침 햇살을 받으며 눈을 뜨는데, 옆에 있는 사람을 뭐라고 불러야 할지 모르는 거지요. 울지는 않을 겁니다. [drop]뭘 잃었는지 모르니까요.[/drop]」

도착 효과: 깃발 켬: [`nl_belic_plan`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_plan)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그렇게는 안 돼요. | — | → [stop](#node-stop) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | 이름의 책은 열다섯 해 전에 끝났어요. 이 약정은 전부 무효예요. | `nl_clause` 그리고 `read_book_of_names` | → [void](#node-void) | 구현 완료 — 엔진 실행 | `13` |

### node trick

`data/dialogues/nl_belic.json:14` · 화자 채권관 벨리크

> 「속이다니요. [b]약정서에 다 있습니다.[/b]」 악마가 상처받은 얼굴로 서류를 가리킵니다. 「글씨가 작은 것은 종이를 아끼려고 그런 겁니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (약정서를 살펴보겠다고 한다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 기한이 언제인데요? | — | → [due](#node-due) | 구현 완료 — 엔진 실행 | `14` |

### node stop

`data/dialogues/nl_belic.json:15` · 화자 채권관 벨리크

> 「그러시겠지요.」 악마가 서랍을 닫습니다. 「하지만 저는 세 들어 있는 몸이고, 월세도 밀리지 않았고, [b]조용히 합니다.[/b] 무슨 수로 막으시겠습니까?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이름의 책은 열다섯 해 전에 끝났어요. 이 약정은 전부 무효예요. | `nl_clause` 그리고 `read_book_of_names` | → [void](#node-void) | 구현 완료 — 엔진 실행 | `15` |
| 2 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `15` |
| 3 | 방법을 찾아보죠. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `15` |

### node void

`data/dialogues/nl_belic.json:16` · 화자 채권관 벨리크

> 벨리크가 안경을 벗습니다. 이마에 땀이 맺혀 있습니다. 「…'왕의 이름책에 오를 수 있는 이름.' 책이 끝났으면, 오를 수 있는 이름도….」 그가 목소리를 낮춥니다. 「[whisper]옆방 감사관께는 말씀드리지 않으셨지요? 금화 천 닢. 못 들은 걸로 해 주십시오.[/whisper]」

도착 효과: 깃발 켬: [`nl_belic_scared`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_scared)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돈을 받는다) | — | → [bribe](#node-bribe) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 좋은 생각이네요. 감사관한테 가 볼게요. | — | → [auditor](#node-auditor) | 구현 완료 — 엔진 실행 | `16` |
| 3 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `16` |

### node bribe

`data/dialogues/nl_belic.json:17` · 화자 채권관 벨리크 · **대화 끝**

> 「현명하십니다.」 자루는 묵직합니다. 벨리크가 손수 문까지 배웅합니다. 기다리는 방에서 누군가 번호표를 만지작거리는 소리가 들립니다.

도착 효과: 금화 +1000 / 깃발 켬: [`nl_bribed`](../10_World_State_and_Flags/flags_klmn.md#nl_bribed)

### node auditor

`data/dialogues/nl_belic.json:18` · 화자 채권관 벨리크 · **대화 끝**

> 「잠깐, 잠깐만요. [shake]잠깐만요![/shake]」 등 뒤에서 의자가 넘어집니다.

### node loan

`data/dialogues/nl_belic.json:19` · 화자 채권관 벨리크

> 「물론입니다.」 악마의 얼굴이 [grin]환해집니다.[/grin] 「이름 하나에 금화 오백 닢. 이자 없음. 만기는 다음 해가 뜰 때. 만기에 원금을 갚으시면 이름은 돌려 드립니다. 여기, 그리고 여기에 서명하십시오.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (서명한다) | 꺼짐(`nl_signed`) | → [sign](#node-sign) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (작은 글씨를 읽어 보겠다고 한다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `19` |

### node sign

`data/dialogues/nl_belic.json:20` · 화자 채권관 벨리크 · **대화 끝**

> 펜이 종이를 긁는데, 글씨가 써지자마자 사라집니다. 돈은 진짜입니다. 동료가 당신을 부르려다 [drop]한 박자 멈춥니다.[/drop] 아주 잠깐이었습니다. 「…저기.」

도착 효과: 금화 +500 / 깃발 켬: [`nl_signed`](../10_World_State_and_Flags/flags_klmn.md#nl_signed)

### node again

`data/dialogues/nl_belic.json:21` · 화자 채권관 벨리크

> 「다시 오셨군요. [tired]오늘도 어제입니다.[/tired]」 벨리크가 도장에 묻은 먼지를 불어 냅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 해가 뜨면 그 이름들은 어떻게 되죠? | — | → [then](#node-then) | 구현 완료 — 엔진 실행 | `21` |
| 2 | 이름의 책은 열다섯 해 전에 끝났어요. 이 약정은 전부 무효예요. | `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_belic_scared`) | → [void](#node-void) | 구현 완료 — 엔진 실행 | `21` |
| 3 | 나도 빌릴 수 있어요? | 꺼짐(`nl_signed`) | → [loan](#node-loan) | 구현 완료 — 엔진 실행 | `21` |
| 4 | 빌린 돈을 갚을게요. | `nl_signed` 그리고 꺼짐(`nl_repaid`)<br>금화 500 필요 | → [repay](#node-repay)<br>금화 -500 | 구현 완료 — 엔진 실행 | `21` |
| 5 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `21` |
| 6 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `21` |

### node repay

`data/dialogues/nl_belic.json:22` · 화자 채권관 벨리크 · **대화 끝**

> 「…만기 전에요?」 벨리크는 정말로 [surprise]놀란[/surprise] 듯합니다. 「그런 분은 처음입니다.」 종이 위에 당신의 이름이 천천히 돌아옵니다. 누군가 뒤에서 그 이름을 [smile]부릅니다.[/smile]

도착 효과: 깃발 켬: [`nl_repaid`](../10_World_State_and_Flags/flags_klmn.md#nl_repaid) / {"type": "favor", "who": "iren", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 2}"} / {"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"}

### node robbed

`data/dialogues/nl_belic.json:23` · 화자 채권관 벨리크

> 벨리크가 빈 병 하나를 거꾸로 들고 있습니다. 탁, 탁. 아무것도 나오지 않습니다. 「삼천 건입니다.」 목소리가 아주 정중합니다. 「삼천 건. [stern]전액, 일시불로 청구하겠습니다.[/stern]」

도착 효과: 깃발 켬: [`nl_belic_met`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `23` |
| 2 | 감사관한테 뭐라고 할 거예요? | — | → [flee](#node-flee) | 구현 완료 — 엔진 실행 | `23` |

### node flee

`data/dialogues/nl_belic.json:24` · 화자 채권관 벨리크 · **대화 끝**

> 벨리크가 옆방의 문을 봅니다. 문틈에서 서리가 새어 나옵니다. 그가 안경을 챙기고, 도장을 챙기고, 화분을 챙깁니다. 「…저는 [whisper]휴가 중이었던 걸로[/whisper] 하겠습니다.」 유황 냄새만 남습니다.

도착 효과: 깃발 켬: [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) / 경험치 +200(맵별 배율 적용)

### node war

`data/dialogues/nl_belic.json:25` · 화자 채권관 벨리크 · **대화 끝**

> 「서면으로 해 주시면 좋았을 텐데요.」 벨리크가 안경을 접어 안주머니에 넣습니다.

도착 효과: **전투 시작/적대**: 채권관 벨리크와 그 세력

### node leave

`data/dialogues/nl_belic.json:26` · 화자 채권관 벨리크 · **대화 끝**

> 「번호표는 [slow]꼭[/slow] 뽑아 가십시오.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bribe](#node-bribe) | again「이름의 책은 열다섯 해 전에 끝났어요. 이 약정…」 → void「(돈을 받는다)」 | 금화 +1000<br>깃발 켬: [`nl_bribed`](../10_World_State_and_Flags/flags_klmn.md#nl_bribed) |
| [auditor](#node-auditor) | again「이름의 책은 열다섯 해 전에 끝났어요. 이 약정…」 → void「좋은 생각이네요. 감사관한테 가 볼게요.」 | 변화 없음 |
| [sign](#node-sign) | again「나도 빌릴 수 있어요?」 → loan「(서명한다)」 | 금화 +500<br>깃발 켬: [`nl_signed`](../10_World_State_and_Flags/flags_klmn.md#nl_signed) |
| [repay](#node-repay) | again「빌린 돈을 갚을게요.」 | 깃발 켬: [`nl_repaid`](../10_World_State_and_Flags/flags_klmn.md#nl_repaid)<br>{"type": "favor", "who": "iren", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 2}"}<br>{"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"} |
| [flee](#node-flee) | robbed「감사관한테 뭐라고 할 거예요?」 | 깃발 켬: [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted)<br>경험치 +200(맵별 배율 적용) |
| [war](#node-war) ⚔ | robbed「(무기를 든다)」 | **전투 시작/적대**: 채권관 벨리크와 그 세력 |
| [leave](#node-leave) | again「(물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nl_belic_met`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_met) | 퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 시작<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 belic<br>에필로그 `byroads/nl_foreclosed` — 에필로그 장면 |
| [`nl_belic_plan`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_plan) | ⚠ 쓰는 곳 없음 |
| [`nl_belic_scared`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_scared) | 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건 |
| [`nl_bribed`](../10_World_State_and_Flags/flags_klmn.md#nl_bribed) | 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 bribed (완료) |
| [`nl_signed`](../10_World_State_and_Flags/flags_klmn.md#nl_signed) | 이 대화 안에서만 쓰임 |
| [`nl_repaid`](../10_World_State_and_Flags/flags_klmn.md#nl_repaid) | 이 대화 안에서만 쓰임 |
| [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) | 대화 [nl_golem](../04_Dialogue_Database/nl_golem.md) — 시작 노드 갈림(after)<br>대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 gone<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_evicted (완료)<br>퀘스트 [이름 대부계](../05_Quest_Database/sq_name_loans.md) — 퀘스트 단계 free_stolen (완료)(꺼져 있어야 함)<br>에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함) |
