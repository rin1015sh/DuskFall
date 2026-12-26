# nh_wyvern — 벼랑의 푸른 어미

| 항목 | 내용 |
|---|---|
| 화자 | 벼랑의 푸른 어미 / The Blue Mother of the Cliff |
| 인물 | [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md) |
| 상태 | **구현 완료** |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 태도 | hostile |
| 규모 | 노드 4 · 선택지 4(조건 2, 판정 1) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/nh_wyvern.json` |
| 기획 메모(원본 note_ko) | 알을 돌려주면 떠난다(게르트에게 알 이야기를 했으면 판정 없이). 아니면 낭떠러지 위의 싸움. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)에게 말 걸기(칸 67,31) | 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`) | `data/maps/noonhold.json:306` |
| 구역 진입: [한낮 수도원](../02_World_and_Maps/noonhold.md) 구역 「와이번 둥지」(`wyvern_nest`) · 필요한 인물 `wyvern_mother` | 꺼짐(`nh_wyvern_slain`) 그리고 꺼짐(`nh_wyvern_left`) | `data/dialogues/nh_wyvern.json:8` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/nh_wyvern.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>커다란 날개가 해를 가립니다. 와이번은 …"]
  n1(["startle<br/>알이 돌에 부딪쳐 딱 소리를 냅니다. 그…"])
  class n1 fin
  n2["calm<br/>와이번이 알의 뾰족한 쪽부터 둥근 쪽까지…"]
  n3(["fight<br/>와이번이 날개를 활짝 펴자, 자갈이 벼랑…"])
  class n3 fin
  n0 -->|"🔒1. 성공: (알을 꺼내 바닥에 내려놓고 물러…  동물 조련 지혜 DC 11 "| n2
  n0 -.->|"🔒1. 실패: (알을 꺼내 바닥에 내려놓고 물러…"| n1
  n0 -->|"🔒2. (알을 앞으로 든 채 눈을 맞추지…"| n2
  n0 -->|"3. (무기를 든다)"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/nh_wyvern.json:11` · 화자 벼랑의 푸른 어미

> 커다란 날개가 해를 가립니다. 와이번은 빈 알자리를 몸으로 감싸고 앉아 있고, 배에는 [red]부러진 화살대[/red]가 박혀 있습니다. 당신을 보고 머리를 낮추지만, 아직 달려들지는 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (알을 꺼내 바닥에 내려놓고 물러선다) | `nh_has_egg`<br>🎲 동물 조련(지혜) DC 11 | 성공 → [calm](#node-calm)<br>실패 → [startle](#node-startle) | 구현 완료 — 엔진 실행 | `11` |
| 2 | (알을 앞으로 든 채 눈을 맞추지 않는다) | `nh_has_egg` 그리고 `nh_egg_known` | → [calm](#node-calm) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (무기를 든다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `11` |

### node startle

`data/dialogues/nh_wyvern.json:12` · 화자 벼랑의 푸른 어미 · **대화 끝**

> 알이 돌에 부딪쳐 [b]딱[/b] 소리를 냅니다. 그 소리에 어미의 눈이 뒤집힙니다. 와이번은 뒷발로 알을 채어 등 뒤에 놓고, 곧장 당신에게 달려듭니다.

도착 효과: 대화 끝

### node calm

`data/dialogues/nh_wyvern.json:13` · 화자 벼랑의 푸른 어미

> 와이번이 알의 뾰족한 쪽부터 둥근 쪽까지 천천히 냄새를 맡습니다. 그러다 목 안쪽에서 [wave]낮은 소리[/wave]를 내자, 알 속에서 [whisper]똑같은 소리가 대답합니다.[/whisper] 어미는 알을 발에 쥐고 벼랑 끝으로 걸어가 그대로 날아오릅니다. 빈 둥지에는 빠진 앞니 하나가 남아 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (앞니를 집는다) | — | 평화: 세력 `nh_wyvern` 전체이(가) 중립이 됨 / 깃발 켬: [`nh_wyvern_left`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_left) / 아이템 얻음: [날개의 부적](../07_Item_and_Equipment_Database/magic_accessories.md#wing_charm) ×1 / 경험치 +110(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node fight

`data/dialogues/nh_wyvern.json:14` · 화자 벼랑의 푸른 어미 · **대화 끝**

> 와이번이 날개를 활짝 펴자, 자갈이 벼랑 아래로 굴러 떨어집니다. 귀를 기울여도 바닥에 닿는 소리가 [fade]좀처럼 들리지 않습니다.[/fade]

도착 효과: 대화 끝

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [startle](#node-startle) | greet「(알을 꺼내 바닥에 내려놓고 물러선다)」(실패) | 대화 끝 |
| [fight](#node-fight) | greet「(무기를 든다)」 | 대화 끝 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 오르소 케인 | `nh_wyvern_left` | 들었어? 껍데기 안에서 대답을 하더라니까! 이야, 아직 나오지도 않은 녀석이 무대 체질이야. | `data/dialogues/nh_wyvern.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`nh_wyvern_left`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_left) | 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 시작 노드 갈림(left)<br>대화 [nh_gert](../04_Dialogue_Database/nh_gert.md) — 대화 뒤 한마디 조건(orso)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md)(`wyvern_mother`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 벼랑의 푸른 어미(`wyvern_baited`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake` — 장치 사용 조건(꺼져 있어야 함)<br>퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) — 퀘스트 단계 left (완료) |
