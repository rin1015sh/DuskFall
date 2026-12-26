# 처마지기 노나 (nh_nona)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 처마지기 노나 |
| 영어 이름 | Nona of the Eaves |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `eaves` — 공동체 처마 밑 |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | [처마 밑 보따리](../07_Item_and_Equipment_Database/shops.md) |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_nh_nona`](../10_World_State_and_Flags/flags_def.md#dead_nh_nona)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 어미는 이미 잘 나뉘어 있고 그루샥·라스코·마디·트릭·살로메·파벨·노나는 지금도 또렷하다. 겹치는 사람만 갈라 놓는다. `docs/story/VOICE_GUIDE.md:345`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 순례자 처마 | 33,68 | `nona` | 중립 | 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`) | [nh_nona](../04_Dialogue_Database/nh_nona.md) | `data/maps/noonhold.json:65` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 순례자 처마 | 33,68 | `nona_back` | 중립 | `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`) | [nh_nona](../04_Dialogue_Database/nh_nona.md) | `data/maps/noonhold.json:78` |

겉모습: 인형 설정 `{"accent": "#c8a03a", "hair": "#c8c0b0", "hair_style": "hair_braid", "outfit_parts": ["shawl"], "skin": "#d0a888", "tunic": "#8a6a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_nh_nona`](../10_World_State_and_Flags/flags_def.md#dead_nh_nona) | 대화 [nh_yuni/eaves](../04_Dialogue_Database/nh_yuni.md#node-eaves) 선택지 2 — 선택지 조건<br>대화 [nh_yuni/eaves2](../04_Dialogue_Database/nh_yuni.md#node-eaves2) 선택지 2 — 선택지 조건<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `nh_nona` — 이름의 책에 적힘 |
| [`spared_nh_nona`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_nona) | 이름의 책 `nh_nona` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 nh_nona

전체 분기: [nh_nona](../04_Dialogue_Database/nh_nona.md) · 기획 메모: 처마의 가게. 길 셋과 옛 원장 이야기를 준다. 거울이 밝아지면 샘이 말라 떠난다.

- 언제: 한낮 수도원의 처마지기 노나에게 말 걸기(칸 33,68) — 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`)
- 언제: 한낮 수도원의 처마지기 노나에게 말 걸기(칸 33,68) — `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `nh_mirrors_dark`이면 → `bell`
- 말머리: `nh_mirror_broken`이면 → `dark`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/nh_nona.md#node-greet) | 시작 | 바위 처마 밑에서 노파가 빵을 굽고 있습니다. 「올라가는 사람은 빵이 반값, 내려오는 사람은 공짜. 스무 해를 그렇게 했는데, [slow]요즘은 공짜로 나간 게 없어.[/slow]」 | `place`, `shop`, `ways` |
| [shop](../04_Dialogue_Database/nh_nona.md#node-shop) | `greet` 1번; `greet2` 1번; `bell` 1번; `dark` 1번 | 「있지. 근데 빵부터 봐. 식기 전에.」 | 끝 |
| [place](../04_Dialogue_Database/nh_nona.md#node-place) | `greet` 2번; `greet2` 2번 | 「[sad]예전 원장은 저녁마다 저 위에서 밥 종을 쳤어. 아래까지 들렸지. 그 소리 듣고 나도 솥을 걸었고. 해가 흔들린 밤에 그 종이 그쳤어. 거울이 켜졌고. 이제 위는 늘 점심이야.[/sad]」 | `old` |
| [old](../04_Dialogue_Database/nh_nona.md#node-old) | `place` 1번 | 노나가 반죽을 철썩 내리칩니다. 「[stern]아프다더라. 문병은 안 된대. 에드빈이 아픈 걸 스무 해 동안 한 번 봤어. [b]그날도 종은 쳤고.[/b][/stern]」 | `greet2` |
| [ways](../04_Dialogue_Database/nh_nona.md#node-ways) | `greet` 3번; `greet2` 3번 | 「서쪽 마른 폭포. 옛날 순례자들이 밧줄로 오르던 데야. 요즘은 위에서 뭘 버려. 재야. 밤에 그 재가 걸어 다닌다는 소리도 있고. 동쪽 벼랑길은 와이번한테 물어보고 가.」 | `greet2` |
| [greet2](../04_Dialogue_Database/nh_nona.md#node-greet2) | `old` 1번; `ways` 1번 | 노나가 빵을 뒤집으며 당신의 다음 말을 기다립니다. | `place`, `shop`, `ways` |
| [bell](../04_Dialogue_Database/nh_nona.md#node-bell) | 시작 | 위쪽에서 [gold]종소리[/gold]가 들립니다. 저녁밥을 알리는 종입니다. 솥뚜껑을 열던 노나가 그대로 멈춰 귀를 기울입니다. 「[smile]…늦었네, 저 영감.[/smile]」 그러고는 구워 둔 빵을 있는 대로 다 꺼내 놓습니다. 「[smile]오늘은 다 공짜야.[/smile]」 | `shop` |
| [dark](../04_Dialogue_Database/nh_nona.md#node-dark) | 시작 | 「[smile]거울이 깨졌다며. 어제는 샘에 물이 한 뼘 올랐어. 수사들이 내려와서 빵을 사 갔지. 어디로 가냐니까 모른대. 모르는 얼굴이 훨씬 낫더라.[/smile]」 | `shop` |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_noonhold_14` | 꺼짐(`nh_mirrors_dark`) · 한낮 수도원 | 처마지기 노나: 나으러 간 사람 신발이 또 하나 늘었어요.<br>헤스타 하른: 세지 마세요. 세면 많아져요. |
| `gossip_noonhold_15` | `nh_mirrors_dark` · 한낮 수도원 | 헤스타 하른: 그늘이 이렇게 시원했나요?<br>처마지기 노나: 그늘은 그대로예요. 우리가 뜨거웠지. |

## 이름의 책에 적히는 줄(죽으면)

> 그늘 한 뼘을 지켰다.

`data/content/name_lines.json:43`
