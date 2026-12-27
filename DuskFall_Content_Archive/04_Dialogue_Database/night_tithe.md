# night_tithe — 모닥불

| 항목 | 내용 |
|---|---|
| 화자 | 모닥불 / Campfire |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 10 · 선택지 17(조건 8, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 10/10 방문 |
| 원본 | `data/dialogues/night_tithe.json` |
| 기획 메모(원본 note_ko) | 사건 뒤의 밤 — 동료마다 보통·연인·틀어짐 세 벌(says). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 12 | (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed`) 그리고 꺼짐(`act3_started`) 그리고 꺼짐(`night_tithe`) 그리고 ([here: torvan] 또는 [here: tis] 또는 [here: isern] 또는 [here: bruna] 또는 [here: leonic] 또는 [here: iren] 또는 [here: sayra] 또는 [here: orso]) | `data/dialogues/night_tithe.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/night_tithe.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>헌납의 밤이 지나갔습니다. 싸움이 끝나면…"]
  n1["torvan<br/>토르방: 「문 앞에 서 있던 놈들 얼굴을…<br/>⚑night_tithe_torvan"]
  n2["tis<br/>티스가 손가락 사이로 동전을 굴립니다. …<br/>⚑night_tithe_tis"]
  n3["isern<br/>이세른이 땅에 숫자를 적었다 지웁니다. …<br/>⚑night_tithe_isern"]
  n4["bruna<br/>브루나가 낡은 신발 한 짝을 들고 있습니…<br/>⚑night_tithe_bruna"]
  n5["leonic<br/>레오닉: 「저는 그 줄을 창문에서 본 적…<br/>⚑night_tithe_leonic"]
  n6["iren<br/>이렌: 「제가 손을 잡아 드린 분들이 많…<br/>⚑night_tithe_iren"]
  n7["sayra<br/>사이라: 「그 줄에서… 애 하나가 옆 사…<br/>⚑night_tithe_sayra"]
  n8["orso<br/>오르소가 류트를 뒤집어 놓고 바닥을 두드…<br/>⚑night_tithe_orso"]
  n9(["sleep<br/>당신은 자리에 눕습니다. 멀리서 수레바퀴…<br/>⚑night_tithe"])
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

`data/dialogues/night_tithe.json:10` · 화자 모닥불

> 헌납의 밤이 지나갔습니다. 싸움이 끝나면 떠들썩하던 사람들이 오늘은 솥만 들여다보고 있습니다. 누구도 먼저 자러 가지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방 곁에 앉는다) | [here: torvan] 그리고 꺼짐(`night_tithe_torvan`) | → [torvan](#node-torvan) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | (티스 곁에 앉는다) | [here: tis] 그리고 꺼짐(`night_tithe_tis`) | → [tis](#node-tis) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | (이세른 곁에 앉는다) | [here: isern] 그리고 꺼짐(`night_tithe_isern`) | → [isern](#node-isern) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | (브루나 곁에 앉는다) | [here: bruna] 그리고 꺼짐(`night_tithe_bruna`) | → [bruna](#node-bruna) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 5 | (레오닉 곁에 앉는다) | [here: leonic] 그리고 꺼짐(`night_tithe_leonic`) | → [leonic](#node-leonic) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 6 | (이렌 곁에 앉는다) | [here: iren] 그리고 꺼짐(`night_tithe_iren`) | → [iren](#node-iren) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |
| 7 | (사이라 곁에 앉는다) | [here: sayra] 그리고 꺼짐(`night_tithe_sayra`) | → [sayra](#node-sayra) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `10` |
| 8 | (오르소 곁에 앉는다) | [here: orso] 그리고 꺼짐(`night_tithe_orso`) | → [orso](#node-orso) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 9 | (자리에 눕는다) | — | → [sleep](#node-sleep) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node torvan

`data/dialogues/night_tithe.json:11` · 화자 모닥불

> 토르방: 「문 앞에 서 있던 놈들 얼굴을 봤다. 다 젊더라. 나도 그랬다.」 그가 나뭇가지를 분질러 불에 넣습니다. 「시키는 대로 하는 게 제일 쉽다. 그래서 무섭다.」

조건부 대사 — [love: torvan]일 때 위 글 대신:

> 토르방이 아무 말 없이 모포를 반 내줍니다. 모포 밑에서 굳은살 박인 손이 당신의 손을 찾습니다. 토르방: 「오늘은 내가 먼저 말 못 한다. [slow]그냥 있어라.[/slow]」

조건부 대사 — 꺼짐([favor: torvan_0])일 때 위 글 대신:

> 토르방이 칼을 갈다가 당신이 앉자 멈춥니다. 토르방: 「할 말 있으면 해라. 없으면 가고.」 당신이 가만히 있으니, 숫돌 소리가 다시 시작됩니다.

도착 효과: 깃발 켬: [`night_tithe_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_torvan) / {"type": "favor", "who": "torvan", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node tis

`data/dialogues/night_tithe.json:12` · 화자 모닥불

> 티스가 손가락 사이로 동전을 굴립니다. 티스: 「장부에 이름이 줄줄이 있었잖아. 나 그런 거 보면 자동으로 목소리가 떠올라. 이 사람은 이랬겠다, 저 사람은 저랬겠다. [sad]오늘은 좀 시끄럽네.[/sad]」

조건부 대사 — [love: tis]일 때 위 글 대신:

> 티스가 당신의 무릎을 베고 눕습니다. 허락은 구하지 않습니다. 티스: 「[whisper]아무 말이나 해. 네 목소리 하나만 들리게.[/whisper]」 당신은 솥에 대해, 구름에 대해 이야기합니다.

조건부 대사 — 꺼짐([favor: tis_0])일 때 위 글 대신:

> 티스가 완벽한 웃음을 지어 보입니다. 티스: 「난 괜찮아! 잘 자!」 손님에게나 하는 말투입니다. 당신도 그것을 압니다.

도착 효과: 깃발 켬: [`night_tithe_tis`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_tis) / {"type": "favor", "who": "tis", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |

### node isern

`data/dialogues/night_tithe.json:13` · 화자 모닥불

> 이세른이 땅에 숫자를 적었다 지웁니다. 이세른: 「줄에 선 사람이 몇이었는지 세었어요. 세지 말 걸 그랬어요. 숫자가 되니까 견딜 만해졌거든요. [sad]견딜 만하면 안 되는데.[/sad]」

조건부 대사 — [love: isern]일 때 위 글 대신:

> 이세른이 당신의 어깨에 이마를 댑니다. 이세른: 「[whisper]십 분만요.[/whisper]」 십 분이 지나도 그는 시간을 말하지 않습니다. 당신도 말하지 않습니다.

조건부 대사 — 꺼짐([favor: isern_0])일 때 위 글 대신:

> 이세른: 「기록은 정확히 해 두겠어요. 누가 무슨 말을 했고, 누가 하지 않았는지.」 그가 수첩을 당신 쪽에서 보이지 않게 기울입니다.

도착 효과: 깃발 켬: [`night_tithe_isern`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_isern) / {"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |

### node bruna

`data/dialogues/night_tithe.json:14` · 화자 모닥불

> 브루나가 낡은 신발 한 짝을 들고 있습니다. 길에서 주웠다고 합니다. 브루나: 「줄에 섰던 사람 거예요. 끈이 한쪽만 꽉 묶였더라고. 급했나 봐. [sad]…이런 건 어디다 묻어요?[/sad]」

조건부 대사 — [love: bruna]일 때 위 글 대신:

> 브루나가 당신의 두 발을 제 무릎에 올려놓고 모포로 감쌉니다. 브루나: 「[whisper]있네. 두 짝 다 있네.[/whisper]」 그러고는 한동안 놓지 않습니다.

조건부 대사 — 꺼짐([favor: bruna_0])일 때 위 글 대신:

> 브루나: 「오늘은 농담 안 할래요.」 그가 종을 닦습니다. 다 닦고 나서 처음부터 다시 닦습니다.

도착 효과: 깃발 켬: [`night_tithe_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_bruna) / {"type": "favor", "who": "bruna", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node leonic

`data/dialogues/night_tithe.json:15` · 화자 모닥불

> 레오닉: 「저는 그 줄을 창문에서 본 적이 있습니다. 어릴 때요. 아버지께서 손님들이라고 하셨습니다.」 모자챙 밑에서 목소리가 낮아집니다. 「[sad]손을 흔들었습니다, 저는.[/sad]」

조건부 대사 — [love: leonic]일 때 위 글 대신:

> 레오닉이 당신의 소매를 잡고 아주 작게 말합니다. 레오닉: 「[whisper]오늘 하룻밤만, 바르탄이 아니어도 되겠습니까.[/whisper]」 당신은 그를 이름으로만 부릅니다. 여러 번 불러 줍니다.

조건부 대사 — 꺼짐([favor: leonic_0])일 때 위 글 대신:

> 레오닉: 「예의상 앉아 계시는 거라면, 괜찮습니다.」 가라는 말입니다.

도착 효과: 깃발 켬: [`night_tithe_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_leonic) / {"type": "favor", "who": "leonic", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `15` |

### node iren

`data/dialogues/night_tithe.json:16` · 화자 모닥불

> 이렌: 「제가 손을 잡아 드린 분들이 많았어요. 다들 따라오셨죠. [slow]손을 잡으면 따라오니까요.[/slow]」 그가 제 손바닥을 내려다봅니다. 「상냥하다는 게 이렇게 편리한 거였어요.」

조건부 대사 — [love: iren]일 때 위 글 대신:

> 이렌이 손을 내밀었다가 거둡니다. 이렌: 「[tremble]오늘은 제가 잡으면 안 될 것 같아요.[/tremble]」 당신이 먼저 잡습니다. 그의 숨이 천천히 돌아옵니다.

조건부 대사 — 꺼짐([favor: iren_0])일 때 위 글 대신:

> 이렌이 상냥하게 웃습니다. 이렌: 「주무세요. 정말로요.」 그 상냥함이 문처럼 닫혀 있습니다.

도착 효과: 깃발 켬: [`night_tithe_iren`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_iren) / {"type": "favor", "who": "iren", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `16` |

### node sayra

`data/dialogues/night_tithe.json:17` · 화자 모닥불

> 사이라: 「그 줄에서… 애 하나가 옆 사람 손을 잡고 있었어. 꽉.」 그가 장갑 낀 손을 무릎 사이에 끼웁니다. 「봤어. 그것만 계속 봤어.」

조건부 대사 — [love: sayra]일 때 위 글 대신:

> 사이라가 말없이 등을 맞대고 앉습니다. 이러면 둘이서 사방을 볼 수 있다고 합니다. 사이라: 「…등이 따뜻하면, 덜 무섭더라. [whisper]처음 알았어.[/whisper]」

조건부 대사 — 꺼짐([favor: sayra_0])일 때 위 글 대신:

> 사이라는 보초 서는 바위에서 내려오지 않습니다. 당신이 올려다보자 활을 닦기 시작합니다. 닦을 데가 없는 활입니다.

도착 효과: 깃발 켬: [`night_tithe_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_sayra) / {"type": "favor", "who": "sayra", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `17` |

### node orso

`data/dialogues/night_tithe.json:18` · 화자 모닥불

> 오르소가 류트를 뒤집어 놓고 바닥을 두드립니다. 오르소: 「오늘은 북이야. 줄은 뜯기 싫어서.」 박자가 수레바퀴 소리와 닮았습니다. 그도 알아차리고 멈춥니다.

조건부 대사 — [love: orso]일 때 위 글 대신:

> 오르소: 「농담 하나 할까? 없어. [slow]하나도 없네.[/slow]」 그가 당신 어깨에 턱을 얹습니다. 모닥불이 꺼질 때까지 그러고 있습니다.

조건부 대사 — 꺼짐([favor: orso_0])일 때 위 글 대신:

> 오르소: 「[grin]오, 손님! 오늘은 정기 휴업인데.[/grin]」 웃는 얼굴인데 자리는 내주지 않습니다.

도착 효과: 깃발 켬: [`night_tithe_orso`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_orso) / {"type": "favor", "who": "orso", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `18` |

### node sleep

`data/dialogues/night_tithe.json:19` · 화자 모닥불 · **대화 끝**

> 당신은 자리에 눕습니다. 멀리서 수레바퀴 소리가 들리는 것 같습니다. 가만히 들으니 바람이군요.

도착 효과: 깃발 켬: [`night_tithe`](../10_World_State_and_Flags/flags_klmn.md#night_tithe)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [sleep](#node-sleep) | greet「(자리에 눕는다)」 | 깃발 켬: [`night_tithe`](../10_World_State_and_Flags/flags_klmn.md#night_tithe) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`night_tithe_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_torvan) | 이 대화 안에서만 쓰임 |
| [`night_tithe_tis`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_tis) | 이 대화 안에서만 쓰임 |
| [`night_tithe_isern`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_isern) | 이 대화 안에서만 쓰임 |
| [`night_tithe_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_bruna) | 이 대화 안에서만 쓰임 |
| [`night_tithe_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_leonic) | 이 대화 안에서만 쓰임 |
| [`night_tithe_iren`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_iren) | 이 대화 안에서만 쓰임 |
| [`night_tithe_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_sayra) | 이 대화 안에서만 쓰임 |
| [`night_tithe_orso`](../10_World_State_and_Flags/flags_klmn.md#night_tithe_orso) | 이 대화 안에서만 쓰임 |
| [`night_tithe`](../10_World_State_and_Flags/flags_klmn.md#night_tithe) | 이 대화 안에서만 쓰임 |
