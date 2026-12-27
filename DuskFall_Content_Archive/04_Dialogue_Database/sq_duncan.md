# sq_duncan — 둔칸

| 항목 | 내용 |
|---|---|
| 화자 | 둔칸 / Duncan |
| 인물 | [느린 일꾼](../03_NPC_Database/lent_market__duncan.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 13(조건 3, 판정 0) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 13/13 실행, 줄거리 시뮬레이션이 노드 2/11 방문 |
| 원본 | `data/dialogues/sq_duncan.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '받지 못한 품삯' — 하루를 일하고 하루를 받지 못한 일꾼. 형 코빈은 칼레단에 갔다(8). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [느린 일꾼](../03_NPC_Database/lent_market__duncan.md)에게 말 걸기(칸 33,38) | 조건 없음(항상) | `data/maps/lent_market.json:189` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `dn_done` | [done](#node-done) | `data/dialogues/sq_duncan.json:5` |
| 2 | `lm_market_freed` | [freed](#node-freed) | `data/dialogues/sq_duncan.json:5` |
| 3 | `dn_met` | [again](#node-again) | `data/dialogues/sq_duncan.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_duncan.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" dn_done "| n8
  S -->|" lm_market_freed "| n9
  S -->|" dn_met "| n5
  n0["greet<br/>젊은 일꾼이 짐짝에 기대앉아 있습니다. …<br/>⚑dn_met"]
  n1["what<br/>「여기선… 품삯을 하루로… 줘요. 하루를…<br/>⚑dn_asked"]
  n2["who<br/>「감독… 바스코. 장부에는 줬다고… 적혀…<br/>⚑dn_asked"]
  n3["bro<br/>「코빈이요. 저보다 목소리가… 커요. 노…<br/>⚑dn_bro"]
  n4(["ok<br/>「…정말요?」 당신이 돌아서서 다섯 걸음…<br/>⚑dn_quest"])
  class n4 fin
  n5["again<br/>둔칸의 눈이 천천히 당신을 찾아옵니다. …"]
  n6(["paid<br/>둔칸이 병을 비웁니다. 한 모금에 눈이 …<br/>⚑dn_done<br/>⚑dn_paid<br/>⚑dn_bro"])
  class n6 fin
  n7(["morning<br/>봉인이 뜯기자 짐짝 사이로 흰 빛이 새어…<br/>⚑dn_done<br/>⚑dn_box<br/>⚑dn_bro"])
  class n7 fin
  n8(["done<br/>「안녕하세요!」 대답이 바로 돌아옵니다.…"])
  class n8 fin
  n9(["freed<br/>「조합이 문을 닫았다면서요! 저 오늘 것…<br/>⚑dn_done<br/>⚑dn_paid<br/>⚑dn_bro"])
  class n9 fin
  n10(["leave<br/>「…네.」 대답이 들렸을 때 당신은 이미…"])
  class n10 fin
  n0 -->|"1. 하루치라뇨?"| n1
  n0 -->|"2. 누가 안 줬어요?"| n2
  n0 -->|"3. 힘내요."| n10
  n1 -->|"1. 누가 안 줬어요?"| n2
  n2 -->|"1. 하루치, 받아다 줄게요."| n4
  n2 -->|"2. 형 이름이 뭐예요?"| n3
  n2 -->|"3. 장부에 그렇게 적혀 있으면 어쩔 …"| n10
  n3 -->|"1. 하루치, 받아다 줄게요."| n4
  n3 -->|"2. 전할게요."| n10
  n5 -->|"🔒1. (모래병을 건넨다) 당신 하루예요…"| n6
  n5 -->|"🔒2. (봉한 상자를 건넨다) 당신 하루…"| n7
  n5 -->|"🔒3. 형 이름이 뭐라고 했죠?"| n3
  n5 -->|"4. 아직 찾는 중이에요."| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_duncan.json:10` · 화자 둔칸

> 젊은 일꾼이 짐짝에 기대앉아 있습니다. 당신이 인사를 하자, 대답이 돌아오기까지 세 번 숨 쉴 만큼 걸립니다. 「[slow]…어… 안녕… 하세요.[/slow] 미안해요. 어제 하루치를… 못 받아서… 느려요.」

도착 효과: 깃발 켬: [`dn_met`](../10_World_State_and_Flags/flags_def.md#dn_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하루치라뇨? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 누가 안 줬어요? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 힘내요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node what

`data/dialogues/sq_duncan.json:11` · 화자 둔칸

> 「여기선… 품삯을 하루로… 줘요. 하루를 일하면… [b]모래 한 병[/b]. 그걸 안 마시면… 굳어요. 조금씩.」 그가 손가락을 구부려 보입니다. 다 구부리는 데 한참 걸립니다. 「병에 제 이름까지… 적혀 있었는데.」

도착 효과: 깃발 켬: [`dn_asked`](../10_World_State_and_Flags/flags_def.md#dn_asked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누가 안 줬어요? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `11` |

### node who

`data/dialogues/sq_duncan.json:12` · 화자 둔칸

> 「감독… [b]바스코[/b]. 장부에는 줬다고… 적혀 있대요.」 그가 웃으려고 하는데, 웃음이 도착하기 전에 다른 생각이 먼저 온 것 같습니다. 「형한테 가려고… 모으고 있었어요. 형이 칼레단에… [slow]하루만 벌고 온다고 했거든요.[/slow]」

도착 효과: 깃발 켬: [`dn_asked`](../10_World_State_and_Flags/flags_def.md#dn_asked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하루치, 받아다 줄게요. | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 형 이름이 뭐예요? | — | → [bro](#node-bro) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 장부에 그렇게 적혀 있으면 어쩔 수 없죠. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node bro

`data/dialogues/sq_duncan.json:13` · 화자 둔칸

> 「[b]코빈[/b]이요. 저보다 목소리가… 커요. 노래도… 하고.」 그가 천천히 숨을 들이쉽니다. 「혹시… 만나면요. 둔칸은… 아직 일하고 있다고… 전해 주세요.」

도착 효과: 깃발 켬: [`dn_bro`](../10_World_State_and_Flags/flags_def.md#dn_bro)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하루치, 받아다 줄게요. | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 전할게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node ok

`data/dialogues/sq_duncan.json:14` · 화자 둔칸 · **대화 끝**

> 「[slow]…정말요?[/slow]」 당신이 돌아서서 다섯 걸음을 걷고 나서야 등 뒤에서 목소리가 들립니다. 「[smile]고맙습니다![/smile]」

도착 효과: 깃발 켬: [`dn_quest`](../10_World_State_and_Flags/flags_def.md#dn_quest)

### node again

`data/dialogues/sq_duncan.json:15` · 화자 둔칸

> 둔칸의 눈이 천천히 당신을 찾아옵니다. 「[slow]…아. 오셨네요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (모래병을 건넨다) 당신 하루예요. | [소지품: wage_day] | → [paid](#node-paid)<br>아이템 잃음: [이름이 적힌 하루](../07_Item_and_Equipment_Database/item_misc.md#wage_day) ×1 | 구현 완료 — 엔진 실행 | `15` |
| 2 | (봉한 상자를 건넨다) 당신 하루가 이 안에 섞여 있어요. | [소지품: sealed_box] 그리고 `rw_choice` | → [morning](#node-morning)<br>아이템 잃음: [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) ×1 | 구현 완료 — 엔진 실행 | `15` |
| 3 | 형 이름이 뭐라고 했죠? | 꺼짐(`dn_bro`) | → [bro](#node-bro) | 구현 완료 — 엔진 실행 | `15` |
| 4 | 아직 찾는 중이에요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node paid

`data/dialogues/sq_duncan.json:16` · 화자 둔칸 · **대화 끝**

> 둔칸이 병을 비웁니다. 한 모금에 눈이 빨라지고, 두 모금에 어깨가 펴지고, 세 모금째에 말이 터져 나옵니다. 「[surprise]와! 와, 파리가 원래 이렇게 느렸어요? 아니, 제가, 제가 빨라진 거죠?[/surprise]」 그는 짐짝을 세 개나 들어 올렸다가 내려놓고, 당신의 손을 잡고 흔듭니다. 「형한테 갈 수 있어요. [b]갈 수 있다고요![/b]」

도착 효과: 깃발 켬: [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done) / 깃발 켬: [`dn_paid`](../10_World_State_and_Flags/flags_def.md#dn_paid) / 깃발 켬: [`dn_bro`](../10_World_State_and_Flags/flags_def.md#dn_bro) / 경험치 +100(맵별 배율 적용)

### node morning

`data/dialogues/sq_duncan.json:17` · 화자 둔칸 · **대화 끝**

> 봉인이 뜯기자 짐짝 사이로 흰 빛이 새어 나옵니다. 둔칸은 처음에 눈을 가렸다가, 손가락을 하나씩 폅니다. 새 한 마리가 그의 무릎에 앉습니다. 「[slow]…이거 제 어제예요.[/slow] 아니, 제 어제보다 좋은데.」 그가 웃습니다. 이번에는 웃음이 제때 도착합니다.

도착 효과: 깃발 켬: [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done) / 깃발 켬: [`dn_box`](../10_World_State_and_Flags/flags_def.md#dn_box) / 깃발 켬: [`dn_bro`](../10_World_State_and_Flags/flags_def.md#dn_bro) / 경험치 +100(맵별 배율 적용)

### node done

`data/dialogues/sq_duncan.json:18` · 화자 둔칸 · **대화 끝**

> 「[smile]안녕하세요![/smile]」 대답이 바로 돌아옵니다. 그는 스스로도 그게 좋은지 한 번 더 말합니다. 「안녕하세요!」

### node freed

`data/dialogues/sq_duncan.json:19` · 화자 둔칸 · **대화 끝**

> 「[smile]조합이 문을 닫았다면서요! 저 오늘 것도, 어제 것도 다 돌려받았어요![/smile] 어제 걸 오늘 쓰니까 이상해요. 하루가 너무 [b]길어요.[/b]」 형 코빈을 만나거든 전해 달라고, 그는 세 번이나 말합니다. 「둔칸이 간다고요!」

도착 효과: 깃발 켬: [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done) / 깃발 켬: [`dn_paid`](../10_World_State_and_Flags/flags_def.md#dn_paid) / 깃발 켬: [`dn_bro`](../10_World_State_and_Flags/flags_def.md#dn_bro)

### node leave

`data/dialogues/sq_duncan.json:20` · 화자 둔칸 · **대화 끝**

> 「[slow]…네.[/slow]」 대답이 들렸을 때 당신은 이미 다른 곳을 보고 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [ok](#node-ok) | again「형 이름이 뭐라고 했죠?」 → bro「하루치, 받아다 줄게요.」 | 깃발 켬: [`dn_quest`](../10_World_State_and_Flags/flags_def.md#dn_quest) |
| [paid](#node-paid) | again「(모래병을 건넨다) 당신 하루예요.」 | 깃발 켬: [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done)<br>깃발 켬: [`dn_paid`](../10_World_State_and_Flags/flags_def.md#dn_paid)<br>깃발 켬: [`dn_bro`](../10_World_State_and_Flags/flags_def.md#dn_bro)<br>경험치 +100(맵별 배율 적용) |
| [morning](#node-morning) | again「(봉한 상자를 건넨다) 당신 하루가 이 안에 섞…」 | 깃발 켬: [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done)<br>깃발 켬: [`dn_box`](../10_World_State_and_Flags/flags_def.md#dn_box)<br>깃발 켬: [`dn_bro`](../10_World_State_and_Flags/flags_def.md#dn_bro)<br>경험치 +100(맵별 배율 적용) |
| [done](#node-done) | 바로 | 변화 없음 |
| [freed](#node-freed) | 바로 | 깃발 켬: [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done)<br>깃발 켬: [`dn_paid`](../10_World_State_and_Flags/flags_def.md#dn_paid)<br>깃발 켬: [`dn_bro`](../10_World_State_and_Flags/flags_def.md#dn_bro) |
| [leave](#node-leave) | again「아직 찾는 중이에요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`dn_met`](../10_World_State_and_Flags/flags_def.md#dn_met) | 대화 [sq_vasco/name](../04_Dialogue_Database/sq_vasco.md#node-name) 선택지 1 — 선택지 조건 |
| [`dn_asked`](../10_World_State_and_Flags/flags_def.md#dn_asked) | 대화 [sq_odette/ask](../04_Dialogue_Database/sq_odette.md#node-ask) 선택지 3 — 선택지 조건<br>대화 [sq_vasco/greet](../04_Dialogue_Database/sq_vasco.md#node-greet) 선택지 1 — 선택지 조건<br>퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 시작<br>퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 단계 ask |
| [`dn_bro`](../10_World_State_and_Flags/flags_def.md#dn_bro) | 대화 [sq_corbin/greet](../04_Dialogue_Database/sq_corbin.md#node-greet) 선택지 1 — 선택지 조건 |
| [`dn_quest`](../10_World_State_and_Flags/flags_def.md#dn_quest) | ⚠ 쓰는 곳 없음 |
| [`dn_done`](../10_World_State_and_Flags/flags_def.md#dn_done) | 대화 [sq_corbin/duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) 선택지 1 — 선택지 조건<br>대화 [sq_corbin/duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [sq_corbin/duncan](../04_Dialogue_Database/sq_corbin.md#node-duncan) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 단계 done (완료) |
| [`dn_paid`](../10_World_State_and_Flags/flags_def.md#dn_paid) | ⚠ 쓰는 곳 없음 |
| [`dn_box`](../10_World_State_and_Flags/flags_def.md#dn_box) | 대화 [sq_odette/after](../04_Dialogue_Database/sq_odette.md#node-after) 선택지 1 — 선택지 조건 |
