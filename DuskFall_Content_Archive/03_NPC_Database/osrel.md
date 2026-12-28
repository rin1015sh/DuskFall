# 천문원장 오스렐 (osrel)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 부원장 오스렐 |
| 영어 이름 | Osrel the Astronomer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `mage_square`, `ob_calc` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [옛 천문관](../02_World_and_Maps/old_observatory.md) |
| 처음 태도 | 적, 중립 |
| 전투 능력 | [부원장 오스렐](../08_Combat_and_Character_Database/monsters.md#osrel) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 fight, king, leave, seat, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **미친 시간** · 15년 전 강한 마법사 — 마법이 다시 차지 않은 채 굳지도 못한 이들 · 같은 주문·같은 말을 영원히 되풀이 · 황혼 물든 마법사, 오스렐 · `docs/story/00_overview.md:100`
- 자연 해넘이(아무도 해를 못 잡으면):** (플레이어가 3막 전에 **세 곳에서 따로 확인**할 수 있다 — [2-14] 올루네, [2-09] 오스렐의 15년 치 계산, [2-13] 닻을 끊은 관문 마을에서 깨자마자 눕는 사람들. 베스페론의 말은 네 번째 확인일 뿐이다.) 해가 진다. 경계 안 시간이 한꺼번에 흐른다. 깨어나는 사람 중 **죽기 직전에 멈췄던 이·오래 소모된 이는 죽는다**. 나머지는 15년 늦은 저녁을 산다. 올루네는 살아난다(이미 너무 약해졌다면 죽는다 — 2막 선택). `docs/story/00_overview.md:106`
- · **황혼 물든 천문원** (미친 마법사들) · 각자 다른 광기 — 일부는 왕을 지키고, 일부는 해를 자기가 잡으려 함 · 부원장 오스렐(엘프, 이세른의 옛 동료 — 위저드), 망령들 · 2막 천문관에서 이세른이 기억을 되찾으면 일부 대화 가능 · 기본 적대 · `docs/story/00_overview.md:206`
- 읽을거리 — 2층 계산실 벽 **「오스렐의 계산」**(조사 `osrel_calc`, 지능·비전 DC 13 — 성공 `unlock: ["knows_sunset_cost"]`; 이세른이 기억을 되찾았으면 자동): `docs/story/02_act2.md:230`
- 전투: `ob_stacks` — 황혼 물든 마법사×3, Lv7 / `ob_calc` — 마법사×3 + 오스렐, Lv7. **해법:** ① 정면 ② 관측대 렌즈로 멈춘 해의 빛을 모아 계산실 창으로(손재주 DC 14 — 불 표면 + 빛 → 그림자 계열 약화) ③ 오스렐 설득(이세른 기억 되찾은 뒤) ④ 계단 병목에 기름(서고 램프 기름통 2). `docs/story/02_act2.md:239`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 76,75 | `osrel_square` | 중립 | 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`) | [st_osrel_square](../04_Dialogue_Database/st_osrel_square.md) | `data/maps/calledan.json:3372` |
| [옛 천문관](../02_World_and_Maps/old_observatory.md) | (이름 없는 구역 `calc_room`) > 계산실 | 134,4 | `osrel` | 적 | 항상 | — | `data/maps/old_observatory.json:431` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel) | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)<br>대화 [osrel](../04_Dialogue_Database/osrel.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `osrel` — 이름의 책에 적힘 |
| [`spared_osrel`](../10_World_State_and_Flags/flags_stuv.md#spared_osrel) | 이름의 책 `osrel` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [osrel/yield](../04_Dialogue_Database/osrel.md#node-yield) | 평화: 천문원장 오스렐이(가) 중립이 됨 |
| [osrel/refuse](../04_Dialogue_Database/osrel.md#node-refuse) | **전투 시작/적대**: 천문원장 오스렐와 그 세력 |

## 상황별 대사 전문

### 대화 st_osrel_square

전체 분기: [st_osrel_square](../04_Dialogue_Database/st_osrel_square.md)

- 언제: 왕도 칼레단의 부원장 오스렐에게 말 걸기(칸 76,75) — 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_osrel_square.md#node-greet) | 시작 | 오스렐이 분필로 광장 돌바닥에 원을 그리다가, 굳은 아이의 발끝에서 선을 멈춥니다. 「…이 아이를 옮기지 않고는 원이 닫히지 않는군. 열다섯 해 전에는 옮기라고 했을 거요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_osrel_square.md#node-q0) | `greet` 1번 | 「원을 비뚤게 그리면 되오. 계산은 내가 고생하면 되고.」 그가 아이를 비켜 선을 구부립니다. | — |

### 대화 osrel

전체 분기: [osrel](../04_Dialogue_Database/osrel.md) · 기획 메모: [2-09] 계산실의 부원장 오스렐. 이세른이 기억을 되찾았을 때만 말이 통한다. 역사·비전 DC 15 — 성공하면 물러남(osrel_withdrew), 실패하면 전투.

- 언제: 구역 진입: 옛 천문관 구역 「calc_room」(`calc_room`) · 필요한 인물 `osrel` · 우선순위 5 — `isern_memory_restored` 그리고 [동행: isern] 그리고 꺼짐(`dead_osrel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/osrel.md#node-greet) | 시작 | 벽을 긁던 분필 소리가 멎습니다. 벽을 보고 있던 엘프가 천천히 돌아섭니다. 얼마나 썼는지 손끝이 온통 하얗습니다. 「[surprise]…이세른? 계산이 틀렸어. [tremble]틀렸다고.[/tremble] 15년째 다시 하고 있는데, 답이 같아.[/surprise]」 | `refuse`, `yield` |
| [yield](../04_Dialogue_Database/osrel.md#node-yield) | `greet` 1번 성공; `greet` 2번 성공; `greet` 4번 | 이세른: 「오스렐. 네 셈은 맞았어. [slow]틀린 건 그걸 자랑스러워한 나야.[/slow]」 오스렐이 분필을 떨어뜨리고 소리 없이 웁니다. 다른 마법사들의 손도 하나둘 멎습니다. 「[tired]…그럼 이제, [whisper]그만 써도 되나.[/whisper][/tired]」 그러고는 벽에서 물러나 바닥에 주저앉습니다. | 끝 |
| [refuse](../04_Dialogue_Database/osrel.md#node-refuse) | `greet` 1번 실패; `greet` 2번 실패; `greet` 3번 | 「[angry]아니야. [tremble]아니야![/tremble] 넌 이세른이 아니야. 이세른이라면 틀렸다고 했을 거야.[/angry]」 벽의 숫자들이 황혼빛으로 타오릅니다. 「[shout]지우지 마! 거의 다 됐어![/shout]」 | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [calledan_factions/osrel](../04_Dialogue_Database/calledan_factions.md#node-osrel) | — | 「[tired]…계산이 틀렸어, 이세른. 답이 늘 같아.[/tired]」 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 60% — 「오스렐 — 자리를 바꾼다」 | 계산은 이미 끝났습니다. 여러분 자리도 정해 두었고요. | `data/monsters/osrel.json:1` |
| HP 30% — 「오스렐 — 마지막 수식」 | 한 줄만, 한 줄만 더 쓰면 돼! | `data/monsters/osrel.json:1` |

## 이름의 책에 적히는 줄(죽으면)

> 계산은 틀렸다. 검산을 못 했다.

`data/content/name_lines.json:50`
