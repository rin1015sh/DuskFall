# lm_vello — 저울지기 벨로

| 항목 | 내용 |
|---|---|
| 화자 | 저울지기 벨로 / Vello, the Weigher |
| 인물 | [저울지기 벨로](../03_NPC_Database/vello.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 18(조건 7, 판정 2) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 18/18 실행, 줄거리 시뮬레이션이 노드 0/9 방문 |
| 원본 | `data/dialogues/lm_vello.json` |
| 기획 메모(원본 note_ko) | 회관 창구. 위아래층 통행패(lm_hall_pass)를 말로 얻는 길 — 금고 '말' 갈래. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)에게 말 걸기(칸 61,35) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | `data/maps/lent_market.json:225` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lm_vello.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「다음 분. 한 시간은 은화 여덟, 하루…"]
  n1["up<br/>「문서고요. 아래는 금고. 조합 사람만 …"]
  n2["pass<br/>벨로가 소매로 추를 슬쩍 가리면서 통행패…"]
  n3(["nopass<br/>벨로가 저울 접시를 당신 쪽으로 밉니다.…"])
  class n3 fin
  n4["sell<br/>벨로가 저울에서 눈을 떼고 당신 손의 굳…"]
  n5["sell_what<br/>「그건 산 쪽에서 정하죠. 파신 분은 모…"]
  n6["sell_sure<br/>벨로가 금화 주머니를 먼저 밀어 줍니다.…"]
  n7(["sd_ledger<br/>벨로가 장부를 당신 쪽으로 반만 돌립니다…<br/>⚑sd_c_vello"])
  class n7 fin
  n8(["sd_turnin<br/>벨로가 종이에 적힌 이름을 읽고, 병을 …<br/>⚑sd_given_guild<br/>⚑sd_done<br/>금화+100"])
  class n8 fin
  n0 -->|"🔒1. 성공: 왕도에서 온 저울 검사관이에요. …  기만 매력 DC 14 "| n2
  n0 -.->|"🔒1. 실패: 왕도에서 온 저울 검사관이에요. …"| n3
  n0 -->|"🔒2. 성공: 당신 추, 가볍던데요. 저만 조용…  설득 매력 DC 14 "| n2
  n0 -.->|"🔒2. 실패: 당신 추, 가볍던데요. 저만 조용…"| n3
  n0 -->|"🔒3. (카야의 모래병을 올려놓는다)"| n8
  n0 -->|"🔒4. 어제 제가 뭘 했어요?"| n7
  n0 -->|"🔒5. 하루를 팔면 얼마 줘요?"| n4
  n0 -->|"6. 위층에는 뭐가 있어요?"| n1
  n0 -->|"🔒8. (조합 옷깃을 세운다) 위에서 저…"| n2
  n0 -->|"🔒9. 점심때 됐죠? 다녀와요. 자리는 …"| n2
  n4 -->|"1. 무슨 일을 시키는데요?"| n5
  n4 -->|"2. (일행의 하루를 판다)"| n6
  n5 -->|"1. (일행의 하루를 판다)"| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lm_vello.json:9` · 화자 저울지기 벨로

> 「다음 분. 한 시간은 은화 여덟, 하루는 금화 스물. 만지지 마시고, 숨은 옆으로 쉬세요. 저울이 흔들려요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왕도에서 온 저울 검사관이에요. 위아래층 다 봐야겠는데요. | 꺼짐(`lm_hall_pass`)<br>🎲 기만(매력) DC 14 | 성공 → [pass](#node-pass)<br>실패 → [nopass](#node-nopass)<br>실패 대답: 벨로는 당신을 위아래로 훑어보더니 하품을 참습니다. 「[tired]검사관이요. 올해만 몇 분째인지. 진짜 검사관은 열다섯 해 동안 한 번도 안 왔어요. 왔으면 저울부터 봤겠죠, 위층이 아니라.[/tired]」 뒤에 줄 선 사람들이 전부 당신을 쳐다봅니다. 「다음 분.」 | 구현 완료 — 엔진 실행 | `9` |
| 2 | 당신 추, 가볍던데요. 저만 조용히 둘러보면 없던 일로 할게요. | 꺼짐(`lm_hall_pass`)<br>🎲 설득(매력) DC 14 | 성공 → [pass](#node-pass)<br>실패 → [nopass](#node-nopass)<br>실패 대답: 벨로는 당황하는 대신 저울 접시를 당신 쪽으로 밀어 놓습니다. 「[proud]가볍다고요? 그럼 올라가 보시든가요. 줄 선 분들 다 보시는 데서.[/proud]」 그 말에 뒤에 선 사람들이 전부 당신을 쳐다봅니다. 「[tired]…안 하세요? 저울 핑계로 위층 가겠다는 분, 많이 뵀어요. 다음 분.[/tired]」 | 구현 완료 — 엔진 실행 | `9` |
| 3 | (카야의 모래병을 올려놓는다) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 `sd_bottle` 그리고 꺼짐(`sd_done`) | → [sd_turnin](#node-sd_turnin) | 구현 완료 — 엔진 실행 | `9` |
| 4 | 어제 제가 뭘 했어요? | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 `sd_sold` | → [sd_ledger](#node-sd_ledger) | 구현 완료 — 엔진 실행 | `9` |
| 5 | 하루를 팔면 얼마 줘요? | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`sd_sold`) | → [sell](#node-sell) | 구현 완료 — 엔진 실행 | `9` |
| 6 | 위층에는 뭐가 있어요? | — | → [up](#node-up) | 구현 완료 — 엔진 실행 | `9` |
| 7 | 다음에 올게요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |
| 8 | (조합 옷깃을 세운다) 위에서 저울을 보러 왔네. 자네 것부터 볼까? | `disguised` 그리고 꺼짐(`lm_hall_pass`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `9` |
| 9 | 점심때 됐죠? 다녀와요. 자리는 봐 줄게요. | `charmed` 그리고 꺼짐(`lm_hall_pass`) | → [pass](#node-pass) | 구현 완료 — 엔진 실행 | `9` |

### node up

`data/dialogues/lm_vello.json:10` · 화자 저울지기 벨로

> 「문서고요. 아래는 금고. 조합 사람만 다녀요. 금고는 모래시계 셋을 차례대로 뒤집어야 열리는데, 차례는 [b]위층 벽[/b]에 떡하니 걸려 있죠. 조합장님 신조라나. 아무도 안 읽어요.」 「[surprise][whisper]…방금 건 못 들은 걸로 해 주세요.[/whisper][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭘요? 저 아무것도 못 들었는데요. | — | 깃발 켬: [`lm_heist_known`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_known) / 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node pass

`data/dialogues/lm_vello.json:11` · 화자 저울지기 벨로

> 벨로가 소매로 추를 슬쩍 가리면서 통행패를 당신 쪽으로 밀어 줍니다. 「[wary]저는 점심 먹으러 간 겁니다. 이 땅에는 점심밖에 없으니까, 오래 걸려요.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (통행패를 챙긴다) | — | 깃발 켬: [`lm_hall_pass`](../10_World_State_and_Flags/flags_klmn.md#lm_hall_pass) / 경험치 +30(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node nopass

`data/dialogues/lm_vello.json:12` · 화자 저울지기 벨로 · **대화 끝**

> 벨로가 저울 접시를 당신 쪽으로 밉니다. 뒤에 줄 선 사람들이 전부 당신을 쳐다봅니다. 「저울 핑계로 위층 가겠다는 분, 많이 뵀어요. 진짜 검사관은 열다섯 해 동안 한 번도 안 왔고요. 의심스러우면 올라가 보시든가요. …안 하세요? 다음 분.」

### node sell

`data/dialogues/lm_vello.json:13` · 화자 저울지기 벨로

> 벨로가 저울에서 눈을 떼고 당신 손의 굳은살을 봅니다. 허리의 칼도 봅니다. 「보통은 금화 스물이요. …일행까지 통째로면 [gold]삼백[/gold]. 오늘은 조합이 그런 손을 찾거든요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무슨 일을 시키는데요? | — | → [sell_what](#node-sell_what) | 구현 완료 — 엔진 실행 | `13` |
| 2 | (일행의 하루를 판다) | — | → [sell_sure](#node-sell_sure) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 다음에 올게요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node sell_what

`data/dialogues/lm_vello.json:14` · 화자 저울지기 벨로

> 「그건 산 쪽에서 정하죠. 파신 분은 모르시는 게 깔끔하고요. 눈 감았다 뜨면 내일이에요. 쉬신 건 아니니까 몸은 좀 무거우실 거고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (일행의 하루를 판다) | — | → [sell_sure](#node-sell_sure) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 다음에 올게요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node sell_sure

`data/dialogues/lm_vello.json:15` · 화자 저울지기 벨로

> 벨로가 금화 주머니를 먼저 밀어 줍니다. 그러고는 빈 모래병 하나를 당신 앞에 놓고, 종이에 당신 이름을 적어 붙입니다. 「선불이에요. 여기 보세요. 병이요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (병을 본다) | — | 깃발 켬: [`sd_sold`](../10_World_State_and_Flags/flags_stuv.md#sd_sold) / 금화 +300 / {"type": "lost_day", "ko": "{\"type\": \"lost_day\"}"} / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |
| 2 | (주머니를 도로 민다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node sd_ledger

`data/dialogues/lm_vello.json:16` · 화자 저울지기 벨로 · **대화 끝**

> 벨로가 장부를 당신 쪽으로 반만 돌립니다. 「빚 받으러 다니셨죠. 네 집. 세 집에서 [b]모래 세 병[/b] 걷어 오셨고, 한 집은 '집에 없음'. 글씨 좋으시던데요.」 장부의 글씨는 당신 글씨입니다.

도착 효과: 깃발 켬: [`sd_c_vello`](../10_World_State_and_Flags/flags_stuv.md#sd_c_vello)

### node sd_turnin

`data/dialogues/lm_vello.json:17` · 화자 저울지기 벨로 · **대화 끝**

> 벨로가 종이에 적힌 이름을 읽고, 병을 들어 불빛에 비춰 봅니다. 「…한 병이 비더라니. 찾아 주신 값이에요.」 금화 백 닢이 저울 접시에 쌓입니다. 접시가 내려가는 데 한참 걸립니다.

도착 효과: 깃발 켬: [`sd_given_guild`](../10_World_State_and_Flags/flags_stuv.md#sd_given_guild) / 깃발 켬: [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done) / 금화 +100

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [nopass](#node-nopass) | greet「왕도에서 온 저울 검사관이에요. 위아래층 다 봐…」(실패) | 변화 없음 |
| [sd_ledger](#node-sd_ledger) | greet「어제 제가 뭘 했어요?」 | 깃발 켬: [`sd_c_vello`](../10_World_State_and_Flags/flags_stuv.md#sd_c_vello) |
| [sd_turnin](#node-sd_turnin) | greet「(카야의 모래병을 올려놓는다)」 | 깃발 켬: [`sd_given_guild`](../10_World_State_and_Flags/flags_stuv.md#sd_given_guild)<br>깃발 켬: [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done)<br>금화 +100 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_heist_known`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_known) | 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(again)<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 시작<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 ways |
| [`lm_hall_pass`](../10_World_State_and_Flags/flags_klmn.md#lm_hall_pass) | [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_vault` — 출입 허락 조건 |
| [`sd_sold`](../10_World_State_and_Flags/flags_stuv.md#sd_sold) | 대화 [sd_wake](../04_Dialogue_Database/sd_wake.md) — 이어지는 장면 조건<br>대화 [sd_wall](../04_Dialogue_Database/sd_wall.md) — 자리 대화 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [하를](../03_NPC_Database/lent_market__sd_harl.md)(`sd_harl`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [밥집 주인](../03_NPC_Database/lent_market__sd_ama.md)(`sd_ama`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [보미](../03_NPC_Database/lent_market__sd_bomi.md)(`sd_bomi`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sd_kaya_still` — 굳은 사람·장면 인물 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 벽의 분필 글씨 `sd_wall` — 살펴보기 조건<br>퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 시작 |
| [`sd_c_vello`](../10_World_State_and_Flags/flags_stuv.md#sd_c_vello) | 대화 [sd_wall/wall](../04_Dialogue_Database/sd_wall.md#node-wall) 선택지 1 — 선택지 조건<br>퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 vello |
| [`sd_given_guild`](../10_World_State_and_Flags/flags_stuv.md#sd_given_guild) | 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(cold)<br>퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 guild (완료) |
| [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done) | 대화 [sd_harl/after](../04_Dialogue_Database/sd_harl.md#node-after) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [sd_wall](../04_Dialogue_Database/sd_wall.md) — 자리 대화 조건(꺼져 있어야 함) |
