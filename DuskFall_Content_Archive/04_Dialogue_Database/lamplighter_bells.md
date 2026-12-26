# lamplighter_bells — 점등인

| 항목 | 내용 |
|---|---|
| 화자 | 점등인 / The Lamplighter |
| 인물 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 15 · 선택지 26(조건 5, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 26/26 실행, 줄거리 시뮬레이션이 노드 9/15 방문 |
| 원본 | `data/dialogues/lamplighter_bells.json` |
| 기획 메모(원본 note_ko) | [2-19] 2막 끝 — 왕도 끝 언덕. 점등인 카일렌 모르. 일곱 번의 종(시한)·주인공 낙인의 심지(진실 11). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [호박 평원](../02_World_and_Maps/amber_fields.md) 구역 「점등인의 언덕」(`hill`) | 조건 없음(항상) | `data/dialogues/lamplighter_bells.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lamplighter_bells.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>칼레단 성벽이 보이는 언덕입니다. 줄지어…<br/>⚑knows_seven_bells"]
  n1["bells<br/>「닻이 하나 버티지 못할 때마다 한 번입…"]
  n2["failing<br/>「열다섯 해입니다. 사람이 그렇게 오래 …"]
  n3["who<br/>「궁정 점등관이었습니다. 해 질 녘마다 …"]
  n4["leonic<br/>당신들에게는 깍듯하던 점등인이 레오닉에게…"]
  n5["wick<br/>「심지입니다. 끊어진 셋째 닻에서 곧장 …<br/>⚑knows_wick"]
  n6(["leave<br/>「칼레단에서 뵙겠습니다.」 점등인이 길을…<br/>⚑knows_wick"])
  class n6 fin
  n7["deal<br/>점등인이 등을 들어 당신의 얼굴을 비춥니…"]
  n8["cleanse_ally<br/>당신은 일행 중 한 사람을 가리킵니다. …"]
  n9["cleanse_self<br/>등불이 당신의 두 눈에 비치다가, 한쪽에…"]
  n10["debt<br/>등불에서 작은 빛 하나가 나와 원래 주인…<br/>⚑leonic_debt_taken"]
  n11["name<br/>「한 분, 한 번입니다. 대신 왕의 책에…"]
  n12["name_yes<br/>등불이 한 번 어두워졌다가 밝아지고, 쓰…<br/>⚑name_erased"]
  n13["name_no<br/>점등인이 고개를 끄덕입니다. 「…예. 열…"]
  n14["how<br/>「칼레단 탑 앞에 꺼진 등이 일곱 있습니…"]
  n0 -->|"1. 몇 번 울렸는데요, 저 종?"| n1
  n0 -->|"2. 닻이 저절로도 무너져요? 우리가 …"| n2
  n0 -->|"3. 우릴 기다렸다는 당신은 누구예요?"| n3
  n0 -->|"🔒4.  레오닉  (모자를 쥔 레오닉 곁…"| n4
  n0 -->|"5. 내 손의 이 점, 뭔지 알아요?"| n5
  n0 -->|"6. 등지기는 거래를 한다던데요. 값부…"| n7
  n0 -->|"7. 할 말 다 했으면 비켜 줘요. 칼…"| n6
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  n5 -->|"1. (다른 걸 묻는다)"| n0
  n7 -->|"🔒1. 손등에 든 저녁을 빼 주세요. 값…"| n8
  n7 -->|"🔒2. 손등에 든 저녁을 빼 주세요. 눈…"| n9
  n7 -->|"🔒3.  레오닉  레오닉이 진 빚은 내가…"| n10
  n7 -->|"🔒4. 이름의 책을 읽었어요. 우리 쪽에…"| n11
  n7 -->|"5. 준 눈은 어떻게 돌려받아요?"| n14
  n7 -->|"6. 값만 들었어요. 거래는 안 해요."| n0
  n8 -->|"1. (가리키던 손을 내린다)"| n0
  n9 -->|"1. (한쪽이 어두운 채로 눈을 깜박여…"| n0
  n10 -->|"1. 모자는 이제 안 써도 돼요, 레오…"| n0
  n11 -->|"1. 지워요. 대신 그 사람을 돌려줘요…"| n12
  n11 -->|"2. 잊히는 사람은 대답도 못 하잖아요…"| n13
  n12 -->|"1. (잠깐, 입안에서 맴돌던 이름을 …"| n0
  n13 -->|"1. 하나도 안 웃겨요."| n0
  n14 -->|"1. 서른부터 서른여섯. 외워 둘게요."| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lamplighter_bells.json:17` · 화자 점등인

> 칼레단 성벽이 보이는 언덕입니다. 줄지어 선 꺼진 가로등 끝에서 등 하나가 켜지더니, 그 아래에 그림자처럼 길쭉한 남자가 서 있는 것이 보입니다. 멀리서 종이 울리자 당신이 디딘 땅이 흔들립니다. 「기다렸습니다, 반쪽 해의 손님들. 들으셨습니까. 해시계탑의 종입니다. 닻 하나가 버티지 못할 때마다 울고, 일곱 번 울리면 해가 집니다.」

도착 효과: 깃발 켬: [`knows_seven_bells`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_bells)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 몇 번 울렸는데요, 저 종? | — | → [bells](#node-bells) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |
| 2 | 닻이 저절로도 무너져요? 우리가 안 끊어도? | — | → [failing](#node-failing) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |
| 3 | 우릴 기다렸다는 당신은 누구예요? | — | → [who](#node-who) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |
| 4 | [레오닉] (모자를 쥔 레오닉 곁에 선다) | [동행: leonic] | → [leonic](#node-leonic) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `17` |
| 5 | 내 손의 이 점, 뭔지 알아요? | — | → [wick](#node-wick) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |
| 6 | 등지기는 거래를 한다던데요. 값부터 들어 볼게요. | — | → [deal](#node-deal) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |
| 7 | 할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |

### node bells

`data/dialogues/lamplighter_bells.json:18` · 화자 점등인

> 「닻이 하나 버티지 못할 때마다 한 번입니다. 일곱 번째에 마지막 해넘이가 오고, 왕께서 그때 해를 잡으십니다. 몇 번 울렸는지는 손님께서 직접 세어 보시지요. 손님들이 끊으신 것까지 넣어서요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `25` |

### node failing

`data/dialogues/lamplighter_bells.json:34` · 화자 점등인

> 「열다섯 해입니다. 사람이 그렇게 오래 해를 붙들지는 못합니다. 끊지 않으셔도 무너지고, 끊으시면 빨리 무너집니다. 심지가 타는 것과 같습니다. 어느 쪽이든 종은 웁니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `41` |

### node who

`data/dialogues/lamplighter_bells.json:50` · 화자 점등인

> 「궁정 점등관이었습니다. 해 질 녘마다 궁의 등을 켰지요. 이제는 해가 지지 않으니 사람을 켭니다. 거두어서, 저녁 안에.」 바람도 없는데 등불이 흔들립니다. 「칼레단 해시계탑 문 앞에서 다시 뵙겠습니다. 그 문을 제가 지킵니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `57` |

### node leonic

`data/dialogues/lamplighter_bells.json:66` · 화자 점등인

> 당신들에게는 깍듯하던 점등인이 레오닉에게는 고개를 숙이지 않습니다. 「[stern]오래간만이구나, 내 눈. 값은 치렀느냐.[/stern]」 레오닉은 입을 열었다가 도로 다뭅니다. 그 대신 발밑의 그림자가 고개를 숙입니다.

조건부 대사 — (`leonic_pact_broken` 또는 `leonic_lamp_out`)일 때 위 글 대신:

> 당신들에게는 깍듯하던 점등인이 레오닉에게는 고개를 숙이지 않습니다. 「[stern]오래간만이구나, 내 눈. 값은 치렀느냐.[/stern]」 레오닉은 대답하지 않습니다. 이번에는 레오닉의 그림자도 움직이지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `73` |

### node wick

`data/dialogues/lamplighter_bells.json:82` · 화자 점등인

> 「심지입니다. 끊어진 셋째 닻에서 곧장 튄, 해의 가운데지요. 다른 분들 손등의 것은 해 부스러기고, 손님 것은 해의 심입니다. 왕께서 해를 잡을 손이 하나 필요하시다면 그건 손님 손입니다. 꼭 왕의 손이 아니어도 좋다고 하셨으니까요. 기억해 두십시오.」

도착 효과: 깃발 켬: [`knows_wick`](../10_World_State_and_Flags/flags_klmn.md#knows_wick)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `95` |

### node leave

`data/dialogues/lamplighter_bells.json:104` · 화자 점등인 · **대화 끝**

> 「칼레단에서 뵙겠습니다.」 점등인이 길을 비켜 주다가 멈춥니다. 「…손등의 그 점 말씀입니다만. 다른 분들 것은 해 부스러기고, 손님 것은 해의 심지입니다. 왕께서 손님을 기다리시는 까닭이지요. 등을 켜 두겠습니다.」

도착 효과: 깃발 켬: [`knows_wick`](../10_World_State_and_Flags/flags_klmn.md#knows_wick)

### node deal

`data/dialogues/lamplighter_bells.json:118` · 화자 점등인

> 점등인이 등을 들어 당신의 얼굴을 비춥니다. 「합니다. 왕께서는 공짜라고 하시지만, 저는 값부터 말씀드립니다. 궁정에서 그렇게 배웠습니다. 값은 눈입니다. 내주신 분은 어둠을 보지 못합니다. 돌려받는 길은 하나 있고, 물으시면 알려 드립니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손등에 든 저녁을 빼 주세요. 값은… 우리 중 다른 사람 눈으로요. | `brand_used` 그리고 꺼짐(`eye_lent`) | → [cleanse_ally](#node-cleanse_ally) | 구현 완료 — 엔진 실행 | `118` |
| 2 | 손등에 든 저녁을 빼 주세요. 눈은 내 걸로 가져가요. | `brand_used` 그리고 꺼짐(`eye_lent`) | → [cleanse_self](#node-cleanse_self) | 구현 완료 — 엔진 실행 | `118` |
| 3 | [레오닉] 레오닉이 진 빚은 내가 질게요. 그 사람 눈은 돌려줘요. | `leonic_paid_with_ally` 그리고 `eye_lent` 그리고 꺼짐(`leonic_debt_taken`) | → [debt](#node-debt) | 구현 완료 — 엔진 실행 | `118` |
| 4 | 이름의 책을 읽었어요. 우리 쪽에서 죽은 사람도 되돌릴 수 있어요? | `read_book_of_names` 그리고 꺼짐(`name_erased`) | → [name](#node-name) | 구현 완료 — 엔진 실행 | `118` |
| 5 | 준 눈은 어떻게 돌려받아요? | — | → [how](#node-how) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `118` |
| 6 | 값만 들었어요. 거래는 안 해요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `118` |

### node cleanse_ally

`data/dialogues/lamplighter_bells.json:119` · 화자 점등인

> 당신은 일행 중 한 사람을 가리킵니다. 등불이 그쪽으로 기울었다가 바로 섭니다. 그 사람은 한쪽 눈을 천천히 깜박이다가, 당신의 손가락이 자기를 가리키고 있는 것을 봅니다. 「받았습니다. 손님 손은 이제 깨끗합니다. 손은요.」

도착 효과: 낙인 거래: `cleanse` / 낙인 거래: `lend_ally` / 동료 관계(본 일의 표식): 잔혹(`cruelty`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가리키던 손을 내린다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `119` |

### node cleanse_self

`data/dialogues/lamplighter_bells.json:120` · 화자 점등인

> 등불이 당신의 두 눈에 비치다가, 한쪽에서 꺼집니다. 아프지는 않습니다. 손등의 호박빛도 그만큼 옅어졌습니다. 「[smile]받았습니다. …자기 것을 내시는 분은 오랜만입니다.[/smile]」

도착 효과: 낙인 거래: `cleanse` / 낙인 거래: `lend_player` / 동료 관계(본 일의 표식): 희생(`sacrifice`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (한쪽이 어두운 채로 눈을 깜박여 본다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `120` |

### node debt

`data/dialogues/lamplighter_bells.json:121` · 화자 점등인

> 등불에서 작은 빛 하나가 나와 원래 주인에게 돌아갑니다. 다음은 당신이 내줄 차례입니다. 레오닉은 모자를 벗더니, 다시 쓰지 않고 손에 들고 있습니다. 점등인이 장부를 한 장 넘깁니다. 「…이름을 옮겨 적겠습니다. 레오닉 바르탄. 빚 없음.」

도착 효과: 낙인 거래: `return` / 낙인 거래: `lend_player` / 깃발 켬: [`leonic_debt_taken`](../10_World_State_and_Flags/flags_klmn.md#leonic_debt_taken) / 동료 관계(본 일의 표식): 희생(`sacrifice`) / 경험치 +200(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 모자는 이제 안 써도 돼요, 레오닉. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `121` |

### node name

`data/dialogues/lamplighter_bells.json:122` · 화자 점등인

> 「한 분, 한 번입니다. 대신 왕의 책에서 다른 이름 하나를 지웁니다. 누구 이름인지는 저도 손님도 모르게 됩니다. 그분을 아는 이가 세상에 하나도 남지 않습니다. 돌아가시는 것과는 다릅니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 지워요. 대신 그 사람을 돌려줘요. | — | → [name_yes](#node-name_yes) | 구현 완료 — 엔진 실행 | `122` |
| 2 | 잊히는 사람은 대답도 못 하잖아요. 안 해요. | — | → [name_no](#node-name_no) | 구현 완료 — 엔진 실행 | `122` |

### node name_yes

`data/dialogues/lamplighter_bells.json:123` · 화자 점등인

> 등불이 한 번 어두워졌다가 밝아지고, 쓰러졌던 사람이 숨을 들이쉽니다. 그 대신 당신은 무언가를 잊었습니다. 무엇을 잊었는지도 잊었습니다. 「받았습니다.」

도착 효과: 쓰러진 동료를 되살림(캠프지기) / 깃발 켬: [`name_erased`](../10_World_State_and_Flags/flags_klmn.md#name_erased)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (잠깐, 입안에서 맴돌던 이름을 찾아본다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `123` |

### node name_no

`data/dialogues/lamplighter_bells.json:124` · 화자 점등인

> 점등인이 고개를 끄덕입니다. 「…예. 열다섯 해 동안 그렇게 대답하신 분이 두 분입니다. 한 분은 성함을 잊었습니다.」 거기까지 말하고, 등불이 한 번 깜박입니다. 「[smile]농담입니다. 점등인도 농담을 합니다.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하나도 안 웃겨요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `124` |

### node how

`data/dialogues/lamplighter_bells.json:125` · 화자 점등인

> 「칼레단 탑 앞에 꺼진 등이 일곱 있습니다. 서른부터 서른여섯, 제가 마지막으로 켰던 것들입니다. 순서대로 켜시면 저는 제가 누구였는지 떠올릴 테고, 그 사람은 남의 눈을 들고 있을 사람이 아닙니다. …저를 끄셔도 돌아갑니다. 빠르기는 그쪽이 빠릅니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 서른부터 서른여섯. 외워 둘게요. | — | → [deal](#node-deal) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `125` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거…」 | 깃발 켬: [`knows_wick`](../10_World_State_and_Flags/flags_klmn.md#knows_wick) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`knows_seven_bells`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_bells) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 bells<br>퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 시작<br>퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 bells |
| [`knows_wick`](../10_World_State_and_Flags/flags_klmn.md#knows_wick) | 대화 [calledan_threshold/greet](../04_Dialogue_Database/calledan_threshold.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [calledan_threshold/greet](../04_Dialogue_Database/calledan_threshold.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 5 — 선택지 조건<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 wick<br>퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 wick |
| [`leonic_debt_taken`](../10_World_State_and_Flags/flags_klmn.md#leonic_debt_taken) | 이 대화 안에서만 쓰임 |
| [`name_erased`](../10_World_State_and_Flags/flags_klmn.md#name_erased) | 이 대화 안에서만 쓰임 |
