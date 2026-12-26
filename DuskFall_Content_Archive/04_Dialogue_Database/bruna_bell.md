# bruna_bell — 브루나 오스케

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 오스케 / Bruna Oske |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 2(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/3 방문 |
| 원본 | `data/dialogues/bruna_bell.json` |
| 기획 메모(원본 note_ko) | [C-브루나-3] 해시계탑 꼭대기, 마지막 종 직전. 브루나가 종을 칠지(bruna_rang_bell / bruna_silenced_bell). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 이어지는 장면(깃발이 켜지면 자동): [해시계탑](../02_World_and_Maps/gnomon.md) · 필요한 인물 `bruna` · 우선순위 30 | (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) 그리고 [동행: bruna] | `data/dialogues/bruna_bell.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bruna_bell.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>브루나가 허리에 차고 다니던 종을 풀어 …"]
  n1(["rang<br/>종이 울립니다. 15년을 닦기만 한 종인…<br/>⚑bruna_rang_bell"])
  class n1 fin
  n2(["silent<br/>브루나는 종을 손바닥에 꼭 쥐고, 소리가…<br/>⚑bruna_silenced_bell"])
  class n2 fin
  n0 -->|"1. 쳐요, 브루나."| n1
  n0 -->|"2. 치지 말아요."| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bruna_bell.json:22` · 화자 브루나 오스케

> 브루나가 허리에 차고 다니던 종을 풀어 손에 듭니다. 「[sad]이거 장례예요. 세상 통째로. 장례엔 종을 쳐야 하거든요, 하루 끝났다고. …치면 해가 질 거예요. 안 치면, 안 치면 난 또 이거나 닦고 앉았겠죠.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 쳐요, 브루나. | — | → [rang](#node-rang) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, min, min_fight, seat, side, side_fight, x_rite) · 엔진 실행 | `29` |
| 2 | 치지 말아요. | — | → [silent](#node-silent) | 구현 완료 — 엔진 실행 | `36` |

### node rang

`data/dialogues/bruna_bell.json:45` · 화자 브루나 오스케 · **대화 끝**

> [gold]종이 울립니다.[/gold] 15년을 닦기만 한 종인데도 소리는 막힘없이 하늘 끝까지 갑니다. 「[smile]…야, 너 이런 소리였냐.[/smile]」 브루나가 장례 노래를 시작합니다. 둘째 줄에 이르자, 아래 도시 어딘가에서 누군가의 목소리가 따라붙습니다.

도착 효과: 깃발 켬: [`bruna_rang_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_rang_bell)

### node silent

`data/dialogues/bruna_bell.json:59` · 화자 브루나 오스케 · **대화 끝**

> 브루나는 종을 손바닥에 꼭 쥐고, 소리가 나지 않게 엄지로 추를 누릅니다. 「…그래요. 오늘은 아니네요. 신발은, [fade]신고 있죠, 뭐.[/fade]」

도착 효과: 깃발 켬: [`bruna_silenced_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_silenced_bell)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rang](#node-rang) | greet「쳐요, 브루나.」 | 깃발 켬: [`bruna_rang_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_rang_bell) |
| [silent](#node-silent) | greet「치지 말아요.」 | 깃발 켬: [`bruna_silenced_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_silenced_bell) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bruna_rang_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_rang_bell) | 퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 rang (완료)<br>에필로그 `bruna/bruna_4` — 에필로그 장면 |
| [`bruna_silenced_bell`](../10_World_State_and_Flags/flags_abc.md#bruna_silenced_bell) | 퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 silent (완료) |
