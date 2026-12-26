# shelter_threshold — 원장 세레이 담

| 항목 | 내용 |
|---|---|
| 화자 | 원장 세레이 담 / Abbess Serei Dahm |
| 인물 | [원장 세레이 담](../03_NPC_Database/serei.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 1(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/shelter_threshold.json` |
| 기획 메모(원본 note_ko) | [2-05] 지하 쉼터 문턱(원장 없이 몰래 들어섰을 때). 세레이가 촛불을 들고 내려온다 — serei_went_down(쉼터 스폰으로 바뀜, 다음 대화는 shelter 노드). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 구역 「지하 쉼터」(`shelter`) · 우선순위 1 | 꺼짐(`serei_went_down`) | `data/dialogues/shelter_threshold.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [rows](#node-rows) | `data/dialogues/shelter_threshold.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["rows<br/>계단을 다 내려오자 긴 홀 여섯이 나타나…"]
  n1(["steps<br/>등 뒤에서 촛불이 다가옵니다. 원장 세레…<br/>⚑serei_went_down"])
  class n1 fin
  n0 -->|"1. (가까운 얼굴 앞에 손을 대 본다…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node rows

`data/dialogues/shelter_threshold.json:21` · 화자 원장 세레이 담

> 계단을 다 내려오자 긴 홀 여섯이 나타나고, 홀마다 사람들이 줄지어 서 있습니다. 이렇게 많은데 숨소리가 들리지 않습니다. 천장 가운데에는 등불 하나가 해 질 녘 빛으로 타고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까운 얼굴 앞에 손을 대 본다) | — | → [steps](#node-steps) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `28` |

### node steps

`data/dialogues/shelter_threshold.json:37` · 화자 원장 세레이 담 · **대화 끝**

> 등 뒤에서 촛불이 다가옵니다. 원장 세레이가 계단을 내려오고 있습니다. 몰래 들어온 당신을 보고도 놀라거나 화난 기색이 없습니다. 「[smile]여기까지 오셨어요? 어두우셨겠다. 괜찮아요, 깨는 분은 없어요. 이리 오세요. 보여 드릴게요.[/smile]」

도착 효과: 깃발 켬: [`serei_went_down`](../10_World_State_and_Flags/flags_stuv.md#serei_went_down)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [steps](#node-steps) | rows「(가까운 얼굴 앞에 손을 대 본다)」 | 깃발 켬: [`serei_went_down`](../10_World_State_and_Flags/flags_stuv.md#serei_went_down) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`serei_went_down`](../10_World_State_and_Flags/flags_stuv.md#serei_went_down) | 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(shelter)<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_below`) — 인물·적 등장 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `cloister` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `chapel` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `abbess_hall` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `dormitory` — 출입 허락 조건 |
