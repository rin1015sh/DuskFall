# lm_vello — 저울지기 벨로

| 항목 | 내용 |
|---|---|
| 화자 | 저울지기 벨로 / Vello, the Weigher |
| 인물 | [저울지기 벨로](../03_NPC_Database/vello.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 4 · 선택지 6(조건 2, 판정 2) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/lm_vello.json` |
| 기획 메모(원본 note_ko) | 회관 창구. 위아래층 통행패(lm_hall_pass)를 말로 얻는 길 — 금고 '말' 갈래. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)에게 말 걸기(칸 61,35) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | `data/maps/lent_market.json:28` |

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
  n0 -->|"🔒1. 성공: 왕도에서 온 저울 검사관이에요. …  기만 매력 DC 14 "| n2
  n0 -.->|"🔒1. 실패: 왕도에서 온 저울 검사관이에요. …"| n3
  n0 -->|"🔒2. 성공: 당신 추, 가볍던데요. 저만 조용…  설득 매력 DC 14 "| n2
  n0 -.->|"🔒2. 실패: 당신 추, 가볍던데요. 저만 조용…"| n3
  n0 -->|"3. 위층에는 뭐가 있어요?"| n1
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
| 3 | 위층에는 뭐가 있어요? | — | → [up](#node-up) | 구현 완료 — 엔진 실행 | `9` |
| 4 | 다음에 올게요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node up

`data/dialogues/lm_vello.json:10` · 화자 저울지기 벨로

> 「문서고요. 아래는 금고. 조합 사람만 다녀요. 금고는 모래시계 셋을 차례대로 뒤집어야 열리는데, 차례는 [b]위층 벽[/b]에 떡하니 걸려 있죠. 조합장님 신조라나. 아무도 안 읽어요.」 벨로는 그제야 말이 많았다는 것을 깨달은 모양입니다. 「[surprise][whisper]…방금 건 못 들은 걸로 해 주세요.[/whisper][/surprise]」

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

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [nopass](#node-nopass) | greet「왕도에서 온 저울 검사관이에요. 위아래층 다 봐…」(실패) | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_heist_known`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_known) | 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) — 시작 노드 갈림(again)<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 시작<br>퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) — 퀘스트 단계 ways |
| [`lm_hall_pass`](../10_World_State_and_Flags/flags_klmn.md#lm_hall_pass) | [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` — 출입 허락 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_vault` — 출입 허락 조건 |
