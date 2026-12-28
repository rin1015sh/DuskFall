# iren_shelter_guard — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 5(조건 0, 판정 1) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 4/5 방문 |
| 원본 | `data/dialogues/iren_shelter_guard.json` |
| 기획 메모(원본 note_ko) | [C-이렌-2] 적 갈래 — 이렌을 데려오지도 물러나게 하지도 않았을 때(!iren_recruited·!iren_withdrew) 쉼터 계단 아래를 지킨다. 설득 18이면 물러남(iren_withdrew — 첫 줄 앞 NPC로 바뀌어 iren_hospice가 열린다), 실패면 저녁의 집 전체 적대. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 100,49) | 꺼짐(`iren_recruited`) 그리고 꺼짐(`iren_withdrew`) | `data/maps/house_of_evening.json:132` |
| 구역 진입: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 구역 「shelter_stairs」(`shelter_stairs`) · 필요한 인물 `iren_guard` · 우선순위 2 | 조건 없음(항상) | `data/dialogues/iren_shelter_guard.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/iren_shelter_guard.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>계단 아래에서 흰 천을 두른 기사가 길을…<br/>⚑iren_met<br/>⚑iren_went_home"]
  n1["hands<br/>이렌이 얼른 손을 등 뒤로 숨깁니다. 「…"]
  n2(["stood_aside<br/>이렌의 가슴이 멎었다가 다시 움직입니다.…<br/>⚑iren_withdrew"])
  class n2 fin
  n3(["blocked<br/>이렌이 천천히 검을 뽑습니다. 그러면서도…<br/>⚔ 전투"])
  class n3 fight
  n4(["leave<br/>이렌은 당신에게 고개를 숙여 인사합니다.…"])
  class n4 fin
  n0 -->|"1. 성공: 당신이 데려온 사람들, 지금 닳고…  설득 매력 DC 18 "| n2
  n0 -.->|"1. 실패: 당신이 데려온 사람들, 지금 닳고…"| n3
  n0 -->|"2. 당신 손끝, 비쳐 보여요."| n1
  n0 -->|"3. 비켜. 안 비키면 밀고 간다."| n3
  n0 -->|"4. (돌아선다)"| n4
  n1 -->|"1. 등불은 저 뒤예요."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/iren_shelter_guard.json:10` · 화자 이렌 콜

> 계단 아래에서 흰 천을 두른 기사가 길을 막고 서 있습니다. 헌납의 밤에 본 얼굴입니다. 「여기는 쉬는 곳이에요. 소란을 피우실 거면, 돌아가 주세요. …부탁드려요.」

도착 효과: 깃발 켬: [`iren_met`](../10_World_State_and_Flags/flags_ghij.md#iren_met) / 깃발 켬: [`iren_went_home`](../10_World_State_and_Flags/flags_ghij.md#iren_went_home)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요. | 🎲 설득(매력) DC 18 | 성공 → [stood_aside](#node-stood_aside)<br>실패 → [blocked](#node-blocked) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `11` |
| 2 | 당신 손끝, 비쳐 보여요. | — | → [hands](#node-hands) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 3 | 비켜. 안 비키면 밀고 간다. | — | → [blocked](#node-blocked) | 구현 완료 — 줄거리 시뮬레이션(fight, x_erase)* · 엔진 실행 | `13` |
| 4 | (돌아선다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node hands

`data/dialogues/iren_shelter_guard.json:16` · 화자 이렌 콜

> 이렌이 얼른 손을 등 뒤로 숨깁니다. 「[wary]등불 때문에 그래요. 계단 어두우니 조심하세요.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 등불은 저 뒤예요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |

### node stood_aside

`data/dialogues/iren_shelter_guard.json:19` · 화자 이렌 콜 · **대화 끝**

> 이렌의 가슴이 멎었다가 다시 움직입니다. 「[fear]…첫 줄이요. 제가 처음 모셔 온 분들이 거기 계세요. 혼자서는 못 보겠더라고요. [slow]같이… 가 주세요.[/slow][/fear]」

도착 효과: 깃발 켬: [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew) / 경험치 +200(맵별 배율 적용)

### node blocked

`data/dialogues/iren_shelter_guard.json:20` · 화자 이렌 콜 · **대화 끝**

> 이렌이 천천히 검을 뽑습니다. 그러면서도 목소리는 조금도 커지지 않습니다. 「[sad]못 비켜요. 저 안을 보면, 제가 못 서 있을 것 같아서요. 미안해요. 쉬게 해 드릴게요. …수사님들, 이쪽이에요.[/sad]」

도착 효과: **전투 시작/적대**: 이렌 콜와 그 세력

### node leave

`data/dialogues/iren_shelter_guard.json:21` · 화자 이렌 콜 · **대화 끝**

> 이렌은 당신에게 고개를 숙여 인사합니다. 하지만 길에서 비키지는 않습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [stood_aside](#node-stood_aside) | greet「당신이 데려온 사람들, 지금 닳고 있어요. 같이…」(성공) | 깃발 켬: [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew)<br>경험치 +200(맵별 배율 적용) |
| [blocked](#node-blocked) ⚔ | greet「당신이 데려온 사람들, 지금 닳고 있어요. 같이…」(실패) | **전투 시작/적대**: 이렌 콜와 그 세력 |
| [leave](#node-leave) | greet「(돌아선다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`iren_met`](../10_World_State_and_Flags/flags_ghij.md#iren_met) | ⚠ 쓰는 곳 없음 |
| [`iren_went_home`](../10_World_State_and_Flags/flags_ghij.md#iren_went_home) | [숲속 캠프](../02_World_and_Maps/camp.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew) | 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) — 구역 진입 대화 조건<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 4 — 선택지 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_guard`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md)(`tithe_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 시작<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 withdrew |
