# 원장의 호위 수사 (noonhold.abbot_guard_2)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 한낮의 수사 |
| 영어 이름 | Abbot's Guard |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `noon_abbot` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [한낮의 수사](../08_Combat_and_Character_Database/monsters.md#noon_acolyte) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 대화: `calledan_factions` — greet → ashcloak(`act3_with_ashcloak`, `!dead_marok`) / **ashcloak_heir**(마로크가 죽었으면 — 늙은 기사가 단장의 약속을 지킨다, 같은 플래그) / house(`act3_with_house`, `!dead_serei`) / **house_heir**(세레이가 죽었으면 오렐이 원장의 열쇠로 — 같은 플래그) / house_seized / osrel(`observatory_calmed` + alone, `!dead_osrel`) / alone. (2026-12-15: 죽은 지도자가 다시 나오지 않게 함) `docs/story/03_act3.md:107`
- 장소: 새 맵 `amber_fields` 안의 작은 마을 **고요골**(저녁의 집이 돌보는 '멈춘 평화' 마을 — 이곳 사람들은 굳지 않고 느리게 산다: 저녁의 집 원장의 축복으로 시간이 '아주 천천히' 흐르는 곳. 2막 단계에서 원리 확정 — 00_overview 2.5의 소모와 연결: 이 마을이 가장 빨리 빛을 잃고 있다) `docs/story/companions.md:157`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 정오의 방 > 정오의 방 | 168,37 | `abbot_guard_2` | 중립 | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) | [st_abbot_guard_c](../04_Dialogue_Database/st_abbot_guard_c.md) | `data/maps/noonhold.json:273` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

## 상황별 대사 전문

### 대화 st_abbot_guard_c

전체 분기: [st_abbot_guard_c](../04_Dialogue_Database/st_abbot_guard_c.md)

- 언제: 한낮 수도원의 한낮의 수사에게 말 걸기(칸 168,37) — 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_abbot_guard_c.md#node-greet) | 시작 | 「잠은 주무셨습니까? 저는 나흘째입니다. 밤이 없으니까 언제 자야 할지 아무도 말을 안 해 줍니다.」 | `q0` |
| [q0](../04_Dialogue_Database/st_abbot_guard_c.md#node-q0) | `greet` 1번 | 수사가 창으로 몸을 버틴 채 눈을 깜빡입니다. 「…그렇게 말해 준 사람은 처음입니다.」 | — |
