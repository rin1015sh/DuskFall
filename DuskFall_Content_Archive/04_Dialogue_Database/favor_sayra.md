# favor_sayra — 사이라

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 / Sayra |
| 인물 | — (장소·장면 대화) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 8(조건 0, 판정 1) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 0/12 방문 |
| 원본 | `data/dialogues/favor_sayra.json` |
| 기획 메모(원본 note_ko) | 사이라의 호감도가 바닥에 닿을 때(−20 · −40 · −50) — scripts/rules/favor.gd가 연다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 호감도가 바닥나거나 돌아설 때 | 조건 없음(항상) | `scripts/rules/favor.gd` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `favor_sayra_3` | [last](#node-last) | `data/dialogues/favor_sayra.json:13` |
| 2 | `favor_sayra_2` | [second](#node-second) | `data/dialogues/favor_sayra.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [first](#node-first) | `data/dialogues/favor_sayra.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" favor_sayra_3 "| n9
  S -->|" favor_sayra_2 "| n4
  n0["first<br/>사이라가 당신과 열 걸음쯤 떨어져 걷고 …"]
  n1(["first_0<br/>「…진짜지?」 사이라가 걸음을 셉니다. …"])
  class n1 fin
  n2(["first_1<br/>사이라가 땅을 보며 띄엄띄엄 말합니다. …"])
  class n2 fin
  n3(["first_2<br/>「그런 말 하지 마.」 사이라가 장갑을 …"])
  class n3 fin
  n4["second<br/>사이라가 활줄을 풀어 손에 감고 있습니다…"]
  n5(["second_0<br/>당신은 오래 봅니다. 사이라가 옆에 와서…"])
  class n5 fin
  n6(["second_0_no<br/>당신은 돌아봅니다. 하지만 무엇을 봐야 …"])
  class n6 fin
  n7(["second_1<br/>「알아. 나도 도망칠 땐 그랬어.」 사이…"])
  class n7 fin
  n8(["second_2<br/>「못 걸으면, 서면 되잖아.」 사이라는 …"])
  class n8 fin
  n9["last<br/>사이라가 스무 걸음 밖에 서 있습니다. …"]
  n10(["last_0<br/>「…그런 말 하지 마. 가기 힘들잖아.」…<br/>⚑sayra_walked_out<br/>－동료"])
  class n10 fin
  n11(["last_1<br/>「그때도 네가 뭘 하는지 볼 거야.」 사…<br/>⚑sayra_walked_out<br/>－동료"])
  class n11 fin
  n0 -->|"1. 말해 줘서 다행이야. 고칠게."| n1
  n0 -->|"2. 뭐가 싫었는지 말해 줘."| n2
  n0 -->|"3. 그럼 쏘든가."| n3
  n4 -->|"1. 성공: (돌아선다. 지나온 길을 본다)  감지 지혜 DC 12 "| n5
  n4 -.->|"1. 실패: (돌아선다. 지나온 길을 본다)"| n6
  n4 -->|"2. 미안. 앞만 봤어."| n7
  n4 -->|"3. 돌아보면 못 걸어."| n8
  n9 -->|"1. 잘 봤어. 너는 맞게 본 거야."| n10
  n9 -->|"2. 다음에 만나면?"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node first

`data/dialogues/favor_sayra.json:27` · 화자 사이라

> 사이라가 당신과 열 걸음쯤 떨어져 걷고 있습니다. 어제는 다섯 걸음이었습니다. 「[wary]야. 너 요즘… 아니다.[/wary]」 몇 걸음 더 가더니 결국 멈춰 섭니다. 「아니, 말할래. 요즘 네 등이 과녁으로 보여. 나 그거 싫거든.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 말해 줘서 다행이야. 고칠게. | — | → [first_0](#node-first_0) | 구현 완료 — 엔진 실행 | `34` |
| 2 | 뭐가 싫었는지 말해 줘. | — | → [first_1](#node-first_1) | 구현 완료 — 엔진 실행 | `44` |
| 3 | 그럼 쏘든가. | — | → [first_2](#node-first_2) | 구현 완료 — 엔진 실행 | `54` |

### node first_0

`data/dialogues/favor_sayra.json:66` · 화자 사이라 · **대화 끝**

> 「…진짜지?」 사이라가 걸음을 셉니다. 아홉, 여덟, 일곱. 거기서 멈춥니다. 「일단 여기까지.」

### node first_1

`data/dialogues/favor_sayra.json:74` · 화자 사이라 · **대화 끝**

> 사이라가 땅을 보며 띄엄띄엄 말합니다. 다 듣는 데 꽤 걸렸습니다. 「…끝. 이렇게 길게 말한 거 오랜만이다. 목 아파.」

### node first_2

`data/dialogues/favor_sayra.json:82` · 화자 사이라 · **대화 끝**

> 「그런 말 하지 마.」 사이라가 장갑을 고쳐 낍니다. 「[whisper]농담으로도 하지 마.[/whisper]」

### node second

`data/dialogues/favor_sayra.json:90` · 화자 사이라

> 사이라가 활줄을 풀어 손에 감고 있습니다. 「단장님이 그랬어. 사람이 변할 때는 눈이 아니라 발이 먼저 변한다고. 안 돌아보고 걷는다고.」 줄을 감던 손이 멈춥니다. 「[sad]너, 이제 안 돌아봐. 우리가 뭘 두고 왔는지.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돌아선다. 지나온 길을 본다) | 🎲 감지(지혜) DC 12 | 성공 → [second_0](#node-second_0)<br>실패 → [second_0_no](#node-second_0_no) | 확인 필요 — 엔진 실행 | `97` |
| 2 | 미안. 앞만 봤어. | — | → [second_1](#node-second_1) | 확인 필요 — 엔진 실행 | `110` |
| 3 | 돌아보면 못 걸어. | — | → [second_2](#node-second_2) | 확인 필요 — 엔진 실행 | `120` |

### node second_0

`data/dialogues/favor_sayra.json:132` · 화자 사이라 · **대화 끝**

> 당신은 오래 봅니다. 사이라가 옆에 와서 섭니다. 다섯 걸음입니다. 「…응. 그거면 돼.」 활줄이 다시 활에 걸립니다.

도착 효과: {"type": "favor", "who": "sayra", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 10}"}

### node second_0_no

`data/dialogues/favor_sayra.json:147` · 화자 사이라 · **대화 끝**

> 당신은 돌아봅니다. 하지만 무엇을 봐야 하는지 찾지 못합니다. 「…거기 말고.」 사이라가 고개를 돌립니다.

### node second_1

`data/dialogues/favor_sayra.json:155` · 화자 사이라 · **대화 끝**

> 「알아. 나도 도망칠 땐 그랬어.」 사이라가 활줄을 풀어 주머니에 넣습니다.

### node second_2

`data/dialogues/favor_sayra.json:163` · 화자 사이라 · **대화 끝**

> 「못 걸으면, 서면 되잖아.」 사이라는 열 걸음 밖으로 물러납니다.

### node last

`data/dialogues/favor_sayra.json:171` · 화자 사이라

> 사이라가 스무 걸음 밖에 서 있습니다. 활은 등에 메었고, 두 손은 비어 있습니다. 빈손을 일부러 보여 주는 것 같습니다. 「[stern]안 쏴. 근데 같이도 안 가.[/stern] 옛날엔 표식 있는 사람은 다 쏘라고 배웠거든. 이제 표식은 안 봐. [drop]하는 짓을 봐.[/drop]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잘 봤어. 너는 맞게 본 거야. | — | → [last_0](#node-last_0) | 확인 필요 — 엔진 실행 | `178` |
| 2 | 다음에 만나면? | — | → [last_1](#node-last_1) | 확인 필요 — 엔진 실행 | `185` |

### node last_0

`data/dialogues/favor_sayra.json:194` · 화자 사이라 · **대화 끝**

> 「…그런 말 하지 마. 가기 힘들잖아.」 사이라가 뒷걸음으로 다섯 걸음을 물러나고서야 돌아섭니다.

도착 효과: 깃발 켬: [`sayra_walked_out`](../10_World_State_and_Flags/flags_stuv.md#sayra_walked_out) / 파티 이탈: 사이라 벨

### node last_1

`data/dialogues/favor_sayra.json:212` · 화자 사이라 · **대화 끝**

> 「그때도 네가 뭘 하는지 볼 거야.」 사이라가 한 손을 들어 보입니다. 장갑을 끼지 않은 손입니다. 반원이 보입니다.

도착 효과: 깃발 켬: [`sayra_walked_out`](../10_World_State_and_Flags/flags_stuv.md#sayra_walked_out) / 파티 이탈: 사이라 벨

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [first_0](#node-first_0) | first「말해 줘서 다행이야. 고칠게.」 | 변화 없음 |
| [first_1](#node-first_1) | first「뭐가 싫었는지 말해 줘.」 | 변화 없음 |
| [first_2](#node-first_2) | first「그럼 쏘든가.」 | 변화 없음 |
| [second_0](#node-second_0) | second「(돌아선다. 지나온 길을 본다)」(성공) | {"type": "favor", "who": "sayra", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 10}"} |
| [second_0_no](#node-second_0_no) | second「(돌아선다. 지나온 길을 본다)」(실패) | 변화 없음 |
| [second_1](#node-second_1) | second「미안. 앞만 봤어.」 | 변화 없음 |
| [second_2](#node-second_2) | second「돌아보면 못 걸어.」 | 변화 없음 |
| [last_0](#node-last_0) | last「잘 봤어. 너는 맞게 본 거야.」 | 깃발 켬: [`sayra_walked_out`](../10_World_State_and_Flags/flags_stuv.md#sayra_walked_out)<br>파티 이탈: 사이라 벨 |
| [last_1](#node-last_1) | last「다음에 만나면?」 | 깃발 켬: [`sayra_walked_out`](../10_World_State_and_Flags/flags_stuv.md#sayra_walked_out)<br>파티 이탈: 사이라 벨 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sayra_walked_out`](../10_World_State_and_Flags/flags_stuv.md#sayra_walked_out) | 에필로그 `sayra/sayra_walked` — 에필로그 장면<br>에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함) |
