# beast_den_alpha — 굴의 어미

| 항목 | 내용 |
|---|---|
| 화자 | 굴의 어미 / The Den Mother |
| 인물 | [굴의 어미](../03_NPC_Database/_voices.md#voicebeast_den_alpha) |
| 상태 | **구현 완료** |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
| 태도 | hostile |
| 규모 | 노드 7 · 선택지 7(조건 2, 판정 2) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 0/7 방문 |
| 원본 | `data/dialogues/beast_den_alpha.json` |
| 기획 메모(원본 note_ko) | 언덕길 늑대 굴의 우두머리 — 새끼 하나가 호박빛으로 굳었다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [언덕길](../02_World_and_Maps/ember_road.md) 세력 `den_wolves` | (`animals` 또는 [숙련: animal_handling] 또는 [직업: druid] 또는 [직업: ranger]) | `data/dialogues/beast_den_alpha.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/beast_den_alpha.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>커다란 늑대가 돌처럼 굳은 새끼 앞에 엎…"]
  n1(["told<br/>「찢긴 귀 냄새가 난다. 너한테서. 살았…<br/>⚑den_wolves_spared<br/>☮ 평화"])
  class n1 fin
  n2["pup<br/>「눈이 오기 전. 저녁이 굴 입구까지 왔…"]
  n3(["heart<br/>손바닥을 대고 기다려도 아무것도 느껴지지…<br/>⚑den_wolves_spared<br/>⚑den_pup_promise<br/>☮ 평화"])
  class n3 fin
  n4(["wait<br/>「해가 지면.」 늑대는 그 말을 뼈다귀처…<br/>⚑den_wolves_spared<br/>⚑den_pup_promise<br/>☮ 평화"])
  class n4 fin
  n5(["let<br/>늑대는 당신 냄새를 한 번 맡더니 다시 …<br/>⚑den_wolves_spared<br/>☮ 평화"])
  class n5 fin
  n6(["bite<br/>어미가 새끼를 타 넘어 당신 앞을 막아섭…<br/>⚔ 전투"])
  class n6 fight
  n0 -->|"🔒1. 골짜기의 늑대가 말했어. 여기 안…"| n1
  n0 -->|"🔒2. 그 아이, 언제부터 이랬어?"| n2
  n0 -->|"3. 성공: (천천히 뒤로 물러나 앉는다)  동물 조련 지혜 DC 14 "| n5
  n0 -.->|"3. 실패: (천천히 뒤로 물러나 앉는다)"| n6
  n0 -->|"4. 성공: (새끼의 가슴에 손을 대 보게 해…  의학 지혜 DC 13 "| n3
  n0 -.->|"4. 실패: (새끼의 가슴에 손을 대 보게 해…"| n6
  n0 -->|"5. (무기를 들고 새끼 쪽으로 다가선…"| n6
  n2 -->|"1. 해가 지면 깨어날지도 몰라. 우리…"| n4
  n2 -->|"2. (이야기를 끊고 무기를 든다)"| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/beast_den_alpha.json:10` · 화자 굴의 어미

> 커다란 늑대가 돌처럼 굳은 새끼 앞에 엎드린 채 고개만 들어 당신을 봅니다. 새끼의 털은 한쪽만 닳아 있습니다. 어미의 혀가 닿는 쪽입니다. 굳은 뒤로도 내내 핥아 준 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 골짜기의 늑대가 말했어. 여기 안 깬 아이가 있다고. | `den_pup_known` | → [told](#node-told) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 그 아이, 언제부터 이랬어? | `animals` | → [pup](#node-pup) | 구현 완료 — 엔진 실행 | `12` |
| 3 | (천천히 뒤로 물러나 앉는다) | 🎲 동물 조련(지혜) DC 14 | 성공 → [let](#node-let)<br>실패 → [bite](#node-bite)<br>실패 대답: 천천히 물러나 앉으려는데 발밑에서 돌이 구릅니다. 그 소리에 어미가 벌떡 일어나 새끼를 타 넘습니다. 새끼 옆에서는 작은 소리 하나도 그냥 넘기지 않는 모양입니다. 어두운 벽 쪽에서 [red]눈[/red]이 하나씩 켜집니다. | 구현 완료 — 엔진 실행 | `13` |
| 4 | (새끼의 가슴에 손을 대 보게 해 달라고 한다) | 🎲 의학(지혜) DC 13 | 성공 → [heart](#node-heart)<br>실패 → [bite](#node-bite)<br>실패 대답: 당신의 손이 새끼에게 가까워지자 어미의 입술이 말려 올라갑니다. 고쳐 주려는 손인지 해치려는 손인지, 어미로서는 알 길이 없습니다. 어미가 새끼를 타 넘어 앞을 막아서고, 벽 쪽에서 [red]눈[/red]이 하나씩 켜집니다. | 구현 완료 — 엔진 실행 | `14` |
| 5 | (무기를 들고 새끼 쪽으로 다가선다) | — | → [bite](#node-bite) | 구현 완료 — 엔진 실행 | `15` |

### node told

`data/dialogues/beast_den_alpha.json:17` · 화자 굴의 어미 · **대화 끝**

> 「[wary]찢긴 귀 냄새가 난다. 너한테서. 살았군. 셋도?[/wary]」 당신이 고개를 끄덕이자 큰 늑대가 길게 숨을 내쉽니다. 「가라. 굴은 지나가도 된다. 이 아이만 밟지 마라.」

도착 효과: 깃발 켬: [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared) / 경험치 +75(맵별 배율 적용) / 평화: 굴의 어미이(가) 중립이 됨

### node pup

`data/dialogues/beast_den_alpha.json:18` · 화자 굴의 어미

> 「[sad]눈이 오기 전. 저녁이 굴 입구까지 왔다가 갔다. 이 아이만 꼬리가 밖에 있었다.[/sad]」 어미가 새끼의 배에 가만히 코끝을 댑니다. 「따뜻하다. 숨을 쉰다. [slow]내가 백 번 쉴 때 한 번.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 해가 지면 깨어날지도 몰라. 우리가 그걸 하러 가는 길이야. | — | → [wait](#node-wait) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (이야기를 끊고 무기를 든다) | — | → [bite](#node-bite) | 구현 완료 — 엔진 실행 | `20` |

### node heart

`data/dialogues/beast_den_alpha.json:22` · 화자 굴의 어미 · **대화 끝**

> 손바닥을 대고 기다려도 아무것도 느껴지지 않습니다. 그런데 막 손을 떼려는 순간, 가슴 안쪽에서 톡 하고 한 번 뜁니다. 어미는 당신의 얼굴을 가만히 살핍니다. 그러고는 앞발을 끌어당겨 지나갈 자리를 내줍니다.

도착 효과: 깃발 켬: [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared) / 깃발 켬: [`den_pup_promise`](../10_World_State_and_Flags/flags_def.md#den_pup_promise) / 평화: 굴의 어미이(가) 중립이 됨

### node wait

`data/dialogues/beast_den_alpha.json:23` · 화자 굴의 어미 · **대화 끝**

> 「해가 지면.」 늑대는 그 말을 뼈다귀처럼 천천히 씹어 봅니다. 「기다린다. 기다리는 건 잘한다. 지나가라.」

도착 효과: 깃발 켬: [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared) / 깃발 켬: [`den_pup_promise`](../10_World_State_and_Flags/flags_def.md#den_pup_promise) / 평화: 굴의 어미이(가) 중립이 됨

### node let

`data/dialogues/beast_den_alpha.json:24` · 화자 굴의 어미 · **대화 끝**

> 늑대는 당신 냄새를 한 번 맡더니 다시 새끼에게 고개를 묻습니다. 그러자 다른 늑대들도 벽 쪽으로 비켜섭니다. 굴 한가운데로 길이 났습니다. 지나가도 좋다는 뜻인 것 같습니다.

도착 효과: 깃발 켬: [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared) / 평화: 굴의 어미이(가) 중립이 됨

### node bite

`data/dialogues/beast_den_alpha.json:25` · 화자 굴의 어미 · **대화 끝**

> 어미가 새끼를 타 넘어 당신 앞을 막아섭니다. 짖지도 않고 으르렁대지도 않습니다. 어두운 벽 쪽에서 [red]눈[/red]이 하나씩 켜집니다. 굴에 있던 늑대가 모두 일어난 겁니다.

도착 효과: **전투 시작/적대**: 굴의 어미와 그 세력

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [told](#node-told) | greet「골짜기의 늑대가 말했어. 여기 안 깬 아이가 있…」 | 깃발 켬: [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared)<br>경험치 +75(맵별 배율 적용)<br>평화: 굴의 어미이(가) 중립이 됨 |
| [heart](#node-heart) | greet「(새끼의 가슴에 손을 대 보게 해 달라고 한다)」(성공) | 깃발 켬: [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared)<br>깃발 켬: [`den_pup_promise`](../10_World_State_and_Flags/flags_def.md#den_pup_promise)<br>평화: 굴의 어미이(가) 중립이 됨 |
| [wait](#node-wait) | greet「그 아이, 언제부터 이랬어?」 → pup「해가 지면 깨어날지도 몰라. 우리가 그걸 하러 …」 | 깃발 켬: [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared)<br>깃발 켬: [`den_pup_promise`](../10_World_State_and_Flags/flags_def.md#den_pup_promise)<br>평화: 굴의 어미이(가) 중립이 됨 |
| [let](#node-let) | greet「(천천히 뒤로 물러나 앉는다)」(성공) | 깃발 켬: [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared)<br>평화: 굴의 어미이(가) 중립이 됨 |
| [bite](#node-bite) ⚔ | greet「(천천히 뒤로 물러나 앉는다)」(실패) | **전투 시작/적대**: 굴의 어미와 그 세력 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared) | ⚠ 쓰는 곳 없음 |
| [`den_pup_promise`](../10_World_State_and_Flags/flags_def.md#den_pup_promise) | 에필로그 `regions/den_pup` — 에필로그 장면 |
