# serei_olune — 원장 세레이 담

| 항목 | 내용 |
|---|---|
| 화자 | 원장 세레이 담 / Abbess Serei Dahm |
| 인물 | [원장 세레이 담](../03_NPC_Database/serei.md) |
| 상태 | **구현 완료** |
| 맵 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 6(조건 1, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/7 방문 |
| 원본 | `data/dialogues/serei_olune.json` |
| 기획 메모(원본 note_ko) | [2-14] 지성소 문 앞의 세레이 담(serei_met_bruna·!dead_serei) — 브루나의 거울. 들어가지 못한다. 여신이 끝난 뒤에는 한마디가 달라진다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)에게 말 걸기(칸 43,28) | `serei_met_bruna` 그리고 꺼짐(`dead_serei`) | `data/maps/olune_sanctum.json:876` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `bruna_mantle_taken` | [after_mantle](#node-after_mantle) | `data/dialogues/serei_olune.json:13` |
| 2 | (`bruna_goddess_released` 또는 `olune_released`) | [after_rest](#node-after_rest) | `data/dialogues/serei_olune.json:19` |
| 3 | (`bruna_voice_embraced` 또는 `olune_given_to_king`) | [after_given](#node-after_given) | `data/dialogues/serei_olune.json:25` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/serei_olune.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" bruna_mantle_taken "| n5
  S -->|"( bruna_goddess_released  또는  olune_rele…"| n4
  S -->|"( bruna_voice_embraced  또는  olune_given_…"| n6
  n0["greet<br/>원장이 지성소 문 앞에 서 있습니다. 문…"]
  n1["bruna<br/>「들었지요, 형제…」 원장은 늘 부르던 …"]
  n2["door<br/>원장이 쥔 문고리에 땀자국이 나 있습니다…"]
  n3(["leave<br/>원장이 문에서 비켜섭니다. 어쩐지 조금 …"])
  class n3 fin
  n4(["after_rest<br/>원장의 손이 이제 문고리에서 떨어져 있습…"])
  class n4 fin
  n5(["after_mantle<br/>원장이 브루나의 손등 위에 제 손을 가만…"])
  class n5 fin
  n6(["after_given<br/>원장이 눈을 감고 귀를 기울입니다. 그런…"])
  class n6 fin
  n0 -->|"🔒1.  브루나  원장님도 들었죠, 그 …"| n1
  n0 -->|"2. 문고리는 잡고 왜 안 들어가요?"| n2
  n0 -->|"3. 먼저 들어갈게요. 비켜 주세요."| n3
  n1 -->|"1. 그럼 왜 안 들어가요?"| n2
  n1 -->|"2. (브루나가 소매를 뺀다)"| n3
  n2 -->|"1. 그건 직접 말해요. 먼저 들어갈게…"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/serei_olune.json:33` · 화자 원장 세레이 담

> 원장이 지성소 문 앞에 서 있습니다. 문고리에 손을 얹고도 밀지는 않습니다. 「[smile]잠깐 들렀어요. 금방 본원으로 돌아가야 해요. …저 종 보이세요? 스무 해를 닦았는데 저렇게 기울어 있네요. 손이 근질거려요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | [브루나] 원장님도 들었죠, 그 목소리. | [동행: bruna] | → [bruna](#node-bruna) | 구현 완료 — 엔진 실행 | `40` |
| 2 | 문고리는 잡고 왜 안 들어가요? | — | → [door](#node-door) | 구현 완료 — 엔진 실행 | `50` |
| 3 | 먼저 들어갈게요. 비켜 주세요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `57` |

### node bruna

`data/dialogues/serei_olune.json:66` · 화자 원장 세레이 담

> 「[smile]들었지요, [fade]형제…[/fade][/smile]」 원장은 늘 부르던 호칭을 끝맺지 못합니다. 문고리를 쥐지 않은 손으로 브루나의 소매를 잡으면서도, 눈은 문에서 떼지 않습니다. 「[sad]나도 들었어, 브루나. [whisper]다정했지?[/whisper] 우리 여신님은 15년 동안 한마디도 안 하셨는데.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 왜 안 들어가요? | — | → [door](#node-door) | 구현 완료 — 엔진 실행 | `73` |
| 2 | (브루나가 소매를 뺀다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `80` |

### node door

`data/dialogues/serei_olune.json:89` · 화자 원장 세레이 담

> 원장이 쥔 문고리에 땀자국이 나 있습니다. 「대답하실까 봐요. 안 하실까 봐 무섭던 때는 지났어요. [tremble]지금은 대답하실까 봐 무서워요.[/tremble] 그러면 제가 그분들을 왜 세워 뒀는지, 말씀드려야 하잖아요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그건 직접 말해요. 먼저 들어갈게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `96` |

### node leave

`data/dialogues/serei_olune.json:105` · 화자 원장 세레이 담 · **대화 끝**

> 원장이 문에서 비켜섭니다. 어쩐지 조금 마음을 놓은 것처럼 보입니다. 「그러세요. …안부 좀 전해 주시겠어요? 종 닦던 세레이라고 하면 아실 거예요.」

### node after_rest

`data/dialogues/serei_olune.json:113` · 화자 원장 세레이 담 · **대화 끝**

> 원장의 손이 이제 문고리에서 떨어져 있습니다. 「방금 울렸죠. 한 번. 스무 해를 닦은 종인데, 저런 소리였나요? …가 봐야겠어요. 우리 분들이 깨어 계실 때 뵙고 싶어졌어요.」

### node after_mantle

`data/dialogues/serei_olune.json:121` · 화자 원장 세레이 담 · **대화 끝**

> 원장이 브루나의 손등 위에 제 손을 가만히 겹칩니다. 「[smile]따뜻하네, 브루나. 대답해 주는 쪽이 됐구나. …그 자리, 나는 못 앉았을 거야. [slow]나라면 한 분도 못 보냈을 테니까.[/slow][/smile]」

### node after_given

`data/dialogues/serei_olune.json:129` · 화자 원장 세레이 담 · **대화 끝**

> 원장이 눈을 감고 귀를 기울입니다. 그런데 가만히 모은 손이 떨리고 있습니다. 「[sad]들리세요? 이제 어디서나 들려요. 크고, 다정하고. …[tremble]그런데 왜 종소리가 듣고 싶을까요?[/tremble][/sad]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「먼저 들어갈게요. 비켜 주세요.」 | 변화 없음 |
| [after_rest](#node-after_rest) | 바로 | 변화 없음 |
| [after_mantle](#node-after_mantle) | 바로 | 변화 없음 |
| [after_given](#node-after_given) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
