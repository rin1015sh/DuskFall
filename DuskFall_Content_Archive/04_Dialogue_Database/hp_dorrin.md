# hp_dorrin — 우편지기 도린

| 항목 | 내용 |
|---|---|
| 화자 | 우편지기 도린 / Dorrin the Mail Keeper |
| 인물 | [우편지기 도린](../03_NPC_Database/hp_dorrin.md) |
| 상태 | **구현 완료** |
| 맵 | [고갯길](../02_World_and_Maps/high_pass.md) |
| 태도 | friendly |
| 규모 | 노드 13 · 선택지 17(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 6/13 방문 |
| 원본 | `data/dialogues/hp_dorrin.json` |
| 기획 메모(원본 note_ko) | 고갯길 — 우편지기. 관문 마을이 깨어나면(seventh_anchor_cut) 편지 주인이 온다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [고갯길](../02_World_and_Maps/high_pass.md)의 [우편지기 도린](../03_NPC_Database/hp_dorrin.md)에게 말 걸기(칸 52,17) | 꺼짐(`dead_hp_dorrin`) | `data/maps/high_pass.json:23` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `hp_bag` 그리고 꺼짐(`hp_bag_back`) | [found](#node-found) | `data/dialogues/hp_dorrin.json:8` |
| 2 | `seventh_anchor_cut` | [awake](#node-awake) | `data/dialogues/hp_dorrin.json:8` |
| 3 | `hp_kept` | [kept](#node-kept) | `data/dialogues/hp_dorrin.json:8` |
| 4 | `hp_sent` | [sent](#node-sent) | `data/dialogues/hp_dorrin.json:8` |
| 5 | `hp_asked` 그리고 꺼짐(`hp_bag`) | [wait](#node-wait) | `data/dialogues/hp_dorrin.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/hp_dorrin.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" hp_bag  그리고 꺼짐( hp_bag_back )"| n7
  S -->|" seventh_anchor_cut "| n10
  S -->|" hp_kept "| n4
  S -->|" hp_sent "| n5
  S -->|" hp_asked  그리고 꺼짐( hp_bag )"| n6
  n0["greet<br/>「발 조심해요. 편지는 다시 쓰면 되지만…<br/>⚑hp_met"]
  n1["letters<br/>「관문 마을 앞으로 온 거예요. 찾으러 …"]
  n2["bag<br/>「올해 자루를 와이번이 채 갔어요. 돌다…"]
  n3(["promise<br/>「정말요? …둥지에 가죽 자루가 있을 거…<br/>⚑hp_asked"])
  class n3 fin
  n4["kept<br/>도린이 널빤지에 줄을 긋고 있습니다. 「…"]
  n5["sent<br/>「돌려보낸 편지 중에 한 통이 벌써 또 …"]
  n6["wait<br/>「자루는 아직이죠? 괜찮아요. 편지는 원…"]
  n7["found<br/>도린이 자루를 받아 안고 끈부터 살핍니다…"]
  n8["shelve<br/>「그렇죠? 칸이야 더 짜면 되지. 이거 …<br/>⚑hp_bag_back<br/>⚑hp_kept<br/>＋potion_of_superior_healing<br/>금화+80"]
  n9["send<br/>도린이 한참 말이 없다가 붓을 듭니다. …<br/>⚑hp_bag_back<br/>⚑hp_sent<br/>＋potion_of_superior_healing<br/>금화+80"]
  n10["awake<br/>선반 아래쪽 여섯 칸이 비었습니다. 「왔…"]
  n11["awake2<br/>「아무 말도요. 첫 장부터 앉아서 읽었어…"]
  n12(["bye<br/>「바람 불면 벽에 붙어요. 고리 잡고.」"])
  class n12 fin
  n0 -->|"1. 이 편지들은 다 뭐죠?"| n1
  n0 -->|"2. 곤란한 일이 있어 보여요."| n2
  n0 -->|"3. 지나가는 길이에요."| n12
  n1 -->|"1. 곤란한 일은 없어요?"| n2
  n1 -->|"2. 잘 지켜 주세요."| n12
  n2 -->|"1. 자루를 찾아올게요."| n3
  n2 -->|"2. 염소길로 갈게요."| n12
  n4 -->|"1. 튼튼하게 짜요."| n12
  n5 -->|"1. (고개를 끄덕인다)"| n12
  n6 -->|"1. 찾는 중이에요."| n12
  n7 -->|"1. 계속 쌓아 둬요. 찾으러 올 거예…"| n8
  n7 -->|"2. 돌려보내요. 부친 사람들도 알아야…"| n9
  n8 -->|"1. 발 조심하세요."| n12
  n9 -->|"1. 발 조심하세요."| n12
  n10 -->|"1. 뭐라고 하던가요?"| n11
  n10 -->|"2. 잘됐네요."| n12
  n11 -->|"1. (고개를 끄덕인다)"| n12
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/hp_dorrin.json:10` · 화자 우편지기 도린

> 「발 조심해요. [grin]편지는 다시 쓰면 되지만 사람은 안 되니까.[/grin] 관문 마을 가는 길이면, 거긴 아무도 안 나와요. 열다섯 해째.」

도착 효과: 깃발 켬: [`hp_met`](../10_World_State_and_Flags/flags_ghij.md#hp_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이 편지들은 다 뭐죠? | — | → [letters](#node-letters) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 곤란한 일이 있어 보여요. | — | → [bag](#node-bag) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 지나가는 길이에요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node letters

`data/dialogues/hp_dorrin.json:11` · 화자 우편지기 도린

> 「관문 마을 앞으로 온 거예요. 찾으러 오는 사람이 없으니 쌓아 두죠. 버리라는 사람도 있었어요. [slow]근데 부치는 사람은 아직 부치거든요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 곤란한 일은 없어요? | — | → [bag](#node-bag) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 잘 지켜 주세요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node bag

`data/dialogues/hp_dorrin.json:12` · 화자 우편지기 도린

> 「올해 자루를 와이번이 채 갔어요. 돌다리 건너 저 바위에 둥지가 있어요. [worry]다리 위에서 날개 치면 피할 데가 없어요.[/worry] 굳이 거기로 갈 일 없으면 아래 염소길로 돌아가요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 자루를 찾아올게요. | — | → [promise](#node-promise) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 염소길로 갈게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `12` |

### node promise

`data/dialogues/hp_dorrin.json:13` · 화자 우편지기 도린 · **대화 끝**

> 「정말요? …둥지에 가죽 자루가 있을 거예요. 갈색이고, 끈이 빨개요. [smile]내가 묶었어요.[/smile]」

도착 효과: 깃발 켬: [`hp_asked`](../10_World_State_and_Flags/flags_ghij.md#hp_asked)

### node kept

`data/dialogues/hp_dorrin.json:14` · 화자 우편지기 도린

> 도린이 널빤지에 줄을 긋고 있습니다. 「열일곱째 칸이에요. [grin]미리 짜 두려고.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 튼튼하게 짜요. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node sent

`data/dialogues/hp_dorrin.json:15` · 화자 우편지기 도린

> 「돌려보낸 편지 중에 한 통이 벌써 또 왔어요. 봉투에 「[slow]나도[/slow]」라고만 적혀 있네요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `15` |

### node wait

`data/dialogues/hp_dorrin.json:16` · 화자 우편지기 도린

> 「자루는 아직이죠? 괜찮아요. 편지는 원래 늦는 거니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 찾는 중이에요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `16` |

### node found

`data/dialogues/hp_dorrin.json:17` · 화자 우편지기 도린

> 도린이 자루를 받아 안고 끈부터 살핍니다. 「…내 매듭 그대로네.」 편지를 한 통씩 털던 손이 멈춥니다. 「열여섯째 칸이네요. [slow]칸이 모자라면 어쩌나, 그 생각은 안 해 봤어요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 계속 쌓아 둬요. 찾으러 올 거예요. | — | → [shelve](#node-shelve) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |
| 2 | 돌려보내요. 부친 사람들도 알아야죠. | — | → [send](#node-send) | 구현 완료 — 엔진 실행 | `17` |

### node shelve

`data/dialogues/hp_dorrin.json:18` · 화자 우편지기 도린

> 「그렇죠? [smile]칸이야 더 짜면 되지.[/smile] 이거 받아요. 겨울마다 한 병씩 아껴 둔 거예요.」

도착 효과: 깃발 켬: [`hp_bag_back`](../10_World_State_and_Flags/flags_ghij.md#hp_bag_back) / 깃발 켬: [`hp_kept`](../10_World_State_and_Flags/flags_ghij.md#hp_kept) / 아이템 얻음: [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×2 / 금화 +80 / 경험치 +300(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 발 조심하세요. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `18` |

### node send

`data/dialogues/hp_dorrin.json:19` · 화자 우편지기 도린

> 도린이 한참 말이 없다가 붓을 듭니다. 봉투마다 「[slow]아직 기다리는 중[/slow]」이라고 적습니다. 「받을 사람이 없다고는 안 쓸래요. 그건 모르는 거니까. 이거 받아요. 겨울마다 한 병씩 아껴 둔 거예요.」

도착 효과: 깃발 켬: [`hp_bag_back`](../10_World_State_and_Flags/flags_ghij.md#hp_bag_back) / 깃발 켬: [`hp_sent`](../10_World_State_and_Flags/flags_ghij.md#hp_sent) / 아이템 얻음: [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×2 / 금화 +80 / 경험치 +300(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 발 조심하세요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `19` |

### node awake

`data/dialogues/hp_dorrin.json:20` · 화자 우편지기 도린

> 선반 아래쪽 여섯 칸이 비었습니다. 「[surprise]왔어요.[/surprise] 어제 어떤 아주머니가 올라와서, 어제 부친 편지 답장 왔냐고… [slow]열다섯 통 드렸어요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭐라고 하던가요? | — | → [awake2](#node-awake2) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `20` |
| 2 | 잘됐네요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `20` |

### node awake2

`data/dialogues/hp_dorrin.json:21` · 화자 우편지기 도린

> 「아무 말도요. 첫 장부터 앉아서 읽었어요. 저기 불가에서. 해가 안 지니까 [slow]등불도 필요 없었죠.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk) · 엔진 실행 | `21` |

### node bye

`data/dialogues/hp_dorrin.json:22` · 화자 우편지기 도린 · **대화 끝**

> 「바람 불면 벽에 붙어요. 고리 잡고.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [promise](#node-promise) | greet「곤란한 일이 있어 보여요.」 → bag「자루를 찾아올게요.」 | 깃발 켬: [`hp_asked`](../10_World_State_and_Flags/flags_ghij.md#hp_asked) |
| [bye](#node-bye) | awake「잘됐네요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`hp_met`](../10_World_State_and_Flags/flags_ghij.md#hp_met) | ⚠ 쓰는 곳 없음 |
| [`hp_asked`](../10_World_State_and_Flags/flags_ghij.md#hp_asked) | 퀘스트 [늦은 편지](../05_Quest_Database/sq_late_mail.md) — 퀘스트 시작<br>퀘스트 [늦은 편지](../05_Quest_Database/sq_late_mail.md) — 퀘스트 단계 bag |
| [`hp_bag_back`](../10_World_State_and_Flags/flags_ghij.md#hp_bag_back) | 퀘스트 [늦은 편지](../05_Quest_Database/sq_late_mail.md) — 퀘스트 단계 lost (실패)(꺼져 있어야 함) |
| [`hp_kept`](../10_World_State_and_Flags/flags_ghij.md#hp_kept) | 퀘스트 [늦은 편지](../05_Quest_Database/sq_late_mail.md) — 퀘스트 단계 done (완료) |
| [`hp_sent`](../10_World_State_and_Flags/flags_ghij.md#hp_sent) | 퀘스트 [늦은 편지](../05_Quest_Database/sq_late_mail.md) — 퀘스트 단계 sent (완료) |
