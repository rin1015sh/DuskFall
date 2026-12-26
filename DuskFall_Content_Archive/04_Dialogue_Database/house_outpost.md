# house_outpost — 오렐 수사

| 항목 | 내용 |
|---|---|
| 화자 | 오렐 수사 / Brother Orel |
| 인물 | [오렐 수사](../03_NPC_Database/orel.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 13(조건 2, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 13/13 실행, 줄거리 시뮬레이션이 노드 8/8 방문 |
| 원본 | `data/dialogues/house_outpost.json` |
| 기획 메모(원본 note_ko) | [1-16] 바르탄 영지의 저녁의 집 출장소. 오렐 수사. '치료' 제안(표면 목표 1), 헌납의 실마리, 이렌 첫 등장. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오렐 수사](../03_NPC_Database/orel.md)에게 말 걸기(칸 24,70) | 조건 없음(항상) | `data/maps/vartan_march.json:347` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/house_outpost.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「어서 오십시오. 지치셨지요. 저녁의 집…"]
  n1["cure<br/>오렐이 당신 손등의 반원을 보더니 들고 …<br/>⚑house_cure_offered"]
  n2["free<br/>「저녁은 값을 받지 않습니다. 다만, 음…"]
  n3["what<br/>「요양원입니다. 죽어 가는 분들을 저녁 …"]
  n4["convoy<br/>「원하는 분들만 모십니다.」 오렐은 공연…<br/>⚑heard_lord_sends"]
  n5["rehearsed<br/>오렐의 미소가 그 자리에 굳습니다. 「……"]
  n6["iren<br/>「이렌 경이세요. 저녁의 집의 기사님이십…<br/>⚑met_iren"]
  n7(["leave<br/>「저녁은 기다립니다.」"])
  class n7 fin
  n0 -->|"1. 이 낙인을 고칠 수 있다던데요."| n1
  n0 -->|"2. 저녁의 집은 뭐 하는 곳이에요?"| n3
  n0 -->|"3. 경계 안으로 사람을 데려간다면서요…"| n4
  n0 -->|"🔒4. 그 말, 몇 번이나 해 봤어요?"| n5
  n0 -->|"🔒5. 입구의 기사는 누구예요?"| n6
  n0 -->|"6. 다음에요."| n7
  n1 -->|"1. 공짜는 아닐 거 아니에요."| n2
  n1 -->|"2. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  n5 -->|"1. (다른 걸 묻는다)"| n0
  n6 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/house_outpost.json:13` · 화자 오렐 수사

> 「[smile]어서 오십시오. 지치셨지요. 저녁의 집은 누구도 서두르게 하지 않습니다. 차 한 잔 드릴까요?[/smile]」

자동 판정(숨은 굴림) 통찰 DC 14 성공 → 태그 [`orel_rehearsed`](../10_World_State_and_Flags/flags_opqr.md#orel_rehearsed), 덧붙는 글:

> 수사는 천막 자락이 다 걷히기도 전에 '지치셨지요'라고 말했습니다. 눈도 당신이 아니라 찻잔에 가 있습니다. 아무래도 누가 들어오든 하는 말인 것 같습니다.

자동 판정(숨은 굴림) 감지 DC 12 성공 → 태그 [`saw_iren_pause`](../10_World_State_and_Flags/flags_stuv.md#saw_iren_pause), 덧붙는 글:

> 천막 입구에 선 기사가 숨이 멎은 것처럼 잠깐 굳었다가, 다시 숨을 쉽니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이 낙인을 고칠 수 있다던데요. | — | → [cure](#node-cure) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `42` |
| 2 | 저녁의 집은 뭐 하는 곳이에요? | — | → [what](#node-what) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `49` |
| 3 | 경계 안으로 사람을 데려간다면서요. | — | → [convoy](#node-convoy) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `56` |
| 4 | 그 말, 몇 번이나 해 봤어요? | `orel_rehearsed` | → [rehearsed](#node-rehearsed) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `63` |
| 5 | 입구의 기사는 누구예요? | `saw_iren_pause` | → [iren](#node-iren) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `73` |
| 6 | 다음에요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `83` |

### node cure

`data/dialogues/house_outpost.json:92` · 화자 오렐 수사

> 오렐이 당신 손등의 반원을 보더니 들고 있던 찻주전자를 내려놓습니다. 「[smile]물론입니다. 아, 축복받은 표식이군요. 이건 병이 아니라 부르심입니다. 본원에 가시면 원장님께서 그 짐을 내려 주실 겁니다. 경계 안, 사흘 걸음입니다. …원장님 말씀으로는요.[/smile]」

도착 효과: 깃발 켬: [`house_cure_offered`](../10_World_State_and_Flags/flags_ghij.md#house_cure_offered)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 공짜는 아닐 거 아니에요. | — | → [free](#node-free) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `105` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `112` |

### node free

`data/dialogues/house_outpost.json:121` · 화자 오렐 수사

> 「저녁은 값을 받지 않습니다. 다만, 음, 가시는 길에 함께 갈 분들이 있어요. 아픈 분들이요. 호위를 서 주시면 저희야 감사하지요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `128` |

### node what

`data/dialogues/house_outpost.json:137` · 화자 오렐 수사

> 「요양원입니다. 죽어 가는 분들을 저녁 안으로 모십니다. 시간이 멈추어 아프지 않습니다. 끝을 조금 미루는 것뿐입니다. 누구에게나 미룰 권리가 있습니다.」 오렐은 단숨에 거기까지 말하고 나서야 숨을 쉽니다. 「[smile]…저는 이 대목이 제일 좋아요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `144` |

### node convoy

`data/dialogues/house_outpost.json:153` · 화자 오렐 수사

> 「[wary]원하는 분들만 모십니다.[/wary]」 오렐은 공연히 찻잔을 반 바퀴 돌립니다. 그 말만으로는 마음에 걸리는 모양입니다. 「…대부분은요. 영주님께서 보내 주시는 분들도 있어요. 영주님은 정말 좋은 분이세요.」

도착 효과: 깃발 켬: [`heard_lord_sends`](../10_World_State_and_Flags/flags_ghij.md#heard_lord_sends)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `166` |

### node rehearsed

`data/dialogues/house_outpost.json:175` · 화자 오렐 수사

> 오렐의 미소가 그 자리에 굳습니다. 「[surprise]…[slow]수천 번이요.[/slow] 돌아가시는 분들께 같은 말을 수천 번. 이상한가요? 장례 사제들도 같은 노래를 부르잖아요. 어서 오십… 아, 이건 했지요.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `182` |

### node iren

`data/dialogues/house_outpost.json:191` · 화자 오렐 수사

> 「이렌 경이세요. 저녁의 집의 기사님이십니다. 저희 첫 환자이기도 하셨고요. 경계 밖에 너무 계시면 안 되는 분이라… 아, 이건 문구에 없는 말이네요.」

도착 효과: 깃발 켬: [`met_iren`](../10_World_State_and_Flags/flags_klmn.md#met_iren)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `204` |

### node leave

`data/dialogues/house_outpost.json:213` · 화자 오렐 수사 · **대화 끝**

> 「저녁은 기다립니다.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「다음에요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`orel_rehearsed`](../10_World_State_and_Flags/flags_opqr.md#orel_rehearsed) | 이 대화 안에서만 쓰임 |
| [`saw_iren_pause`](../10_World_State_and_Flags/flags_stuv.md#saw_iren_pause) | 이 대화 안에서만 쓰임 |
| [`house_cure_offered`](../10_World_State_and_Flags/flags_ghij.md#house_cure_offered) | 대화 [abbess_serei/greet](../04_Dialogue_Database/abbess_serei.md#node-greet) 선택지 1 — 선택지 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `house_cure_offered` — 맵 변화: unlock<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `cloister` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `chapel` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `abbess_hall` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `dormitory` — 출입 허락 조건<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 cure<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 시작<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 offer |
| [`heard_lord_sends`](../10_World_State_and_Flags/flags_ghij.md#heard_lord_sends) | 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 lord<br>퀘스트 [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) — 퀘스트 시작<br>퀘스트 [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) — 퀘스트 단계 sends |
| [`met_iren`](../10_World_State_and_Flags/flags_klmn.md#met_iren) | 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 iren |
