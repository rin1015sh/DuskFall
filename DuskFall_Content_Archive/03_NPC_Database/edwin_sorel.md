# 옛 원장 에드빈 (edwin_sorel)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 옛 원장 에드빈, 원장 에드빈 |
| 영어 이름 | Edwin, the Old Abbot |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `noon_kept` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_edwin_sorel`](../10_World_State_and_Flags/flags_def.md#dead_edwin_sorel)이(가) 켜진다. |
| 관련 퀘스트 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md)(퀘스트 단계 truth); [두 원장](../05_Quest_Database/sq_two_abbots.md)(퀘스트 단계 broken (완료), 퀘스트 단계 dark (완료), 퀘스트 단계 edwin, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 재 창고 | 182,60 | `edwin` | 중립 | 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`) | [nh_edwin](../04_Dialogue_Database/nh_edwin.md) | `data/maps/noonhold.json:143` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 정오의 방 > 정오의 방 | 172,37 | `edwin_noon` | 중립 | `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`) | [nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md) | `data/maps/noonhold.json:156` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 거울 뜰 | 40,30 | `edwin_court` | 중립 | `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`) | [nh_edwin_after](../04_Dialogue_Database/nh_edwin_after.md) | `data/maps/noonhold.json:169` |

겉모습: 인형 설정 `{"accent": "#f0e0a8", "accent2": "#a8742a", "beard": "beard_full", "hair": "#d8d8d0", "hair_style": "hair_long", "outfit_parts": ["stole"], "skin": "#c8a080", "tunic": "#8a8478"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_edwin_sorel`](../10_World_State_and_Flags/flags_def.md#dead_edwin_sorel) | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건<br>이름의 책 `edwin_sorel` — 이름의 책에 적힘 |
| [`spared_edwin_sorel`](../10_World_State_and_Flags/flags_stuv.md#spared_edwin_sorel) | 이름의 책 `edwin_sorel` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 nh_edwin

전체 분기: [nh_edwin](../04_Dialogue_Database/nh_edwin.md) · 기획 메모: 지하에 갇힌 옛 원장. 하룬의 사정과 거울 둘을 알려 준다.

- 언제: 한낮 수도원의 옛 원장 에드빈에게 말 걸기(칸 182,60) — 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_edwin.md#node-greet) | 시작 | 늙은 수사가 촛토막 하나를 켜 놓고, 벽에 비친 제 그림자를 바라보고 있습니다. 「이리 오게. 앉아. 여기가 이 집에서 그늘이 드는 마지막 방이야.」 | `harun`, `why` |
| [why](../04_Dialogue_Database/nh_edwin.md#node-why) | `greet` 1번 | 에드빈은 손톱으로 촛농을 떼어 내며 이야기합니다. 「[sad]해가 흔들린 밤에 거울에 담요를 덮었어. 그냥 추워 보여서. 하룬이 울더군. 브란을 죽이는 거라고. 브란은 농사꾼 신이야. 일 끝나면 밥 먹고 자라는 신이지. 하루가 안 끝나면 그 양반이 제일 힘들어.[/sad]」 | `harun` |
| [harun](../04_Dialogue_Database/nh_edwin.md#node-harun) | `greet` 2번; `why` 1번 | 「[sad]황혼 때 애들을 잃었어. 밭에 있다가. 저녁 먹으러 들어오라고 부른 참이었지. [slow]저녁이라는 말을 그 뒤로 안 써.[/slow][/sad]」 바람도 없는데 촛불이 한 번 누웠다가 일어납니다. 「[tired]나쁜 사람이면 쉬웠을 텐데. 그 방 [gold]거울 둘[/gold]을 벽으로 돌려 놓게. 빛이 줄면 말이 들릴지도 몰라.[/tired]」 | `free` |
| [free](../04_Dialogue_Database/nh_edwin.md#node-free) | `harun` 1번 | 에드빈이 초를 불어 끄더니, 남은 토막을 소매 속에 잘 챙겨 넣습니다. 「아껴야지. 이제 쓸 데가 생길 텐데. 자네가 앞서게. 나는 거울 앞에서 기다리지. 그 사람이 조용해지면.」 | — |

### 대화 nh_edwin_noon

전체 분기: [nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md) · 기획 메모: 두 원장의 끝 — 거울을 덮거나(수도원에 저녁) 깨뜨린다(수도원이 빈다).

- 언제: 한낮 수도원의 옛 원장 에드빈에게 말 걸기(칸 172,37) — `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_edwin_noon.md#node-greet) | 시작 | 에드빈이 팔에 담요를 걸친 채 큰 거울 앞에 서 있습니다. 아직 마음을 정하지 못한 모양입니다. 「[wary]덮으면 저녁이 와. 이 집 애들은 겁을 낼 거야. 나도 좀 무섭고. 깨면 다시는 켤 수 없지. 켤 마음도 없어지고. 나는 늙어서 어느 쪽이 나은지 모르겠네.[/wary]」 | `cover`, `smash` |
| [cover](../04_Dialogue_Database/nh_edwin_noon.md#node-cover) | `greet` 1번 | 담요가 거울을 덮자 창이 [red]붉게[/red] 물듭니다. 아래층에서 누가 비명을 지르다가 그칩니다. 에드빈은 종 방망이를 찾아 들고 가서 녹슨 밥 종을 세 번 칩니다. 그러고는 그 방망이를 당신에게 내밉니다. 「[smile]나는 숟가락으로 쳐도 돼.[/smile]」 | — |
| [smash](../04_Dialogue_Database/nh_edwin_noon.md#node-smash) | `greet` 2번 | 거울이 깨지는데, 유리가 아니라 물이 깨지는 것 같은 소리가 납니다. 빛은 바닥에 쏟아졌다가 그대로 스며들어 [fade]사라집니다.[/fade] 수사들이 하나씩 올라와 맨 벽을 보고 가더니, 그날로 짐을 쌉니다. 이곳에 남기는 것은 유니가 외우던 이름들뿐이라, 모두 돌판에 새겨 두었습니다. 맨 나중에 내려가는 사람은 담요를 두른 에드빈입니다. | — |

### 대화 nh_edwin_after

전체 분기: [nh_edwin_after](../04_Dialogue_Database/nh_edwin_after.md)

- 언제: 한낮 수도원의 원장 에드빈에게 말 걸기(칸 40,30) — `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: `nh_harun_slain`이면 → `b`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/nh_edwin_after.md#node-a) | 시작 | 에드빈이 뜰 계단에 앉아 국을 먹고 있습니다. 수사들도 띄엄띄엄 떨어져 앉아 모두 같은 하늘을 올려다봅니다. 「[sad]하룬은 부엌에 있어. 그릇을 씻네. 씻은 걸 또 씻어. 스물두 개는 따로 엎어 두더군. [slow]쓰지 말라고.[/slow][/sad]」 | — |
| [b](../04_Dialogue_Database/nh_edwin_after.md#node-b) | 시작 | 에드빈이 뜰 계단에 앉아 국을 먹고 있습니다. 옆에는 아무도 없는데, 국을 담은 그릇이 하나 더 놓여 있습니다. 「[sad]하룬 거야. 묻기는 저 솔밭에 묻었는데, 저녁은 줘야지.[/sad]」 | — |

## 이름의 책에 적히는 줄(죽으면)

> 한낮에도 저녁 기도를 외웠다.

`data/content/name_lines.json:11`
