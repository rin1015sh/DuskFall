# sd_wake — 이튿날

| 항목 | 내용 |
|---|---|
| 화자 | 이튿날 / The Next Day |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 2(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/sd_wake.json` |
| 기획 메모(원본 note_ko) | 판 하루가 지난 뒤 장마당에서 눈을 뜬다(lost_day_view.gd 뒤 on_flags로 열린다). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 이어지는 장면(깃발이 켜지면 자동): [하루장터](../02_World_and_Maps/lent_market.md) · 우선순위 50 | `sd_sold` | `data/dialogues/sd_wake.json:12` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [wake](#node-wake) | `data/dialogues/sd_wake.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["wake<br/>장마당 걸상입니다. 해는 어제 그 자리에…"]
  n1["note<br/>몽당분필 하나와 접은 쪽지가 나옵니다. …"]
  n0 -->|"1. (주머니를 뒤진다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node wake

`data/dialogues/sd_wake.json:43` · 화자 이튿날

> 장마당 걸상입니다. 해는 어제 그 자리에 있습니다. 허리가 뻐근하고, 왼손 마디가 까져 있습니다. 손바닥은 분필 가루로 허옇습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (주머니를 뒤진다) | — | → [note](#node-note) | 구현 완료 — 엔진 실행 | `50` |

### node note

`data/dialogues/sd_wake.json:59` · 화자 이튿날

> 몽당분필 하나와 접은 쪽지가 나옵니다. 쪽지에는 당신 글씨로 한 줄이 적혀 있습니다. 「[letter]셋이라고 했다. 넷이다.[/letter]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (쪽지를 접어 넣는다) | — | 깃발 켬: [`sd_note`](../10_World_State_and_Flags/flags_stuv.md#sd_note) / 대화 끝 | 구현 완료 — 엔진 실행 | `66` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 토르방 하르크 | 조건 없음(항상) | 내 장갑에 나뭇조각이 박혀 있다. 떡갈나무. 문짝이야. | `data/dialogues/sd_wake.json:20` |
| 티스 마르로우 | 조건 없음(항상) | 나 배불러. 근데 뭘 먹은 기억이 없어. 이게 제일 억울해. | `data/dialogues/sd_wake.json:27` |
| 브루나 오스케 | 조건 없음(항상) | 저쪽에서 아이가 손을 흔드는데요. 아는 아이예요? | `data/dialogues/sd_wake.json:34` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sd_note`](../10_World_State_and_Flags/flags_stuv.md#sd_note) | 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 wake |
