# 모래시계 조합 경비 (lent_market.hall_guard_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 모래시계 조합 경비 |
| 영어 이름 | Hourglass Guard |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_hall_guard` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [모래시계 조합 경비](../08_Combat_and_Character_Database/monsters.md#hourglass_guard) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 회관 문서고 > 회관 위층 문서고 | 191,6 | `hall_guard_0` | 중립 | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `data/maps/lent_market.json:210` |
| [하루장터](../02_World_and_Maps/lent_market.md) | 회관 문서고 > 회관 위층 문서고 | 186,9 | `hall_guard_2` | 중립 | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `data/maps/lent_market.json:230` |
| [하루장터](../02_World_and_Maps/lent_market.md) | (이름 없는 구역 `vault_front`) > 시간 금고 | 193,27 | `hall_guard_3` | 중립 | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `data/maps/lent_market.json:240` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## 상황별 대사 전문

### 대화 lm_guard

전체 분기: [lm_guard](../04_Dialogue_Database/lm_guard.md)

- 언제: 하루장터의 모래시계 조합 경비에게 말 걸기(칸 38,19) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`)
- 언제: 하루장터의 모래시계 조합 경비에게 말 걸기(칸 47,19) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`)
- 언제: 하루장터의 모래시계 조합 경비에게 말 걸기(칸 56,34) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`)
- 언제: 하루장터의 모래시계 조합 경비에게 말 걸기(칸 191,6) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)
- 언제: 하루장터의 모래 재는 이에게 말 걸기(칸 192,9) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)
- 언제: 하루장터의 모래시계 조합 경비에게 말 걸기(칸 186,9) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)
- 언제: 하루장터의 모래시계 조합 경비에게 말 걸기(칸 193,27) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: `lm_share`이면 → `p`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_guard.md#node-a) | 시작 | 경비의 허리춤에 작은 모래 주머니가 달려 있습니다. 아마 저것이 품삯일 겁니다. 「등 밑으로 다니십시오. 등 밖에서 쓰러지면 저희 책임이 아닙니다.」 | — |
| [p](../04_Dialogue_Database/lm_guard.md#node-p) | 시작 | 경비가 당신의 인장을 보자마자 발을 모으고 자세를 고칩니다. 「지분 가진 분이시군요. 편히 다니십시오.」 | — |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 회관 문서고 | 거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라. |
| [하루장터](../02_World_and_Maps/lent_market.md) | vault_front | 거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라. |
| [하루장터](../02_World_and_Maps/lent_market.md) | 시간 금고 | 거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라. |
