# 원장 하룬 벨 (harun_vell)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 원장 하룬 벨 |
| 영어 이름 | Harun Vell, the Abbot |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `noon_abbot` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [원장 하룬 벨](../08_Combat_and_Character_Database/monsters.md#abbot_harun) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_harun_vell`](../10_World_State_and_Flags/flags_def.md#dead_harun_vell), [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down), [`nh_harun_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_slain)이(가) 켜진다. |
| 관련 퀘스트 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md)(퀘스트 단계 truth); [두 원장](../05_Quest_Database/sq_two_abbots.md)(퀘스트 단계 bright (완료), 퀘스트 단계 choose, 퀘스트 단계 slain, 퀘스트 단계 yielded, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 살로메·하룬 전투 외침 · 평소 존대가 전투에서 반말로 바뀐다. 의도로 살리려면 바뀌는 순간의 한 줄을 둔다 · `docs/story/VOICE_GUIDE.md:352`
- · R6 한낮 수도원 `noonhold` · 됨 — 80×92 + 본당 세 층·지하 재 창고·잠긴 보물 굴. 정문·마른 협곡·벼랑길 셋으로 오른다. 언덕길에서 · `sq_pilgrims`·`sq_wyvern`·`sq_two_abbots` · 일곱 거울 · 와이번 둥지 · tests/test_noonhold.gd · 시뮬(보통 하룬 92%·와이번 94%, 어려움 42%·62%) · `docs/content_expansion/DESIGN.md:114`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 정오의 방 > 정오의 방 | 174,35 | `abbot_harun` | 중립 | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`) | [nh_harun](../04_Dialogue_Database/nh_harun.md) | `data/maps/noonhold.json:259` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_harun_vell`](../10_World_State_and_Flags/flags_def.md#dead_harun_vell) | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `harun_vell` — 이름의 책에 적힘 |
| [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) | 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) — 대화 뒤 한마디 조건(iren)<br>대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 4 — 선택지 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) — 인물·적 등장 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_2)(`abbot_guard_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror` — 장치 사용 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 맵 변화 `nh_harun_down` — 맵 변화: unlock<br>[한낮 수도원](../02_World_and_Maps/noonhold.md) 출입 제한 구역 `noon_dorm` — 출입 허락 조건<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 시작<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 choose |
| [`nh_harun_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_slain) | 대화 [nh_edwin_after](../04_Dialogue_Database/nh_edwin_after.md) — 시작 노드 갈림(b)<br>퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md) — 퀘스트 단계 slain |
| [`spared_harun_vell`](../10_World_State_and_Flags/flags_stuv.md#spared_harun_vell) | 이름의 책 `harun_vell` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [nh_harun/yield](../04_Dialogue_Database/nh_harun.md#node-yield) | 평화: 세력 `noon_abbot` 전체이(가) 중립이 됨 |
| [nh_harun/rage](../04_Dialogue_Database/nh_harun.md#node-rage) | **전투 시작/적대**: 세력 `noon_abbot` |

## 상황별 대사 전문

### 대화 nh_harun

전체 분기: [nh_harun](../04_Dialogue_Database/nh_harun.md) · 기획 메모: 보스. 증거·수사들의 침묵·아이들 이야기로 멈추게 하거나, 손잡거나, 싸운다. 아이들 이야기(에드빈을 풀어 준 뒤)는 판정이 없다.

- 언제: 한낮 수도원의 원장 하룬 벨에게 말 걸기(칸 174,35) — 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`)
- 언제: 구역 진입: 한낮 수도원 구역 「정오의 방」(`noon_room`) · 필요한 인물 `abbot_harun` — 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_harun_kept`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nh_harun_kept`이면 → `after`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_harun.md#node-greet) | 시작 | 방 한가운데로 빛이 쏟아지고, 돌판 앞에 선 사람이 당신을 보며 웃습니다. 눈 밑이 검은 것을 보니 오랫동안 못 잔 것이 분명합니다. 「[smile]왔군요. 겁먹지 말고, 손을 여기 올려 봐요. 왼손. 옳지. [b]이번에는[/b] 멈출 거예요. 이번에는 거울을 반 뼘 뒤로 물렸거든요.[/smile]」 | `back`, `count`, `deal`, `deal_yol`, `rage`, `tl_own_light`, `yield` |
| [count](../04_Dialogue_Database/nh_harun.md#node-count) | `greet` 1번 | 하룬의 웃음이 얼굴에 그대로 굳어 버립니다. 「[sad]…세고 있었어요? 나도 세요. 자려고 누우면. [tremble]그런데 여기선 아무도 못 자요. 밝아서.[/tremble][/sad]」 | `back`, `rage`, `supper`, `tl_counting`, `yield` |
| [supper](../04_Dialogue_Database/nh_harun.md#node-supper) | `count` 2번; `tl_counting` 1번 | 하룬이 손으로 돌판을 짚습니다. 그러지 않으면 서 있기 힘든 것 같습니다. 「[sad]내가 불렀어요. 들어오라고. [slow]저녁이라고.[/slow] 그 말만 안 했으면 아직 낮이었을 거예요. 아직 밭에 있을 거고요. [tremble]흙투성이로.[/tremble][/sad]」 | `rage`, `yield` |
| [yield](../04_Dialogue_Database/nh_harun.md#node-yield) | `greet` 2번 성공; `greet` 3번 성공; `count` 1번 성공; `supper` 1번; `tl_own_light` 1번 | 하룬이 쥐고 있던 거울 끈을 놓습니다. 빛이 반 뼘쯤 비껴 나가 애꿎은 벽을 데웁니다. 그는 돌판 앞에 무릎을 꿇고, 타 버린 손자국 하나에 제 손을 맞춰 봅니다. 크기가 다르자, [slow]그 옆의 것에도 맞춰 봅니다.[/slow] | — |
| [deal_yol](../04_Dialogue_Database/nh_harun.md#node-deal_yol) | `greet` 4번 | 하룬이 종을 한 번 치자, 욜이 신을 벗고 제 발로 걸어 올라옵니다. 그는 당신을 보고 고개를 숙입니다. 고맙다는 뜻인 모양입니다. 당신은 약속대로 문 쪽을 보고 서 있습니다. [red]빛은 이번에도 표식에서 멈추지 않습니다.[/red] 등 뒤에서 하룬이 거울을 반 뼘 더 물리는 소리가 들립니다. 「[whisper]다음에는.[/whisper]」 | — |
| [deal](../04_Dialogue_Database/nh_harun.md#node-deal) | `greet` 5번 | 하룬은 안을 보지도 않고 서랍을 통째로 빼서 내밉니다. 「[smile]값이라. 가져가요. 여기선 돈 쓸 저녁이 없으니까. 거울을 여섯 장 더 주문할 거예요. 산 아래까지 비치게. [slow]다들 무섭지 않게.[/slow][/smile]」 | — |
| [rage](../04_Dialogue_Database/nh_harun.md#node-rage) | `greet` 2번 실패; `greet` 3번 실패; `greet` 6번; `greet` 8번 실패; `count` 1번 실패; `count` 3번 | 하룬이 거울 끈을 주먹에 감아쥡니다. 「그만두면 해가 져요. 눈 돌리지 마세요. 보고 있으면 안 져요. 보고 있으면— [shake]보라고.[/shake] [shout]보라니까! 고개 들어![/shout]」 거울 일곱 장이 한꺼번에 당신 쪽으로 돌아갑니다. | 끝 |
| [back](../04_Dialogue_Database/nh_harun.md#node-back) | `greet` 7번; `count` 4번 | 「[smile]기다릴게요. 천천히 와요. 나는 여기 있을게요. [slow]늘 낮이니까.[/slow][/smile]」 | 끝 |
| [after](../04_Dialogue_Database/nh_harun.md#node-after) | 시작 | 하룬은 거울을 닦고 있습니다. 그림자 하나 없이 환한 방인데, 이상하게도 그 사람만 흐릿해 보입니다. | — |
| [tl_own_light](../04_Dialogue_Database/nh_harun.md#node-tl_own_light) | `greet` 8번 성공 | 하룬이 당신의 빛 위에 손을 올립니다. 데지 않습니다. 그는 제 손바닥을 뒤집어 보고, 돌판에 타 버린 손자국 스물두 개를 봅니다. 「[sad]…[slow]안 뜨거울 수도 있었군요.[/slow][/sad]」 | `yield` |
| [tl_counting](../04_Dialogue_Database/nh_harun.md#node-tl_counting) | `count` 5번 | 하룬이 소리 없이 입술만 움직입니다. 이름을 하나씩 불러 보는 모양인데, 열일곱에서 멈춥니다. 「[sad]…다섯은 모르겠어요. 물어본 적이 없어요. [tremble]아이들이었는데.[/tremble][/sad]」 | `supper` |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「하룬 — 그림자를 거둔다」 | 정오에는 그림자가 없다. 너희 것도 내놔라. | `data/monsters/abbot_harun.json:1` |

## 이름의 책에 적히는 줄(죽으면)

> 그늘을 죄라고 가르쳤다. 그늘에 묻었다.

`data/content/name_lines.json:20`
