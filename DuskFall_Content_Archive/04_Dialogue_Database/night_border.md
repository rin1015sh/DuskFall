# night_border — 모닥불

| 항목 | 내용 |
|---|---|
| 화자 | 모닥불 / Campfire |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 17(조건 8, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 10/10 방문 |
| 원본 | `data/dialogues/night_border.json` |
| 기획 메모(원본 note_ko) | 사건 뒤의 밤 — 동료마다 보통·연인·틀어짐 세 벌(says). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 12 | `act2_started` 그리고 꺼짐(`act3_started`) 그리고 꺼짐(`night_border`) 그리고 ([here: torvan] 또는 [here: tis] 또는 [here: isern] 또는 [here: bruna] 또는 [here: leonic] 또는 [here: iren] 또는 [here: sayra] 또는 [here: orso]) | `data/dialogues/night_border.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/night_border.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>경계를 넘고 처음 맞는 밤입니다. 그런데…"]
  n1["torvan<br/>토르방이 해를 등지고 앉아 있습니다. 토…<br/>⚑night_border_torvan"]
  n2["tis<br/>티스가 제 그림자로 토끼를 만들고 있습니…<br/>⚑night_border_tis"]
  n3["isern<br/>이세른이 막대를 꽂아 놓고 그림자를 재고…<br/>⚑night_border_isern"]
  n4["bruna<br/>브루나가 신발을 벗었다 신었다 합니다. …<br/>⚑night_border_bruna"]
  n5["leonic<br/>레오닉: 「이곳에서는 모두의 그림자가 한…<br/>⚑night_border_leonic"]
  n6["iren<br/>이렌: 「돌아왔네요. 여기서는 숨쉬기가 …<br/>⚑night_border_iren"]
  n7["sayra<br/>사이라: 「보초 서기 좋네. 밤이 없으니…<br/>⚑night_border_sayra"]
  n8["orso<br/>오르소: 「경계 안 제일 큰 장점이 뭔 …<br/>⚑night_border_orso"]
  n9(["sleep<br/>당신은 팔로 눈을 가리고 눕습니다. 눈꺼…<br/>⚑night_border"])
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

`data/dialogues/night_border.json:10` · 화자 모닥불

> 경계를 넘고 처음 맞는 밤입니다. 그런데 밤이 오지 않습니다. 해는 서쪽 언덕에 걸린 채이고, 그림자는 모두 같은 쪽으로 길게 누워 있습니다. 다들 자는 시늉만 하고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방 곁에 앉는다) | [here: torvan] 그리고 꺼짐(`night_border_torvan`) | → [torvan](#node-torvan) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | (티스 곁에 앉는다) | [here: tis] 그리고 꺼짐(`night_border_tis`) | → [tis](#node-tis) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | (이세른 곁에 앉는다) | [here: isern] 그리고 꺼짐(`night_border_isern`) | → [isern](#node-isern) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | (브루나 곁에 앉는다) | [here: bruna] 그리고 꺼짐(`night_border_bruna`) | → [bruna](#node-bruna) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 5 | (레오닉 곁에 앉는다) | [here: leonic] 그리고 꺼짐(`night_border_leonic`) | → [leonic](#node-leonic) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 6 | (이렌 곁에 앉는다) | [here: iren] 그리고 꺼짐(`night_border_iren`) | → [iren](#node-iren) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |
| 7 | (사이라 곁에 앉는다) | [here: sayra] 그리고 꺼짐(`night_border_sayra`) | → [sayra](#node-sayra) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `10` |
| 8 | (오르소 곁에 앉는다) | [here: orso] 그리고 꺼짐(`night_border_orso`) | → [orso](#node-orso) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 9 | (자리에 눕는다) | — | → [sleep](#node-sleep) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node torvan

`data/dialogues/night_border.json:11` · 화자 모닥불

> 토르방이 해를 등지고 앉아 있습니다. 토르방: 「15년 동안 밖에서만 봤다. 안에서 보면 다를 줄 알았지.」 그가 침을 뱉습니다. 「똑같다. 그냥 해다.」

조건부 대사 — [love: torvan]일 때 위 글 대신:

> 토르방이 방패를 세워 당신 얼굴에 그늘을 만들어 줍니다. 토르방: 「자라. 해는 내가 막는다.」 팔이 저릴 텐데 아침까지 방패는 움직이지 않습니다.

조건부 대사 — 꺼짐([favor: torvan_0])일 때 위 글 대신:

> 토르방: 「여기서부터는 등 뒤를 믿을 수 있는 놈이 필요하다.」 그가 당신을 잠깐 봅니다. 「…찾는 중이다.」

도착 효과: 깃발 켬: [`night_border_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_border_torvan) / {"type": "favor", "who": "torvan", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node tis

`data/dialogues/night_border.json:12` · 화자 모닥불

> 티스가 제 그림자로 토끼를 만들고 있습니다. 티스: 「여기 완전 좋다. 조명이 안 꺼지잖아. [fade]조명이…[/fade]」 토끼 귀가 내려옵니다. 「[whisper]배우는 언제 쉬지?[/whisper]」

조건부 대사 — [love: tis]일 때 위 글 대신:

> 티스의 그림자 토끼 옆에 당신이 하나를 더 만듭니다. 귀가 짝짝이입니다. 티스: 「[smile]못생겼어. 얘랑 살래.[/smile]」 두 토끼는 언덕 끝까지 길게 늘어납니다.

조건부 대사 — 꺼짐([favor: tis_0])일 때 위 글 대신:

> 티스: 「네 그림자, 어디까지 가나 보고 있었어.」 그림자 끝이 야영지 밖에 있습니다. 「멀리도 간다. 너처럼.」

도착 효과: 깃발 켬: [`night_border_tis`](../10_World_State_and_Flags/flags_klmn.md#night_border_tis) / {"type": "favor", "who": "tis", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |

### node isern

`data/dialogues/night_border.json:13` · 화자 모닥불

> 이세른이 막대를 꽂아 놓고 그림자를 재고 있습니다. 이세른: 「한 시간 동안 머리카락 한 올만큼도 움직이지 않았어요. 아름다울 정도로 정확해요. [sad]누가 계산했는지, 솜씨가 좋네요.[/sad]」

조건부 대사 — [love: isern]일 때 위 글 대신:

> 이세른이 당신의 그림자와 제 그림자가 겹치는 자리에 돌을 하나 놓습니다. 이세른: 「움직이지 않으니까, 여기는 계속 겹쳐 있을 거예요. [whisper]멈춘 해에도 쓸 데가 있네요.[/whisper]」

조건부 대사 — 꺼짐([favor: isern_0])일 때 위 글 대신:

> 이세른: 「거기 서 있으면 제 막대에 당신 그림자가 닿아요.」 비켜 달라는 말입니다. 필요한 것보다 조금 더 비켜 달라는 것 같습니다.

도착 효과: 깃발 켬: [`night_border_isern`](../10_World_State_and_Flags/flags_klmn.md#night_border_isern) / {"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |

### node bruna

`data/dialogues/night_border.json:14` · 화자 모닥불

> 브루나가 신발을 벗었다 신었다 합니다. 브루나: 「못 벗겠어요. 하루가 끝나야 벗는 건데 안 끝나잖아. 발만 붓네. 이런 염— [smile]…병, 할 뻔했네.[/smile]」

조건부 대사 — [love: bruna]일 때 위 글 대신:

> 브루나가 당신의 신발을 벗겨 줍니다. 당신은 그의 신발을 벗겨 줍니다. 브루나: 「[smile]됐다. 우리는 오늘 끝. 해가 뭐라든.[/smile]」

조건부 대사 — 꺼짐([favor: bruna_0])일 때 위 글 대신:

> 브루나: 「자요. 난 좀 있다가.」 그는 신발을 신은 채 눕습니다. 언제든 일어설 수 있게 하고 자는 사람의 모습입니다.

도착 효과: 깃발 켬: [`night_border_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_border_bruna) / {"type": "favor", "who": "bruna", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node leonic

`data/dialogues/night_border.json:15` · 화자 모닥불

> 레오닉: 「이곳에서는 모두의 그림자가 한쪽으로 눕는군요. 제 것만 이상해 보이지 않아서…」 그가 모자를 만집니다. 「[whisper]조금 편합니다. 이상하지요.[/whisper]」

조건부 대사 — [love: leonic]일 때 위 글 대신:

> 레오닉이 제 모자를 벗어 당신의 얼굴에 덮어 줍니다. 레오닉: 「햇빛이 드니까요. 예의상… 아니, [smile]주무시는 얼굴을 저만 보려고요.[/smile]」

조건부 대사 — 꺼짐([favor: leonic_0])일 때 위 글 대신:

> 레오닉은 모자를 깊이 눌러쓰고 있습니다. 얼굴이 반은 그늘입니다. 레오닉: 「피곤하실 텐데 쉬시지요.」 그늘 밖으로 나올 생각이 없는 것 같습니다.

도착 효과: 깃발 켬: [`night_border_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_border_leonic) / {"type": "favor", "who": "leonic", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `15` |

### node iren

`data/dialogues/night_border.json:16` · 화자 모닥불

> 이렌: 「돌아왔네요. 여기서는 숨쉬기가 편해요.」 정말로 그의 혈색이 좋아 보입니다. 「[sad]그래서 싫어요. 제 몸이 여기를 집이라고 여기는 게.[/sad]」

조건부 대사 — [love: iren]일 때 위 글 대신:

> 이렌이 당신의 귀에 대고 속삭입니다. 이렌: 「[whisper]여기서는 제가 오래 살아요. 밖에서는 짧게 살고요. 어디서든, 오늘은 당신 옆이에요.[/whisper]」

조건부 대사 — 꺼짐([favor: iren_0])일 때 위 글 대신:

> 이렌은 해를 정면으로 보고 앉아 있습니다. 눈이 부실 텐데 당신 쪽으로는 고개를 돌리지 않습니다.

도착 효과: 깃발 켬: [`night_border_iren`](../10_World_State_and_Flags/flags_klmn.md#night_border_iren) / {"type": "favor", "who": "iren", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `16` |

### node sayra

`data/dialogues/night_border.json:17` · 화자 모닥불

> 사이라: 「보초 서기 좋네. 밤이 없으니까.」 그가 눈을 비빕니다. 「…교대할 시간도 없고. 언제 끝나는지, 모르겠어.」

조건부 대사 — [love: sayra]일 때 위 글 대신:

> 사이라가 천 조각으로 눈가리개를 만들어 당신에게 하나, 자기도 하나 씁니다. 사이라: 「이러면 밤이야. [smile]둘이서만.[/smile]」 그가 더듬더듬 당신의 손을 찾아냅니다.

조건부 대사 — 꺼짐([favor: sayra_0])일 때 위 글 대신:

> 사이라: 「…여긴 내가 볼게. 넌 저쪽 봐.」 저쪽이란 자기가 앉은 곳의 정반대편입니다.

도착 효과: 깃발 켬: [`night_border_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_border_sayra) / {"type": "favor", "who": "sayra", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `17` |

### node orso

`data/dialogues/night_border.json:18` · 화자 모닥불

> 오르소: 「[grin]경계 안 제일 큰 장점이 뭔 줄 알아? 해 질 때까지만 공연한다고 계약하면 평생직장이야.[/grin]」 아무도 웃지 않자, 그가 혼자 웃어 줍니다.

조건부 대사 — [love: orso]일 때 위 글 대신:

> 오르소가 해를 가리키며 당신에게 귓속말을 합니다. 오르소: 「[whisper]저거 조명 담당이야. 우리 둘 비추라고 내가 매수했어.[/whisper]」 얼마를 줬냐고 묻자, 외상이라고 합니다.

조건부 대사 — 꺼짐([favor: orso_0])일 때 위 글 대신:

> 오르소가 당신에게 등을 보이고 짐을 셉니다. 오르소: 「여기선 내 물건 내가 챙겨야 해서. 누구 얘긴 아니고.」 당신 얘기입니다.

도착 효과: 깃발 켬: [`night_border_orso`](../10_World_State_and_Flags/flags_klmn.md#night_border_orso) / {"type": "favor", "who": "orso", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `18` |

### node sleep

`data/dialogues/night_border.json:19` · 화자 모닥불 · **대화 끝**

> 당신은 팔로 눈을 가리고 눕습니다. 눈꺼풀 너머가 내내 주황색입니다.

도착 효과: 깃발 켬: [`night_border`](../10_World_State_and_Flags/flags_klmn.md#night_border)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [sleep](#node-sleep) | greet「(자리에 눕는다)」 | 깃발 켬: [`night_border`](../10_World_State_and_Flags/flags_klmn.md#night_border) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`night_border_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_border_torvan) | 이 대화 안에서만 쓰임 |
| [`night_border_tis`](../10_World_State_and_Flags/flags_klmn.md#night_border_tis) | 이 대화 안에서만 쓰임 |
| [`night_border_isern`](../10_World_State_and_Flags/flags_klmn.md#night_border_isern) | 이 대화 안에서만 쓰임 |
| [`night_border_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_border_bruna) | 이 대화 안에서만 쓰임 |
| [`night_border_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_border_leonic) | 이 대화 안에서만 쓰임 |
| [`night_border_iren`](../10_World_State_and_Flags/flags_klmn.md#night_border_iren) | 이 대화 안에서만 쓰임 |
| [`night_border_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_border_sayra) | 이 대화 안에서만 쓰임 |
| [`night_border_orso`](../10_World_State_and_Flags/flags_klmn.md#night_border_orso) | 이 대화 안에서만 쓰임 |
| [`night_border`](../10_World_State_and_Flags/flags_klmn.md#night_border) | 이 대화 안에서만 쓰임 |
