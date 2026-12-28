# vm_camp_night — 한밤

| 항목 | 내용 |
|---|---|
| 화자 | 한밤 / Dead of Night |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 9(조건 1, 판정 1) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 0/6 방문 |
| 원본 | `data/dialogues/vm_camp_night.json` |
| 기획 메모(원본 note_ko) | [1-14] 이후 밤(선택): 긴 휴식 중 피난민 캠프 남쪽 끝에 그림자가 든다. 달려가면 vm_night_raid로 vartan_march의 camp_night 구역에 적이 선다. 브루나가 곁에 있으면 노래로 재운다(종교 DC 13). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 30 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`act2_started`) 그리고 꺼짐(`vm_night_seen`) 그리고 `cut_vartan_arrive` | `data/dialogues/vm_camp_night.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/vm_camp_night.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>아래 캠프에서 냄비 두드리는 소리가 납니…<br/>⚑vm_night_seen"]
  n1["bruna<br/>브루나는 벌써 신발을 신고 있습니다. 「…"]
  n2["sung<br/>캠프 끝에 서서 셋째 절까지 부르자 풀 …<br/>⚑vm_night_sung"]
  n3["broken<br/>둘째 절에서 가사가 엉킵니다. 풀 위의 …"]
  n4["run<br/>언덕을 다 내려오기도 전에 보입니다. 꺼…"]
  n5["stay<br/>냄비 소리는 한참 뒤에 그칩니다. 아침에…<br/>⚑vm_night_ignored"]
  n0 -->|"1. 일어나! 아래로 내려간다."| n4
  n0 -->|"🔒2. 브루나, 저게 뭔지 알겠어?"| n1
  n0 -->|"3. (불에 장작을 더 넣고 돌아눕는다…"| n5
  n1 -->|"1. 성공: (브루나를 따라 부른다)  종교 지능 DC 13 "| n2
  n1 -.->|"1. 실패: (브루나를 따라 부른다)"| n3
  n1 -->|"2. 노래로 될 일이 아니야. 무기 들…"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/vm_camp_night.json:23` · 화자 한밤

> 아래 캠프에서 냄비 두드리는 소리가 납니다. 한 군데서 나던 것이 두 군데, 세 군데로 번집니다. 남쪽 끝 천막들의 불이 하나씩 꺼지고 있습니다. [whisper]바람은 불지 않습니다.[/whisper]

도착 효과: 깃발 켬: [`vm_night_seen`](../10_World_State_and_Flags/flags_stuv.md#vm_night_seen)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 일어나! 아래로 내려간다. | — | → [run](#node-run) | 구현 완료 — 엔진 실행 | `36` |
| 2 | 브루나, 저게 뭔지 알겠어? | [동행: bruna] | → [bruna](#node-bruna) | 구현 완료 — 엔진 실행 | `43` |
| 3 | (불에 장작을 더 넣고 돌아눕는다) | — | → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `53` |

### node bruna

`data/dialogues/vm_camp_night.json:62` · 화자 한밤

> 브루나는 벌써 신발을 신고 있습니다. 「묻어 준 사람이 없는 것들이에요. 자기 자리를 찾는 거예요. 자장가를 불러 주면 눕기도 해요. 같이 불러 줄래요? [smile]음은 틀려도 돼요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (브루나를 따라 부른다) | 🎲 종교(지능) DC 13 | 성공 → [sung](#node-sung)<br>실패 → [broken](#node-broken) | 구현 완료 — 엔진 실행 | `69` |
| 2 | 노래로 될 일이 아니야. 무기 들어. | — | → [run](#node-run) | 구현 완료 — 엔진 실행 | `82` |

### node sung

`data/dialogues/vm_camp_night.json:91` · 화자 한밤

> 캠프 끝에 서서 셋째 절까지 부르자 풀 위의 그림자들이 하나씩 짧아집니다. 마지막 하나는 천막 말뚝 옆에 오래 앉아 있다가 갑니다. 냄비를 든 아이가 묻습니다. 「갔어요?」 「잤어.」 브루나가 대답합니다.

도착 효과: 깃발 켬: [`vm_night_sung`](../10_World_State_and_Flags/flags_stuv.md#vm_night_sung) / 경험치 +150(맵별 배율 적용) / 공동체 평판 +1: 순례자들 — 밤에 캠프 끝에서 노래를 불러 주었다 / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (캠프로 돌아간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `122` |

### node broken

`data/dialogues/vm_camp_night.json:135` · 화자 한밤

> 둘째 절에서 가사가 엉킵니다. 풀 위의 그림자들이 노래를 듣다 말고 일제히 이쪽으로 고개를 돌립니다. 「[fear]괜찮아요, 괜찮아. …아니다, 안 괜찮네.[/fear]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (무기를 뽑는다) | — | 깃발 켬: [`vm_night_raid`](../10_World_State_and_Flags/flags_stuv.md#vm_night_raid) / 맵 이동: [바르탄 영지](../02_World_and_Maps/vartan_march.md) / 대화 끝 | 구현 완료 — 엔진 실행 | `142` |

### node run

`data/dialogues/vm_camp_night.json:164` · 화자 한밤

> 언덕을 다 내려오기도 전에 보입니다. 꺼진 모닥불 사이로 사람 키 두 배쯤 되는 그림자들이 서 있는데, 그림자를 드리운 사람은 없습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (불 꺼진 천막 쪽으로 달린다) | — | 깃발 켬: [`vm_night_raid`](../10_World_State_and_Flags/flags_stuv.md#vm_night_raid) / 맵 이동: [바르탄 영지](../02_World_and_Maps/vartan_march.md) / 대화 끝 | 구현 완료 — 엔진 실행 | `171` |

### node stay

`data/dialogues/vm_camp_night.json:193` · 화자 한밤

> 냄비 소리는 한참 뒤에 그칩니다. 아침에 내려다보니 남쪽 끝 천막 두 채가 걷혀 있습니다. 바퀴 자국은 새로 나지 않았습니다.

도착 효과: 깃발 켬: [`vm_night_ignored`](../10_World_State_and_Flags/flags_stuv.md#vm_night_ignored) / 공동체 평판 -1: 순례자들 — 냄비 소리를 듣고도 내려오지 않았다

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (짐을 챙긴다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `215` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`vm_night_seen`](../10_World_State_and_Flags/flags_stuv.md#vm_night_seen) | 이 대화 안에서만 쓰임 |
| [`vm_night_sung`](../10_World_State_and_Flags/flags_stuv.md#vm_night_sung) | 대화 [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md) — 시작 노드 갈림(sung) |
| [`vm_night_raid`](../10_World_State_and_Flags/flags_stuv.md#vm_night_raid) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 늘어진 그림자(`vm_night_0`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 늘어진 그림자(`vm_night_1`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 늘어진 그림자(`vm_night_2`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 호박 망령(`vm_night_3`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md) 화면 `mood0` — 빛과 색이 바뀜<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 camp_night — 구역 정리로 세는 조건 |
| [`vm_night_ignored`](../10_World_State_and_Flags/flags_stuv.md#vm_night_ignored) | 대화 [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md) — 시작 노드 갈림(ignored) |
