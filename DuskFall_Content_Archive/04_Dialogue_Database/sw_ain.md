# sw_ain — 항해사 아인

| 항목 | 내용 |
|---|---|
| 화자 | 항해사 아인 / Ain the Navigator |
| 인물 | [항해사 아인](../03_NPC_Database/ain.md) |
| 상태 | **구현 완료** |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 태도 | indifferent |
| 규모 | 노드 12 · 선택지 19(조건 6, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 19/19 실행, 줄거리 시뮬레이션이 노드 6/12 방문 |
| 원본 | `data/dialogues/sw_ain.json` |
| 기획 메모(원본 note_ko) | 되풀이가 풀린 뒤 깨어난 항해사. 신호·내려오기·이세른. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)에게 말 걸기(칸 169,33) | `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`) | `data/maps/starwreck.json:71` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `sw_line_lit` | [hold](#node-hold) | `data/dialogues/sw_ain.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sw_ain.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" sw_line_lit "| n10
  n0["greet<br/>키를 잡고 있던 사람이 천천히 손가락을 …"]
  n1["safe<br/>아인이 웃으며 갑판을 돌아봅니다. 갑판에…"]
  n2["years<br/>아인은 그 말을 별자리 이름이라도 되는 …"]
  n3["crew<br/>아인은 말없이 키에 이마를 댑니다. 얼마…"]
  n4["iren<br/>아인이 손을 뻗어 이렌의 얼굴을 만집니다…"]
  n5["choice<br/>아인이 자기 두 손을 내려다봅니다. 「심…"]
  n6["word<br/>「아, 그 애. 암호가 있어요. '하늘이…"]
  n7["signal<br/>아인이 키를 돌리자 배 밑에서 심장이 한…"]
  n8["ashore<br/>아인은 혼자서는 키에서 손을 떼지 못합니…"]
  n9["isern<br/>아인이 이세른의 얼굴을 살핍니다. 「그쪽…"]
  n10["hold<br/>아인은 뒤를 돌아보지 않습니다. 두 손 …"]
  n11["tl_chart<br/>아인이 손끝으로 별판의 눈금을 한 칸씩 …<br/>⚑tl_chart_said"]
  n0 -->|"1. 돌렸어요. 마을은 무사해요."| n1
  n0 -->|"2. 스무 해가 지났어요."| n2
  n1 -->|"1. 떨어졌어요. 이번에는 끝까지요."| n3
  n2 -->|"🔒1. 북쪽 굴에 돌무더기가 여덟 있어요…"| n3
  n2 -->|"2. 선장님은 마지막까지 배에 계셨어요…"| n3
  n2 -->|"🔒3. 별판이 열다섯 해 치 어긋나 있어…"| n11
  n3 -->|"1. 멈췄어요. 열다섯 해째."| n5
  n3 -->|"🔒2. (이렌) 아인. 나야. 데리러 못…"| n4
  n4 -->|"1. (기다린다)"| n5
  n5 -->|"🔒1. 줄을 던져 주세요. 끝은 우리가 …"| n7
  n5 -->|"2. 충분히 했어요. 이제 손 놓고 내…"| n8
  n5 -->|"🔒3. (이세른) 그 별판의 기록을 제가…"| n9
  n5 -->|"🔒4. 심장실의 파수가 길을 막고 있어요…"| n6
  n6 -->|"1. 상냥하게요. 그럴게요."| n5
  n11 -->|"1. 당신 탓이 아니에요. 애초에 왜 …"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sw_ain.json:11` · 화자 항해사 아인

> 키를 잡고 있던 사람이 천천히 손가락을 폅니다. 스무 해 동안 한 번도 펴지 못한 손가락입니다. 「[surprise]…[slow]돌렸나요.[/slow] 마을 쪽이었어요. [tremble]돌렸는데.[/tremble][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 돌렸어요. 마을은 무사해요. | — | → [safe](#node-safe) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 스무 해가 지났어요. | — | → [years](#node-years) | 구현 완료 — 엔진 실행 | `13` |

### node safe

`data/dialogues/sw_ain.json:15` · 화자 항해사 아인

> 아인이 웃으며 갑판을 돌아봅니다. 갑판에는 아무도 없습니다. 웃음이 천천히 얼굴에서 내려옵니다. 「[surprise]…[tremble]다들 어디 있죠?[/tremble][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 떨어졌어요. 이번에는 끝까지요. | — | → [crew](#node-crew) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |

### node years

`data/dialogues/sw_ain.json:18` · 화자 항해사 아인

> 아인은 그 말을 별자리 이름이라도 되는 것처럼 되풀이합니다. 「[slow]스무 해.[/slow] 그럼 베크도, 리사도, 이렌도. 다 스무 살을 더 먹었겠네요. [fade]아니면….[/fade]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 북쪽 굴에 돌무더기가 여덟 있어요. | `sw_survivors` | → [crew](#node-crew)<br>대답(도착 글 대신): 아인은 북쪽 하늘을 돌아보고, 한동안 그대로 서 있습니다. 「[calm]…묻어 준 사람이 있었군요. [tremble]다행이다.[/tremble] 우리는 하늘이 비틀려서 온 거예요. [gold]누가 해를 잡아당기고 있었어요.[/gold] 막으려고 왔는데, 별판이 해가 움직인다고 믿었죠. 해는 지금 어떤가요?[/calm]」 | 구현 완료 — 엔진 실행 | `19` |
| 2 | 선장님은 마지막까지 배에 계셨어요. | — | → [crew](#node-crew) | 구현 완료 — 엔진 실행 | `20` |
| 3 | 별판이 열다섯 해 치 어긋나 있어요. 당신 계산은 맞았어요. 하늘이 틀렸죠. | ([직업: wizard] 또는 [배경: sage] 또는 [종족: astran]) 그리고 꺼짐(`tl_chart_said`) | → [tl_chart](#node-tl_chart) | 구현 완료 — 엔진 실행 | `21` |

### node crew

`data/dialogues/sw_ain.json:23` · 화자 항해사 아인

> 아인은 말없이 키에 이마를 댑니다. 얼마나 세게 눌렀는지, 고개를 들었을 때는 이마에 자국이 나 있습니다. 「…우리는 하늘이 비틀려서 온 거예요. [gold]누가 해를 잡아당기고 있었어요.[/gold] 막으려고 왔는데, 별판이 해가 움직인다고 믿었죠. 해는 지금 어떤가요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 멈췄어요. 열다섯 해째. | — | → [choice](#node-choice) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `24` |
| 2 | (이렌) 아인. 나야. 데리러 못 와서… 미안해. | [동행: iren] | → [iren](#node-iren) | 구현 완료 — 엔진 실행 | `25` |

### node iren

`data/dialogues/sw_ain.json:27` · 화자 항해사 아인

> 아인이 손을 뻗어 이렌의 얼굴을 만집니다. 「[smile]늙었네. 하사.[/smile]」 이렌은 소리 없이 웃습니다. 이렌: 「[smile]대위였어. 마지막엔.[/smile]」 「[smile]거짓말.[/smile]」 이렌: 「[smile][whisper]응. 거짓말이야.[/whisper][/smile]」 차갑던 그 손이 따뜻해질 때까지, 이렌은 얼굴을 떼지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (기다린다) | — | → [choice](#node-choice)<br>깃발 켬: [`sw_iren_met_ain`](../10_World_State_and_Flags/flags_stuv.md#sw_iren_met_ain) / 경험치 +80(맵별 배율 적용) | 구현 완료 — 엔진 실행 | `28` |

### node choice

`data/dialogues/sw_ain.json:30` · 화자 항해사 아인

> 아인이 자기 두 손을 내려다봅니다. 「심장은 한 번 더 쓸 수 있어요. 별계에 [gold]줄[/gold]을 던질 수 있죠. 그 줄은 비틀린 하늘을 반대쪽에서 당겨요. 해를 쥔 손이 힘을 잃을 거예요. 대신 누가 키를 잡고 있어야 해요. 끝날 때까지. [slow]저는 잡는 건 잘해요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 줄을 던져 주세요. 끝은 우리가 낼게요. | 꺼짐(`sw_heart_broken`) | → [signal](#node-signal) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `31` |
| 2 | 충분히 했어요. 이제 손 놓고 내려와요. | — | → [ashore](#node-ashore) | 구현 완료 — 엔진 실행 | `32` |
| 3 | (이세른) 그 별판의 기록을 제가 받아도 될까요? 저도 정확히 같은 가정을 두고 틀린 사람이에요. | [동행: isern] 그리고 꺼짐(`sw_heart_broken`) | → [isern](#node-isern) | 구현 완료 — 엔진 실행 | `33` |
| 4 | 심장실의 파수가 길을 막고 있어요. | 꺼짐(`sw_warden_down`) 그리고 꺼짐(`sw_warden_stood`) 그리고 꺼짐(`sw_watchword`) | → [word](#node-word) | 구현 완료 — 엔진 실행 | `34` |

### node word

`data/dialogues/sw_ain.json:36` · 화자 항해사 아인

> 「아, 그 애. 암호가 있어요. [gold]'하늘이 부르면, 우리가 간다.'[/gold] 배 이름이 '대답하는 이'거든요. 상냥하게 말해 주세요. 스무 해를 혼자 서 있었으니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 상냥하게요. 그럴게요. | — | → [choice](#node-choice)<br>깃발 켬: [`sw_watchword`](../10_World_State_and_Flags/flags_stuv.md#sw_watchword)<br>대답(도착 글 대신): 아인이 고맙다는 듯 고개를 끄덕입니다. 「[tired]그 애가 비켜 주면 심장까지 갈 수 있어요. 줄을 던질지, 여기서 손을 놓을지. 그건 그쪽이 정해 주세요. 저는… 너무 오래 잡고 있어서 잘 모르겠어요.[/tired]」 | 구현 완료 — 엔진 실행 | `37` |

### node signal

`data/dialogues/sw_ain.json:39` · 화자 항해사 아인

> 아인이 키를 돌리자 배 밑에서 심장이 한 번 [b]쿵[/b] 하고 뜁니다. 빛 한 가닥이 하늘로 올라가더니, 멈춘 해 옆을 지나 보이지 않는 곳까지 뻗어 갑니다. 키를 쥔 손등에 힘줄이 섭니다. 「[drop]걸렸어요.[/drop] 가세요. 저는 여기 있을게요.」 그러면서 당신에게 외투를 벗어 던져 줍니다. 「[smile]키를 잡을 땐 거추장스러워서요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (외투를 받아 든다) | — | 깃발 켬: [`sw_line_lit`](../10_World_State_and_Flags/flags_stuv.md#sw_line_lit) / 아이템 얻음: [항해사의 외투](../07_Item_and_Equipment_Database/magic_accessories.md#navigators_coat) ×1 / 아이템 얻음: [별빛 나침반](../07_Item_and_Equipment_Database/magic_accessories.md#star_compass) ×1 / 경험치 +200(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `40` |

### node ashore

`data/dialogues/sw_ain.json:42` · 화자 항해사 아인

> 아인은 혼자서는 키에서 손을 떼지 못합니다. 당신이 손가락을 하나씩 떼어 주어야 합니다. 열 번째 손가락이 떨어지자 [fade]빛이 꺼지고,[/fade] 배는 그냥 부서진 배가 됩니다. 아인이 빈손을 들여다봅니다. 「[sad]…[whisper]가볍네요.[/whisper][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (같이 사다리를 내려간다) | — | 깃발 켬: [`sw_signal_off`](../10_World_State_and_Flags/flags_stuv.md#sw_signal_off) / 깃발 켬: [`sw_ain_ashore`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_ashore) / 아이템 얻음: [별빛 나침반](../07_Item_and_Equipment_Database/magic_accessories.md#star_compass) ×1 / 경험치 +200(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `43` |

### node isern

`data/dialogues/sw_ain.json:45` · 화자 항해사 아인

> 아인이 이세른의 얼굴을 살핍니다. 「그쪽 식에도 사람이 죽었군요.」 이세른: 「일곱. 정확히는, [slow]아직 일곱.[/slow]」 아인은 별판에서 얇은 결정판을 뽑아 이세른에게 건넵니다. 「그럼 이번에는 해가 안 움직인다고 놓고 푸세요.」 결정판이 빠진 배에서 [fade]빛이 천천히 꺼집니다.[/fade]

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (이세른이 두 손으로 받는다) | — | 깃발 켬: [`sw_to_isern`](../10_World_State_and_Flags/flags_stuv.md#sw_to_isern) / 깃발 켬: [`sw_signal_off`](../10_World_State_and_Flags/flags_stuv.md#sw_signal_off) / 깃발 켬: [`sw_ain_ashore`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_ashore) / 아이템 얻음: [별심장 조각](../07_Item_and_Equipment_Database/magic_accessories.md#starheart_shard) ×1 / 아이템 얻음: [별빛 나침반](../07_Item_and_Equipment_Database/magic_accessories.md#star_compass) ×1 / 경험치 +200(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

### node hold

`data/dialogues/sw_ain.json:48` · 화자 항해사 아인

> 아인은 뒤를 돌아보지 않습니다. 두 손 사이에서 빛 한 가닥이 팽팽하게 떨리고 있습니다. 「[tired]아직 잡고 있어요. 얼른 다녀오세요. [tremble]팔이 저리네요.[/tremble][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 금방 끝낼게요. 조금만 더요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `49` |

### node tl_chart

`data/dialogues/sw_ain.json:51` · 화자 항해사 아인

> 아인이 손끝으로 별판의 눈금을 한 칸씩 더듬어 갑니다. 끝까지 다 짚고 나서야 굳어 있던 어깨가 내려갑니다. 「[sad]…[slow]맞았다고요.[/slow] [tremble]나는 내가 틀려서 다들 죽은 줄 알았어요.[/tremble][/sad]」

도착 효과: 깃발 켬: [`tl_chart_said`](../10_World_State_and_Flags/flags_stuv.md#tl_chart_said) / 경험치 +60(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신 탓이 아니에요. 애초에 왜 여기까지 온 거예요? | — | → [crew](#node-crew)<br>대답(도착 글 대신): 아인이 별판에서 손을 떼고 하늘을 올려다봅니다. 「하늘이 비틀려서요. [gold]누가 해를 잡아당기고 있었어요.[/gold] 그걸 막으려고 왔는데, 별판은 해가 움직인다고 믿었죠. …그래서 어긋난 거군요. 해는 지금 어떤가요?」 | 구현 완료 — 엔진 실행 | `52` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 레오닉 바르탄 | (`sw_line_lit` 또는 `sw_ain_ashore`) | 알지도 못하는 마을을 위해 키를 꺾은 손이었습니다. 제 아버지께도 저런 손이 있었더라면, 하고… 아닙니다. 실례했습니다. | `data/dialogues/sw_ain.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sw_iren_met_ain`](../10_World_State_and_Flags/flags_stuv.md#sw_iren_met_ain) | 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 iren |
| [`sw_watchword`](../10_World_State_and_Flags/flags_stuv.md#sw_watchword) | 대화 [sw_warden/greet](../04_Dialogue_Database/sw_warden.md#node-greet) 선택지 1 — 선택지 조건<br>퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 word |
| [`sw_line_lit`](../10_World_State_and_Flags/flags_stuv.md#sw_line_lit) | [별배 무덤](../02_World_and_Maps/starwreck.md) 화면 `mover2_star_line` — 움직이는 배경이 나타남<br>퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 line (완료)<br>에필로그 `byroads/sw_line` — 에필로그 장면<br>조우 `gn_top_echoes` — 증원·도움 조건 |
| [`sw_signal_off`](../10_World_State_and_Flags/flags_stuv.md#sw_signal_off) | [별배 무덤](../02_World_and_Maps/starwreck.md) 화면 `mover4_heart_beam` — 움직이는 배경이 나타남(꺼져 있어야 함) |
| [`sw_ain_ashore`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_ashore) | [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) — 인물·적 등장 조건<br>퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 ashore (완료)<br>에필로그 `byroads/sw_ashore` — 에필로그 장면<br>사건 장부 `d_sw_ain_ashore` — 사건 장부 |
| [`sw_to_isern`](../10_World_State_and_Flags/flags_stuv.md#sw_to_isern) | 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 isern (완료)<br>퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 ashore (완료)(꺼져 있어야 함) |
| [`tl_chart_said`](../10_World_State_and_Flags/flags_stuv.md#tl_chart_said) | 이 대화 안에서만 쓰임 |
