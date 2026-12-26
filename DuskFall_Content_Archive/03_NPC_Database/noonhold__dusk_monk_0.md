# 저녁을 보는 수사 (noonhold.dusk_monk_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁을 보는 수사 |
| 영어 이름 | Brother Watching the Dusk |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `noon_monks` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md)(퀘스트 단계 told, 퀘스트 단계 truth) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 거울 뜰 | 41,43 | `dusk_monk_0` | 중립 | (`nh_mirrors_dark` 또는 `nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `data/maps/noonhold.json:275` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 거울 뜰 | 37,41 | `dusk_monk_1` | 중립 | (`nh_mirrors_dark` 또는 `nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `data/maps/noonhold.json:287` |

겉모습: 인형 설정 `{"accent": "#f0e0a8", "accent2": "#a8742a", "hair": "#6a3a1e", "outfit_parts": ["stole"], "skin": "#c8a080", "tunic": "#d8c48a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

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
