# 과부 이다 (ida)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 과부 이다 |
| 영어 이름 | Ida the Widow |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_ida`](../10_World_State_and_Flags/flags_def.md#dead_ida)이(가) 켜진다. |
| 관련 퀘스트 | [마지막 인사](../05_Quest_Database/cq_tis.md)(퀘스트 단계 told, 퀘스트 단계 voiced) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 선: 할다(상점 `shop_mill` — 기본 보급), 피난민 치유사 **오세**(부활·치료 — 캠프지기 기능 일부), 과부 이다(살아 있음), 보르스(`torvan_captain_spared`면 — "술 끊었다." 통찰 12: 거짓말이다) `docs/story/02_act2.md:97`
- · 티스 · [1-09] 다리 통행소 · 고자질하면 `tis_fled_toll` → [1-14] 캠프에서 과부 이다 곁에 있음 · `docs/story/01_act1.md:49`
- 등장: 피난민들(중립 NPC 무리 — 바크만), 과부 이다(인간, friendly), 늙은 보르스 데일(인간 퇴역 경비대장, indifferent, 술에 취함), 앓는 아이 미오와 그 어머니(friendly), 레오닉(→[1-15]) `docs/story/01_act1.md:354`
- [C-티스-1] 속은 과부 — 이다가 티스를 알아본다("그때 남편 목소리 들려준 분!"). `tis_in_party` 필요. `docs/story/01_act1.md:360`
- 등장: 과부 이다(인간, friendly) `docs/story/companions.md:144`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 16,116 | `ida` | 중립 | `act1_refugees_saved` | [st_ida_mill](../04_Dialogue_Database/st_ida_mill.md) | `data/maps/amber_fields.json:862` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 58,104 | `ida` | 중립 | 항상 | [tis_ida](../04_Dialogue_Database/tis_ida.md) | `data/maps/vartan_march.json:116` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_ida`](../10_World_State_and_Flags/flags_def.md#dead_ida) | 이름의 책 `ida` — 이름의 책에 적힘 |
| [`spared_ida`](../10_World_State_and_Flags/flags_stuv.md#spared_ida) | 이름의 책 `ida` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 st_ida_mill

전체 분기: [st_ida_mill](../04_Dialogue_Database/st_ida_mill.md)

- 언제: 호박 평원의 과부 이다에게 말 걸기(칸 16,116) — `act1_refugees_saved`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_ida_mill.md#node-greet) | 시작 | 이다가 방앗간 문틀에 못을 박고 있습니다. 못 하나가 벌써 세 번째 휘었습니다. 「바렌이 있었으면 한 번에 박았겠죠. 아니에요, 그 사람도 못 박았어요. 손톱이 늘 까맸거든요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_ida_mill.md#node-q0) | `greet` 1번 | 「문이 닫히면요. 그래서 박고 있잖아요. 닫히는 문 하나만 있으면 거기가 집이에요.」 | — |

### 대화 tis_ida

전체 분기: [tis_ida](../04_Dialogue_Database/tis_ida.md) · 기획 메모: [C-티스-1] 바르탄 캠프의 과부 이다. 티스가 예전에 '남편 목소리'를 팔았던 사람. 고백(tis_widow_told) 또는 한 번 더(tis_widow_voiced — 표식이 진짜 목소리를 끌어옴).

- 언제: 바르탄 영지의 과부 이다에게 말 걸기(칸 58,104) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `tis_widow_told`이면 → `after_told`
- 말머리: `tis_widow_voiced`이면 → `after_voiced`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tis_ida.md#node-greet) | 시작 | 이다가 티스를 알아보고 두 손을 덥석 잡습니다. 「[smile]어머, 그때 그분이죠? 우리 바렌 목소리 들려준 분! 덕분에 일 년을 버텼어요. 정말로요.[/smile]」<br>— 자동 판정 `ida_knows`: 그런데 이다가 보는 곳은 티스의 얼굴이 아닙니다. 아까부터 티스의 목을, 목소리가 나오는 데를 보고 있습니다. | `leave`, `tis` |
| [tis](../04_Dialogue_Database/tis_ida.md#node-tis) | `greet` 1번 | 티스: 「[smile]…아, 네. 그랬죠.[/smile]」 티스가 웃기는 하는데 반 박자 늦습니다. 이다는 잡은 손을 놓지 않습니다. 「염치없지만 한 번만 더 해 주실래요? 여기 떠나기 전에. 그 사람이 '이다야' 하고 부르는 거, [whisper]한 번만.[/whisper]」 | `knew`, `told`, `voiced` |
| [told](../04_Dialogue_Database/tis_ida.md#node-told) | `tis` 1번 | 티스: 「[sad]그거… 저였어요. 제 목소리요. 바렌 씨 목소리는 몰라요. 동네 사람들한테 말버릇 물어보고 흉내 낸 거예요. 돈은 돌려드릴게요.[/sad]」 티스가 주머니를 털어 돈을 내밀자, 이다는 그 손을 도로 감싸 쥡니다. 「[smile][b]알고 있었어요.[/b] 그 사람은 '이다야'라고 안 했거든요. '이다' 했지. 그래도 고마웠어요. 일 년을 살았으니까.[/smile]」 | 끝 |
| [knew](../04_Dialogue_Database/tis_ida.md#node-knew) | `tis` 2번 | 이다가 순순히 웃습니다. 「[smile]네. 알아요. 거짓말이면 어때요, 듣는 동안은 부엌이 안 조용했는데.[/smile]」 티스가 뭐라고 말하려다 못 합니다. 「돈은 됐어요. 대신 진짜 이름 알려 줘요.」 티스: 「…티스예요. [slow]티스 마르로우.[/slow]」 | 끝 |
| [voiced](../04_Dialogue_Database/tis_ida.md#node-voiced) | `tis` 3번 | 티스가 눈을 감고 숨을 고릅니다. 다음 순간 티스의 입에서 낮은 남자 목소리가 나옵니다. 티스: 「'[wave]이다. 결혼식 날 내가 넘어졌을 때, 당신이 웃어서 다행이었어. 지금도 웃어.[/wave]'」 이다가 그 자리에 주저앉습니다. 「[surprise]그건… 누구한테도 말 안 한 건데.[/surprise]」 눈을 뜬 티스의 얼굴이 하얗게 질려 있습니다. 티스: 「[tremble]나 그런 말 준비 안 했어요.[/tremble]」 당신은 티스의 장갑 밑에서 호박빛이 천천히 식어 가는 것을 봅니다. | 끝 |
| [leave](../04_Dialogue_Database/tis_ida.md#node-leave) | `greet` 2번 | 「[sad]아… 미안해요. 닮은 사람을.[/sad]」 | 끝 |
| [after_told](../04_Dialogue_Database/tis_ida.md#node-after_told) | 시작 | 「티스 씨한테 안부 전해 줘요. 진짜 이름으로요.」 | 끝 |
| [after_voiced](../04_Dialogue_Database/tis_ida.md#node-after_voiced) | 시작 | 이다가 젖은 눈으로 허공을 보며 웃고 있습니다. 당신이 불러도 돌아보지 않습니다. | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 둘째 절까지 부를 줄 알았다.

`data/content/name_lines.json:23`
