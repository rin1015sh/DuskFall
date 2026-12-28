# 로완의 누이 리스 (amber_fields.lis_mill)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 로완의 누이 리스 |
| 영어 이름 | Lis, Rowan's Sister |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **저녁의 집** (황혼 숭배단의 얼굴) · 모든 죽어 가는 이·낙인자를 경계 안으로. 베스페론이 신이 되면 모두 돌려받는다고 믿음 · 원장 세레이 담(인간, 옛 올루네 사제 — 프리스트), 기사 이렌 콜 · 1막 헌납을 도울 때(`act1_refugees_given`), 2막 본원에서 협조 · 헌납을 막음, 2막 본원 폭로(`house_kept_freed`) · `docs/story/00_overview.md:202`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 물방앗간 > 버려진 물방앗간 | 30,111 | `lis_mill` | 중립 | `act1_refugees_saved` 그리고 `wl_saved` | [sq_rowan](../04_Dialogue_Database/sq_rowan.md) | `data/maps/amber_fields.json:794` |

겉모습: 인형 설정 `{"hair": "#6a4a2a", "skin": "#d8b090", "tunic": "#7a5a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_rowan

전체 분기: [sq_rowan](../04_Dialogue_Database/sq_rowan.md) · 기획 메모: 우물의 아이 — 바르탄 캠프(할머니 곁)와 2막 낡은 방앗간.

- 언제: 호박 평원의 로완의 누이 리스에게 말 걸기(칸 30,111) — `act1_refugees_saved` 그리고 `wl_saved`
- 언제: 호박 평원의 로완에게 말 걸기(칸 29,111) — `act1_refugees_saved` 그리고 (`wl_saved` 또는 `wl_gone`)
- 언제: 바르탄 영지의 로완에게 말 걸기(칸 50,106) — `wl_out`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `camp`
- 말머리: `wl_met`이면 → `again`
- 말머리: `act2_started` 그리고 `wl_gone`이면 → `taken`
- 말머리: `act2_started`이면 → `mill`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [camp](../04_Dialogue_Database/sq_rowan.md#node-camp) | 시작 | 로완이 담요를 두른 채 간장독 옆에서 불을 쬐고 있습니다. 「할머니가요, 자꾸 먹여요. [smile]살려 주세요.[/smile]」 | `bye`, `sis` |
| [sis](../04_Dialogue_Database/sq_rowan.md#node-sis) | `camp` 1번 | 「동쪽 문에서 봤다는 사람이 있어요.」 아이가 무릎을 끌어안습니다. 「누나는 내 노래 들으면 화낼 거예요. [sad]들킨다고. 만날 그래요.[/sad]」 | `bye` |
| [mill](../04_Dialogue_Database/sq_rowan.md#node-mill) | 시작 | 방앗간 벽에 기대앉은 두 사람이 같은 노래를 부르고 있습니다. 이제는 멈추지 않고 끝까지 갑니다. 로완이 손을 흔듭니다. 「[smile]누나, 저 사람이야! 우물에서 음 틀린 사람![/smile]」 | `both` |
| [both](../04_Dialogue_Database/sq_rowan.md#node-both) | `mill` 1번; `mill` 2번 | 누나라는 사람이 일어나 허리를 깊이 숙입니다. 고개를 들지 않고 말합니다. 「[shake]얘가 노래를 멈춘 적이 있었냐고 물었더니, 한 번도 없었대요.[/shake] 누가 들어 줘서 그랬대요.」 그가 당신 손에 묵직한 것을 쥐여 줍니다. 동생의 몸값으로 모으던 돈이라고 합니다. | `keep`, `takeit` |
| [keep](../04_Dialogue_Database/sq_rowan.md#node-keep) | `both` 1번 | 누나가 고개를 듭니다. 동생과 똑같은 표정으로 웃습니다. 「[smile]그럼 밥이라도 드세요.[/smile]」 배낭에 꾸러미 하나가 슬쩍 들어와 있습니다. | 끝 |
| [takeit](../04_Dialogue_Database/sq_rowan.md#node-takeit) | `both` 2번 | 누나가 한시름 놓은 얼굴을 합니다. | 끝 |
| [taken](../04_Dialogue_Database/sq_rowan.md#node-taken) | 시작 | 로완이 방앗간 벽에 혼자 기대앉아 있습니다. 손목에 쇠에 쓸린 자국이 있습니다. 「행렬에서 누나를 찾았어요. 누나가 저를 먼저 밀어냈고요.」 아이는 한 소절을 부르고 멈춥니다. 「[sad]다음을 부를 사람이 없어요.[/sad]」 | `sing`, `sorry` |
| [sing](../04_Dialogue_Database/sq_rowan.md#node-sing) | `taken` 1번 | 당신의 음은 조금 틀렸습니다. 아이가 울다가 웃습니다. 「[smile]거기 틀렸어요.[/smile]」 그러고는 끝까지 같이 부릅니다. | 끝 |
| [sorry](../04_Dialogue_Database/sq_rowan.md#node-sorry) | `taken` 2번 | 「우물에서 안 나왔으면 누나는 몰랐을 거예요. [slow]제가 어디 있는지.[/slow] 그러니까 늦은 거 아니에요.」 아이가 어른처럼 말합니다. 그게 제일 마음에 걸립니다. | 끝 |
| [again](../04_Dialogue_Database/sq_rowan.md#node-again) | 시작 | 로완이 손을 흔듭니다. 흥얼거리던 노래를 멈추지는 않습니다. | 끝 |
| [bye](../04_Dialogue_Database/sq_rowan.md#node-bye) | `camp` 2번; `sis` 1번 | 아이가 고개를 끄덕이고, 그릇에 남은 국을 마저 마십니다. | 끝 |
