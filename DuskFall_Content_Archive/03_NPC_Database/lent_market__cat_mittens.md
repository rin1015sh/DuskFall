# 반장갑 (lent_market.cat_mittens)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 반장갑 |
| 영어 이름 | Mittens |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_cats` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고양이](../08_Combat_and_Character_Database/monsters.md#cat) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [고양이 회의](../05_Quest_Database/sq_cat_council.md)(퀘스트 단계 roof) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 10,38 | `cat_mittens` | 중립 | 꺼짐(`ct_cruel`) | [sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md) | `data/maps/lent_market.json:91` |

겉모습: 인형 설정 `{"hair": "#44444c", "skin": "#5a5a62", "skin2": "#ecebe6"}` · 그림 `res://assets/actors/monsters/canyon_bat.webp`

## 상황별 대사 전문

### 대화 sq_cat_mittens

전체 분기: [sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md) · 기획 메모: 고양이 회의 — 여섯 마리 가운데 하나. 짐승의 말·쓰다듬기·물고기. ct_mittens

- 언제: 하루장터의 반장갑에게 말 걸기(칸 10,38) — 꺼짐(`ct_cruel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ct_paid`이면 → `home`
- 말머리: `ct_mittens`이면 → `known`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_cat_mittens.md#node-greet) | 시작 | 발끝만 흰 고양이가 여인숙 담 밑에서 하품을 합니다. 하품이 끝나지 않습니다. | `fish`, `leave`, `no`, `pet`, `talk` |
| [talk](../04_Dialogue_Database/sq_cat_mittens.md#node-talk) | `greet` 1번 | 「나흘 못 잤다. 고양이가 나흘 못 자면 세상이 끝난 것이다.」 | `boss`, `pet` |
| [boss](../04_Dialogue_Database/sq_cat_mittens.md#node-boss) | `talk` 1번 | 「후추한테 물어라. 지붕 위. 후추가 대장이다.」 | 끝 |
| [fish](../04_Dialogue_Database/sq_cat_mittens.md#node-fish) | `greet` 2번 | 물고기가 사라지는 데에는 눈 한 번 깜빡할 시간이면 충분합니다. 고양이가 당신의 신발에 뺨을 한 번 문지르고, 지붕 쪽을 봅니다. | 끝 |
| [pet](../04_Dialogue_Database/sq_cat_mittens.md#node-pet) | `greet` 3번 성공; `talk` 2번 | 한참을 기다리자 고양이가 먼저 이마를 손등에 댑니다. 고르릉 소리는 나는데 눈은 감지 않습니다. 못 감는 것 같기도 합니다. | 끝 |
| [no](../04_Dialogue_Database/sq_cat_mittens.md#node-no) | `greet` 3번 실패 | 고양이가 당신의 손을 봅니다. 그리고 당신을 봅니다. 그리고 다른 데를 봅니다. | 끝 |
| [known](../04_Dialogue_Database/sq_cat_mittens.md#node-known) | 시작 | 고양이가 당신을 알아보고 꼬리 끝을 한 번 까딱합니다. 이 정도면 대단한 환영입니다. | 끝 |
| [home](../04_Dialogue_Database/sq_cat_mittens.md#node-home) | 시작 | 고양이가 배를 드러내고 깊이 잠들어 있습니다. 건드리면 안 될 것 같습니다. | 끝 |
| [leave](../04_Dialogue_Database/sq_cat_mittens.md#node-leave) | `greet` 4번 | 고양이는 당신이 가는 것도 지켜봅니다. 아주 피곤한 눈으로요. | 끝 |
