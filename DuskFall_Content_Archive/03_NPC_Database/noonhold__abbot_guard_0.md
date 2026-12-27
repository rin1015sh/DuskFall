# 원장의 호위 수사 (noonhold.abbot_guard_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 한낮의 파수 수사 |
| 영어 이름 | Abbot's Guard |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `noon_abbot` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [한낮의 파수 수사](../08_Combat_and_Character_Database/monsters.md#noon_warden) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 별심장 파수 · 별배 · 별심장 방 · 기둥 둘을 끄고 이김(⑩) · 별쇠 무기 · `docs/content_expansion/DESIGN.md:94`
- · R3 별배 무덤 `starwreck` · 됨 — 62×48 + 배 세 층·뱃머리·분화구 굴·떠 있는 파편 다리. 호박 평원 북쪽에서 · `sq_long_fall`·`sq_navigator` · 별심장 파수(기둥 둘) · tests/test_starwreck.gd · 시뮬(보통 100%, 어려움 100%·파수 평균 3.6명 쓰러짐) · `docs/content_expansion/DESIGN.md:116`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 정오의 방 > 정오의 방 | 171,32 | `abbot_guard_0` | 중립 | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) | [st_abbot_guard_a](../04_Dialogue_Database/st_abbot_guard_a.md) | `data/maps/noonhold.json:271` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

## 상황별 대사 전문

### 대화 st_abbot_guard_a

전체 분기: [st_abbot_guard_a](../04_Dialogue_Database/st_abbot_guard_a.md)

- 언제: 한낮 수도원의 한낮의 파수 수사에게 말 걸기(칸 171,32) — 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_abbot_guard_a.md#node-greet) | 시작 | 「[stern]원장님은 바쁘십니다.[/stern] 햇빛을 재고 계십니다. 매일 같은 값이 나오는데도 매일 재십니다.」 | `q0` |
| [q0](../04_Dialogue_Database/st_abbot_guard_a.md#node-q0) | `greet` 1번 | 「…저는 문밖에 서 있어서 모릅니다.」 수사의 눈이 문 쪽으로 갔다가 재빨리 돌아옵니다. | — |
