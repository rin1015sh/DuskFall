# lg_dorna — 서기 도르나

| 항목 | 내용 |
|---|---|
| 화자 | 서기 도르나 / Dorna the Clerk |
| 인물 | [서기 도르나](../03_NPC_Database/lg_dorna.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 4/5 방문 |
| 원본 | `data/dialogues/lg_dorna.json` |
| 기획 메모(원본 note_ko) | 판결문을 베낀 서기. 여덟째 자물쇠의 밀랍 본을 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)에게 말 걸기(칸 154,6) | 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`) | `data/maps/lightless_gaol.json:117` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_met_dorna` | [again](#node-again) | `data/dialogues/lg_dorna.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_dorna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_met_dorna "| n4
  n0["greet<br/>의자에 묶인 서기가 당신의 발소리를 듣고…"]
  n1["free<br/>그제야 도르나가 눈을 뜹니다. 당신 얼굴…"]
  n2["verdict<br/>「로엔 하스트 판사가 의식 전날 썼지요.…"]
  n3["mold<br/>「하나 더.」 도르나가 혀 밑에서 작은 …"]
  n4["again<br/>「손목이 저려요. 그 말은 심문 기록에 …"]
  n0 -->|"1. 우린 심문하러 온 게 아니에요."| n1
  n0 -->|"2. 여덟 부요? 판결문 말이에요?"| n2
  n1 -->|"1. 그 판결문이 뭔데요?"| n2
  n1 -->|"2. 배수로에서 만나요."| n3
  n2 -->|"1. 반쪽부터 챙길게요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_dorna.json:10` · 화자 서기 도르나

> 의자에 묶인 서기가 당신의 발소리를 듣고 입을 엽니다. 눈은 뜨지도 않습니다. 「열두 번째 묻는 거라면 열두 번째 대답하지요. 베꼈습니다. [b]여덟 부.[/b] 잘 썼어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우린 심문하러 온 게 아니에요. | — | → [free](#node-free) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 여덟 부요? 판결문 말이에요? | — | → [verdict](#node-verdict)<br>깃발 켬: [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) | 구현 완료 — 엔진 실행 | `10` |

### node free

`data/dialogues/lg_dorna.json:11` · 화자 서기 도르나

> 그제야 도르나가 눈을 뜹니다. 당신 얼굴을 보고, 그다음에는 손을 봅니다. 등불을 들었는지 살피는 모양입니다. 「[surprise]…아. 그럼 이건 기록에 안 남겠네요.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 판결문이 뭔데요? | — | → [verdict](#node-verdict)<br>깃발 켬: [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 배수로에서 만나요. | — | → [mold](#node-mold) | 구현 완료 — 엔진 실행 | `11` |

### node verdict

`data/dialogues/lg_dorna.json:12` · 화자 서기 도르나

> 「로엔 하스트 판사가 의식 전날 썼지요. 왕을 피고로 놓고. 원본은 간수장이 태우다 말았어요. 반쪽이 저 화로에 있을 겁니다. 나머지 반은 판사님 머릿속에 있고. 판사님은 물 감옥보다 더 아래 계십니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 반쪽부터 챙길게요. | — | → [mold](#node-mold) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node mold

`data/dialogues/lg_dorna.json:13` · 화자 서기 도르나

> 「하나 더.」 도르나가 혀 밑에서 작은 밀랍 조각을 꺼냅니다. 여태 그걸 입에 물고 말한 모양입니다. 「[proud]증거 보관실 아홉 자물쇠 가운데 [b]여덟째[/b]. 본을 떠 두었어요. 서기는 뭐든 베끼니까요.[/proud]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (밀랍 본을 받는다) | — | 깃발 켬: [`lg_met_dorna`](../10_World_State_and_Flags/flags_klmn.md#lg_met_dorna) / 깃발 켬: [`lg_wax_mold`](../10_World_State_and_Flags/flags_klmn.md#lg_wax_mold) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node again

`data/dialogues/lg_dorna.json:14` · 화자 서기 도르나

> 「[tired]손목이 저려요. 그 말은 심문 기록에 꼭 적으라고 했는데 안 적더군요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 제가 들었어요. 손목이 저리다, 라고. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) | 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 시작<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 half |
| [`lg_met_dorna`](../10_World_State_and_Flags/flags_klmn.md#lg_met_dorna) | 대화 [lg_roen/ask](../04_Dialogue_Database/lg_roen.md#node-ask) 선택지 1 — 선택지 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_dorna` — 장치 사용 조건 |
| [`lg_wax_mold`](../10_World_State_and_Flags/flags_klmn.md#lg_wax_mold) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `nine_8` — 장치 사용 조건 |
