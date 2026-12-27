# cloister_song — 브루나 오스케

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 오스케 / Bruna Oske |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 3(조건 2, 판정 2) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/cloister_song.json` |
| 기획 메모(원본 note_ko) | [2-14] 올루네 사원 회랑 문턱. 저녁 예배 줄을 선 채 일어선 사제들(호박 망령 6) — 브루나와 장례 노래를 부르면 전투 없이 눕는다(os_priests_rest). 종교 DC 15, 1막에서 같이 부른 적이 있으면(bruna_song_sung) 12. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 구역 「cloister_gate」(`cloister_gate`) · 필요한 인물 `bruna` · 우선순위 5 | [동행: bruna] 그리고 꺼짐(`os_priests_rest`) | `data/dialogues/cloister_song.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cloister_song.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>회랑 안뜰에 사제복을 입은 것들이 지성소…"]
  n1(["song<br/>두 사람의 노래가 회랑 기둥 사이를 돕니…<br/>☮ 평화<br/>⚑os_priests_rest"])
  class n1 fin
  n2(["off<br/>노래가 둘째 줄에서 어긋나고 맙니다. 그…"])
  class n2 fin
  n3(["fight<br/>브루나가 한숨을 삼키고 소매를 걷습니다.…"])
  class n3 fin
  n0 -->|"🔒1. 성공: 둘이 부르면 장례라면서요. 불러요…  종교 지능 DC 12 "| n1
  n0 -.->|"🔒1. 실패: 둘이 부르면 장례라면서요. 불러요…"| n2
  n0 -->|"🔒2. 성공: 장례 노래를 불러요. 모르는 데는…  종교 지능 DC 15 "| n1
  n0 -.->|"🔒2. 실패: 장례 노래를 불러요. 모르는 데는…"| n2
  n0 -->|"3. 노래로 될 상대가 아니에요. 무기…"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cloister_song.json:23` · 화자 브루나 오스케

> 회랑 안뜰에 사제복을 입은 것들이 지성소를 향해 줄지어 서 있습니다. 저녁 예배를 드리던 줄 그대로입니다. 브루나는 문턱에서 걸음을 멈춥니다. 「[sad]…정원 무덤이 왜 비었나 했더니. 다들 여기 와 있었어? 신발도 안 벗고. 예배 끝내 줄 사람이 안 와서, 여태.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 둘이 부르면 장례라면서요. 불러요. 이번에도 따라갈게요. | `bruna_song_sung`<br>🎲 종교(지능) DC 12 | 성공 → [song](#node-song)<br>실패 → [off](#node-off)<br>실패 대답: 첫 줄은 지난번처럼 잘 맞았는데, 둘째 줄에서 어긋나고 맙니다. 그러자 사제들의 고개가 한꺼번에 이쪽으로 돌아옵니다. 눈마다 호박빛이 타고 있습니다. 「[surprise]이런 염— 아니, 당신은 잘 따라왔어요! 잿개울에선 그걸로 됐는데, 여긴 15년이잖아요. [shout]종![/shout] 안뜰에 떨어진 종을 세워요, 종소리는 알아들을 거예요![/surprise]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, seat, x_rite, x_walk)* · 엔진 실행 | `30` |
| 2 | 장례 노래를 불러요. 모르는 데는 흥얼거릴게요. | 꺼짐(`bruna_song_sung`)<br>🎲 종교(지능) DC 15 | 성공 → [song](#node-song)<br>실패 → [off](#node-off) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, seat, x_rite, x_walk)* · 엔진 실행 | `48` |
| 3 | 노래로 될 상대가 아니에요. 무기 들어요. | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(dead, fight) · 엔진 실행 | `65` |

### node song

`data/dialogues/cloister_song.json:75` · 화자 브루나 오스케 · **대화 끝**

> 두 사람의 [wave]노래[/wave]가 회랑 기둥 사이를 돕니다. 줄 맨 앞의 사제가 고개를 숙이자 그 옆이, 그 뒤가 따라 숙입니다. 호박빛이 꺼진 사제들은 서 있던 자리에 천천히 눕습니다. 「[sad]하루 닫는다. 고생들 했어, 15년이나. 할매도 누워. 형씨도. …[slow]됐다.[/slow] 신발은 내가 벗겨 줄게.[/sad]」

도착 효과: 평화: 세력 `os_cloister` 전체이(가) 중립이 됨 / 깃발 켬: [`os_priests_rest`](../10_World_State_and_Flags/flags_opqr.md#os_priests_rest)

### node off

`data/dialogues/cloister_song.json:93` · 화자 브루나 오스케 · **대화 끝**

> 노래가 둘째 줄에서 어긋나고 맙니다. 그러자 사제들의 고개가 한꺼번에 이쪽으로 돌아옵니다. 눈마다 호박빛이 타고 있습니다. 「[surprise]이런 염— 아니, 너희 말고! 우리가 틀린 게 아니에요, 너무 기다린 거지. [shout]종![/shout] 안뜰에 떨어진 종을 세워요, 종소리는 알아들을 거예요![/surprise]」

### node fight

`data/dialogues/cloister_song.json:101` · 화자 브루나 오스케 · **대화 끝**

> 브루나가 한숨을 삼키고 소매를 걷습니다. 「[tired]…그럼 빨리 끝내 줍시다. 오래 끌면 저 사람들 무릎만 상해요. 안뜰에 떨어진 종이 셋 있네요. 바로 세우면 울릴 거예요. 그 소리는 저 사람들도 알아들어요.[/tired]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [song](#node-song) | greet「둘이 부르면 장례라면서요. 불러요. 이번에도 따…」(성공) | 평화: 세력 `os_cloister` 전체이(가) 중립이 됨<br>깃발 켬: [`os_priests_rest`](../10_World_State_and_Flags/flags_opqr.md#os_priests_rest) |
| [off](#node-off) | greet「둘이 부르면 장례라면서요. 불러요. 이번에도 따…」(실패) | 변화 없음 |
| [fight](#node-fight) | greet「노래로 될 상대가 아니에요. 무기 들어요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`os_priests_rest`](../10_World_State_and_Flags/flags_opqr.md#os_priests_rest) | [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumcourt_priest_0)(`court_priest_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumcourt_priest_0)(`court_priest_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumcourt_priest_0)(`court_priest_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumcourt_priest_0)(`court_priest_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumcourt_priest_0)(`court_priest_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumcourt_priest_0)(`court_priest_5`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `rest_0` — 굳은 사람·장면 인물 등장 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `rest_1` — 굳은 사람·장면 인물 등장 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `rest_2` — 굳은 사람·장면 인물 등장 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `rest_3` — 굳은 사람·장면 인물 등장 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `rest_4` — 굳은 사람·장면 인물 등장 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md) 장면 인물 `rest_5` — 굳은 사람·장면 인물 등장 조건 |
