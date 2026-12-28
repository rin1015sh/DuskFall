# 바르탄 병사 (vartan_march.manor_guard_1)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 영지 경비 |
| 영어 이름 | Vartan Guard |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `vartan_manor` — 공동체 바르탄 저택 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [영지 경비](../08_Combat_and_Character_Database/monsters.md#vartan_guard) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 6. 병사: 「동쪽으로 뛰다 멈췄다. 경계 쪽. 얼굴이 웃고 있다. 집에 가는 길이었다.」 / "Stopped mid-run, eastward, toward the border. He's smiling. He was on his way home." `docs/story/02_act2.md:431`
- 3은 입이 험한 인물(보르스·산적·칼잡이·간수·재망토 병사·라스코 무리)에게는 버릇이어도 된다. 그 밖의 인물에게는 **한 인물에 한두 번**, 가장 무너지는 장면에서만. `docs/story/VOICE_GUIDE.md:97`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | — | 71,48 | `manor_guard_1` | 중립 | 항상 | [st_manor_guard_1](../04_Dialogue_Database/st_manor_guard_1.md) | `data/maps/vartan_march.json:180` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/steel_hill_guard.webp`

## 상황별 대사 전문

### 대화 st_manor_guard_1

전체 분기: [st_manor_guard_1](../04_Dialogue_Database/st_manor_guard_1.md)

- 언제: 바르탄 영지의 영지 경비에게 말 걸기(칸 71,48) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_manor_guard_1.md#node-greet) | 시작 | 「옆에 저 친구 말은 듣지 마시오. 줄이 왼쪽인 건 맞는데 저 친구는 자기 왼쪽을 말하는 거라서.」 | `q0` |
| [q0](../04_Dialogue_Database/st_manor_guard_1.md#node-q0) | `greet` 1번 | 「밥은 굶기지 않소. 때리지도 않고. 다만 새벽마다 서고에 불이 켜져 있소. 잠 못 자는 주인 밑에서는 개도 짖지를 않지.」 | — |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 장원 | 거기 서! 장원은 손님 아니면 못 들어온다. 당장 나가. |
