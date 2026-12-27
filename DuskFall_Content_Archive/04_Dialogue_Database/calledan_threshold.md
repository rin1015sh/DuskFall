# calledan_threshold — 칼레단 성문

| 항목 | 내용 |
|---|---|
| 화자 | 칼레단 성문 / The Gates of Calledan |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 4 · 선택지 3(조건 2, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/4 방문 |
| 원본 | `data/dialogues/calledan_threshold.json` |
| 기획 메모(원본 note_ko) | [2-20] 칼레단 성문 — 3막 문턱. 되돌릴 수 없음 경고. 2026-12-24: calledan 맵이 생겨 잠금(calledan_open)을 풀고 넘으면 travel. 점등인에게서 심지(knows_wick)를 듣기 전에는 닫혀 있다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [호박 평원](../02_World_and_Maps/amber_fields.md) 구역 「calledan_gate」(`calledan_gate`) · 조건이 맞는 동안 되풀이 | 꺼짐(`act3_started`) | `data/dialogues/calledan_threshold.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_threshold.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>칼레단 성문 앞입니다. 큰 해넘이제 때 …"]
  n1(["cross<br/>몇 걸음 만에 등 뒤가 조용해집니다. 돌…<br/>⚑act3_started<br/>→맵 이동"])
  class n1 fin
  n2(["shut<br/>힘껏 밀어 보지만 두 짝 문은 꿈쩍도 하…"])
  class n2 fin
  n3(["wait<br/>종소리의 여운이 조금 더 길어집니다. 왕…"])
  class n3 fin
  n0 -->|"🔒1. 넘는다. 저녁 들판에는 다시 못 …"| n1
  n0 -->|"🔒2. (문을 밀어 본다)"| n2
  n0 -->|"3. 아직이다. 들판에 볼일이 남았다."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_threshold.json:21` · 화자 칼레단 성문

> 칼레단 성문 앞입니다. 큰 해넘이제 때 걸어 둔 꽃 장식이 15년이 지났는데도 시들지 않았습니다. 문 너머에서는 종소리의 여운이 끊이지 않고 들려옵니다. [b]들어가면 저녁 들판으로 돌아올 수 없습니다.[/b] 깨우지 못한 사람도, 묻지 못한 질문도 이쪽에 남습니다. [gold]종은 기다려 주지 않습니다.[/gold]

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 넘는다. 저녁 들판에는 다시 못 온다. | `knows_wick` | → [cross](#node-cross) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `28` |
| 2 | (문을 밀어 본다) | 꺼짐(`knows_wick`) | → [shut](#node-shut) | 구현 완료 — 엔진 실행 | `38` |
| 3 | 아직이다. 들판에 볼일이 남았다. | — | → [wait](#node-wait) | 구현 완료 — 엔진 실행 | `48` |

### node cross

`data/dialogues/calledan_threshold.json:57` · 화자 칼레단 성문 · **대화 끝**

> 몇 걸음 만에 등 뒤가 조용해집니다. 돌아보니 문은 벌써 닫혀 있습니다. 거리에 사람이 가득한데, 돌바닥에 울리는 것은 당신들 발소리뿐입니다. 갓 구운 빵 냄새가 나서 보니, 빵집 주인이 쟁반을 든 채로 굳어 있습니다.

도착 효과: 깃발 켬: [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) / 맵 이동: [왕도 칼레단](../02_World_and_Maps/calledan.md)

### node shut

`data/dialogues/calledan_threshold.json:76` · 화자 칼레단 성문 · **대화 끝**

> 힘껏 밀어 보지만 두 짝 문은 꿈쩍도 하지 않습니다. 문틈으로 호박빛만 새어 나옵니다. 그래도 저녁 들판에 남은 일을 마저 볼 시간은 있습니다. 그리고 왕도 끝 언덕에 등불 하나가 켜져 있는 것이 보입니다.

### node wait

`data/dialogues/calledan_threshold.json:84` · 화자 칼레단 성문 · **대화 끝**

> 종소리의 여운이 조금 더 길어집니다. 왕도 끝 언덕에는 꺼진 가로등이 줄지어 있는데, 마지막 하나만 아직 켜져 있습니다. 그 아래에 누군가 서 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [cross](#node-cross) | greet「넘는다. 저녁 들판에는 다시 못 온다.」 | 깃발 켬: [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started)<br>맵 이동: [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| [shut](#node-shut) | greet「(문을 밀어 본다)」 | 변화 없음 |
| [wait](#node-wait) | greet「아직이다. 들판에 볼일이 남았다.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) | 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_bruna_act3](../04_Dialogue_Database/camp_bruna_act3.md) — 캠프 대화 조건<br>대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_iren_act3](../04_Dialogue_Database/camp_iren_act3.md) — 캠프 대화 조건<br>대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_isern_act3](../04_Dialogue_Database/camp_isern_act3.md) — 캠프 대화 조건<br>대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_leonic_act3](../04_Dialogue_Database/camp_leonic_act3.md) — 캠프 대화 조건<br>대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_orso_act3](../04_Dialogue_Database/camp_orso_act3.md) — 캠프 대화 조건<br>대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) — 캠프 대화 조건(꺼져 있어야 함)<br>대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 캠프 대화 조건<br>대화 [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) — 긴 휴식 장면 조건<br>대화 [night_anchor](../04_Dialogue_Database/night_anchor.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>대화 [night_border](../04_Dialogue_Database/night_border.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>대화 [night_tithe](../04_Dialogue_Database/night_tithe.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 act3<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 end_left (완료)<br>퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 시작<br>퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 gate<br>퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 end_gate (완료)<br>퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 end_unused (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 시작<br>종 `bell_5` — 종이 울리는 조건<br>동료끼리의 말 `banter_calledan_shadow` — 동료끼리의 말<br>동료끼리의 말 `banter_last_street` — 동료끼리의 말<br>동료끼리의 말 `banter_quiet_city` — 동료끼리의 말 |
