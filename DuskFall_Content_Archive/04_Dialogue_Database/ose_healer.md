# ose_healer — 치유사 오세

| 항목 | 내용 |
|---|---|
| 화자 | 치유사 오세 / Ose the Healer |
| 인물 | [치유사 오세](../03_NPC_Database/ose.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 4(조건 2, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/5 방문 |
| 원본 | `data/dialogues/ose_healer.json` |
| 기획 메모(원본 note_ko) | [2-02] 선 루트 물방앗간 — 피난민 치유사 오세. 부활(캠프지기와 같은 값). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 오세](../03_NPC_Database/ose.md)에게 말 걸기(칸 36,119) | `act1_refugees_saved` | `data/maps/amber_fields.json:574` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ose_healer.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「다친 사람이 있으면 데려와요. 여기선 …"]
  n1(["revived<br/>「…됐어요, 돌아왔어요. 숨이 느리죠? …"])
  class n1 fin
  n2(["bye<br/>「그럼 다행이고요. 천천히 가요. 여기선…"])
  class n2 fin
  n3(["heir<br/>오세가 저울 접시에 앉은 먼지를 후 불어…<br/>상점"])
  class n3 fin
  n4(["halda_gone<br/>「칼레단에 갔어요. 곡식을 얻어 온다고.…<br/>상점"])
  class n4 fin
  n0 -->|"1. 쓰러진 동료를 살려 주세요. (한…"| n1
  n0 -->|"🔒2. 할다가 안 보이네요."| n4
  n0 -->|"🔒3. 할다의 가게는요?"| n3
  n0 -->|"4. 고마워요. 지금은 다친 사람이 없…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ose_healer.json:13` · 화자 치유사 오세

> 「다친 사람이 있으면 데려와요. 여기선 피가 천천히 흘러요. 그래서 시간이 있어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 쓰러진 동료를 살려 주세요. (한 명에 금화 200닢) | 금화 200 필요 | → [revived](#node-revived)<br>쓰러진 동료를 되살림(캠프지기) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 할다가 안 보이네요. | `bell_5` 그리고 꺼짐(`dead_halda`) | → [halda_gone](#node-halda_gone) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 할다의 가게는요? | `dead_halda` | → [heir](#node-heir) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 고마워요. 지금은 다친 사람이 없어요. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |

### node revived

`data/dialogues/ose_healer.json:14` · 화자 치유사 오세 · **대화 끝**

> 「…됐어요, 돌아왔어요. 숨이 느리죠? 놀라지 말아요. 곧 제 속도를 찾을 거예요.」

### node bye

`data/dialogues/ose_healer.json:22` · 화자 치유사 오세 · **대화 끝**

> 「그럼 다행이고요. 천천히 가요. 여기선 다 그래요.」

### node heir

`data/dialogues/ose_healer.json:30` · 화자 치유사 오세 · **대화 끝**

> 오세가 저울 접시에 앉은 먼지를 후 불어 냅니다. 「제가 보고 있어요. 저울은 못 쓰겠더라고요. 할다가 어느 쪽을 누르고 있었는지 몰라서. …그냥 달라는 만큼 드려요. 뭐 드릴까요?」

도착 효과: 상점 열기: 물방앗간 보급

### node halda_gone

`data/dialogues/ose_healer.json:31` · 화자 치유사 오세 · **대화 끝**

> 「칼레단에 갔어요. 곡식을 얻어 온다고. 저울은 두고 갔어요. 돌아올 사람은 저울을 두고 가는 거래요. …물건은 제가 내드릴게요.」

도착 효과: 상점 열기: 물방앗간 보급

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [revived](#node-revived) | greet「쓰러진 동료를 살려 주세요. (한 명에 금화 2…」 | 변화 없음 |
| [bye](#node-bye) | greet「고마워요. 지금은 다친 사람이 없어요.」 | 변화 없음 |
| [heir](#node-heir) | greet「할다의 가게는요?」 | 상점 열기: 물방앗간 보급 |
| [halda_gone](#node-halda_gone) | greet「할다가 안 보이네요.」 | 상점 열기: 물방앗간 보급 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
