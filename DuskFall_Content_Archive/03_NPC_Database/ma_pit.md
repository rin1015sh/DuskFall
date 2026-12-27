# 계약을 쓴 자 (ma_pit)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 계약을 쓴 자 |
| 영어 이름 | The One Who Wrote the Contract |
| 상태 | **확인 필요** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `ma_memory` |
| 맵 | [기억의 투기장](../02_World_and_Maps/memory_arena.md) |
| 처음 태도 | 적 |
| 전투 능력 | [계약을 쓴 자](../08_Combat_and_Character_Database/monsters.md#contract_writer) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit)이(가) 켜진다. |
| 관련 퀘스트 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md)(퀘스트 단계 pit) |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · `act1_refugees_saved` · [2-02] 경계를 함께 넘은 피난민들이 버려진 물방앗간에 **새 피난처**. 상인·치유사·이다·보르스(살렸으면). 바르탄 영지가 경계에 삼켜지기 시작했다는 소식(레오닉 계약을 깨면 더 빨리). · `docs/story/02_act2.md:48`
- · **꺼진 등불** · `leonic_lamp_out` · 계약을 끊는 대가로 쓰러진다. E1·E5면 해가 질 때 숨을 거두며 "예의상… 아니, 진심으로, 고마웠습니다." E3·E4면 점등인의 새 그릇 — 새 질서의 등을 켜는 자. · `docs/story/companions.md:438`
- "계약을 깨, 레오닉." → `leonic_pact_broken`: 레오닉이 모자를 벗고 자기 그림자를 밟는다(연출). 워락 힘을 크게 잃는다(엔진: 레벨 유지, 주문 일부 잠김 → 2막 동안 퀘스트로 되찾음 — 2막 단계). 대가: 바르탄 영지(경계 밖)에 경계가 밀려들기 시작한다 — 3막 오드릭이 경계 안으로 들어오는 이유. `docs/story/companions.md:406`
- 오드릭: "레오닉. 네가 계약을 깼다지. 영지가 삼켜지고 있다. 이천 명이." / 레오닉: "압니다, 아버지. 그래서 왔습니다. 아버지가 바치러 온 그 사람들을 데리고 나가려고요." `docs/story/companions.md:424`
- 점등인 전투에서 레오닉이 계약을 강제로 끊어 점등인을 약화(전투 중 레오닉 특수 행동 — 엔진 engine_needs 낮음; 대안: 전투 전 대화 선택지 "레오닉, 마지막 등불을 꺼." → 점등인 HP 반, 레오닉 쓰러짐(죽음 또는 그릇 — 결말에서)) → `leonic_lamp_out` `docs/story/companions.md:429`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 왕이 이긴 싸움들 | 25,16 | `ma_pit` | 적 | `ma_call_pit` 그리고 꺼짐(`dead_ma_pit`) | — | `data/maps/memory_arena.json:145` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/regret_lord.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit) | 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 9 — 선택지 조건<br>대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 9 — 선택지 조건<br>대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 9 — 선택지 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [계약을 쓴 자](../03_NPC_Database/ma_pit.md)(`ma_pit`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) — 인물·적 등장 조건<br>[기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_pit` — 맵 변화: link<br>퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) — 퀘스트 단계 pit |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 40% — 「계약을 쓴 자 — 조건을 고친다」 | 다시 제안하지. 너 하나만 빼고, 아무도 죽지 않게 해 주마. | `data/monsters/contract_writer.json:1` |
