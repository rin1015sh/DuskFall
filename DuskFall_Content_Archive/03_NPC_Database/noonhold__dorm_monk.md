# 숙사 지기 수사 (noonhold.dorm_monk)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 숙사 지기 수사 |
| 영어 이름 | Keeper of the Dormitory |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `noon_monks` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [한낮의 파수 수사](../08_Combat_and_Character_Database/monsters.md#noon_warden) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md)(퀘스트 단계 told, 퀘스트 단계 truth) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 멈춘 저녁 속에 갇힌 사람들은 죽지도 늙지도 않은 채 조금씩 '남은 시간'을 빼앗기고 있다. 해를 묶은 일곱 개의 **닻**이 15년 만에 무너지기 시작했고, `docs/story/00_overview.md:14`
- · B1-1 · **바르탄 영지의 헌납** · **`act1_refugees_saved`** / **`act1_refugees_given`** / **`act1_odric_blackmailed`** · 구함: 피난민이 경계 안 '새 피난처'를 꾸림(2막 허브 상인·치유사), 바르탄 영지가 삼켜지기 시작. 넘김: 저녁의 집이 2막 은신처·상점, 이렌 동행, 넘겨진 피난민들이 호박 평원에 굳어 있음(아는 얼굴). 협박: 저녁의 집 빚쟁이가 2막에 습격, 장원 지하실의 오르소 영입 · `docs/story/00_overview.md:240`
- · 레오닉 — 점등인 = 거두는 '손', 옛 신하 · **받아들임** · 점등인 **카일렌 모르**: 칼레단 궁정 점등관. 해 질 녘마다 궁의 등을 켜던 사람이 이제 저녁에 사람을 거둔다. 3막 해시계탑 문지기(새 몬스터, CR 9). 레오닉의 눈을 빌린 이유는 경계 밖을 보기 위해 — 헌납할 마을을 고르려고 · `docs/story/00_overview.md:297`
- · 11 · 기존 콘텐츠(감시탑·잿개울·캠프)가 자리 잡음 · **통과** · 감시탑 [1-01]~[1-05](고블린 대화 개정·비문=이세른), 잿개울 [1-08]~[1-S03](통행소=티스, 사당=브루나), 캠프지기=우르사. 브리엔·오렌 정리는 engine_needs 7절 · `docs/story/00_overview.md:416`
- · `act1_refugees_saved` · [2-02] 경계를 함께 넘은 피난민들이 버려진 물방앗간에 **새 피난처**. 상인·치유사·이다·보르스(살렸으면). 바르탄 영지가 경계에 삼켜지기 시작했다는 소식(레오닉 계약을 깨면 더 빨리). · `docs/story/02_act2.md:48`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | (이름 없는 구역 `noon_dorm`) > 수사 숙사 | 172,7 | `dorm_monk` | 중립 | 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `data/maps/noonhold.json:247` |

겉모습: 인형 설정 `{"accent": "#f0e0a8", "accent2": "#a8742a", "outfit_parts": ["stole"], "tunic": "#d8c48a"}` · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

## 상황별 대사 전문

### 대화 nh_monk

전체 분기: [nh_monk](../04_Dialogue_Database/nh_monk.md) · 기획 메모: 수사들. 명부와 재를 보여 주면 창을 내린다(nh_monks_told — 문이 열리고 하룬의 호위가 사라진다).

- 언제: 한낮 수도원의 한낮의 파수 수사에게 말 걸기(칸 35,50) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)
- 언제: 한낮 수도원의 한낮의 파수 수사에게 말 걸기(칸 41,50) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)
- 언제: 한낮 수도원의 한낮의 파수 수사에게 말 걸기(칸 36,48) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)
- 언제: 한낮 수도원의 한낮의 수사에게 말 걸기(칸 42,47) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)
- 언제: 한낮 수도원의 한낮의 수사에게 말 걸기(칸 35,17) — 꺼짐(`nh_mirror_broken`)
- 언제: 한낮 수도원의 한낮의 수사에게 말 걸기(칸 47,19) — 꺼짐(`nh_mirror_broken`)
- 언제: 한낮 수도원의 숙사 지기 수사에게 말 걸기(칸 172,7) — 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`)
- 언제: 한낮 수도원의 저녁을 보는 수사에게 말 걸기(칸 41,43) — (`nh_mirrors_dark` 또는 `nh_mirror_broken`)
- 언제: 한낮 수도원의 저녁을 보는 수사에게 말 걸기(칸 37,41) — (`nh_mirrors_dark` 또는 `nh_mirror_broken`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`nh_mirrors_dark` 또는 `nh_mirror_broken`)이면 → `dusk`
- 말머리: `nh_mirrors_bright`이면 → `bright`
- 말머리: `nh_monks_told`이면 → `after`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_monk.md#node-greet) | 시작 | 수사가 눈을 가늘게 뜨고 당신을 봅니다. 이곳 사람들은 다들 저런 눈을 하고 있습니다. 「한낮의 평화를. 눈이 아프면 익숙해집니다.」 | `silent`, `told`, `where` |
| [where](../04_Dialogue_Database/nh_monk.md#node-where) | `greet` 3번 | 수사가 손가락으로 천장을 가리킵니다. 「정오로요. 내려오는 걸 못 봤으니, 산 너머로 갔겠지요.」 그렇게 말해 놓고는 스스로도 이상한지 고개를 갸웃합니다. | — |
| [silent](../04_Dialogue_Database/nh_monk.md#node-silent) | `greet` 1번 실패 | 「[wary]원장님께 여쭤 보겠습니다.[/wary]」 그런데 수사는 여쭤 보러 가지 않습니다. 당신에게 등을 돌리고, 이미 깨끗한 바닥을 자꾸 쓸기만 합니다. | 끝 |
| [told](../04_Dialogue_Database/nh_monk.md#node-told) | `greet` 1번 성공; `greet` 2번 | 수사가 재 묻은 단추를 받아 듭니다. 처마에서 누구나 사는 나무 단추인데, 그의 옷에도 똑같은 것이 달려 있습니다. 그가 빗자루를 놓자 회중석에서 한 사람이 더 일어섭니다. 아무도 소리치지 않습니다. 그런데 위층에서 [slow]창을 내려놓는 소리가 하나씩, 하나씩[/slow] 들려옵니다. | — |
| [after](../04_Dialogue_Database/nh_monk.md#node-after) | 시작 | 「원장님은 아직 위에 계십니다. 우리는… 올라갈 수가 없어요. [tremble]올라가면 그분이 옳다고 할까 봐요.[/tremble]」 | — |
| [dusk](../04_Dialogue_Database/nh_monk.md#node-dusk) | 시작 | 수사가 뜰 끝에 서서 하늘을 봅니다. 거울이 꺼지고 나니 하늘은 붉습니다. 「[surprise]저게 [gold]저녁[/gold]입니까?[/surprise]」 다 큰 어른이 꼭 아이처럼 묻습니다. 늘 가늘게 뜨고 있던 눈도 이제는 활짝 뜨여 있습니다. 「[smile]…생각보다 안 무섭네요.[/smile]」 | — |
| [bright](../04_Dialogue_Database/nh_monk.md#node-bright) | 시작 | 수사의 눈가가 짓물렀습니다. 눈을 붙인 지 며칠은 된 것 같습니다. 「[tired]원장님께서 거울을 더 닦으라 하셨습니다. 밤에도요. [slow]밤이 없으니까요.[/slow][/tired]」 | — |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | noon_dorm | 숙사입니다. 순례자는 아래층까지만 드십시오. |
