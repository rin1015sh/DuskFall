# vartan_steward — 집사 엠릭

| 항목 | 내용 |
|---|---|
| 화자 | 집사 엠릭 / Emric the Steward |
| 인물 | [집사 엠릭](../03_NPC_Database/vartan_swallowed__emric.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) |
| 태도 | friendly |
| 규모 | 노드 14 · 선택지 21(조건 5, 판정 2) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 0/14 방문 |
| 원본 | `data/dialogues/vartan_steward.json` |
| 기획 메모(원본 note_ko) | 먹힌 바르탄의 집사(기획서 7-2 ⑤) — 등을 넘겨받으면 vs_lamp_carried(홀의 망령이 빛에 굳는다 — 싸움 없이) · 거짓이 들키면 vs_steward_knows |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 [집사 엠릭](../03_NPC_Database/vartan_swallowed__emric.md)에게 말 걸기(칸 70,38) | 꺼짐(`vs_steward_rested`) | `data/maps/vartan_swallowed.json:1` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/vartan_steward.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>현관 앞에 노인이 등을 들고 서 있습니다…"]
  n1["why<br/>들여다보니 등에는 기름이 가득합니다. 줄…"]
  n2["inside<br/>홀 쪽에서 무언가가 마룻바닥을 끄는 소리…<br/>⚑vs_told_lamp"]
  n3["leonic<br/>노인이 든 등이 흔들립니다. 「아가씨. …"]
  n4["saved<br/>노인은 셈을 합니다. 입술이 일흔 번 움…"]
  n5["home<br/>노인이 캠프 쪽을 봅니다. 등을 든 손이…"]
  n6["home_lamp<br/>당신의 말이 노인에게 닿는 데도 시간이 …"]
  n7["given<br/>노인이 안주머니에서 접은 종이를 꺼냅니다…<br/>⚑vs_steward_knows"]
  n8(["keep<br/>「예.」 노인이 등을 조금 더 높이 듭니…<br/>⚑vs_told_lamp"])
  class n8 fin
  n9["lied<br/>노인이 눈을 감습니다. 다 감는 데 숨 …<br/>⚑vs_lied_to_steward"]
  n10["caught<br/>노인이 당신을 봅니다. 등은 내밀지 않습…<br/>⚑vs_steward_knows"]
  n11["stay<br/>노인이 고개를 젓습니다. 한 번 젓는 동…"]
  n12(["lamp<br/>당신의 손으로 넘어온 등은 따뜻합니다. …<br/>⚑vs_lamp_carried<br/>⚑vs_steward_rested"])
  class n12 fin
  n13(["leave<br/>「살펴…」 노인의 인사가 끝나기도 전에 …"])
  class n13 fin
  n0 -->|"1. 계속 여기 서 있었어요? 혼자서?"| n1
  n0 -->|"2. 안에서 뭐가 움직이는데요. 뭐예요…"| n2
  n0 -->|"🔒3.  레오닉  (레오닉이 모자를 벗는…"| n3
  n0 -->|"🔒4. 일흔 명은 걸어서 나갔어요. 전부…"| n4
  n0 -->|"🔒5. 캠프 사람들은… 집에 있었어요."| n5
  n0 -->|"🔒6. 일흔은 문으로 갔어요. 내가 거들…"| n7
  n0 -->|"🔒7. 성공: 다 나갔어요. 마지막 한 사람까지…  기만 매력 DC 17 "| n9
  n0 -.->|"🔒7. 실패: 다 나갔어요. 마지막 한 사람까지…"| n10
  n0 -->|"8. (말이 끝나기 전에 지나간다)"| n13
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (등을 받아 든다)"| n12
  n4 -->|"1. (등을 받아 든다)"| n12
  n5 -->|"1. 성공: 저녁 먹으라고 부른 거잖아요. 그…  설득 매력 DC 14 "| n6
  n5 -.->|"1. 실패: 저녁 먹으라고 부른 거잖아요. 그…"| n11
  n5 -->|"2. 그날 장부를 쥐고 있던 건 나예요…"| n6
  n5 -->|"3. (할 말을 찾지 못한다)"| n0
  n6 -->|"1. (등을 받아 든다)"| n12
  n7 -->|"1. 그럼 켜 두세요."| n8
  n7 -->|"2. (종이에서 눈을 돌린다)"| n0
  n9 -->|"1. (등을 받아 든다)"| n12
  n10 -->|"1. (대꾸하지 못한다)"| n0
  n11 -->|"1. (기다린다)"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/vartan_steward.json:13` · 화자 집사 엠릭

> 현관 앞에 노인이 등을 들고 서 있습니다. 노인이 말 한마디를 꺼내는 데 숨 세 번은 걸립니다. 「[slow]어서… 오십시오.[/slow] …나가시는 분은… 저쪽입니다.」 노인은 등을 들어 정문을 가리킵니다. 그 팔이 다 올라가기도 전에 당신은 벌써 계단을 다 올라왔습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 계속 여기 서 있었어요? 혼자서? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 안에서 뭐가 움직이는데요. 뭐예요? | — | → [inside](#node-inside) | 구현 완료 — 엔진 실행 | `27` |
| 3 | [레오닉] (레오닉이 모자를 벗는다) | [동행: leonic] | → [leonic](#node-leonic) | 구현 완료 — 엔진 실행 | `34` |
| 4 | 일흔 명은 걸어서 나갔어요. 전부. | `act1_refugees_saved` | → [saved](#node-saved) | 구현 완료 — 엔진 실행 | `44` |
| 5 | 캠프 사람들은… 집에 있었어요. | `act1_odric_blackmailed` 그리고 꺼짐(`act1_refugees_given`) | → [home](#node-home) | 구현 완료 — 엔진 실행 | `54` |
| 6 | 일흔은 문으로 갔어요. 내가 거들었어요. | `act1_refugees_given` | → [given](#node-given) | 구현 완료 — 엔진 실행 | `65` |
| 7 | 다 나갔어요. 마지막 한 사람까지요. | `act1_refugees_given` 그리고 꺼짐(`vs_steward_knows`)<br>🎲 기만(매력) DC 17 | 성공 → [lied](#node-lied)<br>실패 → [caught](#node-caught) | 구현 완료 — 엔진 실행 | `75` |
| 8 | (말이 끝나기 전에 지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `92` |

### node why

`data/dialogues/vartan_steward.json:101` · 화자 집사 엠릭

> 들여다보니 등에는 기름이 가득합니다. 줄어드는 기색이 없습니다. 「[calm]문간이… 어두우면… 못 찾습니다. 다 나가시면… 끄려고요. …몇 분이… 남으셨는지… [fade]제가… 셈이 느려서.[/fade][/calm]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `108` |

### node inside

`data/dialogues/vartan_steward.json:117` · 화자 집사 엠릭

> 홀 쪽에서 무언가가 마룻바닥을 끄는 소리가 들립니다. 「전에 가신… 분들입니다. 명단에… 계시던. [red]어두우면… 걸으십니다.[/red] 불이 있으면… 그냥… 사람이십니다. 홀의 등은… [b]난로 옆에… 줄이[/b] 있습니다.」

도착 효과: 깃발 켬: [`vs_told_lamp`](../10_World_State_and_Flags/flags_stuv.md#vs_told_lamp)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `130` |

### node leonic

`data/dialogues/vartan_steward.json:139` · 화자 집사 엠릭

> 노인이 든 등이 흔들립니다. 「[smile]아가씨. …모자가… 크십니다. 아버님 것을… 또.[/smile]」 레오닉은 벗은 모자를 가슴에 댑니다. 레오닉: 「[sad]…엠릭. 이제 나오셔도 됩니다. [slow]제가 마지막입니다.[/slow][/sad]」 엠릭이 고개를 기울여 레오닉의 뒤를 살핍니다. 정말 남은 사람이 없는지 확인하려는 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (등을 받아 든다) | — | → [lamp](#node-lamp) | 구현 완료 — 엔진 실행 | `146` |

### node saved

`data/dialogues/vartan_steward.json:155` · 화자 집사 엠릭

> 노인은 셈을 합니다. 입술이 일흔 번 움직이는 동안 당신은 끝까지 기다려 줍니다. 「…[slow]맞습니다.[/slow] 그럼… 여섯이군요. 저희는… 원래… 문 닫는 사람들이라.」 노인은 웃는 데도 시간이 걸립니다. 다 웃고 나서 당신에게 등을 내밉니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (등을 받아 든다) | — | → [lamp](#node-lamp) | 구현 완료 — 엔진 실행 | `162` |

### node home

`data/dialogues/vartan_steward.json:171` · 화자 집사 엠릭

> 노인이 캠프 쪽을 봅니다. 등을 든 손이 떨리고 있습니다. 「[sad]예. …올해는 아무도… 안 부르셔서… 다들 저녁을… 드시고 계셨지요. 국이… 식기 전에… 앉으라고… [tremble]제가… 종을 쳤습니다.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저녁 먹으라고 부른 거잖아요. 그 사람들 웃고 있어요. 내가 봤어요. | 🎲 설득(매력) DC 14 | 성공 → [home_lamp](#node-home_lamp)<br>실패 → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `178` |
| 2 | 그날 장부를 쥐고 있던 건 나예요. 당신이 아니라. | — | → [home_lamp](#node-home_lamp) | 구현 완료 — 엔진 실행 | `191` |
| 3 | (할 말을 찾지 못한다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `198` |

### node home_lamp

`data/dialogues/vartan_steward.json:207` · 화자 집사 엠릭

> 당신의 말이 노인에게 닿는 데도 시간이 걸립니다. 떨리던 등이 천천히 멎습니다. 「[smile]…[slow]웃고… 계셨군요.[/slow] 그럼… 상은… 안 치워도… 되겠습니다.[/smile]」 노인이 당신에게 등을 내밉니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (등을 받아 든다) | — | → [lamp](#node-lamp) | 구현 완료 — 엔진 실행 | `214` |

### node given

`data/dialogues/vartan_steward.json:223` · 화자 집사 엠릭

> 노인이 안주머니에서 접은 종이를 꺼냅니다. 접힌 자리가 닳은 걸 보니 여러 번 펴 본 모양입니다. 「[sad]압니다. [slow]제가… 깨끗이… 옮겨 적었으니까요.[/slow] 글씨가… 좋다고… 하셔서. …그분들 몫으로… 켜 둔 겁니다. 이건… 못… 드립니다.[/sad]」

도착 효과: 깃발 켬: [`vs_steward_knows`](../10_World_State_and_Flags/flags_stuv.md#vs_steward_knows)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 켜 두세요. | — | → [keep](#node-keep) | 구현 완료 — 엔진 실행 | `236` |
| 2 | (종이에서 눈을 돌린다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `243` |

### node keep

`data/dialogues/vartan_steward.json:252` · 화자 집사 엠릭 · **대화 끝**

> 「예.」 노인이 등을 조금 더 높이 듭니다. 그 빛이 당신에게도 비칩니다. 「…안은… [b]난로 옆… 줄을…[/b] 당기십시오.」

도착 효과: 깃발 켬: [`vs_told_lamp`](../10_World_State_and_Flags/flags_stuv.md#vs_told_lamp)

### node lied

`data/dialogues/vartan_steward.json:266` · 화자 집사 엠릭

> 노인이 눈을 감습니다. 다 감는 데 숨 다섯 번이 걸립니다. 「[smile]…[slow]다행… 입니다.[/slow] 제가… 적은… 이름들이라.[/smile]」 노인은 가벼운 손짓으로 등을 내밉니다. 하지만 받아 들 당신에게 그 등은 가볍지 않을 겁니다.

도착 효과: 깃발 켬: [`vs_lied_to_steward`](../10_World_State_and_Flags/flags_stuv.md#vs_lied_to_steward)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (등을 받아 든다) | — | → [lamp](#node-lamp) | 구현 완료 — 엔진 실행 | `279` |

### node caught

`data/dialogues/vartan_steward.json:288` · 화자 집사 엠릭

> 노인이 당신을 봅니다. 등은 내밀지 않습니다. 「…명단은… 제가… 적었습니다. 돌아온 분이… 없는 건… [b]제가… 압니다.[/b]」

도착 효과: 깃발 켬: [`vs_steward_knows`](../10_World_State_and_Flags/flags_stuv.md#vs_steward_knows)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (대꾸하지 못한다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `301` |

### node stay

`data/dialogues/vartan_steward.json:310` · 화자 집사 엠릭

> 노인이 고개를 젓습니다. 한 번 젓는 동안 구름 하나가 지나갈 만큼 느립니다. 「[sad]…저는… 등을… 돌리고 있어서… [tremble]얼굴은… 못… 뵈었습니다.[/tremble][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (기다린다) | — | → [home](#node-home) | 구현 완료 — 엔진 실행 | `317` |

### node lamp

`data/dialogues/vartan_steward.json:326` · 화자 집사 엠릭 · **대화 끝**

> 당신의 손으로 넘어온 등은 [gold]따뜻합니다.[/gold] 엠릭이 현관 계단에 앉습니다. 무릎 굽히는 법을 잊었던 사람처럼 조심스럽습니다. 노인은 눈을 감고, [slow]다시 뜨지 않습니다.[/slow] 홀 안에서 무언가 끌리던 소리가 멎고, 등불 빛이 문턱을 넘어 안으로 들어갑니다.

도착 효과: 깃발 켬: [`vs_lamp_carried`](../10_World_State_and_Flags/flags_stuv.md#vs_lamp_carried) / 깃발 켬: [`vs_steward_rested`](../10_World_State_and_Flags/flags_stuv.md#vs_steward_rested) / 경험치 +900(맵별 배율 적용)

### node leave

`data/dialogues/vartan_steward.json:348` · 화자 집사 엠릭 · **대화 끝**

> 「살펴…」 노인의 인사가 끝나기도 전에 당신은 벌써 안에 들어와 있습니다. 「[calm][fade]…가십시오.[/fade][/calm]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [keep](#node-keep) | greet「일흔은 문으로 갔어요. 내가 거들었어요.」 → given「그럼 켜 두세요.」 | 깃발 켬: [`vs_told_lamp`](../10_World_State_and_Flags/flags_stuv.md#vs_told_lamp) |
| [lamp](#node-lamp) | greet「 레오닉  (레오닉이 모자를 벗는다)」 → leonic「(등을 받아 든다)」 | 깃발 켬: [`vs_lamp_carried`](../10_World_State_and_Flags/flags_stuv.md#vs_lamp_carried)<br>깃발 켬: [`vs_steward_rested`](../10_World_State_and_Flags/flags_stuv.md#vs_steward_rested)<br>경험치 +900(맵별 배율 적용) |
| [leave](#node-leave) | greet「(말이 끝나기 전에 지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`vs_told_lamp`](../10_World_State_and_Flags/flags_stuv.md#vs_told_lamp) | ⚠ 쓰는 곳 없음 |
| [`vs_steward_knows`](../10_World_State_and_Flags/flags_stuv.md#vs_steward_knows) | 이 대화 안에서만 쓰임 |
| [`vs_lied_to_steward`](../10_World_State_and_Flags/flags_stuv.md#vs_lied_to_steward) | 사건 장부 `d_vs_lied_to_steward` — 사건 장부 |
| [`vs_lamp_carried`](../10_World_State_and_Flags/flags_stuv.md#vs_lamp_carried) | 대화 [calledan_odric/page](../04_Dialogue_Database/calledan_odric.md#node-page) 선택지 1 — 선택지 조건<br>대화 [calledan_odric/page](../04_Dialogue_Database/calledan_odric.md#node-page) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_0f` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_1f` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_2f` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_3f` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_4f` — 굳은 사람·장면 인물 등장 조건<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 맵 변화 `vs_lamp_carried` — 맵 변화: link<br>퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) — 퀘스트 단계 lamp<br>퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) — 퀘스트 단계 hall(꺼져 있어야 함)<br>사건 장부 `d_vs_lamp_carried` — 사건 장부 |
| [`vs_steward_rested`](../10_World_State_and_Flags/flags_stuv.md#vs_steward_rested) | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 [집사 엠릭](../03_NPC_Database/vartan_swallowed__emric.md)(`emric`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_steward` — 굳은 사람·장면 인물 등장 조건 |
