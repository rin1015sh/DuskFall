# orso_mother — 오르소 케인

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 케인 / Orso Kane |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 3(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/orso_mother.json` |
| 기획 메모(원본 note_ko) | [C-오르소-3] 칼레단 축제 거리. 굳은 어머니 — 흰 꽃을 던지려는 손, 다른 손에 쪽지. 반지를 가져가기(orso_took_ring) / 노래를 불러 주기(orso_sang_for_mother). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [왕도 칼레단](../02_World_and_Maps/calledan.md) 구역 「orso_mother_spot」(`orso_mother_spot`) | [동행: orso] | `data/dialogues/orso_mother.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/orso_mother.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>축제 거리 끝에서 오르소가 걸음을 멈춥니…"]
  n1["note<br/>쪽지에는 이렇게 적혀 있습니다. '오르소…"]
  n2(["ring<br/>오르소가 어머니 손가락의 반지를 잡습니다…<br/>⚑orso_took_ring"])
  class n2 fin
  n3(["sing<br/>오르소가 노래를 부릅니다. 술집 노래가 …<br/>⚑orso_sang_for_mother"])
  class n3 fin
  n0 -->|"1. (어머니의 다른 손에서 쪽지를 본…"| n1
  n1 -->|"1. 반지, 네가 챙겨."| n2
  n1 -->|"2. 노래를 불러 드려."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/orso_mother.json:20` · 화자 오르소 케인

> 축제 거리 끝에서 오르소가 걸음을 멈춥니다. 앞에는 늙은 하프오크 여인이 굳은 채 서 있습니다. 흰 꽃을 던지려고 한 손을 들었고, 입은 누군가의 이름을 부르다 만 모양입니다. 「[sad]…엄마. 집 나와서 여기까지 15년 걸렸네. 빨리 온 편이지?[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (어머니의 다른 손에서 쪽지를 본다) | — | → [note](#node-note) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `27` |

### node note

`data/dialogues/orso_mother.json:36` · 화자 오르소 케인

> 쪽지에는 이렇게 적혀 있습니다. '오르소. 올해 이름 읽기 끝나면 술집에 가 볼게. 네 노래 들으러. 성가대 얘기는 안 할게. — 엄마' 오르소가 어머니의 굳은 입 모양을 천천히 따라 해 봅니다. 「[sad][slow]오. 르. 소.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 반지, 네가 챙겨. | — | → [ring](#node-ring) | 구현 완료 — 엔진 실행 | `43` |
| 2 | 노래를 불러 드려. | — | → [sing](#node-sing) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `50` |

### node ring

`data/dialogues/orso_mother.json:59` · 화자 오르소 케인 · **대화 끝**

> 오르소가 어머니 손가락의 반지를 잡습니다. 수백 번은 해 본 일일 텐데, 손이 자꾸 미끄러집니다. 「[sad]…왜 이렇게 안 빠져. [shake]시발.[/shake][/sad]」 그러다 반지가 빠집니다. 「[sad]기념품이야. 수집가는 늘 하나쯤 남기거든.[/sad]」 농담인데 웃는 사람이 없습니다. 반지가 있던 자리에는 눌린 자국이 하얗게 남았습니다.

도착 효과: 깃발 켬: [`orso_took_ring`](../10_World_State_and_Flags/flags_opqr.md#orso_took_ring)

### node sing

`data/dialogues/orso_mother.json:73` · 화자 오르소 케인 · **대화 끝**

> 오르소가 노래를 부릅니다. 술집 노래가 아니라 [wave]올루네 성가대의 저녁 노래[/wave], 15년 동안 부르지 않은 노래입니다. 악기 줄 하나가 반음 낮은데도 고치지 않고 끝까지 갑니다. 노래가 끝나고도 반지에는 손을 대지 않습니다. 「[sad]술집 노래는 술집에 와서 들어, 엄마. 온다며. 오늘은 엄마 노래야.[/sad]」

도착 효과: 깃발 켬: [`orso_sang_for_mother`](../10_World_State_and_Flags/flags_opqr.md#orso_sang_for_mother) / 경험치 +300(맵별 배율 적용)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [ring](#node-ring) | greet「(어머니의 다른 손에서 쪽지를 본다)」 → note「반지, 네가 챙겨.」 | 깃발 켬: [`orso_took_ring`](../10_World_State_and_Flags/flags_opqr.md#orso_took_ring) |
| [sing](#node-sing) | greet「(어머니의 다른 손에서 쪽지를 본다)」 → note「노래를 불러 드려.」 | 깃발 켬: [`orso_sang_for_mother`](../10_World_State_and_Flags/flags_opqr.md#orso_sang_for_mother)<br>경험치 +300(맵별 배율 적용) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`orso_took_ring`](../10_World_State_and_Flags/flags_opqr.md#orso_took_ring) | 대화 [camp_orso_act3/greet](../04_Dialogue_Database/camp_orso_act3.md#node-greet) 선택지 2 — 선택지 조건<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 ring (완료)<br>에필로그 `orso/orso_4` — 에필로그 장면 |
| [`orso_sang_for_mother`](../10_World_State_and_Flags/flags_opqr.md#orso_sang_for_mother) | 대화 [camp_orso_act3/greet](../04_Dialogue_Database/camp_orso_act3.md#node-greet) 선택지 1 — 선택지 조건<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 sang (완료)<br>에필로그 `orso/orso_3` — 에필로그 장면 |
