# night_anchor — 모닥불

| 항목 | 내용 |
|---|---|
| 화자 | 모닥불 / Campfire |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 17(조건 8, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 0/10 방문 |
| 원본 | `data/dialogues/night_anchor.json` |
| 기획 메모(원본 note_ko) | 사건 뒤의 밤 — 동료마다 보통·연인·틀어짐 세 벌(says). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 12 | `first_anchor_cut` 그리고 꺼짐(`act3_started`) 그리고 꺼짐(`night_anchor`) 그리고 ([here: torvan] 또는 [here: tis] 또는 [here: isern] 또는 [here: bruna] 또는 [here: leonic] 또는 [here: iren] 또는 [here: sayra] 또는 [here: orso]) | `data/dialogues/night_anchor.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/night_anchor.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>닻 하나가 끊겼습니다. 야영지로 돌아오는…"]
  n1["torvan<br/>토르방이 땅에 칼끝으로 금을 그어 놓았습…<br/>⚑night_anchor_torvan"]
  n2["tis<br/>티스: 「닻이 끊기니까, 망자들 목소리가…<br/>⚑night_anchor_tis"]
  n3["isern<br/>이세른: 「계산대로라면 그림자는 두 치를…<br/>⚑night_anchor_isern"]
  n4["bruna<br/>브루나가 허리의 종을 귀에 대고 있습니다…<br/>⚑night_anchor_bruna"]
  n5["leonic<br/>레오닉: 「제 그림자가 오늘은 저보다 먼…<br/>⚑night_anchor_leonic"]
  n6["iren<br/>이렌이 가슴을 누르고 있습니다. 이렌: …<br/>⚑night_anchor_iren"]
  n7["sayra<br/>사이라: 「활을 쏘면, 그림자 보고 바람…<br/>⚑night_anchor_sayra"]
  n8["orso<br/>오르소가 류트의 셋째 줄을 튕기고 귀를 …<br/>⚑night_anchor_orso"]
  n9(["sleep<br/>눈을 감기 전에 당신은 그림자의 끝을 한…<br/>⚑night_anchor"])
  class n9 fin
  n0 -->|"🔒1. (토르방 곁에 앉는다)"| n1
  n0 -->|"🔒2. (티스 곁에 앉는다)"| n2
  n0 -->|"🔒3. (이세른 곁에 앉는다)"| n3
  n0 -->|"🔒4. (브루나 곁에 앉는다)"| n4
  n0 -->|"🔒5. (레오닉 곁에 앉는다)"| n5
  n0 -->|"🔒6. (이렌 곁에 앉는다)"| n6
  n0 -->|"🔒7. (사이라 곁에 앉는다)"| n7
  n0 -->|"🔒8. (오르소 곁에 앉는다)"| n8
  n0 -->|"9. (자리에 눕는다)"| n9
  n1 -->|"1. …"| n0
  n2 -->|"1. …"| n0
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  n5 -->|"1. …"| n0
  n6 -->|"1. …"| n0
  n7 -->|"1. …"| n0
  n8 -->|"1. …"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/night_anchor.json:10` · 화자 모닥불

> 닻 하나가 끊겼습니다. 야영지로 돌아오는 길에 다들 자꾸 발밑을 봅니다. 그림자가 손가락 한 마디만큼 옆으로 가 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방 곁에 앉는다) | [here: torvan] 그리고 꺼짐(`night_anchor_torvan`) | → [torvan](#node-torvan) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (티스 곁에 앉는다) | [here: tis] 그리고 꺼짐(`night_anchor_tis`) | → [tis](#node-tis) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (이세른 곁에 앉는다) | [here: isern] 그리고 꺼짐(`night_anchor_isern`) | → [isern](#node-isern) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (브루나 곁에 앉는다) | [here: bruna] 그리고 꺼짐(`night_anchor_bruna`) | → [bruna](#node-bruna) | 구현 완료 — 엔진 실행 | `10` |
| 5 | (레오닉 곁에 앉는다) | [here: leonic] 그리고 꺼짐(`night_anchor_leonic`) | → [leonic](#node-leonic) | 구현 완료 — 엔진 실행 | `10` |
| 6 | (이렌 곁에 앉는다) | [here: iren] 그리고 꺼짐(`night_anchor_iren`) | → [iren](#node-iren) | 구현 완료 — 엔진 실행 | `10` |
| 7 | (사이라 곁에 앉는다) | [here: sayra] 그리고 꺼짐(`night_anchor_sayra`) | → [sayra](#node-sayra) | 구현 완료 — 엔진 실행 | `10` |
| 8 | (오르소 곁에 앉는다) | [here: orso] 그리고 꺼짐(`night_anchor_orso`) | → [orso](#node-orso) | 구현 완료 — 엔진 실행 | `10` |
| 9 | (자리에 눕는다) | — | → [sleep](#node-sleep) | 구현 완료 — 엔진 실행 | `10` |

### node torvan

`data/dialogues/night_anchor.json:11` · 화자 모닥불

> 토르방이 땅에 칼끝으로 금을 그어 놓았습니다. 그림자가 있던 자리와 지금 자리입니다. 토르방: 「[slow]이만큼.[/slow] 열다섯 해에 이만큼이다.」 그의 목소리가 조금 잠겨 있습니다. 「됐다. 가긴 간다는 거다.」

조건부 대사 — [love: torvan]일 때 위 글 대신:

> 토르방이 두 금 사이에 당신의 손을 놓고 제 손을 포갭니다. 토르방: 「딱 손 하나 들어간다.」 그리고 한참 만에 덧붙입니다. 「[smile]…둘이군.[/smile]」

조건부 대사 — 꺼짐([favor: torvan_0])일 때 위 글 대신:

> 토르방: 「잘 끊었다. 그건 인정한다.」 그것만 인정한다는 말 같습니다.

도착 효과: 깃발 켬: [`night_anchor_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_torvan) / {"type": "favor", "who": "torvan", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `11` |

### node tis

`data/dialogues/night_anchor.json:12` · 화자 모닥불

> 티스: 「닻이 끊기니까, 망자들 목소리가 한꺼번에 [wave]'아'[/wave] 하더라. 놀란 것처럼. 아니면… 하품?」 그가 직접 하품을 합니다. 「열다섯 해면 나도 하품하겠다.」

조건부 대사 — [love: tis]일 때 위 글 대신:

> 티스가 당신의 뺨에 입술을 댔다가 뗍니다. 티스: 「그림자가 움직인 기념. [grin]다음 닻 끊으면 하나 더.[/grin]」 갑자기 의욕이 솟는군요.

조건부 대사 — 꺼짐([favor: tis_0])일 때 위 글 대신:

> 티스: 「축하해, 영웅님.」 박수는 세 번입니다. 정확히 세 번, 그리고 돌아눕습니다.

도착 효과: 깃발 켬: [`night_anchor_tis`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_tis) / {"type": "favor", "who": "tis", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `12` |

### node isern

`data/dialogues/night_anchor.json:13` · 화자 모닥불

> 이세른: 「계산대로라면 그림자는 두 치를 움직여야 했어요. 실제로는 한 치 반이에요. 누군가 [slow]아직 붙들고 있다[/slow]는 뜻이에요.」 그가 틀린 숫자에 동그라미를 치다가 연필심을 부러뜨립니다.

조건부 대사 — [love: isern]일 때 위 글 대신:

> 이세른이 수첩을 내밀어 보여 줍니다. 오늘 날짜 밑에 두 줄이 있습니다. '해가 움직임.' 그리고 '그 사람이 웃음.' 둘째 줄에 [gold]밑줄[/gold]이 있군요.

조건부 대사 — 꺼짐([favor: isern_0])일 때 위 글 대신:

> 이세른: 「결과는 맞았어요. 과정은… 나중에 따로 이야기하지요.」 나중이 언제인지는 말하지 않습니다.

도착 효과: 깃발 켬: [`night_anchor_isern`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_isern) / {"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node bruna

`data/dialogues/night_anchor.json:14` · 화자 모닥불

> 브루나가 허리의 종을 귀에 대고 있습니다. 브루나: 「울 뻔했어요. 얘가. 닻 끊길 때 손바닥에서 부르르 하더라고. 15년을 놀았으면서 [smile]일하기 싫은 게 아니었나 봐.[/smile]」

조건부 대사 — [love: bruna]일 때 위 글 대신:

> 브루나가 종을 당신의 가슴에 댑니다. 심장 소리에 맞춰 종이 아주 조금 떨립니다. 브루나: 「[whisper]봐요. 얘도 당신 좋아한다니까.[/whisper]」

조건부 대사 — 꺼짐([favor: bruna_0])일 때 위 글 대신:

> 브루나: 「좋은 일 한 거예요. 알죠? 좋은 일은 좋은 일이니까.」 스스로를 타이르는 말처럼 들립니다.

도착 효과: 깃발 켬: [`night_anchor_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_bruna) / {"type": "favor", "who": "bruna", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `14` |

### node leonic

`data/dialogues/night_anchor.json:15` · 화자 모닥불

> 레오닉: 「제 그림자가 오늘은 저보다 먼저 놀랐습니다. 움찔하더군요.」 그가 모자챙을 들어 올려 해를 봅니다. 「누군가의 계약이 하나 깨진 겁니다. [slow]깨지는 소리가, 나쁘지 않았습니다.[/slow]」

조건부 대사 — [love: leonic]일 때 위 글 대신:

> 레오닉이 손을 내밉니다. 춤을 청하는 자세입니다. 음악은 없습니다. 레오닉: 「그림자가 움직인 날이니까요. [smile]제 것도 발을 맞춰 보고 싶다고 합니다.[/smile]」 그림자 둘이 반 박자씩 어긋나며 돕니다.

조건부 대사 — 꺼짐([favor: leonic_0])일 때 위 글 대신:

> 레오닉: 「공로는 정확히 나누겠습니다. 저는 제 몫만 받겠습니다.」 그 몫이 아주 작다고 여기는 얼굴입니다.

도착 효과: 깃발 켬: [`night_anchor_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_leonic) / {"type": "favor", "who": "leonic", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `15` |

### node iren

`data/dialogues/night_anchor.json:16` · 화자 모닥불

> 이렌이 가슴을 누르고 있습니다. 이렌: 「괜찮아요. 해가 움직이니까 제 병도 조금 움직였나 봐요.」 그가 애써 웃습니다. 「[slow]시간이 간다는 게, 이런 거였네요.[/slow]」

조건부 대사 — [love: iren]일 때 위 글 대신:

> 이렌: 「하루만큼 늙었어요, 오늘.」 그가 당신의 손을 가슴 위에 올려놓습니다. 「[smile]당신이랑 같이 늙은 거예요. 그건 좀 자랑하고 싶어요.[/smile]」

조건부 대사 — 꺼짐([favor: iren_0])일 때 위 글 대신:

> 이렌: 「축하드려요. 저는 조금 일찍 누울게요.」 그가 기침을 참는 것이 보입니다. 도와 달라고는 하지 않습니다.

도착 효과: 깃발 켬: [`night_anchor_iren`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_iren) / {"type": "favor", "who": "iren", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `16` |

### node sayra

`data/dialogues/night_anchor.json:17` · 화자 모닥불

> 사이라: 「활을 쏘면, 그림자 보고 바람을 읽거든. 여기선 늘 똑같았는데. 오늘은… 다시 재야 했어.」 그가 살짝 웃습니다. 「[smile]귀찮더라. 좋았어.[/smile]」

조건부 대사 — [love: sayra]일 때 위 글 대신:

> 사이라가 장갑을 벗고 당신의 손등에 있는 반쪽 해에 제 것을 맞대어 봅니다. 두 개의 반원이 만납니다. 사이라: 「…모양은, 맞네.」 그는 한참 손을 떼지 않습니다.

조건부 대사 — 꺼짐([favor: sayra_0])일 때 위 글 대신:

> 사이라: 「나머지도 끊을 거지. 그럼 됐어.」 화살통을 챙기는 손이 빠릅니다. 이야기는 그것으로 끝입니다.

도착 효과: 깃발 켬: [`night_anchor_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_sayra) / {"type": "favor", "who": "sayra", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `17` |

### node orso

`data/dialogues/night_anchor.json:18` · 화자 모닥불

> 오르소가 류트의 셋째 줄을 튕기고 귀를 기울입니다. 오르소: 「이상해. 반음이 아니라 [slow]반의반음[/slow]이야. 세상이 줄을 조금 감은 거 같아.」 농담인지 아닌지 본인도 모르는 얼굴입니다.

조건부 대사 — [love: orso]일 때 위 글 대신:

> 오르소: 「새 노래 제목 정했어. '손가락 한 마디'. 해가 움직인 거리이면서…」 그가 당신과 자기 사이의 거리를 잽니다. 「[grin]지금 이 거리.[/grin]」 곧 그 거리도 없어집니다.

조건부 대사 — 꺼짐([favor: orso_0])일 때 위 글 대신:

> 오르소: 「[grin]영웅담 한 곡 써 줄까? 이름은 비워 둘게. 누가 살지 모르니까.[/grin]」

도착 효과: 깃발 켬: [`night_anchor_orso`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_orso) / {"type": "favor", "who": "orso", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `18` |

### node sleep

`data/dialogues/night_anchor.json:19` · 화자 모닥불 · **대화 끝**

> 눈을 감기 전에 당신은 그림자의 끝을 한 번 더 봅니다. 움직였습니다. 정말로 움직였습니다.

도착 효과: 깃발 켬: [`night_anchor`](../10_World_State_and_Flags/flags_klmn.md#night_anchor)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [sleep](#node-sleep) | greet「(자리에 눕는다)」 | 깃발 켬: [`night_anchor`](../10_World_State_and_Flags/flags_klmn.md#night_anchor) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`night_anchor_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_torvan) | 이 대화 안에서만 쓰임 |
| [`night_anchor_tis`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_tis) | 이 대화 안에서만 쓰임 |
| [`night_anchor_isern`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_isern) | 이 대화 안에서만 쓰임 |
| [`night_anchor_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_bruna) | 이 대화 안에서만 쓰임 |
| [`night_anchor_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_leonic) | 이 대화 안에서만 쓰임 |
| [`night_anchor_iren`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_iren) | 이 대화 안에서만 쓰임 |
| [`night_anchor_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_sayra) | 이 대화 안에서만 쓰임 |
| [`night_anchor_orso`](../10_World_State_and_Flags/flags_klmn.md#night_anchor_orso) | 이 대화 안에서만 쓰임 |
| [`night_anchor`](../10_World_State_and_Flags/flags_klmn.md#night_anchor) | 이 대화 안에서만 쓰임 |
