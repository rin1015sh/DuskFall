# ma_eben — 기록관 에벤

| 항목 | 내용 |
|---|---|
| 화자 | 기록관 에벤 / Eben the Chronicler |
| 인물 | [기록관 에벤](../03_NPC_Database/ma_eben.md) |
| 상태 | **부분 구현** |
| 맵 | [기억의 투기장](../02_World_and_Maps/memory_arena.md) |
| 태도 | indifferent |
| 규모 | 노드 29 · 선택지 68(조건 46, 판정 0) · 끝 12 |
| 실행 확인 | 엔진에서 선택지 68/68 실행, 줄거리 시뮬레이션이 노드 10/29 방문 |
| 원본 | `data/dialogues/ma_eben.json` |
| 기획 메모(원본 note_ko) | 기억의 투기장 — 책 『왕이 이긴 싸움들』을 쓴 기록관. 글로 남아 있다. 싸울 장을 읽어 주고, 이기면 책에 안 쓴 사람의 이름을 들려준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)에게 말 걸기(칸 27,33) | (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`) | `data/maps/memory_arena.json:155` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ma_left_blank` | [writing](#node-writing) | `data/dialogues/ma_eben.json:5` |
| 2 | `ma_eben_met` | [again](#node-again) | `data/dialogues/ma_eben.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ma_eben.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ma_left_blank "| n27
  S -->|" ma_eben_met "| n4
  n0["greet<br/>노인이 모래 위에 앉아 책을 읽고 있습니…<br/>⚑ma_eben_met"]
  n1["who<br/>「에벤. 이 책을 썼어. 정확히는, 이 …"]
  n2["real<br/>「그 말은 책에 없는 말이군.」 에벤이 …"]
  n3["where<br/>「『왕이 이긴 싸움들』. 여덟 장. 왕이…"]
  n4["again<br/>「책갈피는 그대로야.」 에벤이 옆의 모래…"]
  n5["pick<br/>「무슨 장을 읽어 줄까? 숨은 골랐고?」…"]
  n6(["read_fire<br/>에벤이 책장을 넘깁니다. 「'왕은 두 거…<br/>⚑ma_call_fire"])
  class n6 fin
  n7(["read_white<br/>「'그해 겨울은 스스로 걸어서 왔다.'」…<br/>⚑ma_call_white"])
  class n7 fin
  n8(["read_black<br/>「'늪은 어머니라고 불렸다. 아무도 돌려…<br/>⚑ma_call_black"])
  class n8 fin
  n9(["read_green<br/>「'숲이 왕에게 말했다. 네 친구들은 벌…<br/>⚑ma_call_green"])
  class n9 fin
  n10(["read_blue<br/>「'왕은 천둥이 사막에서 온다는 것을 그…<br/>⚑ma_call_blue"])
  class n10 fin
  n11(["read_red<br/>에벤이 읽기 전에 소매를 걷습니다. 「이…<br/>⚑ma_call_red"])
  class n11 fin
  n12(["read_balor<br/>에벤이 목소리를 낮춥니다. 「'그것은 문…<br/>⚑ma_call_balor"])
  class n12 fin
  n13(["read_pit<br/>「이 장은 짧아.」 에벤이 침을 삼킵니다…<br/>⚑ma_call_pit"])
  class n13 fin
  n14["true_fire<br/>「책에는 왕이 형제를 베었다고 썼지.」 …<br/>⚑ma_told_fire<br/>금화+300"]
  n15["true_white<br/>「용은 배가 고팠을 뿐이야. 마을은 그걸…<br/>⚑ma_told_white<br/>금화+300"]
  n16["true_black<br/>「그 늪에서 셋이 빠졌는데 왕은 둘을 건…<br/>⚑ma_told_black<br/>금화+300"]
  n17["true_green<br/>「용이 한 말은 거짓말이 아니었어.」 에…<br/>⚑ma_told_green<br/>금화+300"]
  n18["true_blue<br/>「이긴 날 왕이 잔치를 열었어. 자리가 …<br/>⚑ma_told_blue<br/>금화+450"]
  n19["true_red<br/>「성에 리세아가 있었어.」 에벤이 덴 손…<br/>⚑ma_told_red<br/>금화+450"]
  n20["true_balor<br/>「문을 연 건 왕의 스승이었어. 그 사람…<br/>⚑ma_told_balor<br/>금화+600"]
  n21["true_pit<br/>「계약은 이거였어. '더는 아무도 죽지 …<br/>⚑ma_told_pit<br/>금화+600"]
  n22["why<br/>「왕이 이긴 싸움을 쓰라고 했으니까.」 …<br/>⚑ma_why"]
  n23["again2<br/>에벤은 다음 장에 손가락을 끼웁니다. 책…"]
  n24["last<br/>마지막 장은 비어 있습니다. 「여기는 진…"]
  n25(["wrote<br/>글씨가 마르자 투기장에 처음으로 그늘이 …<br/>⚑ma_wrote<br/>금화+1000"])
  class n25 fin
  n26(["blank<br/>「안 끝난 책이라.」 에벤이 빈 장을 쓰…<br/>⚑ma_left_blank<br/>금화+1000"])
  class n26 fin
  n27(["writing<br/>「'그리고 그들은 용 앞에서 잠깐 도망칠…"])
  class n27 fin
  n28(["leave<br/>에벤은 책으로 눈을 돌립니다. 입술이 소…"])
  class n28 fin
  n0 -->|"1. 여기가 어디예요?"| n3
  n0 -->|"2. 당신은 누구예요?"| n1
  n0 -->|"3. (물러난다)"| n28
  n1 -->|"1. 여기가 어디예요?"| n3
  n1 -->|"2. 당신도 진짜 같은데요."| n2
  n2 -->|"1. 여기가 어디예요?"| n3
  n3 -->|"🔒1. (마지막 장을 편다)"| n24
  n3 -->|"🔒2. 형제의 장, 정말로 그랬어요?"| n14
  n3 -->|"🔒3. 긴 겨울이라는 흰 용, 정말로 그…"| n15
  n3 -->|"🔒4. 늪의 어머니라는 검은 용, 정말로…"| n16
  n3 -->|"🔒5. 거짓말하는 숲이라는 초록 용, 정…"| n17
  n3 -->|"🔒6. 모래 위의 천둥이라는 푸른 용, …"| n18
  n3 -->|"🔒7. 성을 먹은 불이라는 붉은 용, 정…"| n19
  n3 -->|"🔒8. 재의 왕자, 정말로 그랬어요?"| n20
  n3 -->|"🔒9. 계약을 쓴 자, 정말로 그랬어요?"| n21
  n3 -->|"🔒10. (싸울 장을 고른다)"| n5
  n3 -->|"11. (물러난다)"| n28
  n4 -->|"🔒1. (마지막 장을 편다)"| n24
  n4 -->|"🔒2. 형제의 장, 정말로 그랬어요?"| n14
  n4 -->|"🔒3. 긴 겨울이라는 흰 용, 정말로 그…"| n15
  n4 -->|"🔒4. 늪의 어머니라는 검은 용, 정말로…"| n16
  n4 -->|"🔒5. 거짓말하는 숲이라는 초록 용, 정…"| n17
  n4 -->|"🔒6. 모래 위의 천둥이라는 푸른 용, …"| n18
  n4 -->|"🔒7. 성을 먹은 불이라는 붉은 용, 정…"| n19
  n4 -->|"🔒8. 재의 왕자, 정말로 그랬어요?"| n20
  n4 -->|"🔒9. 계약을 쓴 자, 정말로 그랬어요?"| n21
  n4 -->|"🔒10. (싸울 장을 고른다)"| n5
  n4 -->|"11. (물러난다)"| n28
  n5 -->|"🔒1. 불 거인 형제의 장"| n6
  n5 -->|"🔒2. 긴 겨울이라는 흰 용의 장"| n7
  n5 -->|"🔒3. 늪의 어머니라는 검은 용의 장"| n8
  n5 -->|"🔒4. 거짓말하는 숲이라는 초록 용의 장"| n9
  n5 -->|"🔒5. 모래 위의 천둥이라는 푸른 용의 …"| n10
  n5 -->|"🔒6. 성을 먹은 불이라는 붉은 용의 장"| n11
  n5 -->|"🔒7. 재의 왕자의 장"| n12
  n5 -->|"🔒8. 계약을 쓴 자의 장"| n13
  n5 -->|"9. 좀 쉬고 올게요."| n28
  n14 -->|"1. (고개를 끄덕인다)"| n23
  n14 -->|"🔒2. 왜 안 적었어요?"| n22
  n15 -->|"1. (고개를 끄덕인다)"| n23
  n15 -->|"🔒2. 왜 안 적었어요?"| n22
  n16 -->|"1. (고개를 끄덕인다)"| n23
  n16 -->|"🔒2. 왜 안 적었어요?"| n22
  n17 -->|"1. (고개를 끄덕인다)"| n23
  n17 -->|"🔒2. 왜 안 적었어요?"| n22
  n18 -->|"1. (고개를 끄덕인다)"| n23
  n18 -->|"🔒2. 왜 안 적었어요?"| n22
  n19 -->|"1. (고개를 끄덕인다)"| n23
  n19 -->|"🔒2. 왜 안 적었어요?"| n22
  n20 -->|"1. (고개를 끄덕인다)"| n23
  n20 -->|"🔒2. 왜 안 적었어요?"| n22
  n21 -->|"1. (고개를 끄덕인다)"| n23
  n21 -->|"🔒2. 왜 안 적었어요?"| n22
  n22 -->|"1. (고개를 끄덕인다)"| n23
  n23 -->|"🔒1. (마지막 장을 편다)"| n24
  n23 -->|"🔒2. 형제의 장, 정말로 그랬어요?"| n14
  n23 -->|"🔒3. 긴 겨울이라는 흰 용, 정말로 그…"| n15
  n23 -->|"🔒4. 늪의 어머니라는 검은 용, 정말로…"| n16
  n23 -->|"🔒5. 거짓말하는 숲이라는 초록 용, 정…"| n17
  n23 -->|"🔒6. 모래 위의 천둥이라는 푸른 용, …"| n18
  n23 -->|"🔒7. 성을 먹은 불이라는 붉은 용, 정…"| n19
  n23 -->|"🔒8. 재의 왕자, 정말로 그랬어요?"| n20
  n23 -->|"🔒9. 계약을 쓴 자, 정말로 그랬어요?"| n21
  n23 -->|"🔒10. (싸울 장을 고른다)"| n5
  n23 -->|"11. (물러난다)"| n28
  n24 -->|"1. (적는다 — '그리고 날이 저물었…"| n25
  n24 -->|"2. 비워 둬요. 아직 안 끝났으니까."| n26
  n24 -->|"3. (책을 도로 건넨다)"| n28
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ma_eben.json:10` · 화자 기록관 에벤

> 노인이 모래 위에 앉아 책을 읽고 있습니다. 당신을 보더니 책장과 당신을 번갈아 봅니다. 「이상하네. [surprise]자네는 여기 안 나오는데.[/surprise]」

도착 효과: 깃발 켬: [`ma_eben_met`](../10_World_State_and_Flags/flags_klmn.md#ma_eben_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디예요? | — | → [where](#node-where) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 당신은 누구예요? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node who

`data/dialogues/ma_eben.json:11` · 화자 기록관 에벤

> 「에벤. 이 책을 썼어. 정확히는, [slow]이 책을 쓴 사람을 내가 썼지.[/slow]」 노인이 제 손등을 봅니다. 가까이 보면 주름이 전부 글자입니다. 「진짜는 죽었을 거야. 책은 [drop]안 알려 줘.[/drop]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디예요? | — | → [where](#node-where) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 당신도 진짜 같은데요. | — | → [real](#node-real) | 구현 완료 — 엔진 실행 | `11` |

### node real

`data/dialogues/ma_eben.json:12` · 화자 기록관 에벤

> 「그 말은 책에 [smile]없는 말[/smile]이군.」 에벤이 여백에 뭔가를 적습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 어디예요? | — | → [where](#node-where) | 구현 완료 — 엔진 실행 | `12` |

### node where

`data/dialogues/ma_eben.json:13` · 화자 기록관 에벤

> 「『왕이 이긴 싸움들』. 여덟 장. 왕이 젊을 때 이긴 것들이야.」 에벤이 책장을 손가락으로 훑습니다. 「읽어 주면 나와. 진짜로. 물리면 아프고, 죽으면 죽어. 이기면 [b]내가 안 적은 것[/b]을 말해 주지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (마지막 장을 편다) | `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`) | → [last](#node-last) | 확인 필요 — 엔진 실행 | `13` |
| 2 | 형제의 장, 정말로 그랬어요? | `ma_fire_done` 그리고 꺼짐(`ma_told_fire`) | → [true_fire](#node-true_fire) | 확인 필요 — 엔진 실행 | `13` |
| 3 | 긴 겨울이라는 흰 용, 정말로 그랬어요? | `dead_ma_white` 그리고 꺼짐(`ma_told_white`) | → [true_white](#node-true_white) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 늪의 어머니라는 검은 용, 정말로 그랬어요? | `dead_ma_black` 그리고 꺼짐(`ma_told_black`) | → [true_black](#node-true_black) | 구현 완료 — 엔진 실행 | `13` |
| 5 | 거짓말하는 숲이라는 초록 용, 정말로 그랬어요? | `dead_ma_green` 그리고 꺼짐(`ma_told_green`) | → [true_green](#node-true_green) | 구현 완료 — 엔진 실행 | `13` |
| 6 | 모래 위의 천둥이라는 푸른 용, 정말로 그랬어요? | `dead_ma_blue` 그리고 꺼짐(`ma_told_blue`) | → [true_blue](#node-true_blue) | 확인 필요 — 엔진 실행 | `13` |
| 7 | 성을 먹은 불이라는 붉은 용, 정말로 그랬어요? | `dead_ma_red` 그리고 꺼짐(`ma_told_red`) | → [true_red](#node-true_red) | 확인 필요 — 엔진 실행 | `13` |
| 8 | 재의 왕자, 정말로 그랬어요? | `dead_ma_balor` 그리고 꺼짐(`ma_told_balor`) | → [true_balor](#node-true_balor) | 확인 필요 — 엔진 실행 | `13` |
| 9 | 계약을 쓴 자, 정말로 그랬어요? | `dead_ma_pit` 그리고 꺼짐(`ma_told_pit`) | → [true_pit](#node-true_pit) | 확인 필요 — 엔진 실행 | `13` |
| 10 | (싸울 장을 고른다) | 꺼짐(`ma_won_8`) | → [pick](#node-pick) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 11 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node again

`data/dialogues/ma_eben.json:14` · 화자 기록관 에벤

> 「책갈피는 [slow]그대로야.[/slow]」 에벤이 옆의 모래를 툭툭 텁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (마지막 장을 편다) | `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`) | → [last](#node-last) | 확인 필요 — 엔진 실행 | `14` |
| 2 | 형제의 장, 정말로 그랬어요? | `ma_fire_done` 그리고 꺼짐(`ma_told_fire`) | → [true_fire](#node-true_fire) | 확인 필요 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |
| 3 | 긴 겨울이라는 흰 용, 정말로 그랬어요? | `dead_ma_white` 그리고 꺼짐(`ma_told_white`) | → [true_white](#node-true_white) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |
| 4 | 늪의 어머니라는 검은 용, 정말로 그랬어요? | `dead_ma_black` 그리고 꺼짐(`ma_told_black`) | → [true_black](#node-true_black) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 거짓말하는 숲이라는 초록 용, 정말로 그랬어요? | `dead_ma_green` 그리고 꺼짐(`ma_told_green`) | → [true_green](#node-true_green) | 구현 완료 — 엔진 실행 | `14` |
| 6 | 모래 위의 천둥이라는 푸른 용, 정말로 그랬어요? | `dead_ma_blue` 그리고 꺼짐(`ma_told_blue`) | → [true_blue](#node-true_blue) | 확인 필요 — 엔진 실행 | `14` |
| 7 | 성을 먹은 불이라는 붉은 용, 정말로 그랬어요? | `dead_ma_red` 그리고 꺼짐(`ma_told_red`) | → [true_red](#node-true_red) | 확인 필요 — 엔진 실행 | `14` |
| 8 | 재의 왕자, 정말로 그랬어요? | `dead_ma_balor` 그리고 꺼짐(`ma_told_balor`) | → [true_balor](#node-true_balor) | 확인 필요 — 엔진 실행 | `14` |
| 9 | 계약을 쓴 자, 정말로 그랬어요? | `dead_ma_pit` 그리고 꺼짐(`ma_told_pit`) | → [true_pit](#node-true_pit) | 확인 필요 — 엔진 실행 | `14` |
| 10 | (싸울 장을 고른다) | 꺼짐(`ma_won_8`) | → [pick](#node-pick) | 구현 완료 — 엔진 실행 | `14` |
| 11 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node pick

`data/dialogues/ma_eben.json:15` · 화자 기록관 에벤

> 「무슨 장을 읽어 줄까? 숨은 골랐고?」 이 책 속에서는 하루가 가지 않습니다. 쉬었다 와도 책은 기다립니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 불 거인 형제의 장 | 꺼짐(`ma_call_fire`) | → [read_fire](#node-read_fire) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 2 | 긴 겨울이라는 흰 용의 장 | 꺼짐(`ma_call_white`) | → [read_white](#node-read_white) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 3 | 늪의 어머니라는 검은 용의 장 | 꺼짐(`ma_call_black`) | → [read_black](#node-read_black) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 4 | 거짓말하는 숲이라는 초록 용의 장 | 꺼짐(`ma_call_green`) | → [read_green](#node-read_green) | 구현 완료 — 엔진 실행 | `15` |
| 5 | 모래 위의 천둥이라는 푸른 용의 장 | 꺼짐(`ma_call_blue`) 그리고 `ma_won_3` | → [read_blue](#node-read_blue) | 확인 필요 — 엔진 실행 | `15` |
| 6 | 성을 먹은 불이라는 붉은 용의 장 | 꺼짐(`ma_call_red`) 그리고 `ma_won_3` | → [read_red](#node-read_red) | 확인 필요 — 엔진 실행 | `15` |
| 7 | 재의 왕자의 장 | 꺼짐(`ma_call_balor`) 그리고 `ma_won_5` | → [read_balor](#node-read_balor) | 확인 필요 — 엔진 실행 | `15` |
| 8 | 계약을 쓴 자의 장 | 꺼짐(`ma_call_pit`) 그리고 `ma_won_5` | → [read_pit](#node-read_pit) | 확인 필요 — 엔진 실행 | `15` |
| 9 | 좀 쉬고 올게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `15` |

### node read_fire

`data/dialogues/ma_eben.json:16` · 화자 기록관 에벤 · **대화 끝**

> 에벤이 책장을 넘깁니다. 「'왕은 두 거인 앞에서 한 발도 물러서지 않았다.'」 글자가 모래판으로 [shake]쏟아지고,[/shake] 쏟아진 글자가 [red]무릎부터[/red] 일어섭니다. 둘입니다.

도착 효과: 깃발 켬: [`ma_call_fire`](../10_World_State_and_Flags/flags_klmn.md#ma_call_fire)

### node read_white

`data/dialogues/ma_eben.json:17` · 화자 기록관 에벤 · **대화 끝**

> 「'그해 겨울은 스스로 걸어서 왔다.'」 에벤의 입김이 하얗게 번집니다. 모래 위에 얼음이 앉습니다.

도착 효과: 깃발 켬: [`ma_call_white`](../10_World_State_and_Flags/flags_klmn.md#ma_call_white)

### node read_black

`data/dialogues/ma_eben.json:18` · 화자 기록관 에벤 · **대화 끝**

> 「'늪은 어머니라고 불렸다. 아무도 돌려보내지 않았으므로.'」 발밑이 꺼지고, 검은 물이 차오릅니다.

도착 효과: 깃발 켬: [`ma_call_black`](../10_World_State_and_Flags/flags_klmn.md#ma_call_black)

### node read_green

`data/dialogues/ma_eben.json:19` · 화자 기록관 에벤 · **대화 끝**

> 「'숲이 왕에게 말했다. 네 친구들은 벌써 돌아갔다고.'」 풀 냄새가 납니다. 이 모래판에는 [whisper]풀이 없는데도요.[/whisper]

도착 효과: 깃발 켬: [`ma_call_green`](../10_World_State_and_Flags/flags_klmn.md#ma_call_green)

### node read_blue

`data/dialogues/ma_eben.json:20` · 화자 기록관 에벤 · **대화 끝**

> 「'왕은 천둥이 사막에서 온다는 것을 그날 알았다.'」 팔의 털이 일어섭니다.

도착 효과: 깃발 켬: [`ma_call_blue`](../10_World_State_and_Flags/flags_klmn.md#ma_call_blue)

### node read_red

`data/dialogues/ma_eben.json:21` · 화자 기록관 에벤 · **대화 끝**

> 에벤이 읽기 전에 소매를 걷습니다. 「이 장은 [slow]읽을 때마다 데어.[/slow] '성은 사흘을 탔고, 용은 그 안에서 잤다.'」 모래판 군데군데 [red]불이 붙습니다.[/red]

도착 효과: 깃발 켬: [`ma_call_red`](../10_World_State_and_Flags/flags_klmn.md#ma_call_red)

### node read_balor

`data/dialogues/ma_eben.json:22` · 화자 기록관 에벤 · **대화 끝**

> 에벤이 목소리를 낮춥니다. 「'그것은 문을 연 사람의 이름으로 자기를 불렀다.'」 책의 가장자리가 [red]까맣게 말립니다.[/red]

도착 효과: 깃발 켬: [`ma_call_balor`](../10_World_State_and_Flags/flags_klmn.md#ma_call_balor)

### node read_pit

`data/dialogues/ma_eben.json:23` · 화자 기록관 에벤 · **대화 끝**

> 「이 장은 짧아.」 에벤이 침을 삼킵니다. 「'왕이 서명하지 않자, [slow]그것이 일어섰다.[/slow]'」

도착 효과: 깃발 켬: [`ma_call_pit`](../10_World_State_and_Flags/flags_klmn.md#ma_call_pit)

### node true_fire

`data/dialogues/ma_eben.json:24` · 화자 기록관 에벤

> 「책에는 왕이 형제를 베었다고 썼지.」 에벤이 모래를 봅니다. 「벤 건 문지기 [gold]하딘[/gold]이야. 왕은 넘어져 있었어. 하딘이 그 앞에 섰고, [drop]한 발도 물러서지 않았지.[/drop]」

도착 효과: 깃발 켬: [`ma_told_fire`](../10_World_State_and_Flags/flags_klmn.md#ma_told_fire) / 금화 +300 / {"type": "favor", "who": "torvan", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [again2](#node-again2) | 확인 필요 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `24` |
| 2 | 왜 안 적었어요? | 꺼짐(`ma_why`) | → [why](#node-why) | 확인 필요 — 엔진 실행 | `24` |

### node true_white

`data/dialogues/ma_eben.json:25` · 화자 기록관 에벤

> 「용은 배가 고팠을 뿐이야. 마을은 그걸 알고 양을 내놓고 있었고.」 에벤이 손을 비빕니다. 「양치기 [gold]메르[/gold]가 말렸는데, 왕은 젊었어. 메르는 그날 [drop]양을 데리러 갔다가[/drop] 안 왔지.」

도착 효과: 깃발 켬: [`ma_told_white`](../10_World_State_and_Flags/flags_klmn.md#ma_told_white) / 금화 +300 / {"type": "favor", "who": "tis", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [again2](#node-again2) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `25` |
| 2 | 왜 안 적었어요? | 꺼짐(`ma_why`) | → [why](#node-why) | 구현 완료 — 엔진 실행 | `25` |

### node true_black

`data/dialogues/ma_eben.json:26` · 화자 기록관 에벤

> 「그 늪에서 셋이 빠졌는데 왕은 둘을 건졌어.」 에벤이 손가락을 하나 접습니다. 「책에는 '둘을 구했다'고 썼지. 왕이 읽고 고쳐 달랬어. [slow]'셋째의 이름을 써라.'[/slow] [gold]오나[/gold]야. 열아홉.」

도착 효과: 깃발 켬: [`ma_told_black`](../10_World_State_and_Flags/flags_klmn.md#ma_told_black) / 금화 +300 / {"type": "favor", "who": "iren", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [again2](#node-again2) | 구현 완료 — 엔진 실행 | `26` |
| 2 | 왜 안 적었어요? | 꺼짐(`ma_why`) | → [why](#node-why) | 구현 완료 — 엔진 실행 | `26` |

### node true_green

`data/dialogues/ma_eben.json:27` · 화자 기록관 에벤

> 「용이 한 말은 거짓말이 아니었어.」 에벤이 그 장을 오래 봅니다. 「친구들은 정말로 돌아갔거든. 무서워서. 끝까지 남은 건 마부 [gold]티엘[/gold] 하나였고, [drop]티엘만 죽었지.[/drop] 왕은 그 뒤로 친구 이야기를 안 해.」

도착 효과: 깃발 켬: [`ma_told_green`](../10_World_State_and_Flags/flags_klmn.md#ma_told_green) / 금화 +300 / {"type": "favor", "who": "orso", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [again2](#node-again2) | 구현 완료 — 엔진 실행 | `27` |
| 2 | 왜 안 적었어요? | 꺼짐(`ma_why`) | → [why](#node-why) | 구현 완료 — 엔진 실행 | `27` |

### node true_blue

`data/dialogues/ma_eben.json:28` · 화자 기록관 에벤

> 「이긴 날 왕이 잔치를 열었어. 자리가 하나 비었는데 아무도 말을 안 했지. 왕이 물었어. [slow]'저기 누구 자리냐.'[/slow]」 에벤이 웃지 않습니다. 「[gold]로웰.[/gold] 이름을 그때 처음 들었다더군. 그해부터 왕이 이름을 읽기 시작했어.」

도착 효과: 깃발 켬: [`ma_told_blue`](../10_World_State_and_Flags/flags_klmn.md#ma_told_blue) / 금화 +450 / {"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [again2](#node-again2) | 확인 필요 — 엔진 실행 | `28` |
| 2 | 왜 안 적었어요? | 꺼짐(`ma_why`) | → [why](#node-why) | 확인 필요 — 엔진 실행 | `28` |

### node true_red

`data/dialogues/ma_eben.json:29` · 화자 기록관 에벤

> 「성에 [gold]리세아[/gold]가 있었어.」 에벤이 덴 손을 쥡니다. 「왕비가 되기 전에. 왕이 불 속으로 들어가서 업고 나왔지. 이 책에서 [smile]아무도 안 죽은 장은 여기뿐이야.[/smile] 왕이 제일 좋아했어. [slow]나중에는 못 읽게 했고.[/slow]」

도착 효과: 깃발 켬: [`ma_told_red`](../10_World_State_and_Flags/flags_klmn.md#ma_told_red) / 금화 +450 / {"type": "favor", "who": "leonic", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [again2](#node-again2) | 확인 필요 — 엔진 실행 | `29` |
| 2 | 왜 안 적었어요? | 꺼짐(`ma_why`) | → [why](#node-why) | 확인 필요 — 엔진 실행 | `29` |

### node true_balor

`data/dialogues/ma_eben.json:30` · 화자 기록관 에벤

> 「문을 연 건 왕의 스승이었어. 그 사람은 [slow]죽은 아이를 한 번 더 보고 싶어 했지.[/slow]」 에벤이 까맣게 말린 종이를 폅니다. 「왕이 스승을 벴어. 책에는 악마를 벴다고 썼고. 둘 다 [drop]맞는 말이야.[/drop]」

도착 효과: 깃발 켬: [`ma_told_balor`](../10_World_State_and_Flags/flags_klmn.md#ma_told_balor) / 금화 +600 / {"type": "favor", "who": "isern", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [again2](#node-again2) | 확인 필요 — 엔진 실행 | `30` |
| 2 | 왜 안 적었어요? | 꺼짐(`ma_why`) | → [why](#node-why) | 확인 필요 — 엔진 실행 | `30` |

### node true_pit

`data/dialogues/ma_eben.json:31` · 화자 기록관 에벤

> 「계약은 이거였어. '더는 아무도 죽지 않게 해 주마.'」 에벤이 책을 무릎에 내려놓습니다. 「그때 왕은 [b]안 된다고 했어.[/b] 끝이 없으면 이긴 것도 없다고. [slow]내가 받아 적었지. 내 손으로.[/slow]」

도착 효과: 깃발 켬: [`ma_told_pit`](../10_World_State_and_Flags/flags_klmn.md#ma_told_pit) / 금화 +600 / {"type": "favor", "who": "isern", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 2}"} / {"type": "favor", "who": "leonic", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [again2](#node-again2) | 확인 필요 — 엔진 실행 | `31` |
| 2 | 왜 안 적었어요? | 꺼짐(`ma_why`) | → [why](#node-why) | 확인 필요 — 엔진 실행 | `31` |

### node why

`data/dialogues/ma_eben.json:32` · 화자 기록관 에벤

> 「왕이 이긴 싸움을 쓰라고 했으니까.」 에벤은 한참 뒤에 덧붙입니다. 「이긴 싸움마다 [slow]이름이 하나씩 있었어.[/slow] 그 이름들은 왕이 따로 적었지. 그 책은 자네도 봤을 거야. 위층에 있어.」

도착 효과: 깃발 켬: [`ma_why`](../10_World_State_and_Flags/flags_klmn.md#ma_why)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 끄덕인다) | — | → [again2](#node-again2) | 구현 완료 — 엔진 실행 | `32` |

### node again2

`data/dialogues/ma_eben.json:33` · 화자 기록관 에벤

> 에벤은 다음 장에 손가락을 끼웁니다. 책 사이에 끼어 있던 [gold]금화[/gold]가 모래로 떨어집니다. 「상금이야. 왕이 [smile]인색하진 않았거든.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (마지막 장을 편다) | `ma_won_8` 그리고 `ma_told_pit` 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`ma_left_blank`) | → [last](#node-last) | 확인 필요 — 엔진 실행 | `33` |
| 2 | 형제의 장, 정말로 그랬어요? | `ma_fire_done` 그리고 꺼짐(`ma_told_fire`) | → [true_fire](#node-true_fire) | 확인 필요 — 엔진 실행 | `33` |
| 3 | 긴 겨울이라는 흰 용, 정말로 그랬어요? | `dead_ma_white` 그리고 꺼짐(`ma_told_white`) | → [true_white](#node-true_white) | 구현 완료 — 엔진 실행 | `33` |
| 4 | 늪의 어머니라는 검은 용, 정말로 그랬어요? | `dead_ma_black` 그리고 꺼짐(`ma_told_black`) | → [true_black](#node-true_black) | 구현 완료 — 엔진 실행 | `33` |
| 5 | 거짓말하는 숲이라는 초록 용, 정말로 그랬어요? | `dead_ma_green` 그리고 꺼짐(`ma_told_green`) | → [true_green](#node-true_green) | 구현 완료 — 엔진 실행 | `33` |
| 6 | 모래 위의 천둥이라는 푸른 용, 정말로 그랬어요? | `dead_ma_blue` 그리고 꺼짐(`ma_told_blue`) | → [true_blue](#node-true_blue) | 확인 필요 — 엔진 실행 | `33` |
| 7 | 성을 먹은 불이라는 붉은 용, 정말로 그랬어요? | `dead_ma_red` 그리고 꺼짐(`ma_told_red`) | → [true_red](#node-true_red) | 확인 필요 — 엔진 실행 | `33` |
| 8 | 재의 왕자, 정말로 그랬어요? | `dead_ma_balor` 그리고 꺼짐(`ma_told_balor`) | → [true_balor](#node-true_balor) | 확인 필요 — 엔진 실행 | `33` |
| 9 | 계약을 쓴 자, 정말로 그랬어요? | `dead_ma_pit` 그리고 꺼짐(`ma_told_pit`) | → [true_pit](#node-true_pit) | 확인 필요 — 엔진 실행 | `33` |
| 10 | (싸울 장을 고른다) | 꺼짐(`ma_won_8`) | → [pick](#node-pick) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `33` |
| 11 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `33` |

### node last

`data/dialogues/ma_eben.json:34` · 화자 기록관 에벤

> 마지막 장은 비어 있습니다. 「여기는 [slow]진 싸움[/slow]이 들어갈 자리야.」 에벤이 펜을 당신에게 내밉니다. 「왕은 저녁한테 졌어. 매일. 누구나 그렇듯이. 그런데 그걸 [drop]못 견뎠지.[/drop] 나는 차마 못 썼고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (적는다 — '그리고 날이 저물었다.') | — | → [wrote](#node-wrote) | 확인 필요 — 엔진 실행 | `34` |
| 2 | 비워 둬요. 아직 안 끝났으니까. | — | → [blank](#node-blank) | 확인 필요 — 엔진 실행 | `34` |
| 3 | (책을 도로 건넨다) | — | → [leave](#node-leave) | 확인 필요 — 엔진 실행 | `34` |

### node wrote

`data/dialogues/ma_eben.json:35` · 화자 기록관 에벤 · **대화 끝**

> 글씨가 마르자 투기장에 처음으로 그늘이 집니다. 관중석이 한 줄씩 비어 갑니다. 에벤이 하늘을 봅니다. 「[tired]이제 덮을 수 있겠군.[/tired]」 그의 손등에서 글자가 하나씩, [fade]편안하게 지워집니다.[/fade]

도착 효과: 깃발 켬: [`ma_wrote`](../10_World_State_and_Flags/flags_klmn.md#ma_wrote) / 금화 +1000 / 경험치 +500(맵별 배율 적용)

### node blank

`data/dialogues/ma_eben.json:36` · 화자 기록관 에벤 · **대화 끝**

> 「안 끝난 책이라.」 에벤이 빈 장을 쓰다듬습니다. 「기록관한테는 [grin]최악의 말[/grin]인데, 등장인물한테는 [slow]나쁘지 않네.[/slow]」 그가 펜촉을 닦습니다. 「그럼 자네 이야기를 해 봐. 처음부터.」

도착 효과: 깃발 켬: [`ma_left_blank`](../10_World_State_and_Flags/flags_klmn.md#ma_left_blank) / 금화 +1000 / 경험치 +500(맵별 배율 적용)

### node writing

`data/dialogues/ma_eben.json:37` · 화자 기록관 에벤 · **대화 끝**

> 「'그리고 그들은 용 앞에서 [slow]잠깐 도망칠까 생각했다.'[/slow] 이렇게 쓰면 되나?」 에벤이 [smile]즐겁게[/smile] 묻습니다.

### node leave

`data/dialogues/ma_eben.json:38` · 화자 기록관 에벤 · **대화 끝**

> 에벤은 책으로 눈을 돌립니다. 입술이 소리 없이 움직입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [read_fire](#node-read_fire) | again「(싸울 장을 고른다)」 → pick「불 거인 형제의 장」 | 깃발 켬: [`ma_call_fire`](../10_World_State_and_Flags/flags_klmn.md#ma_call_fire) |
| [read_white](#node-read_white) | again「(싸울 장을 고른다)」 → pick「긴 겨울이라는 흰 용의 장」 | 깃발 켬: [`ma_call_white`](../10_World_State_and_Flags/flags_klmn.md#ma_call_white) |
| [read_black](#node-read_black) | again「(싸울 장을 고른다)」 → pick「늪의 어머니라는 검은 용의 장」 | 깃발 켬: [`ma_call_black`](../10_World_State_and_Flags/flags_klmn.md#ma_call_black) |
| [read_green](#node-read_green) | again「(싸울 장을 고른다)」 → pick「거짓말하는 숲이라는 초록 용의 장」 | 깃발 켬: [`ma_call_green`](../10_World_State_and_Flags/flags_klmn.md#ma_call_green) |
| [read_blue](#node-read_blue) | again「(싸울 장을 고른다)」 → pick「모래 위의 천둥이라는 푸른 용의 장」 | 깃발 켬: [`ma_call_blue`](../10_World_State_and_Flags/flags_klmn.md#ma_call_blue) |
| [read_red](#node-read_red) | again「(싸울 장을 고른다)」 → pick「성을 먹은 불이라는 붉은 용의 장」 | 깃발 켬: [`ma_call_red`](../10_World_State_and_Flags/flags_klmn.md#ma_call_red) |
| [read_balor](#node-read_balor) | again「(싸울 장을 고른다)」 → pick「재의 왕자의 장」 | 깃발 켬: [`ma_call_balor`](../10_World_State_and_Flags/flags_klmn.md#ma_call_balor) |
| [read_pit](#node-read_pit) | again「(싸울 장을 고른다)」 → pick「계약을 쓴 자의 장」 | 깃발 켬: [`ma_call_pit`](../10_World_State_and_Flags/flags_klmn.md#ma_call_pit) |
| [wrote](#node-wrote) | again「(마지막 장을 편다)」 → last「(적는다 — '그리고 날이 저물었다.')」 | 깃발 켬: [`ma_wrote`](../10_World_State_and_Flags/flags_klmn.md#ma_wrote)<br>금화 +1000<br>경험치 +500(맵별 배율 적용) |
| [blank](#node-blank) | again「(마지막 장을 편다)」 → last「비워 둬요. 아직 안 끝났으니까.」 | 깃발 켬: [`ma_left_blank`](../10_World_State_and_Flags/flags_klmn.md#ma_left_blank)<br>금화 +1000<br>경험치 +500(맵별 배율 적용) |
| [writing](#node-writing) | 바로 | 변화 없음 |
| [leave](#node-leave) | again「(물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ma_eben_met`](../10_World_State_and_Flags/flags_klmn.md#ma_eben_met) | 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 시작<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 met |
| [`ma_call_fire`](../10_World_State_and_Flags/flags_klmn.md#ma_call_fire) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [형 카드룬](../03_NPC_Database/ma_fire_a.md)(`ma_fire_a`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [아우 카드렉](../03_NPC_Database/ma_fire_b.md)(`ma_fire_b`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`ma_call_white`](../10_World_State_and_Flags/flags_klmn.md#ma_call_white) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [긴 겨울](../03_NPC_Database/ma_white.md)(`ma_white`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_0` — 물이 빠지는 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_1` — 물이 빠지는 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_ice_2` — 물이 빠지는 조건(꺼져 있어야 함) |
| [`ma_call_black`](../10_World_State_and_Flags/flags_klmn.md#ma_call_black) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [늪의 어머니](../03_NPC_Database/ma_black.md)(`ma_black`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_0` — 물이 빠지는 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_1` — 물이 빠지는 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_mire_2` — 물이 빠지는 조건(꺼져 있어야 함) |
| [`ma_call_green`](../10_World_State_and_Flags/flags_klmn.md#ma_call_green) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [거짓말하는 숲](../03_NPC_Database/ma_green.md)(`ma_green`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`ma_call_blue`](../10_World_State_and_Flags/flags_klmn.md#ma_call_blue) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [모래 위의 천둥](../03_NPC_Database/ma_blue.md)(`ma_blue`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`ma_call_red`](../10_World_State_and_Flags/flags_klmn.md#ma_call_red) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [성을 먹은 불](../03_NPC_Database/ma_red.md)(`ma_red`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_0` — 물이 빠지는 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_1` — 물이 빠지는 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 물 `ma_fire_2` — 물이 빠지는 조건(꺼져 있어야 함) |
| [`ma_call_balor`](../10_World_State_and_Flags/flags_klmn.md#ma_call_balor) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [재의 왕자](../03_NPC_Database/ma_balor.md)(`ma_balor`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`ma_call_pit`](../10_World_State_and_Flags/flags_klmn.md#ma_call_pit) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [계약을 쓴 자](../03_NPC_Database/ma_pit.md)(`ma_pit`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`ma_told_fire`](../10_World_State_and_Flags/flags_klmn.md#ma_told_fire) | 이 대화 안에서만 쓰임 |
| [`ma_told_white`](../10_World_State_and_Flags/flags_klmn.md#ma_told_white) | 이 대화 안에서만 쓰임 |
| [`ma_told_black`](../10_World_State_and_Flags/flags_klmn.md#ma_told_black) | 이 대화 안에서만 쓰임 |
| [`ma_told_green`](../10_World_State_and_Flags/flags_klmn.md#ma_told_green) | 이 대화 안에서만 쓰임 |
| [`ma_told_blue`](../10_World_State_and_Flags/flags_klmn.md#ma_told_blue) | 이 대화 안에서만 쓰임 |
| [`ma_told_red`](../10_World_State_and_Flags/flags_klmn.md#ma_told_red) | 이 대화 안에서만 쓰임 |
| [`ma_told_balor`](../10_World_State_and_Flags/flags_klmn.md#ma_told_balor) | 이 대화 안에서만 쓰임 |
| [`ma_told_pit`](../10_World_State_and_Flags/flags_klmn.md#ma_told_pit) | 이 대화 안에서만 쓰임 |
| [`ma_why`](../10_World_State_and_Flags/flags_klmn.md#ma_why) | 이 대화 안에서만 쓰임 |
| [`ma_wrote`](../10_World_State_and_Flags/flags_klmn.md#ma_wrote) | [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 wrote (완료)<br>에필로그 `byroads/ma_book_closed` — 에필로그 장면<br>에필로그 `byroads/ma_book_open` — 에필로그 장면(꺼져 있어야 함) |
| [`ma_left_blank`](../10_World_State_and_Flags/flags_klmn.md#ma_left_blank) | 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 left (완료)<br>에필로그 `byroads/ma_book_open` — 에필로그 장면 |
