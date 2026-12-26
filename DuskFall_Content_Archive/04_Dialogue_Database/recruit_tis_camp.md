# recruit_tis_camp — 티스 마르로우

| 항목 | 내용 |
|---|---|
| 화자 | 티스 마르로우 / Tis Marrow |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 4 · 선택지 4(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/4 방문 |
| 원본 | `data/dialogues/recruit_tis_camp.json` |
| 기획 메모(원본 note_ko) | [1-14] 통행소에서 달아난 티스(tis_fled_toll)가 바르탄 캠프 과부 이다 곁에 있음. 재영입. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)에게 말 걸기(칸 59,105) | `tis_fled_toll` 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`) | `data/maps/vartan_march.json:310` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_tis_camp.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「어머, 고자질쟁이네. 덕분에 자루는 반…"]
  n1["mark<br/>티스가 장갑을 벗어 손등을 보여 줍니다.…"]
  n2(["join<br/>「좋아. 서로 등은 봐 주자. 지갑은 각…<br/>⚑tis_recruited<br/>＋동료"])
  class n2 fin
  n3(["leave<br/>「매정하네. 다리 얘기, 한 번에 한 닢…"])
  class n3 fin
  n0 -->|"1. 무서워서 못 살겠네. 가자."| n2
  n0 -->|"2. 농담 말고. 손등 그거 때문이지?"| n1
  n0 -->|"3. 떠들어. 난 너 안 데려가."| n3
  n1 -->|"1. 혼자 안 있어도 돼. 가자."| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_tis_camp.json:13` · 화자 티스 마르로우

> 「[grin]어머, 고자질쟁이네. 덕분에 자루는 반밖에 못 챙겼잖아.[/grin]」 티스가 장부라도 펴는 것처럼 당신 앞에 손바닥을 펴 보입니다. 「[grin]그러니까 이번엔 내가 협박할게. '안 데려가면 다리 밑 일 다 떠들고 다닌다.' 어때, 무섭지? 데려갈 거지?[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무서워서 못 살겠네. 가자. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 농담 말고. 손등 그거 때문이지? | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `27` |
| 3 | 떠들어. 난 너 안 데려가. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `34` |

### node mark

`data/dialogues/recruit_tis_camp.json:43` · 화자 티스 마르로우

> 티스가 장갑을 벗어 손등을 보여 줍니다. 「[sad]…응. 혼자 있으니까 [tremble]무섭더라.[/tremble][/sad]」 장갑을 도로 끼는데 한 번에 들어가지 않아 두 번 만에야 낍니다. 「무섭다고 한 거 어디 가서 말하지 마. 장사 망해.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 혼자 안 있어도 돼. 가자. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `50` |

### node join

`data/dialogues/recruit_tis_camp.json:59` · 화자 티스 마르로우 · **대화 끝**

> 「[smile]좋아. 서로 등은 봐 주자. 지갑은 각자 보고.[/smile]」

도착 효과: 깃발 켬: [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) / 동료 영입: 티스 마르로우

### node leave

`data/dialogues/recruit_tis_camp.json:76` · 화자 티스 마르로우 · **대화 끝**

> 「매정하네. 다리 얘기, 한 번에 한 닢씩 받고 팔아야지. 마음 바뀌면 이다 아줌마 천막으로 와.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | greet「무서워서 못 살겠네. 가자.」 | 깃발 켬: [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited)<br>동료 영입: 티스 마르로우 |
| [leave](#node-leave) | greet「떠들어. 난 너 안 데려가.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tis<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 시작<br>에필로그 `tis` — 에필로그 묶음 tis |
