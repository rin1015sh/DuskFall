# camp_leonic_act2 — 레오닉 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 바르탄 / Leonic Vartan |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 11(조건 4, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 11/11 실행, 줄거리 시뮬레이션이 노드 4/7 방문 |
| 원본 | `data/dialogues/camp_leonic_act2.json` |
| 기획 메모(원본 note_ko) | 2막 캠프 대화(레오닉). '그 밤' = [C-레오닉-2] 직후. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 20 | `act2_started` 그리고 꺼짐(`act3_started`) | `data/dialogues/camp_leonic_act2.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_leonic_act2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>레오닉이 모닥불 곁에 앉아 있습니다. 통…"]
  n1["broken<br/>「그림자가 이제 제때 움직입니다. 열한 …"]
  n2["reneg<br/>레오닉이 발을 한 걸음 옮겨 보입니다. …"]
  n3["paid<br/>「하나와 이천을 놓고 셈했습니다. 남는 …"]
  n4["daily<br/>「…배고픕니다. 엄청.」 레오닉은 말해 …"]
  n5(["leave<br/>「편히 쉬십시오.」"])
  class n5 fin
  n6["eye<br/>모자챙을 만지던 레오닉의 손이 멎습니다.…"]
  n0 -->|"🔒1. 모자, 안 썼네요."| n1
  n0 -->|"🔒2. 그림자가 조용하네요."| n2
  n0 -->|"🔒3. 그 값, 치르고 나니 어때요?"| n3
  n0 -->|"🔒4. 그 눈, 돌려받는 길을 물어봤어요…"| n6
  n0 -->|"5. 예의 차리지 말고요. 지금 어때요…"| n4
  n0 -->|"6. 쉬어요."| n5
  n1 -->|"1. …"| n0
  n2 -->|"1. …"| n0
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  n6 -->|"1. …"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_leonic_act2.json:21` · 화자 레오닉 바르탄

> 레오닉이 모닥불 곁에 앉아 있습니다. 통나무 한쪽 끝을 비워 둔 것을 보니, 누가 와서 앉기를 기다린 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 모자, 안 썼네요. | `leonic_pact_broken` | → [broken](#node-broken) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `21` |
| 2 | 그림자가 조용하네요. | `leonic_pact_renegotiated` | → [reneg](#node-reneg) | 구현 완료 — 엔진 실행 | `21` |
| 3 | 그 값, 치르고 나니 어때요? | `leonic_paid_with_ally` | → [paid](#node-paid) | 구현 완료 — 엔진 실행 | `21` |
| 4 | 그 눈, 돌려받는 길을 물어봤어요. | `leonic_paid_with_ally` 그리고 `eye_lent` | → [eye](#node-eye) | 구현 완료 — 엔진 실행 | `21` |
| 5 | 예의 차리지 말고요. 지금 어때요? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `21` |
| 6 | 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `21` |

### node broken

`data/dialogues/camp_leonic_act2.json:22` · 화자 레오닉 바르탄

> 「그림자가 이제 제때 움직입니다. 열한 해를 늦기만 하던 놈이라 도리어 어색하네요. 아버지의 땅은 이제 경계가 덮칠 거예요. 제가 그렇게 만들었습니다. 미안해야 하는데… [tremble]미안하지가 않아서, 그게 무서워요.[/tremble] 빌어먹을.」 제 입에서 나온 말에 놀랐는지, 레오닉이 얼른 손으로 입을 가립니다. 「[surprise][whisper]…이럴 때 쓰는 말이 맞나요?[/whisper][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `29` |

### node reneg

`data/dialogues/camp_leonic_act2.json:38` · 화자 레오닉 바르탄

> 레오닉이 발을 한 걸음 옮겨 보입니다. 그림자는 따라오지 않고 땅에 그대로 붙어 있습니다. 「[smile]제 그림자는 이제 움직이지 않습니다. 걸어도 뛰어도 저렇습니다. 열두 살 때부터 한 발 늦게나마 오던 놈이, 이제는 아예 따라오지를 않아요. 거짓말이라는 것을 태어나서 처음 해 봤는데, [tremble]잘했지요?[/tremble][/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `45` |

### node paid

`data/dialogues/camp_leonic_act2.json:54` · 화자 레오닉 바르탄

> 「하나와 이천을 놓고 셈했습니다. 남는 셈이었습니다.」 말하는 사이에 레오닉의 모자가 점점 더 깊이 내려옵니다. 「아버지라면 칭찬하셨을 겁니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `61` |

### node daily

`data/dialogues/camp_leonic_act2.json:70` · 화자 레오닉 바르탄

> 「[wary][whisper]…배고픕니다. 엄청.[/whisper][/wary]」 레오닉은 말해 놓고, 누가 들었을까 봐 주위를 살핍니다. 「장원에서는 식탁에 앉아서도 배고프다는 말을 해서는 안 됐습니다. 귀족은 음식을 보고 반가워하는 법이 아니라고 배웠거든요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `77` |

### node leave

`data/dialogues/camp_leonic_act2.json:86` · 화자 레오닉 바르탄 · **대화 끝**

> 「편히 쉬십시오.」

### node eye

`data/dialogues/camp_leonic_act2.json:94` · 화자 레오닉 바르탄

> 모자챙을 만지던 레오닉의 손이 멎습니다. 눈은 당신이 아니라 모닥불 쪽을 봅니다. 「[sad]…길만 찾아 주십시오. 걷는 것은 제가 하겠습니다. 제가 가리킨 사람이 매일 밤 저한테 등불을 건네줍니다. 어두우면 안 보이니 자기는 불 쪽에 앉겠다고요. 화를 내지 않습니다. 예의상이라도 한 번은 내 주셨으면 좋겠는데요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `94` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「쉬어요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
