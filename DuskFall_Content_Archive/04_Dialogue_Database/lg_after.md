# lg_after — 배수로 밖

| 항목 | 내용 |
|---|---|
| 화자 | 배수로 밖 / Outside the Drain |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 6(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 1/6 방문 |
| 원본 | `data/dialogues/lg_after.json` |
| 기획 메모(원본 note_ko) | 수문으로 나와 칼레단에 서면 한 번. 구한 사람 수(1~2·3~5·6)에 따라 다른 장면·보상. 달아났고 베라를 풀어 줬으면 베라가 남았다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 이어지는 장면(깃발이 켜지면 자동): [왕도 칼레단](../02_World_and_Maps/calledan.md) · 우선순위 6 | `lg_gate_up` 그리고 꺼짐(`lg_home`) | `data/dialogues/lg_after.json:9` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_fled` 그리고 `lg_free_vera` 그리고 `lg_saved_3` | [vera](#node-vera) | `data/dialogues/lg_after.json:8` |
| 2 | `lg_saved_6` | [six](#node-six) | `data/dialogues/lg_after.json:8` |
| 3 | `lg_saved_3` | [three](#node-three) | `data/dialogues/lg_after.json:8` |
| 4 | `lg_saved_1` | [one](#node-one) | `data/dialogues/lg_after.json:8` |
| 5 | 꺼짐(`lg_saved_1`) | [none](#node-none) | `data/dialogues/lg_after.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [six](#node-six) | `data/dialogues/lg_after.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_fled  그리고  lg_free_vera  그리고  lg_sav…"| n2
  S -->|" lg_saved_6 "| n0
  S -->|" lg_saved_3 "| n3
  S -->|" lg_saved_1 "| n4
  S -->|"꺼짐( lg_saved_1 )"| n5
  n0["six<br/>배수로에서 나온 사람들이 저녁빛에 눈이 …"]
  n1["six2<br/>베라가 당신에게 반지를 내밉니다. 열쇠를…"]
  n2["vera<br/>등 뒤에서 쇳덩이가 쿵 떨어집니다. 수문…"]
  n3["three<br/>사람들이 저녁빛 속에 서서 눈을 가늘게 …"]
  n4["one<br/>뒤따라오는 발소리가 몇 되지 않습니다. …"]
  n5["none<br/>배수로 밖은 조용합니다. 귀를 기울여 보…"]
  n0 -->|"1. (노래를 듣는다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node six

`data/dialogues/lg_after.json:12` · 화자 배수로 밖

> 배수로에서 나온 사람들이 저녁빛에 눈이 부셔 손으로 얼굴을 가립니다. 미로는 얼굴을 하나하나 들여다보고, 도르나는 그 뒤를 따라다니며 이름을 부릅니다. 부르는 이름마다 대답이 돌아옵니다. [b]여섯 명이 모두 나왔습니다.[/b] 그때 시에나가 노래를 시작합니다. 이번에는 입을 크게 벌리고 부르는데, 말리는 사람이 없습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (노래를 듣는다) | — | → [six2](#node-six2) | 구현 완료 — 엔진 실행 | `12` |

### node six2

`data/dialogues/lg_after.json:13` · 화자 배수로 밖

> 베라가 당신에게 반지를 내밉니다. 열쇠를 꿰고 다니던 고리를 줄여 만든 것입니다. 그러자 여섯 사람이 저마다 옷자락을 한 조각씩 뜯고, 도르나가 그것을 이어 망토로 꿰맵니다. 받아서 만져 보니 바늘땀이 아주 고릅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) 광장에서 봐요. | — | 깃발 켬: [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) / 깃발 켬: [`lg_home_six`](../10_World_State_and_Flags/flags_klmn.md#lg_home_six) / 아이템 얻음: [간수의 고리](../07_Item_and_Equipment_Database/magic_accessories.md#gaolers_ring) ×1 / 아이템 얻음: [여섯 번 기운 망토](../07_Item_and_Equipment_Database/magic_accessories.md#patched_cloak) ×1 / 경험치 +300(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node vera

`data/dialogues/lg_after.json:14` · 화자 배수로 밖

> 등 뒤에서 쇳덩이가 쿵 떨어집니다. 수문이 닫힌 것입니다. 나온 사람들이 서로를 찾아보는데, 한 사람이 모자랍니다. 빠져나온 사람: 「[sad]베라 님이 줄을 잡고 있었어요. 우리더러 먼저 가라고. [tremble]늙은이는 버티기를 잘한다고.[/tremble][/sad]」 그 사람이 당신 손에 반지 하나를 쥐여 줍니다. 빠져나온 사람: 「나오면 드리려던 거예요. 다 같이.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (반지를 쥔다) | — | 깃발 켬: [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) / 깃발 켬: [`lg_vera_stayed`](../10_World_State_and_Flags/flags_klmn.md#lg_vera_stayed) / 아이템 얻음: [간수의 고리](../07_Item_and_Equipment_Database/magic_accessories.md#gaolers_ring) ×1 / 경험치 +150(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node three

`data/dialogues/lg_after.json:15` · 화자 배수로 밖

> 사람들이 저녁빛 속에 서서 눈을 가늘게 뜨고 서로를 바라봅니다. 스무 밤 동안 목소리로만 알던 얼굴을 이제야 보는 것입니다. 한 사람이 누군가의 이름을 부르려다가, 배수로 쪽을 돌아보고는 입을 다뭅니다. 다른 사람이 당신에게 반지를 내밉니다. 열쇠 고리를 줄여 만든 것입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) 광장에서 봐요. | — | 깃발 켬: [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) / 아이템 얻음: [간수의 고리](../07_Item_and_Equipment_Database/magic_accessories.md#gaolers_ring) ×1 / 경험치 +220(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node one

`data/dialogues/lg_after.json:16` · 화자 배수로 밖

> 뒤따라오는 발소리가 몇 되지 않습니다. 배수로는 여럿이 나란히 나올 만큼 넓은데, 그래서 더 비어 보입니다. 나온 사람은 자꾸만 뒤를 돌아봅니다. 빠져나온 사람: 「[sad]…고맙습니다. [slow]남은 사람들 이름은 제가 외우고 있어요.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잊지 말아요. 나한테도 알려 주고요. | — | 깃발 켬: [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) / 금화 +80 / 경험치 +120(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node none

`data/dialogues/lg_after.json:17` · 화자 배수로 밖

> 배수로 밖은 조용합니다. 귀를 기울여 보지만, 우물 쪽에서 들리던 [fade]두드리는 소리도 이제는 나지 않습니다.[/fade]

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (걷는다) | — | 깃발 켬: [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) / 대화 끝 | 구현 완료 — 엔진 실행 | `17` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 브루나 오스케 | `lg_home_six` | 저 노래 듣고 있으니까 발이 안 시리네요. 오늘은 그걸로 됐어요. | `data/dialogues/lg_after.json:10` |
| 토르방 하르크 | `lg_vera_stayed` | 줄 잡고 있던 사람. 베라다. 잊지 마라. | `data/dialogues/lg_after.json:10` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) | 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_six (완료)<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_vera (완료)<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_three (완료)<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_one (완료)<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_none (완료)<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료)<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료)<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_loose (완료)<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_oath (완료)<br>퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md) — 퀘스트 단계 end_left (완료)<br>에필로그 `byroads/lg_home` — 에필로그 장면<br>사건 장부 `d_lg_home` — 사건 장부 |
| [`lg_home_six`](../10_World_State_and_Flags/flags_klmn.md#lg_home_six) | 이 대화 안에서만 쓰임 |
| [`lg_vera_stayed`](../10_World_State_and_Flags/flags_klmn.md#lg_vera_stayed) | 퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_six (완료)(꺼져 있어야 함)<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_vera (완료)<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 home_three (완료)(꺼져 있어야 함) |
