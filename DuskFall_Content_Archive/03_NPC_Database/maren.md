# 마렌 (maren)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 마렌 |
| 영어 이름 | Maren |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | — |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_maren`](../10_World_State_and_Flags/flags_def.md#dead_maren)이(가) 켜진다. |
| 관련 퀘스트 | [부치지 못한 편지](../05_Quest_Database/cq_isern.md)(퀘스트 단계 fled (완료), 퀘스트 단계 heir (완료), 퀘스트 단계 holds, 퀘스트 단계 maren_freed, 퀘스트 단계 maren_met, 퀘스트 단계 reversed (완료)) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **호박(琥珀)** · 굳은 저녁빛 속에 갇힌 사람들 — 호박 속 벌레처럼 · 경계 안 멈춘 사람들의 표면이 호박빛으로 굳어 있음, 리네, 마렌 · `docs/story/00_overview.md:35`
- · **게임 시작 밤 「해가 흔들린 밤」** · 일곱 닻 중 **셋째 닻(마렌 — 이세른의 동반자)**이 15년을 못 버티고 끊어짐. 마렌은 닻에서 풀려 해시계탑 안에서 깨어 있다(3막). 해가 손가락 한 마디만큼 내려앉음. 흩어진 해 조각이 변경의 사람들 몸에 박힘 → 반해 낙인 · `docs/story/00_overview.md:62`
- · **제 시간** · **낙인자**(몸 안의 해 조각이 자기 시간을 붙들어 줌), 닻(해를 붙든 대가로 깨어 있음) · 평소대로 움직이고 말한다. 다만 경계 안에선 늙지도 않는다 · 주인공 일행, 이렌, 이세른, 카스·테반·마렌 · `docs/story/00_overview.md:99`
- · **계산자의 표식** · 15년 전, 일곱 점을 하나씩 맞춰 묶은 손에 고리가 남음 · 이세른 · 닻에 묶이지 않은 '여분의 고리' — 그래서 **예비 닻**. 기억 봉인과 함께 잠들었다가, 마렌(셋째 닻)이 끊어진 밤 깨어남 · `docs/story/00_overview.md:116`
- · **반해 낙인**(지금의 낙인) · 게임 시작 밤, 셋째 닻(마렌)의 고리가 끊어지며 **부서진 조각**이 흩어져 박힘. 조각은 끝내지 못한 것을 품은 사람에게 끌린다 · 주인공, 토르방·티스·브루나·레오닉 · 고리의 **부스러기**. 혼자서는 해를 못 붙들지만, 여럿이 모이면 지는 해를 붙잡을 통로가 된다. 주인공의 것만 부스러기가 아니라 **고리의 심(심지)** · `docs/story/00_overview.md:118`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md) | 계산의 방 > 6층 — 계산의 방 | 183,15 | `maren` | 중립 | 꺼짐(`maren_freed`) | [isern_maren](../04_Dialogue_Database/isern_maren.md) | `data/maps/gnomon.json:837` |

겉모습: 인형 설정 `{"hair": "#5a3a24", "hair_style": "hair_long", "skin": "#c89878", "tunic": "#3a6a6a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_maren`](../10_World_State_and_Flags/flags_def.md#dead_maren) | 이름의 책 `maren` — 이름의 책에 적힘 |
| [`spared_maren`](../10_World_State_and_Flags/flags_stuv.md#spared_maren) | 이름의 책 `maren` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) | 파티 이탈: 이세른 몰라스(그 자리에 남음) |
| [isern_maren/fled](../04_Dialogue_Database/isern_maren.md#node-fled) | 파티 이탈: 이세른 몰라스 |

## 상황별 대사 전문

### 대화 isern_maren

전체 분기: [isern_maren](../04_Dialogue_Database/isern_maren.md) · 기획 메모: [C-이세른-3] 해시계탑 중층 '계산의 방'. 마렌과 베스페론의 목소리. 뒤집기(isern_reversed_calc)·후계(isern_took_heir)·도망(isern_fled_with_maren).

- 언제: 해시계탑의 마렌에게 말 걸기(칸 183,15) — 꺼짐(`maren_freed`)
- 언제: 구역 진입: 해시계탑 구역 「계산의 방」(`calc_chamber`) · 필요한 인물 `maren` — 꺼짐(`isern_reversed_calc`) 그리고 꺼짐(`isern_took_heir`) 그리고 꺼짐(`isern_fled_with_maren`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `isern_took_heir`이면 → `after_heir`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/isern_maren.md#node-greet) | 시작 | 벽 전체가 15년 전에 이세른이 쓴 계산식으로 뒤덮여 있습니다. 그 한가운데 앉은 남자가 류트를 안은 채 발소리 나는 쪽을 봅니다. 「[grin]이세른. 늦었네. 너 고맙다는 말 할 줄 알게 됐다며? 해 봐.[/grin]」 그때 천장에서 다정한 목소리가 내려옵니다. 베스페론: 「[smile][wave]내 가장 좋은 학생아,[/wave] 이번에는 끝까지 계산해 보지 않겠느냐. 해가 질 각도를 아는 사람은 세상에 너뿐이란다.[/smile]」 | `alone`, `isern` |
| [isern](../04_Dialogue_Database/isern_maren.md#node-isern) | `greet` 1번; `greet` 2번 | 이세른: 「[smile][slow]고마워, 마렌. 그리고 미안해.[/slow] 15년 치야.[/smile]」 마렌이 류트 줄 하나를 튕깁니다. 「[grin]순서가 틀렸어. 미안이 먼저지. 고쳐 줄까?[/grin]」 그 말에 이세른이 소리 내어 웃습니다. 고쳐 주는 말이 반가워서 웃는 사람은 드물 겁니다. | `fail_calc`, `fled`, `heir`, `reversed` |
| [fail_calc](../04_Dialogue_Database/isern_maren.md#node-fail_calc) | `isern` 2번 실패 | 벽에 식을 고쳐 쓰던 이세른의 분필이 멈춥니다. 이세른: 「식은 읽을 수 있는데, 왜 이렇게 썼는지를 모르겠어요. [fade]모르는 걸 고칠 수는—[/fade]」 이세른이 말을 잇지 못하자, 마렌이 분필 쥔 그 손을 잡아 줍니다. 「[smile]괜찮아. 너 원래 다 맞히는 사람 아니었어.[/smile]」 | `fled`, `heir` |
| [reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) | `isern` 1번; `isern` 2번 성공 | 이세른이 15년 전의 식 위에 새 줄을 긋습니다. 그러자 일곱째 점이 탑 꼭대기를 비켜 갑니다. 이세른이 당신을 돌아봅니다. 이세른: 「[stern]해가 다 질 때까지 누가 여기 일곱째 자리에서 각도를 붙들어야 해. 나는 위로 못 가. 해가 저녁 하나를 받듯 천천히 지면 걸어 내려갈 수 있어. 한꺼번에 지면 무게를 쥔 채 끝나고. [b]꼭대기에서 당신이 정해.[/b][/stern]」 마렌: 「또 혼자 정하네.」 이세른: 「[smile]이번엔 아니야. [slow]…틀렸으면 고쳐 줘.[/slow][/smile]」<br>— 꺼짐(`isern_memory_restored`)일 때: 이세른이 제 것인 줄도 몰랐던 식 위에 새 줄을 긋습니다. 그러자 일곱째 점이 탑 꼭대기를 비켜 갑니다. 이세른: 「[stern]해가 다 질 때까지 누가 여기서 각도를 붙들어야 해요. 저는 위로 못 가요. 해가 천천히 지면 걸어 내려갈 수 있고, 한꺼번에 지면 무게를 쥔 채 끝나요. [b]꼭대기에서 당신이 정해 줘요.[/b][/stern]」 마렌: 「또 혼자 정하네.」 이세른: 「[smile]이번엔 아니야. [slow]…틀렸으면 고쳐 줘.[/slow][/smile]」 | 끝 |
| [heir](../04_Dialogue_Database/isern_maren.md#node-heir) | `isern` 3번; `isern` 4번; `fail_calc` 2번 | 천장의 목소리가 부드러워집니다. 베스페론: 「[smile][wave]잘 왔다, 아이야.[/wave] 네 자리는 그동안 한 번도 치우지 않았단다.[/smile]」 이세른이 분필을 내려놓습니다. 이세른: 「[tired]15년 전에도 이랬지. 나는 늘 계산이 맞는 쪽에 섰어.[/tired]」 그 말을 들은 마렌은 아무 말 없이 류트를 내려놓습니다.<br>— 꺼짐(`isern_memory_restored`)일 때: 천장의 목소리가 부드러워집니다. 베스페론: 「[smile][wave]잘 왔다, 아이야.[/wave] 네 자리는 그동안 한 번도 치우지 않았단다.[/smile]」 이세른이 쓰지 못한 분필을 내려놓습니다. 이세른: 「[tired]고치지 못한다면, 맞는 계산 쪽에 서는 수밖에 없겠네요. [slow]…15년 전에도 이랬을까요.[/slow][/tired]」 마렌은 대답 없이 류트를 내려놓습니다. | 끝 |
| [fled](../04_Dialogue_Database/isern_maren.md#node-fled) | `isern` 5번; `fail_calc` 1번 | 이세른이 마렌의 손을 잡습니다. 이세른: 「[smile]가자. 남쪽 바다로. 별이 잘 보인대.[/smile]」 계단 앞에서 이세른이 당신을 돌아봅니다. 이세른: 「미안해. [fade]또 도망이야.[/fade]」 두 사람의 발소리가 계단 아래로 멀어집니다. | 끝 |
| [alone](../04_Dialogue_Database/isern_maren.md#node-alone) | `greet` 3번 | 마렌이 당신 어깨 너머로 빈 문간을 봅니다. 「[fade]…올 줄 알았는데.[/fade]」 마렌은 류트를 등에 메고 일어납니다. 「[smile]괜찮아요. 늦는 건 늘 그 사람이었거든요. 먼저 내려가 있을게요. 노래는 하나 남겨 두고요.[/smile]」 | 끝 |
| [after_heir](../04_Dialogue_Database/isern_maren.md#node-after_heir) | 시작 | 마렌은 류트를 내려놓은 채 벽의 계산식만 보고 있습니다. 당신이 다가가도 돌아보지 않습니다. | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 류트는 부러지지 않았다.

`data/content/name_lines.json:37`
