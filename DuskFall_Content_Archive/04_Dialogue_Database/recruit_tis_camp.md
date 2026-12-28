# recruit_tis_camp — 티스 마르로우

| 항목 | 내용 |
|---|---|
| 화자 | 티스 마르로우 / Tis Marrow |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 14(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 4/8 방문 |
| 원본 | `data/dialogues/recruit_tis_camp.json` |
| 기획 메모(원본 note_ko) | [1-14] 바르탄 캠프 과부 이다 곁의 티스 — 1막의 마지막 기회. 협박당해 달아났거나(tis_coerced)·고자질당했거나(tis_fled_toll)·먼저 떠났거나(tis_at_march)·그냥 흘러왔거나. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)에게 말 걸기(칸 59,105) | 꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`) | `data/maps/vartan_march.json:610` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `tis_coerced` | [threat](#node-threat) | `data/dialogues/recruit_tis_camp.json:218` |
| 2 | 꺼짐(`tis_fled_toll`) 그리고 `tis_met` | [ahead](#node-ahead) | `data/dialogues/recruit_tis_camp.json:224` |
| 3 | 꺼짐(`tis_fled_toll`) | [stranger](#node-stranger) | `data/dialogues/recruit_tis_camp.json:231` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_tis_camp.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" tis_coerced "| n4
  S -->|"꺼짐( tis_fled_toll ) 그리고  tis_met "| n6
  S -->|"꺼짐( tis_fled_toll )"| n7
  n0["greet<br/>「어머, 고자질쟁이네. 덕분에 자루는 반…"]
  n1["mark<br/>티스가 장갑을 벗어 손등을 보여 줍니다.…"]
  n2(["join<br/>「좋아. 서로 등은 봐 주자. 지갑은 각…<br/>⚑tis_recruited<br/>＋동료"])
  class n2 fin
  n3(["leave<br/>「매정하네. 다리 얘기, 한 번에 한 닢…"])
  class n3 fin
  n4["threat<br/>「어머, 협박범이네.」 티스가 천막 기둥…"]
  n5["asked<br/>티스가 기둥 뒤에서 한쪽 눈만 내밉니다.…"]
  n6["ahead<br/>「어머, 또 우연이네.」 티스가 이다의 …"]
  n7["stranger<br/>피난민 솥을 젓던 하플링이 당신 손등을 …<br/>⚑tis_met"]
  n0 -->|"1. 무서워서 못 살겠네. 가자."| n2
  n0 -->|"2. 농담 말고. 손등 그거 때문이지?"| n1
  n0 -->|"3. 떠들어. 난 너 안 데려가."| n3
  n1 -->|"1. 혼자 안 있어도 돼. 가자."| n2
  n4 -->|"1. 미안해. 이번엔 그냥 물어보는 거…"| n5
  n4 -->|"2. 협박 아니야. 손등 그거, 나도 …"| n1
  n4 -->|"3. (물러난다)"| n3
  n5 -->|"1. 그래도 '응'이면 좋겠는데."| n2
  n5 -->|"2. 싫으면 안 가도 돼."| n3
  n6 -->|"1. 그 솥, 다 저으면 같이 가자."| n2
  n6 -->|"2. 손등 그거 때문에 여기 온 거지?"| n1
  n6 -->|"3. (지나간다)"| n3
  n7 -->|"1. 응. 그래서 고치러 가는 길이야."| n1
  n7 -->|"2. (지나간다)"| n3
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
| 2 | 농담 말고. 손등 그거 때문이지? | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `28` |
| 3 | 떠들어. 난 너 안 데려가. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `35` |

### node mark

`data/dialogues/recruit_tis_camp.json:46` · 화자 티스 마르로우

> 티스가 장갑을 벗어 손등을 보여 줍니다. 「[sad]…응. 혼자 있으니까 [tremble]무섭더라.[/tremble][/sad]」 장갑을 도로 끼는데 한 번에 들어가지 않아 두 번 만에야 낍니다. 「무섭다고 한 거 어디 가서 말하지 마. 장사 망해.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 혼자 안 있어도 돼. 가자. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `53` |

### node join

`data/dialogues/recruit_tis_camp.json:64` · 화자 티스 마르로우 · **대화 끝**

> 「[smile]좋아. 서로 등은 봐 주자. 지갑은 각자 보고.[/smile]」

도착 효과: 깃발 켬: [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) / 동료 영입: 티스 마르로우

### node leave

`data/dialogues/recruit_tis_camp.json:81` · 화자 티스 마르로우 · **대화 끝**

> 「매정하네. 다리 얘기, 한 번에 한 닢씩 받고 팔아야지. 마음 바뀌면 이다 아줌마 천막으로 와.」

### node threat

`data/dialogues/recruit_tis_camp.json:89` · 화자 티스 마르로우

> 「[wary]어머, 협박범이네.[/wary]」 티스가 천막 기둥을 사이에 두고 섭니다. 농담처럼 굴지만 출구 쪽 발이 벌써 틀어져 있습니다. 「이번엔 뭐로 협박할 거야? 여기 산적은 없는데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 미안해. 이번엔 그냥 물어보는 거야. 같이 갈래? | — | → [asked](#node-asked) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `96` |
| 2 | 협박 아니야. 손등 그거, 나도 있어. | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `103` |
| 3 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `112` |

### node asked

`data/dialogues/recruit_tis_camp.json:121` · 화자 티스 마르로우

> 티스가 기둥 뒤에서 한쪽 눈만 내밉니다. 「…'싫어' 하면?」 당신이 아무것도 하지 않자, 나머지 한쪽 눈도 나옵니다. 「[surprise]어머. 진짜 물어본 거네.[/surprise]」

도착 효과: 동료 관계(본 일의 표식): 자유(`freedom`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래도 '응'이면 좋겠는데. | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `137` |
| 2 | 싫으면 안 가도 돼. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `145` |

### node ahead

`data/dialogues/recruit_tis_camp.json:156` · 화자 티스 마르로우

> 「[grin]어머, 또 우연이네.[/grin]」 티스가 이다의 솥을 저으면서 말합니다. 솥 안에는 물이 더 많습니다. 「나 여기서 사흘째 죽 저어. 돈은 안 받아. [whisper]…소문내지 마.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 솥, 다 저으면 같이 가자. | — | → [join](#node-join) | 구현 완료 — 엔진 실행 | `163` |
| 2 | 손등 그거 때문에 여기 온 거지? | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `171` |
| 3 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `178` |

### node stranger

`data/dialogues/recruit_tis_camp.json:187` · 화자 티스 마르로우

> 피난민 솥을 젓던 하플링이 당신 손등을 보고 국자를 멈춥니다. 「[grin]어머, 손등에 해가 반쯤 걸렸네. 이런 손금은 특별 요금…[/grin]」 말이 끊깁니다. 장갑 낀 손이 국자를 꽉 쥡니다. 「[fear]…아프진 않지? 나도 안 아파. 그게 더 이상하지?[/fear]」

도착 효과: 깃발 켬: [`tis_met`](../10_World_State_and_Flags/flags_stuv.md#tis_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 응. 그래서 고치러 가는 길이야. | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `200` |
| 2 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `207` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | ahead「그 솥, 다 저으면 같이 가자.」 | 깃발 켬: [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited)<br>동료 영입: 티스 마르로우 |
| [leave](#node-leave) | threat「(물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tis<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 시작<br>에필로그 `tis` — 에필로그 묶음 tis |
| [`tis_met`](../10_World_State_and_Flags/flags_stuv.md#tis_met) | 이 대화 안에서만 쓰임 |
