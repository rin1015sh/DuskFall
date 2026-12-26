# lg_siena — 노래꾼 시에나

| 항목 | 내용 |
|---|---|
| 화자 | 노래꾼 시에나 / Siena the Singer |
| 인물 | [노래꾼 시에나](../03_NPC_Database/lg_siena.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 5(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/lg_siena.json` |
| 기획 메모(원본 note_ko) | 큰 빗장(폭동)을 돌리면 복도에서 밀려 죽는다 — 미리 말해 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)에게 말 걸기(칸 26,6) | 꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`) | `data/maps/lightless_gaol.json:39` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_met_siena` | [again](#node-again) | `data/dialogues/lg_siena.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_siena.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_met_siena "| n3
  n0["greet<br/>어둠 속에서 노랫소리가 들립니다. 입을 …"]
  n1["song<br/>「자장가예요. 끝에 '아침에 보자'가 나…"]
  n2["walk<br/>시에나가 발목을 들어 보이는데, 쇠가 닿…"]
  n3["again<br/>「조용히요. 난 조용한 건 잘해요.」"]
  n0 -->|"1. 무슨 노래예요?"| n1
  n0 -->|"2. 걸을 수 있겠어요?"| n2
  n1 -->|"1. 그럼 밖에서 끝까지 불러 줘요. …"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_siena.json:10` · 화자 노래꾼 시에나

> 어둠 속에서 [wave]노랫소리[/wave]가 들립니다. 입을 다문 채 흥얼거리는 소리입니다. 당신을 본 노래꾼은 노래부터 뚝 끊고, 그러고 나서야 놀랍니다. 「[surprise][whisper]…이 노래, 들렸어요?[/whisper] 큰일이네. 안 들리게 부르는 연습만 했는데.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무슨 노래예요? | — | → [song](#node-song) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 걸을 수 있겠어요? | — | → [walk](#node-walk) | 구현 완료 — 엔진 실행 | `10` |

### node song

`data/dialogues/lg_siena.json:11` · 화자 노래꾼 시에나

> 「자장가예요. 끝에 '아침에 보자'가 나와서 금지됐어요. 왕이 아침이라는 말을 싫어해서. 아이들이 물으니까요. 아침이 뭐냐고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 밖에서 끝까지 불러 줘요. 크게. | — | → [walk](#node-walk)<br>대답(도착 글 대신): 「[wary][whisper]크게요?[/whisper] …그건 나가서요. 걷는 건 돼요. 달리는 건 모르겠어요.[/wary]」 시에나가 발목을 들어 보이는데, 쇠가 닿은 자리가 하얗게 떠 있습니다. 「[sad]복도에서 [b]큰 소리[/b]가 나면 나는 못 버텨요. 그건 알아 둬요. 다들 밀고 나갈 거고, 난 밀리는 쪽이에요.[/sad]」 | 구현 완료 — 엔진 실행 | `11` |

### node walk

`data/dialogues/lg_siena.json:12` · 화자 노래꾼 시에나

> 시에나가 발목을 들어 보이는데, 쇠가 닿은 자리가 하얗게 떠 있습니다. 「[sad]걷는 건 돼요. 달리는 건 모르겠어요. 복도에서 [b]큰 소리[/b]가 나면 나는 못 버텨요. 그건 알아 둬요. 다들 밀고 나갈 거고, 난 밀리는 쪽이에요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 조용히 나갈 거예요. 배수로에서 봐요. | — | 깃발 켬: [`lg_met_siena`](../10_World_State_and_Flags/flags_klmn.md#lg_met_siena) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node again

`data/dialogues/lg_siena.json:13` · 화자 노래꾼 시에나

> 「[whisper]조용히요. 난 조용한 건 잘해요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (입술에 손가락을 댄다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_met_siena`](../10_World_State_and_Flags/flags_klmn.md#lg_met_siena) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_siena` — 장치 사용 조건 |
