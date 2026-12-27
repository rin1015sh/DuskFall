# 들보에 깔린 남자 (tc_corin)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 들보에 깔린 남자 |
| 영어 이름 | The Man Under the Beam |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `tc_prisoners` |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_tc_corin`](../10_World_State_and_Flags/flags_def.md#dead_tc_corin)이(가) 켜진다. |
| 관련 퀘스트 | [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md)(퀘스트 단계 corin) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- woken**: (리네가 숨을 몰아쉬고 손을 마저 뻗는다 — 문은 이미 열려 있다. 앞의 낯선 남자를 본다.) 리네: "…아저씨 누구야? 우리 아빠는? 아빠 수염 없어." / "...Who are you, mister? Where's my dad? My dad doesn't have a beard." 토르방은 대답하지 못한다. 플레이어 선택: "[설득 15] 리네, 이분이 네 아빠야." → 리네가 울면서 토르방 손을 잡지 않는다, 그러나 따라온다 / "(가만히 둔다)" → 토르방: "…아빠 친구다. 아빠한테 데려다주마." (그는 15년이 지나서야 거짓말을 배운다) `docs/story/companions.md:80`
- 그 밤**(`torvan_daughter_left`): "그 손, 아직도 뻗고 있더군. 15년째. 누가 잡아 주길." / "내가 잡으면 그 애는 서른일곱 살 남자랑 사는 거다. 기다리면… 언젠가 해가 지면, 그 애는 아빠를 만나겠지. 늙은 아빠를." `docs/story/companions.md:92`
- · **떠난 경비병** · `torvan_left` · 바르탄 피난민들과 남는다. 경계가 영지를 삼키는 해, 피난민을 이끌고 남쪽으로 간다. 리네 소식은 끝까지 듣지 못한다(E1·E5면 마지막 줄: "그해 겨울, 수염 없는 남자를 찾는 소녀가 남쪽 마을에 왔다"). · `docs/story/companions.md:119`
- 2. 술 취한 남자: 「잔을 들어 올렸다. 누군가의 이름을 외치는 입 모양.」 / "Cup raised. Mouth shaped around someone's name." `docs/story/03_act3.md:86`
- · `torvan_left` + `world_sun_set` · 토르방은 바르탄 피난민들과 남쪽으로 갔다. 그해 겨울, 수염 없는 남자를 찾는 소녀가 남쪽 마을에 왔다. · Torvan went south with the Vartan refugees. That winter, a girl looking for a man without a beard came to a southern village. · `docs/story/03_act3.md:346`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 무너진 통로 > 초소 지하 | 9,26 | `corin` | 중립 | 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`) | [tc_trapped](../04_Dialogue_Database/tc_trapped.md) | `data/maps/tithe_cells.json:156` |

겉모습: 인형 설정 `{"accent": "#8a7a5a", "hair": "#4a3020", "outfit_parts": ["shawl"], "skin": "#c8a080", "tunic": "#7a6a50"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_tc_corin`](../10_World_State_and_Flags/flags_def.md#dead_tc_corin) | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)(`corin`) — 인물·적 등장 조건(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 tc_trapped

전체 분기: [tc_trapped](../04_Dialogue_Database/tc_trapped.md) · 기획 메모: 무너진 통로 — 들보에 깔린 코린과 딸 베사. 첫 선택: 판정으로·다쳐 가며·티스와 함께 꺼내거나, 두고 간다. 실패해도 다른 길이 남는다.

- 언제: 초소 지하 감방의 들보에 깔린 남자에게 말 걸기(칸 9,26) — 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`)
- 언제: 초소 지하 감방의 돌을 파내는 아이에게 말 걸기(칸 10,26) — 꺼짐(`tc_freed_corin`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tc_trapped.md#node-greet) | 시작 | 무너진 들보 밑에 남자가 깔려 있습니다. 옆에서 여자아이가 맨손으로 돌을 파내고 있습니다. 「[fear]아빠, 말하지 마. 말하면 먼지 들어가.[/fear]」 천장에서 또 흙이 쏟아집니다. 남자가 당신을 보고 말합니다. 「애만 데리고 가 줘요. 애만.」 | `braced`, `left`, `lifted`, `slips`, `together` |
| [slips](../04_Dialogue_Database/tc_trapped.md#node-slips) | `greet` 1번 실패; `greet` 2번 실패 | 들보가 한 뼘 들렸다가 도로 내려앉습니다. 남자가 이를 악뭅니다. 아이가 당신 소매를 잡습니다. 「[fear]한 번만 더요. 움직였어요. 방금 움직였어요.[/fear]」 | `braced`, `left`, `together` |
| [lifted](../04_Dialogue_Database/tc_trapped.md#node-lifted) | `greet` 1번 성공; `greet` 2번 성공 | 들보가 들리는 사이 아이가 아빠의 팔을 잡아당깁니다. 남자가 기어 나와 숨을 몰아쉽니다. 「코린이에요. 빵집을 해요. 했어요. …[slow]우리를 밀가루라고 부르더라고. 밀가루를 만지는 사람한테.[/slow]」 두 사람은 서로를 붙들고 계단 쪽으로 갑니다. 아이가 한 번 돌아봅니다. | 끝 |
| [together](../04_Dialogue_Database/tc_trapped.md#node-together) | `greet` 3번; `slips` 1번 | 「[wary]약속에 이런 건 없었는데.[/wary]」 티스는 그러면서도 벌써 들보 반대쪽을 잡고 있습니다. 하나, 둘. 남자가 기어 나옵니다. 「코린이에요. 빵집을 했어요. 우리를 밀가루라고 부르더라고.」 아이가 티스의 장갑을 꼭 쥡니다. 티스는 그 손을 어떻게 해야 할지 모르는 얼굴입니다. | 끝 |
| [braced](../04_Dialogue_Database/tc_trapped.md#node-braced) | `greet` 4번; `slips` 2번 | 당신은 들보 밑으로 등을 밀어 넣습니다. 어깨뼈에서 뚝 소리가 나지만 들보는 멈춥니다. 남자가 기어 나와 당신을 끌어냅니다. 「[surprise]왜… 모르는 사람한테 왜.[/surprise] 코린이에요. 빵집을 했어요. 잊지 않을게요.」 | 끝 |
| [left](../04_Dialogue_Database/tc_trapped.md#node-left) | `greet` 5번; `slips` 3번 | 남자가 고개를 끄덕입니다. 처음부터 그럴 줄 알았다는 얼굴입니다. 아이는 돌아보지 않고 계속 돌을 파냅니다. 지금이라도 마음을 바꿀 수는 있습니다. | 끝 |
