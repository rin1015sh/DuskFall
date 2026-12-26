# bruna_high_priest — 저녁의 대사제 브루나

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 대사제 브루나 / Bruna, High Priest of Evening |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | hostile |
| 규모 | 노드 3 · 선택지 3(조건 1, 판정 2) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/3 방문 |
| 원본 | `data/dialogues/bruna_high_priest.json` |
| 기획 메모(원본 note_ko) | [C-브루나-3 변형] bruna_voice_embraced — 해시계탑 4층의 저녁의 대사제 브루나(적). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)에게 말 걸기(칸 147,8) | `bruna_voice_embraced` | `data/maps/gnomon.json:621` |
| 구역 진입: [해시계탑](../02_World_and_Maps/gnomon.md) 구역 「chapel」(`chapel`) · 필요한 인물 `high_priest_bruna` | `bruna_voice_embraced` | `data/dialogues/bruna_high_priest.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bruna_high_priest.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>브루나가 흰 사제복을 입고 계단을 막고 …"]
  n1(["brewery<br/>브루나의 손에서 종이 미끄러집니다. 감아…<br/>⚑bruna_put_down_bell<br/>☮ 평화"])
  class n1 fin
  n2(["fight<br/>브루나는 종을 감은 천을 한 번 더 단단…<br/>⚔ 전투"])
  class n2 fight
  n0 -->|"🔒1. 성공: 양조장 이름이 뭐였죠?  설득 매력 DC 15 "| n1
  n0 -.->|"🔒1. 실패: 양조장 이름이 뭐였죠?"| n2
  n0 -->|"2. 성공: 그 목소리, 미오를 살리려고 불렀…  설득 매력 DC 18 "| n1
  n0 -.->|"2. 실패: 그 목소리, 미오를 살리려고 불렀…"| n2
  n0 -->|"3. 비켜. 안 비키면 베고 간다."| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bruna_high_priest.json:21` · 화자 저녁의 대사제 브루나

> 브루나가 흰 사제복을 입고 계단을 막고 서 있습니다. 허리의 종은 울리지 못하게 천으로 칭칭 감아 두었고, 손등은 호박빛으로 타고 있습니다. 「[tired]왔네요. 올라가지 마요. 해가 지면 다들 죽어요. 장례가 너무 많아. 삽 들 사람도 모자라요. 나 이제 그거 못 해요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 양조장 이름이 뭐였죠? | `bruna_told_brewery`<br>🎲 설득(매력) DC 15 | 성공 → [brewery](#node-brewery)<br>실패 → [fight](#node-fight)<br>실패 대답: 브루나의 입이 그 이름을 부르려다 맙니다. 「[sad]…양조장은요, 장례 끝나고 한잔하는 데예요. 끝이 없으면 그런 집도 필요 없어요. 그러니까 그 얘기는 하지 마요.[/sad]」 그러고는 종을 감은 천을 한 번 더 조입니다. 「[sad]이런 염병, 왜 하필 당신들이에요. [tremble]미안해요. 진짜로.[/tremble][/sad]」 | 구현 완료 — 줄거리 시뮬레이션(x_walk)* · 엔진 실행 | `28` |
| 2 | 그 목소리, 미오를 살리려고 불렀잖아요. 지금 그 손은 미오를 영영 멈추려는 손이에요. | 🎲 설득(매력) DC 18 | 성공 → [brewery](#node-brewery)<br>실패 → [fight](#node-fight)<br>실패 대답: 미오의 이름이 나오자 브루나의 손등이 더 환하게 타오릅니다. 「[sad]멈추면 어때요. 살아 있잖아요. 난 그 애 관은 못 짜요. [shake]그것만은 못 한다고요.[/shake][/sad]」 브루나는 종을 감은 천을 한 번 더 조입니다. 「[sad]이런 염병, 왜 하필 당신들이에요. 미안해요. 진짜로.[/sad]」 | 구현 완료 — 줄거리 시뮬레이션(x_walk)* · 엔진 실행 | `44` |
| 3 | 비켜. 안 비키면 베고 간다. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `57` |

### node brewery

`data/dialogues/bruna_high_priest.json:66` · 화자 저녁의 대사제 브루나 · **대화 끝**

> 브루나의 손에서 종이 미끄러집니다. 감아 둔 천이 풀리면서, 종은 바닥에 떨어져 [gold]맑게 웁니다.[/gold] 「[sad]…하루 끝. 하루가 안 끝나면 [tremble]미오는 언제 커서 한잔해.[/tremble][/sad]」 브루나는 다리가 풀린 듯 계단에 주저앉습니다. 「[tired]올라가요. 난 여기서… 장례 노래 연습이나 할게요.[/tired]」

도착 효과: 깃발 켬: [`bruna_put_down_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_put_down_bell) / 평화: 브루나 오스케이(가) 중립이 됨

### node fight

`data/dialogues/bruna_high_priest.json:83` · 화자 저녁의 대사제 브루나 · **대화 끝**

> 브루나는 종을 감은 천을 한 번 더 단단히 조입니다. 비켜 줄 생각은 없는 모양입니다. 「[sad]이런 염병, 왜 하필 당신들이에요. [tremble]미안해요. 진짜로.[/tremble][/sad]」

도착 효과: **전투 시작/적대**: 브루나 오스케와 그 세력

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [brewery](#node-brewery) | greet「양조장 이름이 뭐였죠?」(성공) | 깃발 켬: [`bruna_put_down_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_put_down_bell)<br>평화: 브루나 오스케이(가) 중립이 됨 |
| [fight](#node-fight) ⚔ | greet「양조장 이름이 뭐였죠?」(실패) | **전투 시작/적대**: 브루나 오스케와 그 세력 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bruna_put_down_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_put_down_bell) | 퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 putdown<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 end_bruna_put_down_bell (완료)<br>에필로그 `bruna/bruna_2` — 에필로그 장면 |
