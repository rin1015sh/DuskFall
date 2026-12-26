# recruit_sayra — 사이라 벨

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 벨 / Sayra Bell |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | [캠프](../02_World_and_Maps/camp.md) |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 10(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 6/7 방문 |
| 원본 | `data/dialogues/recruit_sayra.json` |
| 기획 메모(원본 note_ko) | [1-19] 선 루트 전용 영입 — 헌납을 막은 밤(act1_refugees_saved) + 재망토와 휴전(ashcloak_truce)이면 사이라가 캠프에 찾아옴(엔진: 플래그 스폰). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [캠프](../02_World_and_Maps/camp.md)의 [사이라 벨](../03_NPC_Database/sayra.md)에게 말 걸기(칸 3,5) | `act1_refugees_saved` 그리고 `ashcloak_truce` | `data/maps/camp.json:146` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_sayra.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>모닥불 가장자리에 재로 물들인 망토를 두…"]
  n1["why<br/>「단장님 편지. 전하러. 그리고…」 말은…"]
  n2["hint<br/>「너희가 말을 잘해서. …아니, 거짓말.…"]
  n3["mark<br/>사이라가 장갑을 벗어 손등을 보여 줍니다…"]
  n4["tell_first<br/>「…언젠가는. 지금은 말고. 일단 데려가…"]
  n5(["join<br/>「좋아. 활은 내가 들게. 뭐가 됐든… …<br/>⚑sayra_recruited<br/>＋동료"])
  class n5 fin
  n6(["leave<br/>「…그래. 맞는 말이네.」 사이라가 장갑…"])
  class n6 fin
  n0 -->|"1. 여기까지 왜 왔어?"| n1
  n0 -->|"🔒2. 그 장갑, 벗어 봐."| n3
  n0 -->|"3. 언덕길에서 왜 활을 내렸어?"| n2
  n0 -->|"4. 재망토랑 불 나눠 쬘 생각 없어.…"| n6
  n1 -->|"1. 그리고?"| n3
  n1 -->|"2. (다른 걸 묻는다)"| n0
  n2 -->|"1. 그 이유, 장갑 밑에 있는 거지?"| n3
  n3 -->|"1. 같이 가자."| n5
  n3 -->|"2. 단장한테 네 입으로 말해야 하는 …"| n4
  n4 -->|"1. 그래. 열 걸음 안으로 와."| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_sayra.json:13` · 화자 사이라 벨

> 모닥불 가장자리에 재로 물들인 망토를 두른 궁수가 서 있습니다. 활은 등에 메고 있으니 싸우러 온 것은 아닌 모양입니다. 「[wary]헌납 막았다며. 바르탄 영주한테서 일흔 명을. …우린 그런 거 안 해. 막는 쪽이 아니라, 쏘는 쪽이라.[/wary]」

자동 판정(숨은 굴림) 통찰 DC 13 성공 → 태그 [`sayra_glove`](../10_World_State_and_Flags/flags_stuv.md#sayra_glove), 덧붙는 글:

> 사이라가 왼손 장갑을 자꾸 고쳐 낍니다. 당신은 언덕길에서도 똑같은 모습을 봤습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기까지 왜 왔어? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `32` |
| 2 | 그 장갑, 벗어 봐. | `sayra_glove` | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(min, side) · 엔진 실행 | `39` |
| 3 | 언덕길에서 왜 활을 내렸어? | — | → [hint](#node-hint) | 구현 완료 — 엔진 실행 | `49` |
| 4 | 재망토랑 불 나눠 쬘 생각 없어. 가. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `56` |

### node why

`data/dialogues/recruit_sayra.json:65` · 화자 사이라 벨

> 「[wary]단장님 편지. 전하러. [fade]그리고…[/fade][/wary]」 말은 거기서 끊기고, 사이라의 손이 장갑으로 갑니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그리고? | — | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `72` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `79` |

### node hint

`data/dialogues/recruit_sayra.json:88` · 화자 사이라 벨

> 「너희가 말을 잘해서. …아니, 거짓말. [slow]손이 말을 안 들었어.[/slow] 이유는 있고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 이유, 장갑 밑에 있는 거지? | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `95` |

### node mark

`data/dialogues/recruit_sayra.json:104` · 화자 사이라 벨

> 사이라가 장갑을 벗어 손등을 보여 줍니다. 당신의 것과 닮은 [gold]잿빛 반원[/gold]이 있습니다. 「[sad]너희랑 같은 밤에 생겼어. 언덕길에서 너희 손등 보는데 내 손이 화끈거리더라. 재망토는 낙인자를 쏴. 예외 없어. 단장님이 알면… 못 쏘실 거야. 나는. 그럼 단장님이 무너져. [tremble]시발, 차라리 쏘시면 좋겠는데.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 가자. | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(min, side) · 엔진 실행 | `111` |
| 2 | 단장한테 네 입으로 말해야 하는 거 아니야? | — | → [tell_first](#node-tell_first) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `118` |

### node tell_first

`data/dialogues/recruit_sayra.json:127` · 화자 사이라 벨

> 「…언젠가는. 지금은 말고. 일단 데려가 줘. 너희는 막은 사람들이잖아. 낙인자 중에 안 쏴도 되는 사람이 있는지… 가까이서 볼래. 열 걸음 안에서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래. 열 걸음 안으로 와. | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `134` |

### node join

`data/dialogues/recruit_sayra.json:143` · 화자 사이라 벨 · **대화 끝**

> 「좋아. 활은 내가 들게. 뭐가 됐든… 쏠 때 쏘는 사람 하나는 있어야 하니까.」

도착 효과: 깃발 켬: [`sayra_recruited`](../10_World_State_and_Flags/flags_stuv.md#sayra_recruited) / 동료 영입: 사이라 벨

### node leave

`data/dialogues/recruit_sayra.json:160` · 화자 사이라 벨 · **대화 끝**

> 「[sad]…그래. 맞는 말이네.[/sad]」 사이라가 장갑을 고쳐 끼고 어둠 속으로 물러납니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | greet「그 장갑, 벗어 봐.」 → mark「같이 가자.」 | 깃발 켬: [`sayra_recruited`](../10_World_State_and_Flags/flags_stuv.md#sayra_recruited)<br>동료 영입: 사이라 벨 |
| [leave](#node-leave) | greet「재망토랑 불 나눠 쬘 생각 없어. 가.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sayra_glove`](../10_World_State_and_Flags/flags_stuv.md#sayra_glove) | 이 대화 안에서만 쓰임 |
| [`sayra_recruited`](../10_World_State_and_Flags/flags_stuv.md#sayra_recruited) | 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 시작<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 joined<br>에필로그 `sayra` — 에필로그 묶음 sayra |
