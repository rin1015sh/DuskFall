# sq_corbin — 코빈

| 항목 | 내용 |
|---|---|
| 화자 | 코빈 / Corbin |
| 인물 | [코빈](../03_NPC_Database/calledan__lc_corbin.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 11(조건 4, 판정 2) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 11/11 실행, 줄거리 시뮬레이션이 노드 4/11 방문 |
| 원본 | `data/dialogues/sq_corbin.json` |
| 기획 메모(원본 note_ko) | 마지막 손님 ③ 노래하던 이 — 둔칸의 형. 하루만 벌고 돌아가겠다고 했다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [코빈](../03_NPC_Database/calledan__lc_corbin.md)에게 말 걸기(칸 40,107) | 조건 없음(항상) | `data/maps/calledan.json:650` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lc_c` | [done](#node-done) | `data/dialogues/sq_corbin.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_corbin.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lc_c "| n9
  n0["greet<br/>어깨가 넓은 남자가 류트를 뒤집어 놓고 …"]
  n1["song<br/>「동생 재우는 노래요. 절반 부르면 자는…"]
  n2["duncan<br/>코빈이 벌떡 일어나자 의자가 넘어갑니다.…"]
  n3(["free<br/>코빈이 넘어진 의자를 세우다가 그대로 주…<br/>⚑lc_c<br/>⚑lc_c_true"])
  class n3 fin
  n4(["slow<br/>「느려졌다고.」 그가 큰 손을 폈다 쥡니…<br/>⚑lc_c"])
  class n4 fin
  n5["fine<br/>「…그래요?」 코빈이 당신의 얼굴을 봅니…"]
  n6(["sing<br/>당신의 손끝에서 서툰 첫 소절이 나오자,…<br/>⚑lc_c"])
  class n6 fin
  n7(["line<br/>'일어나면 내가 있을게.' 코빈이 소리 …<br/>⚑lc_c"])
  class n7 fin
  n8(["sing_no<br/>코빈이 류트를 손바닥으로 덮습니다. 「마…"])
  class n8 fin
  n9(["done<br/>코빈이 노래를 부르고 있습니다. 끝까지 …"])
  class n9 fin
  n10(["leave<br/>그가 류트 위에 턱을 올려놓습니다."])
  class n10 fin
  n0 -->|"🔒1. 둔칸이 전해 달래요."| n2
  n0 -->|"2. 무슨 노래였는데요?"| n1
  n0 -->|"3. (자리를 뜬다)"| n10
  n1 -->|"1. 성공: (류트를 바로 놓고 첫 소절을 뜯…  공연 매력 DC 13 "| n6
  n1 -.->|"1. 실패: (류트를 바로 놓고 첫 소절을 뜯…"| n8
  n1 -->|"2. 성공: 끝은 이렇게 하면 어때요. '일어…  설득 매력 DC 14 "| n7
  n1 -.->|"2. 실패: 끝은 이렇게 하면 어때요. '일어…"| n8
  n1 -->|"3. (자리를 뜬다)"| n10
  n2 -->|"🔒1. 하루장터에서 일해요. 품삯은 받아…"| n3
  n2 -->|"🔒2. 하루장터에서 일해요. 하루치를 못…"| n4
  n2 -->|"🔒3. 잘 있어요. 걱정 말아요."| n5
  n5 -->|"1. …하루치를 못 받아서 느려졌어요."| n4
  n5 -->|"2. (자리를 뜬다)"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_corbin.json:10` · 화자 코빈

> 어깨가 넓은 남자가 류트를 뒤집어 놓고 그 위에 팔꿈치를 괴고 있습니다. 「노래 청하러 왔으면 돌아가요. [tired]중간에 끊긴 노래가 하나 있어서, 그걸 못 끝내면 다른 걸 못 불러요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 둔칸이 전해 달래요. | `dn_bro` | → [duncan](#node-duncan) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 무슨 노래였는데요? | — | → [song](#node-song) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node song

`data/dialogues/sq_corbin.json:11` · 화자 코빈

> 「동생 재우는 노래요. 절반 부르면 자는 녀석이라 [b]끝을 몰라요.[/b] 떠나는 날 아침에도 절반만 부르고 나왔지. '하루만 벌고 올게' 하고.」 그가 류트의 등을 두드립니다. 「끝을 안 정해 놓은 노래예요. 그 녀석이 한 번도 안 깨어 있어서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (류트를 바로 놓고 첫 소절을 뜯는다) | 🎲 공연(매력) DC 13 | 성공 → [sing](#node-sing)<br>실패 → [sing_no](#node-sing_no) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `11` |
| 2 | 끝은 이렇게 하면 어때요. '일어나면 내가 있을게.' | 🎲 설득(매력) DC 14 | 성공 → [line](#node-line)<br>실패 → [sing_no](#node-sing_no) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node duncan

`data/dialogues/sq_corbin.json:12` · 화자 코빈

> 코빈이 벌떡 일어나자 의자가 넘어갑니다. 「[surprise]둔칸을 봤어요? 어디서? 몇 살로 보이던가요?[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하루장터에서 일해요. 품삯은 받아 줬고, 이제 당신한테 온대요. | `dn_done` | → [free](#node-free) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 하루장터에서 일해요. 하루치를 못 받아서 느려졌어요. | 꺼짐(`dn_done`) | → [slow](#node-slow) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 잘 있어요. 걱정 말아요. | 꺼짐(`dn_done`) | → [fine](#node-fine) | 구현 완료 — 엔진 실행 | `12` |

### node free

`data/dialogues/sq_corbin.json:13` · 화자 코빈 · **대화 끝**

> 코빈이 넘어진 의자를 세우다가 그대로 주저앉아 웃습니다. 「온다고요? 그 느림보가? [grin]내가 데리러 가야지, 누가 누구를 데리러 와![/grin]」 그가 류트를 뒤집어 줄을 고릅니다. 절반에서 끊긴 노래가 이어집니다. 끝은 지금 짓고 있는 것 같습니다. '일어나 보니 네가 와 있네.' 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c) / 깃발 켬: [`lc_c_true`](../10_World_State_and_Flags/flags_klmn.md#lc_c_true) / 경험치 +100(맵별 배율 적용)

### node slow

`data/dialogues/sq_corbin.json:14` · 화자 코빈 · **대화 끝**

> 「[shake]느려졌다고.[/shake]」 그가 큰 손을 폈다 쥡니다. 「내가 하루만 벌고 간다고 해서, 그 녀석이 나를 찾으려고 하루를 버는 거네. [slow]바보 형제네.[/slow]」 그는 류트를 바로 놓습니다. 화난 손으로 뜯는 자장가는 거의 행진곡 같습니다. 끝도 그렇게 났습니다. '[b]기다려라, 형이 간다.[/b]' 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c) / 경험치 +60(맵별 배율 적용)

### node fine

`data/dialogues/sq_corbin.json:15` · 화자 코빈

> 「…그래요?」 코빈이 당신의 얼굴을 봅니다. 노래하는 사람은 귀가 밝습니다. 「[slow]거짓말할 때 반음 올라가시네.[/slow]」 잔은 비어 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …하루치를 못 받아서 느려졌어요. | — | → [slow](#node-slow) | 구현 완료 — 엔진 실행 | `15` |
| 2 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node sing

`data/dialogues/sq_corbin.json:16` · 화자 코빈 · **대화 끝**

> 당신의 손끝에서 서툰 첫 소절이 나오자, 코빈이 저도 모르게 다음 소절을 흥얼거립니다. 절반에서 그가 멈춥니다. 당신은 멈추지 않습니다. 없는 끝을 향해 아무 음이나 하나 더 뜯습니다. 「…아.」 그가 류트를 빼앗다시피 받아 듭니다. 「거기, 그 음. 그거예요.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c) / 경험치 +60(맵별 배율 적용)

### node line

`data/dialogues/sq_corbin.json:17` · 화자 코빈 · **대화 끝**

> '일어나면 내가 있을게.' 코빈이 소리 없이 입술로 따라 해 봅니다. 「[slow]약속을 어긴 놈이 부르기에는 염치없는 가산데.[/slow]」 그러더니 류트를 바로 놓습니다. 「…그러니까 지키면 되겠네.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c) / 경험치 +60(맵별 배율 적용)

### node sing_no

`data/dialogues/sq_corbin.json:18` · 화자 코빈 · **대화 끝**

> 코빈이 류트를 손바닥으로 덮습니다. 「[tired]마음은 고마운데, 그 노래는 그렇게 안 가요.[/tired]」

### node done

`data/dialogues/sq_corbin.json:19` · 화자 코빈 · **대화 끝**

> 코빈이 노래를 부르고 있습니다. 끝까지 갔다가 처음으로 돌아가고, 또 끝까지 갑니다.

### node leave

`data/dialogues/sq_corbin.json:20` · 화자 코빈 · **대화 끝**

> 그가 류트 위에 턱을 올려놓습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [free](#node-free) | greet「둔칸이 전해 달래요.」 → duncan「하루장터에서 일해요. 품삯은 받아 줬고, 이제 …」 | 깃발 켬: [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c)<br>깃발 켬: [`lc_c_true`](../10_World_State_and_Flags/flags_klmn.md#lc_c_true)<br>경험치 +100(맵별 배율 적용) |
| [slow](#node-slow) | greet「둔칸이 전해 달래요.」 → duncan「하루장터에서 일해요. 하루치를 못 받아서 느려졌…」 | 깃발 켬: [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c)<br>경험치 +60(맵별 배율 적용) |
| [sing](#node-sing) | greet「무슨 노래였는데요?」 → song「(류트를 바로 놓고 첫 소절을 뜯는다)」(성공) | 깃발 켬: [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c)<br>경험치 +60(맵별 배율 적용) |
| [line](#node-line) | greet「무슨 노래였는데요?」 → song「끝은 이렇게 하면 어때요. '일어나면 내가 있을…」(성공) | 깃발 켬: [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c)<br>경험치 +60(맵별 배율 적용) |
| [sing_no](#node-sing_no) | greet「무슨 노래였는데요?」 → song「(류트를 바로 놓고 첫 소절을 뜯는다)」(실패) | 변화 없음 |
| [done](#node-done) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(자리를 뜬다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lc_c`](../10_World_State_and_Flags/flags_klmn.md#lc_c) | 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)<br>퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 c |
| [`lc_c_true`](../10_World_State_and_Flags/flags_klmn.md#lc_c_true) | ⚠ 쓰는 곳 없음 |
