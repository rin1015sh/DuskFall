# camp_tis_act1 — 티스 마르로우

| 항목 | 내용 |
|---|---|
| 화자 | 티스 마르로우 / Tis Marrow |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 18(조건 6, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 18/18 실행, 줄거리 시뮬레이션이 노드 9/12 방문 |
| 원본 | `data/dialogues/camp_tis_act1.json` |
| 기획 메모(원본 note_ko) | 1막 캠프 대화(티스). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 10 | 꺼짐(`act2_started`) | `data/dialogues/camp_tis_act1.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_tis_act1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>티스가 손가락 사이로 동전을 굴리고 있습…"]
  n1["father<br/>「열여섯. 경계가 우리 마을을 스치고 간…<br/>⚑tis_told_father"]
  n2["voiced<br/>티스가 장갑 낀 손을 반대쪽 겨드랑이에 …<br/>⚑tis_voice_scared"]
  n3["told<br/>「후련하긴. 단골을 하나 날렸는데. …근…"]
  n4["coerced<br/>「어머, 사과? 협박범이 사과하는 건 처…"]
  n5["covered<br/>「아빠 약값. …농담이야.」 동전이 손가…"]
  n6["outconned<br/>「형편없었지. 눈썹이 다 불던데. 근데 …"]
  n7["daily<br/>「어디 보자아. 저녁. 내일도 저녁. 모…"]
  n8(["leave<br/>「잘 자. 코 골면 흉내 낼 거야.」"])
  class n8 fin
  n9["close<br/>티스가 당신의 손바닥에 동전을 놓고, 그…"]
  n10(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n10 fin
  n11(["close_end<br/>티스는 까닭을 묻지 않습니다. 물어도 되…<br/>⚑ended_tis"])
  class n11 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n9
  n0 -->|"2. 목소리 흉내, 언제부터 했어?"| n1
  n0 -->|"🔒3. 이다 씨 남편 목소리… 그거 뭐였…"| n2
  n0 -->|"🔒4. 이다 씨한테 사실대로 말했잖아. …"| n3
  n0 -->|"🔒5. 협박한 거, 미안해."| n4
  n0 -->|"🔒6. 산적 자루는 왜 털었어? 걸리면 …"| n5
  n0 -->|"🔒7. 내 거짓말이 그렇게 형편없었어?"| n6
  n0 -->|"8. 점쟁이님, 내일 날씨는요?"| n7
  n0 -->|"9. 그만 자자."| n8
  n1 -->|"1. (동전이 다시 구를 때까지 기다린…"| n0
  n2 -->|"1. (더 묻지 않는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  n5 -->|"1. (다른 걸 묻는다)"| n0
  n6 -->|"1. (다른 걸 묻는다)"| n0
  n7 -->|"1. (다른 걸 묻는다)"| n0
  n9 -->|"1. (그대로 조금 더 있는다)"| n10
  n9 -->|"2. …할 말이 있어요. 우리, 그만해…"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_tis_act1.json:10` · 화자 티스 마르로우

> 티스가 손가락 사이로 동전을 굴리고 있습니다. 당신이 다가가는 동안 한 번도 떨어뜨리지 않습니다. 「[grin]왜, 점 봐 줄까? 동료 할인 있어. 1할.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: tis] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight, talk) · 엔진 실행 | `10` |
| 2 | 목소리 흉내, 언제부터 했어? | — | → [father](#node-father) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | 이다 씨 남편 목소리… 그거 뭐였어? | `tis_widow_voiced` | → [voiced](#node-voiced) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 이다 씨한테 사실대로 말했잖아. 후련해? | `tis_widow_told` | → [told](#node-told) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `10` |
| 5 | 협박한 거, 미안해. | `tis_coerced` | → [coerced](#node-coerced) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 6 | 산적 자루는 왜 털었어? 걸리면 죽었을 텐데. | `tis_covered` | → [covered](#node-covered) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `10` |
| 7 | 내 거짓말이 그렇게 형편없었어? | `tis_outconned` | → [outconned](#node-outconned) | 구현 완료 — 엔진 실행 | `10` |
| 8 | 점쟁이님, 내일 날씨는요? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 9 | 그만 자자. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node father

`data/dialogues/camp_tis_act1.json:11` · 화자 티스 마르로우

> 「열여섯. 경계가 우리 마을을 스치고 간 밤에, 아침에 보니 엄마가 없었어. 아빠가 하도 울길래 커튼 뒤에서 '[wave]나 여기 있어, 페르. 자.[/wave]' 했지. 자더라.」 쉬지 않고 구르던 동전이 여기서 멈춥니다. 「[sad]그 뒤로 매일 밤. 요즘 아빠는 엄마 사라진 걸 날마다 처음 들어. 지금은 옆집 아줌마가 대신해 줘. 나보다 못해. 음이 반이나 높다니까.[/sad]」

도착 효과: 깃발 켬: [`tis_told_father`](../10_World_State_and_Flags/flags_stuv.md#tis_told_father)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (동전이 다시 구를 때까지 기다린다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node voiced

`data/dialogues/camp_tis_act1.json:12` · 화자 티스 마르로우

> 티스가 장갑 낀 손을 반대쪽 겨드랑이에 끼워 감춥니다. 말이 평소보다 빠릅니다. 「몰라. [tremble]모른다고.[/tremble] 나 바렌 씨 결혼식 안 갔어, 넘어진 것도 처음 들었어, 근데 그게 내 입에서 막 나오는데 어떡해. 사라진 사람들 목소리면… 그 사람들 아직 어딘가 있다는 거잖아. 좋은 소식이야, 그거? 난 모르겠어.」

도착 효과: 깃발 켬: [`tis_voice_scared`](../10_World_State_and_Flags/flags_stuv.md#tis_voice_scared)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (더 묻지 않는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `12` |

### node told

`data/dialogues/camp_tis_act1.json:13` · 화자 티스 마르로우

> 「후련하긴. 단골을 하나 날렸는데. …근데 이상하게 가벼워.」 그렇게 말해 놓고 티스는 웃어 버립니다. 「[grin]이러다 정직해지면 어떡해. 굶어 죽어.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `13` |

### node coerced

`data/dialogues/camp_tis_act1.json:14` · 화자 티스 마르로우

> 「[grin]어머, 사과? 협박범이 사과하는 건 처음 보네. 이건 값을 어떻게 매기나.[/grin]」 티스가 진짜인지 확인하듯 동전을 깨물어 봅니다. 「[smile]…받아 줄게. 이자 붙여서.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node covered

`data/dialogues/camp_tis_act1.json:15` · 화자 티스 마르로우

> 「아빠 약값. …농담이야.」 동전이 손가락 위를 두 번 더 구르는 동안 티스는 말이 없습니다. 아무래도 농담만은 아닌 것 같습니다. 「반은 진짜. 반값 할인.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `15` |

### node outconned

`data/dialogues/camp_tis_act1.json:16` · 화자 티스 마르로우

> 「[grin]형편없었지. 눈썹이 다 불던데. 근데 말이야, 거짓말 못하는 손님은 외상을 줘도 돼. 외상 주면 안 되는 건 잘하는 놈들이지. 나 같은.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `16` |

### node daily

`data/dialogues/camp_tis_act1.json:17` · 화자 티스 마르로우

> 「[grin]어디 보자아. 저녁. 내일도 저녁. 모레도 저녁. 점쟁이 하기 참 쉬운 동네야. 동전 한 닢.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |

### node leave

`data/dialogues/camp_tis_act1.json:18` · 화자 티스 마르로우 · **대화 끝**

> 「[grin]잘 자. 코 골면 흉내 낼 거야.[/grin]」

### node close

`data/dialogues/camp_tis_act1.json:19` · 화자 티스 마르로우

> 티스가 당신의 손바닥에 동전을 놓고, 그 위에 제 손을 덮습니다. 「[smile]앞이면 네가 안고, 뒤면 내가 안고.[/smile]」 동전은 확인하지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `19` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight, talk) · 엔진 실행 | `19` |

### node close_stay

`data/dialogues/camp_tis_act1.json:20` · 화자 티스 마르로우 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_tis_act1.json:21` · 화자 티스 마르로우 · **대화 끝**

> 티스는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_tis`](../10_World_State_and_Flags/flags_def.md#ended_tis) / {"type": "favor", "who": "tis", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「그만 자자.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_tis`](../10_World_State_and_Flags/flags_def.md#ended_tis)<br>{"type": "favor", "who": "tis", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tis_told_father`](../10_World_State_and_Flags/flags_stuv.md#tis_told_father) | 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 father |
| [`tis_voice_scared`](../10_World_State_and_Flags/flags_stuv.md#tis_voice_scared) | 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 scared |
| [`ended_tis`](../10_World_State_and_Flags/flags_def.md#ended_tis) | 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함) |
