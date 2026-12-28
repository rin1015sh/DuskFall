# 고요골 사람 (amber_fields.stillvale_1)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 고요골 사람 |
| 영어 이름 | Stillvale Villager |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **늘어짐** · 경계를 **제 발로 걸어 들어온** 사람(낙인 없음) · 처음엔 거의 평소대로 움직인다. 늙지 않고, 병이 멈춘다. 대신 **머문 시간만큼 점점 느려지고**, 몇 해면 굳음으로 넘어간다 · 물방앗간 피난민(막 들어옴 — 거의 평소대로. 3막쯤 걸음이 눈에 띄게 느려짐), 고요골(몇 해째 — 아주 느림), 로웨나 · `docs/story/00_overview.md:98`
- 저녁의 집의 '축복'**은 늘어짐을 일부러 늦추는 것(고요골)과, 저녁 등불로 곧장 굳히는 것(쉼터) 둘이다. 둘 다 결국 '손님'을 모으는 일. `docs/story/00_overview.md:102`
- 장소: 새 맵 `amber_fields` 안의 작은 마을 **고요골**(저녁의 집이 돌보는 '멈춘 평화' 마을 — 이곳 사람들은 굳지 않고 느리게 산다: 저녁의 집 원장의 축복으로 시간이 '아주 천천히' 흐르는 곳. 2막 단계에서 원리 확정 — 00_overview 2.5의 소모와 연결: 이 마을이 가장 빨리 빛을 잃고 있다) `docs/story/companions.md:157`
- · **엄마의 저녁으로** · E4·E6 + `tis_mother_let_go` · 고요골로 들어가 엄마 곁에서 다시는 연기하지 않아도 되는 딸이 된다. 행복한지 아닌지 슬라이드는 말하지 않는다. · `docs/story/companions.md:200`
- > 새 맵: `amber_fields` — 큰 160×140. 2막 허브. 서쪽(경계 진입점, 빛의 벽 안쪽) → 중앙 들판(굳은 추수꾼들, 멈춘 수레, 공중에 뜬 새 떼) → 남서 **버려진 물방앗간**(선 루트 피난처) / 서쪽 **출장 수도원**(악 루트 은신처) → 남쪽 **고요골**(저녁의 집이 돌보는 느린 마을) → 북쪽 **재망토 야영지**(바위 언덕) → 중앙 북동 **떨어진 해 구덩이**(셋째 닻의 조각이 떨어진 곳) → 동쪽 **왕도**(꺼진 가로등 줄, 끝에 칼레단 성벽이 보이는 언덕). 맵 가장자리 출구: 북서 `old_observatory`, 남동 `seventh_gate`, 북동 `olune_sanctum`, 동쪽 들판 끝 `amber_garden`(꿈 3 뒤 표시), 서쪽 깊은 곳 `house_of_evening`, 남서 `greyear_warren`(선택). 전투 구역: `crater`, `field_wraiths_a/b`, `royal_road`, `debt_ambush`, `ashcloak_hunt`, `ashcloak_camp`. 그림자 구역(flag_rects로 표시 — 호박 망령이 움직이는 곳): 들판 동쪽 절반. `docs/story/02_act2.md:74`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 고요골 | 78,114 | `stillvale_1` | 중립 | 항상 | [st_stillvale_1](../04_Dialogue_Database/st_stillvale_1.md) | `data/maps/amber_fields.json:1143` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_stillvale_1

전체 분기: [st_stillvale_1](../04_Dialogue_Database/st_stillvale_1.md)

- 언제: 호박 평원의 고요골 사람에게 말 걸기(칸 78,114) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_stillvale_1.md#node-greet) | 시작 | 「빗자루질하는 중이에요. 낙엽이 안 떨어지는데 왜 쓰냐고요? 안 쓸면 뭘 해요, 하루 종일 저녁인데.」 | `q0` |
| [q0](../04_Dialogue_Database/st_stillvale_1.md#node-q0) | `greet` 1번 | 「[surprise]어머.[/surprise]」 여자가 나무를 올려다봅니다. 겁난 건지 기다리는 건지 모를 눈입니다. 「…그건 안 쓸고 둘래요.」 | — |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_amber_fields_7` | 항상 · 호박 평원 | 고요골 사람: 인사는 어제 했나?<br>고요골 사람: 지금 하고 있어요. |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
