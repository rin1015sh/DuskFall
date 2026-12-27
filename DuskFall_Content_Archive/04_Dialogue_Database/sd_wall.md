# sd_wall — 벽의 분필 글씨

| 항목 | 내용 |
|---|---|
| 화자 | 벽의 분필 글씨 / Chalk on the Wall |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 5(조건 1, 판정 1) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/sd_wall.json` |
| 기획 메모(원본 note_ko) | 빈 쪽방의 벽. 병 셈(하를 2 + 우르사 1 + 덴 1 = 4, 장부 3)을 맞추거나 벽돌을 두드려 찾는다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 `sd_wall` | `sd_sold` 그리고 꺼짐(`sd_done`) 그리고 꺼짐(`sd_bottle`) | `data/dialogues/sd_wall.json:12` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [wall](#node-wall) | `data/dialogues/sd_wall.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["wall<br/>벽에 당신 글씨로 이름 넷이 적혀 있습니…"]
  n1["bruise<br/>서른 장째에서 벽돌 하나가 통째로 빠져 …"]
  n2["found<br/>카야의 이름 바로 밑, 분필 가루가 묻은…"]
  n0 -->|"🔒1. 하를이 두 병, 우르사와 덴이 한…"| n2
  n0 -->|"2. 성공: (벽돌을 하나씩 두드려 본다)  조사 지능 DC 14 "| n2
  n0 -.->|"2. 실패: (벽돌을 하나씩 두드려 본다)"| n1
  n1 -->|"1. (옆 벽돌을 뺀다)"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node wall

`data/dialogues/sd_wall.json:22` · 화자 벽의 분필 글씨

> 벽에 당신 글씨로 이름 넷이 적혀 있습니다. 하를, 우르사, 덴, 카야. 앞의 셋에는 이름마다 작은 병이 그려져 있고, 카야 옆에는 '집에 없음'이라고 썼다가 지운 자국이 있습니다. 맨 아래에 한 줄이 더 있습니다. 「[letter]세어 봐라.[/letter]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하를이 두 병, 우르사와 덴이 한 병씩. 장부에는 세 병. 한 병이 비어요. | `sd_c_vello` 그리고 `sd_c_harl` 그리고 `sd_c_ama` | → [found](#node-found)<br>경험치 +100(맵별 배율 적용) | 구현 완료 — 엔진 실행 | `29` |
| 2 | (벽돌을 하나씩 두드려 본다) | 🎲 조사(지능) DC 14 | 성공 → [found](#node-found)<br>실패 → [bruise](#node-bruise) | 구현 완료 — 엔진 실행 | `47` |
| 3 | (사람들에게 더 물어보고 온다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `60` |

### node bruise

`data/dialogues/sd_wall.json:73` · 화자 벽의 분필 글씨

> 서른 장째에서 벽돌 하나가 통째로 빠져 발등에 떨어집니다. 틀린 벽돌입니다. 그 뒤로 옆 벽돌이 흔들리는 것이 보입니다.

도착 효과: {"type": "hurt", "dice": "1d4", "ko": "{\"type\": \"hurt\", \"dice\": \"1d4\"}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (옆 벽돌을 뺀다) | — | → [found](#node-found) | 구현 완료 — 엔진 실행 | `86` |

### node found

`data/dialogues/sd_wall.json:95` · 화자 벽의 분필 글씨

> 카야의 이름 바로 밑, 분필 가루가 묻은 벽돌이 빠집니다. 안에 모래병 하나가 누워 있습니다. 종이에 당신 글씨가 있습니다. 「[letter]카야 거. 조합은 카야한테 안 판다. 하를한테는 네가 사과해라. 나는 못 하겠더라.[/letter]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (병을 챙긴다) | — | 깃발 켬: [`sd_bottle`](../10_World_State_and_Flags/flags_stuv.md#sd_bottle) / 대화 끝 | 구현 완료 — 엔진 실행 | `102` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sd_bottle`](../10_World_State_and_Flags/flags_stuv.md#sd_bottle) | 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(bottle)<br>대화 [sd_harl/after](../04_Dialogue_Database/sd_harl.md#node-after) 선택지 2 — 선택지 조건<br>퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 bottle |
