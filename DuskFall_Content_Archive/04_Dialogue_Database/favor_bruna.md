# favor_bruna — 브루나

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 / Bruna |
| 인물 | — (장소·장면 대화) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 8(조건 0, 판정 1) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 0/12 방문 |
| 원본 | `data/dialogues/favor_bruna.json` |
| 기획 메모(원본 note_ko) | 브루나의 호감도가 바닥에 닿을 때(−20 · −40 · −50) — scripts/rules/favor.gd가 연다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 호감도가 바닥나거나 돌아설 때 | 조건 없음(항상) | `scripts/rules/favor.gd` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `favor_bruna_3` | [last](#node-last) | `data/dialogues/favor_bruna.json:13` |
| 2 | `favor_bruna_2` | [second](#node-second) | `data/dialogues/favor_bruna.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [first](#node-first) | `data/dialogues/favor_bruna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" favor_bruna_3 "| n9
  S -->|" favor_bruna_2 "| n4
  n0["first<br/>브루나가 당신 옆에 털썩 앉더니 신발을 …"]
  n1(["first_0<br/>「그럼 됐어요.」 브루나가 신발을 다시 …"])
  class n1 fin
  n2(["first_1<br/>「같이 파는 거야 고맙죠. 근데 내 말은…"])
  class n2 fin
  n3(["first_2<br/>브루나는 웃지 않습니다. 「내가 하면 농…"])
  class n3 fin
  n4["second<br/>브루나가 이름의 책을 무릎에 펴 놓고 있…"]
  n5(["second_0<br/>브루나가 한동안 당신을 보다가 연필을 건…"])
  class n5 fin
  n6(["second_0_no<br/>「읽는 건 쉬워요.」 브루나가 책을 덮습…"])
  class n6 fin
  n7(["second_1<br/>「나한테 말고요.」 브루나가 책장을 톡톡…"])
  class n7 fin
  n8(["second_2<br/>「산 사람 읽으라고 적는 거예요. 당신 …"])
  class n8 fin
  n9["last<br/>브루나가 삽을 어깨에 메고 서 있습니다.…"]
  n10(["last_0<br/>「적죠. 안 적으면 누가 적어요.」 브루…<br/>⚑bruna_walked_out<br/>－동료"])
  class n10 fin
  n11(["last_1<br/>「쓴 걸로 할게요.」 브루나는 웃다가 그…<br/>⚑bruna_walked_out<br/>－동료"])
  class n11 fin
  n0 -->|"1. 덜 만들게요. 약속해요."| n1
  n0 -->|"2. 묻는 건 같이 할게요."| n2
  n0 -->|"3. 일거리 생겼으니 좋은 거 아니에요…"| n3
  n4 -->|"1. 성공: 적어요. 우리가 한 거니까, 내가…  설득 매력 DC 13 "| n5
  n4 -.->|"1. 실패: 적어요. 우리가 한 거니까, 내가…"| n6
  n4 -->|"2. 잘못했어요."| n7
  n4 -->|"3. 죽은 사람은 못 읽어요, 그 책."| n8
  n9 -->|"1. 그 책, 계속 적어 줘요."| n10
  n9 -->|"2. 술은 다음에 마셔요."| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node first

`data/dialogues/favor_bruna.json:27` · 화자 브루나

> 브루나가 당신 옆에 털썩 앉더니 신발을 벗어 돌을 텁니다. 돌은 나오지 않습니다. 「저기요, 나 장례 사제잖아요. 그래서 묻는 건데, [wary]요즘 우리 뒤에 묻을 사람이 자꾸 생겨요.[/wary] 삽이 모자라면 말을 하든가, 아니면 좀 덜 만들든가, 둘 중 하나는 해야죠.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 덜 만들게요. 약속해요. | — | → [first_0](#node-first_0) | 구현 완료 — 엔진 실행 | `34` |
| 2 | 묻는 건 같이 할게요. | — | → [first_1](#node-first_1) | 구현 완료 — 엔진 실행 | `44` |
| 3 | 일거리 생겼으니 좋은 거 아니에요? | — | → [first_2](#node-first_2) | 구현 완료 — 엔진 실행 | `54` |

### node first_0

`data/dialogues/favor_bruna.json:66` · 화자 브루나 · **대화 끝**

> 「그럼 됐어요.」 브루나가 신발을 다시 신습니다. 「[smile]삽질 줄면 내 허리도 좋아하겠네.[/smile]」

### node first_1

`data/dialogues/favor_bruna.json:74` · 화자 브루나 · **대화 끝**

> 「같이 파는 거야 고맙죠. 근데 내 말은 그게 아니었는데.」 브루나가 한숨을 쉬고 어깨를 툭 칩니다. 「뭐, 절반은 알아들은 걸로 칠게요.」

### node first_2

`data/dialogues/favor_bruna.json:82` · 화자 브루나 · **대화 끝**

> 브루나는 웃지 않습니다. 「내가 하면 농담인데요.」 신발 끈을 묶는 손이 평소보다 거칩니다.

### node second

`data/dialogues/favor_bruna.json:90` · 화자 브루나

> 브루나가 이름의 책을 무릎에 펴 놓고 있습니다. 「오늘 적은 이름 좀 봐요. 여기, 여기. 이건 병이고, 이건 나이고. 이건요?」 손가락이 한 줄에서 멈춥니다. 「[angry]이건 우리예요. 이런 염— …이름 옆에 우리를 적을 수는 없잖아요, 내가.[/angry]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 적어요. 우리가 한 거니까, 내가 읽을게요. | 🎲 설득(매력) DC 13 | 성공 → [second_0](#node-second_0)<br>실패 → [second_0_no](#node-second_0_no) | 확인 필요 — 엔진 실행 | `97` |
| 2 | 잘못했어요. | — | → [second_1](#node-second_1) | 확인 필요 — 엔진 실행 | `110` |
| 3 | 죽은 사람은 못 읽어요, 그 책. | — | → [second_2](#node-second_2) | 확인 필요 — 엔진 실행 | `120` |

### node second_0

`data/dialogues/favor_bruna.json:132` · 화자 브루나 · **대화 끝**

> 브루나가 한동안 당신을 보다가 연필을 건넵니다. 당신이 적는 동안 그는 종의 추를 엄지로 누르고 있습니다. 「…됐어요. 이제 한 사람은 외워 주겠네.」

도착 효과: {"type": "favor", "who": "bruna", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 10}"}

### node second_0_no

`data/dialogues/favor_bruna.json:147` · 화자 브루나 · **대화 끝**

> 「읽는 건 쉬워요.」 브루나가 책을 덮습니다. 「안 적게 하는 게 어렵지.」

### node second_1

`data/dialogues/favor_bruna.json:155` · 화자 브루나 · **대화 끝**

> 「나한테 말고요.」 브루나가 책장을 톡톡 두드립니다. 그래도 목소리는 조금 풀렸습니다.

### node second_2

`data/dialogues/favor_bruna.json:163` · 화자 브루나 · **대화 끝**

> 「산 사람 읽으라고 적는 거예요. 당신 같은 사람.」 브루나는 책을 들고 일어나 버립니다.

### node last

`data/dialogues/favor_bruna.json:171` · 화자 브루나

> 브루나가 삽을 어깨에 메고 서 있습니다. 허리의 종은 천으로 감아 두었습니다. 「나 여기서 내릴게요. [tired]무덤 파는 사람이 무덤 만드는 사람을 따라다니면, 그건 같이 장사하는 거잖아요. 나 그 장사는 안 해요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 책, 계속 적어 줘요. | — | → [last_0](#node-last_0) | 확인 필요 — 엔진 실행 | `178` |
| 2 | 술은 다음에 마셔요. | — | → [last_1](#node-last_1) | 확인 필요 — 엔진 실행 | `185` |

### node last_0

`data/dialogues/favor_bruna.json:194` · 화자 브루나 · **대화 끝**

> 「적죠. 안 적으면 누가 적어요.」 브루나가 몇 걸음 가다 돌아섭니다. 「당신 이름은 비워 둘게요. 오래 비어 있으면 좋겠네.」

도착 효과: 깃발 켬: [`bruna_walked_out`](../10_World_State_and_Flags/flags_abc.md#bruna_walked_out) / 파티 이탈: 브루나 오스케

### node last_1

`data/dialogues/favor_bruna.json:212` · 화자 브루나 · **대화 끝**

> 「[smile]쓴 걸로 할게요.[/smile]」 브루나는 웃다가 그 얼굴을 끝까지 지키지 못하고 돌아섭니다. 종소리는 나지 않습니다.

도착 효과: 깃발 켬: [`bruna_walked_out`](../10_World_State_and_Flags/flags_abc.md#bruna_walked_out) / 파티 이탈: 브루나 오스케

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [first_0](#node-first_0) | first「덜 만들게요. 약속해요.」 | 변화 없음 |
| [first_1](#node-first_1) | first「묻는 건 같이 할게요.」 | 변화 없음 |
| [first_2](#node-first_2) | first「일거리 생겼으니 좋은 거 아니에요?」 | 변화 없음 |
| [second_0](#node-second_0) | second「적어요. 우리가 한 거니까, 내가 읽을게요.」(성공) | {"type": "favor", "who": "bruna", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 10}"} |
| [second_0_no](#node-second_0_no) | second「적어요. 우리가 한 거니까, 내가 읽을게요.」(실패) | 변화 없음 |
| [second_1](#node-second_1) | second「잘못했어요.」 | 변화 없음 |
| [second_2](#node-second_2) | second「죽은 사람은 못 읽어요, 그 책.」 | 변화 없음 |
| [last_0](#node-last_0) | last「그 책, 계속 적어 줘요.」 | 깃발 켬: [`bruna_walked_out`](../10_World_State_and_Flags/flags_abc.md#bruna_walked_out)<br>파티 이탈: 브루나 오스케 |
| [last_1](#node-last_1) | last「술은 다음에 마셔요.」 | 깃발 켬: [`bruna_walked_out`](../10_World_State_and_Flags/flags_abc.md#bruna_walked_out)<br>파티 이탈: 브루나 오스케 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bruna_walked_out`](../10_World_State_and_Flags/flags_abc.md#bruna_walked_out) | 에필로그 `bruna/bruna_walked` — 에필로그 장면<br>에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함) |
