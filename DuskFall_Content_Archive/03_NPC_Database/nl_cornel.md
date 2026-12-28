# 이름 없는 남자 (nl_cornel)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 이름 없는 남자 |
| 영어 이름 | A Man with No Name |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `nl_folk` |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_nl_cornel`](../10_World_State_and_Flags/flags_def.md#dead_nl_cornel)이(가) 켜진다. |
| 관련 퀘스트 | [빈 이름표](../05_Quest_Database/sq_two_blanks.md)(퀘스트 단계 lost (실패), 퀘스트 단계 met, 퀘스트 단계 named (완료), 퀘스트 단계 told, 퀘스트 단계 unnamed (완료), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- woken**: (리네가 숨을 몰아쉬고 손을 마저 뻗는다 — 문은 이미 열려 있다. 앞의 낯선 남자를 본다.) 리네: "…아저씨 누구야? 우리 아빠는? 아빠 수염 없어." / "...Who are you, mister? Where's my dad? My dad doesn't have a beard." 토르방은 대답하지 못한다. 플레이어 선택: "[설득 15] 리네, 이분이 네 아빠야." → 리네가 울면서 토르방 손을 잡지 않는다, 그러나 따라온다 / "(가만히 둔다)" → 토르방: "…아빠 친구다. 아빠한테 데려다주마." (그는 15년이 지나서야 거짓말을 배운다) `docs/story/companions.md:80`
- 그 밤**(`torvan_daughter_left`): "그 손, 아직도 뻗고 있더군. 15년째. 누가 잡아 주길." / "내가 잡으면 그 애는 서른일곱 살 남자랑 사는 거다. 기다리면… 언젠가 해가 지면, 그 애는 아빠를 만나겠지. 늙은 아빠를." `docs/story/companions.md:92`
- · **떠난 경비병** · `torvan_left` · 바르탄 피난민들과 남는다. 경계가 영지를 삼키는 해, 피난민을 이끌고 남쪽으로 간다. 리네 소식은 끝까지 듣지 못한다(E1·E5면 마지막 줄: "그해 겨울, 수염 없는 남자를 찾는 소녀가 남쪽 마을에 왔다"). · `docs/story/companions.md:119`
- 2. 술 취한 남자: 「잔을 들어 올렸다. 누군가의 이름을 외치는 입 모양.」 / "Cup raised. Mouth shaped around someone's name." `docs/story/03_act3.md:86`
- · `torvan_left` + `world_sun_set` · 토르방은 바르탄 피난민들과 남쪽으로 갔다. 그해 겨울, 수염 없는 남자를 찾는 소녀가 남쪽 마을에 왔다. · Torvan went south with the Vartan refugees. That winter, a girl looking for a man without a beard came to a southern village. · `docs/story/03_act3.md:346`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md) | 기다리는 방 > 이름의 서고 | 8,26 | `nl_cornel` | 중립 | 꺼짐(`dead_nl_cornel`) | [nl_cornel](../04_Dialogue_Database/nl_cornel.md) | `data/maps/name_library.json:21` |

겉모습: 인형 설정 `{"accent": "#5a5a60", "accent2": "#2a2a30", "beard": "beard_short", "body_type": "body_m", "hair": "#4a4038", "hair_style": "hair_short", "outfit_parts": ["belt"], "skin": "#b89070", "tunic": "#3a4048", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_nl_cornel`](../10_World_State_and_Flags/flags_def.md#dead_nl_cornel) | [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 남자](../03_NPC_Database/nl_cornel.md)(`nl_cornel`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md) — 퀘스트 단계 lost (실패)<br>에필로그 `byroads/nl_verdict` — 에필로그 장면(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 nl_cornel

전체 분기: [nl_cornel](../04_Dialogue_Database/nl_cornel.md) · 기획 메모: 이름의 서고 — 죄를 잊으려고 이름을 판 왕의 서기. 되찾을지 말지 고르게 돕는다.

- 언제: 이름의 서고의 이름 없는 남자에게 말 걸기(칸 8,26) — 꺼짐(`dead_nl_cornel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nl_cornel_named`이면 → `named2`
- 말머리: `nl_cornel_free`이면 → `free2`
- 말머리: `nl_names_free`이면 → `choose`
- 말머리: `nl_cornel_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nl_cornel.md#node-greet) | 시작 | 남자는 번호표가 없습니다. 「나는 기다리는 게 아니라 [slow]쉬는 거요.[/slow] 이름이 없으니까 아무도 나를 안 찾소. 이렇게 편한 걸 왜 진작 몰랐을까.」 | `leave`, `no`, `what` |
| [no](../04_Dialogue_Database/nl_cornel.md#node-no) | `greet` 1번 | 「전혀.」 대답이 너무 빠릅니다. 남자의 손끝에 지워지지 않는 검댕이 묻어 있습니다. | `leave`, `what`, `what2` |
| [what](../04_Dialogue_Database/nl_cornel.md#node-what) | `greet` 2번; `no` 1번 | 「모르오. 그게 이 거래의 좋은 점이지. [smile]잊었다는 것도 거의 잊었소.[/smile]」 남자는 웃다가, 자기 손을 보고 웃음을 그칩니다. | `leave`, `what2` |
| [what2](../04_Dialogue_Database/nl_cornel.md#node-what2) | `no` 2번 성공; `what` 1번 성공; `again` 1번 성공 | 「…종이요. 종이를 태웠소. 그것만 남아 있소.」 남자가 손을 비빕니다. 「누가 나한테 태우라고 했고, 나는 태웠소. [drop]거기 뭐가 적혀 있었는지는, 이름하고 같이 두고 왔소.[/drop]」 | `leave`, `verdict` |
| [verdict](../04_Dialogue_Database/nl_cornel.md#node-verdict) | `what2` 1번; `what2` 3번 | 남자는 대답하지 않습니다. 숨소리만 조금 달라졌습니다. 「…내 이름을 찾게 되거든, 나한테 먼저 물어보시오. 주기 전에.」 | 끝 |
| [again](../04_Dialogue_Database/nl_cornel.md#node-again) | 시작 | 「아직 쉬는 중이오.」 남자는 검댕 묻은 손을 소매 속에 감춥니다. | `leave`, `what2` |
| [choose](../04_Dialogue_Database/nl_cornel.md#node-choose) | 시작 | 이름들이 모두 천장으로 돌아갔는데 병 하나만 남아 남자의 무릎 앞에 떠 있습니다. 남자는 받지도 밀지도 않습니다. 「물어보러 왔소? 그럼 물어보시오.」 | `free`, `own`, `take` |
| [own](../04_Dialogue_Database/nl_cornel.md#node-own) | `choose` 3번 | 남자는 오래 봅니다. 「[tired]내가 정하는 게 제일 무거운데.[/tired]」 그리고 손을 뻗습니다. 검댕 묻은 쪽입니다. | `take` |
| [take](../04_Dialogue_Database/nl_cornel.md#node-take) | `choose` 1번; `own` 1번 | 「[drop]코넬.[/drop]」 남자가 제 이름을 듣습니다. 얼굴이 단번에 열다섯 해를 먹습니다. 「…'왕은 백성의 끝을 세금이라 부를 수 없다.' 그렇게 시작했소. [slow]전부 기억나오.[/slow] 종이 좀 주시오. 태운 만큼 써야겠소.」 | 끝 |
| [free](../04_Dialogue_Database/nl_cornel.md#node-free) | `choose` 2번 | 「…그래도 된다고.」 남자가 숨을 내쉽니다. 이름은 불꽃처럼 한 번 흔들리고 꺼집니다. 남자는 일어나, 어디로 갈지 정하지 않은 사람의 걸음으로 계단을 봅니다. 「처음 뵙겠소.」 | 끝 |
| [named2](../04_Dialogue_Database/nl_cornel.md#node-named2) | 시작 | 코넬이 바닥에 엎드려 쓰고 있습니다. 종이가 벌써 무릎 높이입니다. 「말 걸지 마시오. 지금 [b]둘째 문단[/b]이오.」 | 끝 |
| [free2](../04_Dialogue_Database/nl_cornel.md#node-free2) | 시작 | 「혹시 우리 아는 사이요?」 남자가 [smile]즐거운 듯이[/smile] 묻습니다. 대답은 기다리지 않습니다. | 끝 |
| [leave](../04_Dialogue_Database/nl_cornel.md#node-leave) | `greet` 3번; `no` 2번 실패; `what` 1번 실패; `what` 2번; `what2` 2번; `again` 1번 실패 | 남자는 눈을 감습니다. 자는 것은 아닙니다. | 끝 |
