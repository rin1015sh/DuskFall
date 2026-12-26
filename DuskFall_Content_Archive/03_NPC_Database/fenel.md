# 수금 수사 페넬 (fenel)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 수금 수사 페넬 |
| 영어 이름 | Fenel the Collector |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 같은 이름의 story_id 인물 |
| 소속(세력) | `house_debt` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md), [하루장터](../02_World_and_Maps/lent_market.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제](../08_Combat_and_Character_Database/monsters.md#priest) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_fenel`](../10_World_State_and_Flags/flags_def.md#dead_fenel)이(가) 켜진다. |
| 관련 퀘스트 | [입장료](../05_Quest_Database/cq_orso.md)(퀘스트 단계 given (완료)); [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md)(퀘스트 단계 forged (완료), 퀘스트 단계 odric (완료), 퀘스트 단계 orso (완료)) |
| 실행 확인 | 줄거리 시뮬레이션 black |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 2. 장면 카드에만 있고 아직 JSON이 없는 작은 대화(상점 NPC 한 줄, `osrel`, `cloister_song`, `manor_servant`, 수금 수사 페넬 등 — 각 장면 카드에 "데이터 작업 때"로 표시). `docs/story/00_overview.md:422`
- 등장: 저녁의 집 수금 수사 **페넬**(priest, indifferent) + 수사·경비×4 `docs/story/02_act2.md:395`
- · `af_debt` · [2-S02] · amber_fields / debt_ambush · 수금 수사 + 4 · 6 · 설득 16·기만 15 · `docs/story/02_act2.md:448`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `debt_ambush`) | 48,90 | `fenel` | 중립 | `act1_odric_blackmailed` | [debt_collector](../04_Dialogue_Database/debt_collector.md) | `data/maps/amber_fields.json:611` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 66,75 | `fenel_last` | 중립 | (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 모두 꺼짐(`dead_fenel` 또는 `spared_fenel`) | [fenel_last](../04_Dialogue_Database/fenel_last.md) | `data/maps/calledan.json:1496` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 왕의 압수품 > 물 감옥 | 199,5 | `fenel_vault` | 중립 | 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 모두 꺼짐(`dead_fenel` 또는 `spared_fenel`) | [fenel_vault](../04_Dialogue_Database/fenel_vault.md) | `data/maps/lightless_gaol.json:406` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_fenel`](../10_World_State_and_Flags/flags_def.md#dead_fenel) | 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md) — 자리 대화 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `fenel` — 이름의 책에 적힘 |
| [`spared_fenel`](../10_World_State_and_Flags/flags_stuv.md#spared_fenel) | 대화 [fenel_last/greet](../04_Dialogue_Database/fenel_last.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [fenel_note](../04_Dialogue_Database/fenel_note.md) — 자리 대화 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `fenel` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [debt_collector/odric](../04_Dialogue_Database/debt_collector.md#node-odric) | 평화: 수금 수사 페넬이(가) 중립이 됨 |
| [debt_collector/forged](../04_Dialogue_Database/debt_collector.md#node-forged) | 평화: 수금 수사 페넬이(가) 중립이 됨 |
| [debt_collector/give_orso](../04_Dialogue_Database/debt_collector.md#node-give_orso) | 평화: 수금 수사 페넬이(가) 중립이 됨 |
| [debt_collector/give_orso](../04_Dialogue_Database/debt_collector.md#node-give_orso) | 파티 이탈: 오르소 케인 |
| [debt_collector/fight](../04_Dialogue_Database/debt_collector.md#node-fight) | **전투 시작/적대**: 수금 수사 페넬와 그 세력 |

## 상황별 대사 전문

### 대화 debt_collector

전체 분기: [debt_collector](../04_Dialogue_Database/debt_collector.md) · 기획 메모: [2-S02] 기회주의 루트 — 저녁의 집 수금 수사 페넬이 '미뤄진 헌납'을 받으러 옴. 영주에게 돌리기·위조 영수증·오르소를 넘기기(orso_given_to_house)·전투.

- 언제: 호박 평원의 수금 수사 페넬에게 말 걸기(칸 48,90) — `act1_odric_blackmailed`
- 언제: 구역 진입: 호박 평원 구역 「debt_ambush」(`debt_ambush`) · 필요한 인물 `fenel` — `act1_odric_blackmailed`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house`)이면 → `settled`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/debt_collector.md#node-greet) | 시작 | 「[smile]바르탄 영주님이 올해 헌납을 미루셨지요. 여러분 덕분에요. 저녁은 기다리지만 장부는 기다리지 않아요. 비어 있는 게 일흔 명분인데, 반쪽 해를 지닌 분이면 한 분으로도 남아요. 어느 분으로 적을까요?[/smile]」 | `fight`, `forged`, `give_orso`, `odric` |
| [odric](../04_Dialogue_Database/debt_collector.md#node-odric) | `greet` 1번 성공 | 「…맞는 말씀이네요. 서명은 영주님 것이니까요.」 페넬이 장부에서 한 줄을 긋고, 다른 쪽에 그대로 옮겨 적습니다. 「영주님 앞으로 일흔 명분, 이월. 다음 헌납을 서두르셔야겠어요.」 | 끝 |
| [forged](../04_Dialogue_Database/debt_collector.md#node-forged) | `greet` 2번 성공 | 페넬이 영수증을 등불에 비춰 봅니다. 그러고는 뒤집어서 한 번 더 비춰 봅니다. 「[wary]…서명이 조금 떨렸네요. 연세가 있으시니까요. 좋아요. 받은 걸로 적을게요.[/wary]」 | 끝 |
| [give_orso](../04_Dialogue_Database/debt_collector.md#node-give_orso) | `greet` 3번 | 오르소의 얼굴에서 웃음이 굳습니다. 오르소: 「[surprise]…뭐? 하. 그래, 거래지. 나라도 그랬을 거야. [fade]아마.[/fade][/surprise]」 페넬은 그사이 벌써 적고 있습니다. 「낙인 있는 분, 한 분. 일흔 명분 완납.」 오르소가 메고 있던 류트를 당신에게 건넵니다. 오르소: 「[sad]이건 팔지 마. [slow]반음 낮은 줄 하나는 원래 그런 거야.[/slow][/sad]」 | 끝 |
| [fight](../04_Dialogue_Database/debt_collector.md#node-fight) | `greet` 1번 실패; `greet` 2번 실패; `greet` 4번 | 페넬은 읽던 쪽에 끈을 끼우고 조용히 장부를 덮습니다. 「[stern]'징수 곤란.' 이렇게 적으면 다음 칸은 제 소관이 아니에요. [slow]저녁이 직접 받으러 오거든요.[/slow][/stern]」 | 끝 |
| [settled](../04_Dialogue_Database/debt_collector.md#node-settled) | 시작 | 「장부는 닫았어요. 저녁은 기다린답니다. 좋은 저녁 되세요.」 | 끝 |

### 대화 fenel_last

전체 분기: [fenel_last](../04_Dialogue_Database/fenel_last.md) · 기획 메모: 칼레단의 페넬(기획서 6-6 세 번째) — 장부의 마지막 줄. fenel_ledger_given → 왕의 둘째 물음, fenel_named → 결말 한 장

- 언제: 왕도 칼레단의 수금 수사 페넬에게 말 걸기(칸 66,75) — (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 모두 꺼짐(`dead_fenel` 또는 `spared_fenel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/fenel_last.md#node-greet) | `spared` 1번; `void` 1번; `king` 3번; `king_yes` 1번 | 길바닥에 장부 여덟 권이 활짝 펼쳐져 있고, 그 한가운데에 페넬이 앉아 있습니다. 바람이 불 때마다 장이 들썩여서 손으로 눌러 두느라 바쁩니다. 「밟지 마세요. 그쪽은 열두 해 전이에요.」 | `king`, `leave`, `line`, `spared` |
| [spared](../04_Dialogue_Database/fenel_last.md#node-spared) | `greet` 1번 | 「네. 갈비뼈 두 대. 거기서 끝내지 않으셨더라고요. 그런 건 어느 칸에 적는지 규정이 없어서 비워 뒀어요. 저는 빈칸을 싫어하는데, 그 칸은 덜 싫네요.」 | `greet` |
| [line](../04_Dialogue_Database/fenel_last.md#node-line) | `greet` 2번 | 페넬이 가장 얇은 장부를 집어 마지막 장을 폅니다. 「[sad]찾았어요. '여자 하나와 아이 하나. 헌납. 여자는 쉼터 첫 줄. 아이는 문 앞에 둘 것.' [slow]…저도 누가 낸 몫이었네요.[/slow] 평생 남의 빚을 받으러 다녔는데.[/sad]」 | `named`, `void`, `woke` |
| [woke](../04_Dialogue_Database/fenel_last.md#node-woke) | `line` 2번 | 페넬의 손에서 펜이 떨어지는데, 주울 생각도 하지 않습니다. 「[surprise][tremble]…깨어나셨다고요. 첫 줄이.[/tremble] 저, 가 봐야 해요. 셈은… 셈은 나중에요.[/surprise]」 그렇게 아끼던 장부 여덟 권을 길바닥에 그대로 두고 일어섭니다. 누르는 손이 없으니 바람이 십이 년 치 장을 한꺼번에 넘깁니다. | 끝 |
| [named](../04_Dialogue_Database/fenel_last.md#node-named) | `line` 1번 | 겨우 두 글자를 적는데 페넬은 잉크를 세 번이나 찍습니다. 「[smile][slow]…페넬.[/slow] 원장님이 지어 주셨지만 지금 제가 적었으니까, 이제 제 자산이에요. 가져가세요. 다 맞은 장부는 저한테 쓸모가 없어요.[/smile]」 그러면서 당신에게 장부를 내밉니다. | 끝 |
| [void](../04_Dialogue_Database/fenel_last.md#node-void) | `line` 3번 | 페넬은 당신이 한 말을 장부 귀퉁이에 받아 적고, 자까지 대어 밑줄을 긋습니다. 「받을 사람이 없는 빚. 그런 항목은 없어요. 만들어야겠네요.」 | `greet` |
| [king](../04_Dialogue_Database/fenel_last.md#node-king) | `greet` 3번 | 페넬이 펜을 들고 당신을 올려다봅니다. 「이건 저녁의 집 자산이에요. 반출하려면 사유를 적어야 하고요. 셈이 틀렸다고 보여 드리러 가시는 거예요, 맞다고 보여 드리러 가시는 거예요?」 | `greet`, `king_yes` |
| [king_yes](../04_Dialogue_Database/fenel_last.md#node-king_yes) | `king` 1번; `king` 2번 | 페넬이 가장 두꺼운 장부를 골라 당신 쪽으로 밀어 줍니다. 그런데 한 손은 아직 표지에서 떨어지지 않습니다. 「[sad]…보여 드리세요. 한 장도 안 빠졌어요. 빠진 게 없으면 가벼울 줄 알았는데, [slow]아니네요.[/slow][/sad]」 | `greet` |
| [leave](../04_Dialogue_Database/fenel_last.md#node-leave) | `greet` 4번 | 몇 걸음 멀어지자 등 뒤에서 종이 누르는 소리가 들려옵니다. 탁, 탁. 바람이 또 장을 들추는 모양입니다. | 끝 |

### 대화 fenel_vault

전체 분기: [fenel_vault](../04_Dialogue_Database/fenel_vault.md) · 기획 메모: 빛 없는 옥 증거 보관실의 페넬(기획서 6-6 두 번째) — 압수 장부에서 자기 이름을 찾는다. fenel_shared(정보 교환) · fenel_beaten(앞지르기) · fenel_left

- 언제: 빛 없는 옥의 수금 수사 페넬에게 말 걸기(칸 199,5) — 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 모두 꺼짐(`dead_fenel` 또는 `spared_fenel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/fenel_vault.md#node-greet) | `what` 2번; `self` 3번; `miss` 1번; `race` 3번 | 선반 앞에 누가 앉아서 무릎에 장부를 펴 놓고 손가락으로 한 줄씩 훑고 있습니다. 당신이 들어왔는데도 그 손가락은 멈추지 않습니다. 「자물쇠 아홉 중 일곱은 제가 열었어요. 나머지 둘을 열어 주셔서 감사해요. 수고비는 달아 둘게요.」 | `leave`, `race`, `self`, `what` |
| [what](../04_Dialogue_Database/fenel_vault.md#node-what) | `greet` 1번 | 「안 맞는 줄이요. 수도로 가신 분이 [b]삼백열둘[/b], 받았다는 분이 [b]삼백열셋[/b]. 한 분이 남아요. 저는 남는 분을 없애는 사람이고요. …장부에서요.」 마지막 말은 장을 한 장 넘기고 나서야 덧붙인 것입니다. | `greet`, `self` |
| [self](../04_Dialogue_Database/fenel_vault.md#node-self) | `greet` 2번; `what` 1번 | 줄을 훑던 손가락이 뚝 멎고, 페넬이 그제야 고개를 듭니다. 「[sad]…저는 저녁의 집 문 앞에 놓여 있었대요. 이름표도 없이. 이름은 원장님이 지어 주셨고요. 그러니까 어느 장부엔가 저를 들여온 줄이 있어야 해요. 없으면 저는, [slow]셈 밖이에요.[/slow][/sad]」 | `found`, `greet`, `miss`, `share` |
| [share](../04_Dialogue_Database/fenel_vault.md#node-share) | `self` 1번 | 당신이 이름을 하나씩 부르자 페넬이 전부 받아 적습니다. 한 번도 되묻지 않습니다. 「[stern]…교환이니까 저도 하나 드릴게요. 판결문은 [b]셋째 선반[/b]이에요. 간수장이 '태움'이라고 적어 놓고 태우지 않았어요. 거짓 기재예요. 사람을 때리는 것보다 나쁘죠.[/stern]」 | 끝 |
| [found](../04_Dialogue_Database/fenel_vault.md#node-found) | `self` 2번 성공 | 페넬이 당신 손가락이 짚은 자리를 들여다봅니다. 「[surprise]…원장님 글씨네요. 십구 년 전. '아이 하나. [slow]셈에 넣지 말 것.[/slow]'[/surprise]」 페넬은 장부를 덮었다가 다시 펴 보고, 또 덮습니다. 「칼레단으로 가야겠어요. 원본은 거기 있으니까.」 | 끝 |
| [miss](../04_Dialogue_Database/fenel_vault.md#node-miss) | `self` 2번 실패 | 페넬이 번진 자리를 압지로 꾹 누릅니다. 「그건 제가 방금 묻힌 잉크예요. …그래도 읽으려고는 하셨네요. 보통은 두께만 보고 가시는데.」 | `greet` |
| [race](../04_Dialogue_Database/fenel_vault.md#node-race) | `greet` 3번 | 페넬이 장부를 품에 꼭 안고 일어섭니다. 「[wary]싫은데요.[/wary]」 그러면서 문까지 깔린 바닥 돌을 눈으로 하나씩 짚어 갑니다. 아무래도 달아날 길을 재는 모양입니다. | `beaten`, `greet`, `slip` |
| [beaten](../04_Dialogue_Database/fenel_vault.md#node-beaten) | `race` 1번 성공; `race` 2번 성공 | 페넬이 장부를 선반에 내려놓더니, 그 와중에도 모서리를 반듯하게 맞춥니다. 「[tired]…일 대 영으로 적어 둘게요. 다음 장에서 봬요.[/tired]」 | 끝 |
| [slip](../04_Dialogue_Database/fenel_vault.md#node-slip) | `race` 1번 실패; `race` 2번 실패 | 막아섰다고 생각한 순간, 페넬이 당신 겨드랑이 밑으로 쏙 빠져나갑니다. 장부도 함께 사라졌고, 계단에서 목소리만 올라옵니다. 「[grin]수고비는 두 배로 달아 뒀어요![/grin]」 | 끝 |
| [leave](../04_Dialogue_Database/fenel_vault.md#node-leave) | `greet` 4번 | 등 뒤에서 장부 넘기는 소리가 고르게 이어집니다. 한 줄도 건너뛰지 않고 읽는 모양입니다. | 끝 |

### 대화 fenel_note

전체 분기: [fenel_note](../04_Dialogue_Database/fenel_note.md) · 기획 메모: 하루장터 금고 앞, 수금 수사 페넬이 한발 먼저 다녀간 자리(기획서 6-6 첫 번째)

- 언제: 자리·물건에 말 걸기(살펴보기): 하루장터 살펴보기 `fenel_note` — 꺼짐(`fenel_trail_1`) 그리고 모두 꺼짐(`dead_fenel` 또는 `spared_fenel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/fenel_note.md#node-greet) | 시작 | 먼지 위에 장부 한 권만 한 네모 자국이 남아 있고, 그 자리에 쪽지가 놓여 있습니다. 글씨가 어찌나 곧은지 자를 대고 쓴 것 같습니다. 「[letter]살로메 님. / 예순한 분의 이름은 제가 옮겨 적었습니다. 원본은 저녁의 집 소유이니 가져갑니다. 셈이 맞지 않는 것은 악입니다. — 수금 페넬[/letter]」 | `back`, `leave` |
| [back](../04_Dialogue_Database/fenel_note.md#node-back) | `greet` 1번 | 뒤집어 보니 뒷면에도 작은 글씨가 있습니다. 「예순하나 중에 [b]페넬은 없음.[/b]」 밑줄을 두 번이나 그어 놓았습니다. 그런데 앞면의 반듯한 글씨와 달리 두 번째 줄은 비뚤비뚤합니다. | `leave` |
| [leave](../04_Dialogue_Database/fenel_note.md#node-leave) | `greet` 2번; `back` 1번 | 쪽지를 내려놓자 먼지 위에 손자국이 하나 더 생깁니다. 이번에는 당신 것입니다. | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 장부에 자기 이름이 있는지 끝내 다 못 봤다.

`data/content/name_lines.json:13`
