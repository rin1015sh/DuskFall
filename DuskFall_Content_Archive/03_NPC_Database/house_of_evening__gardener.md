# 정원지기 수사 (house_of_evening.gardener)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 정원지기 수사 |
| 영어 이름 | Gardener Brother |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_lay` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- > 새 맵: `amber_garden` — 작은 40×40. 꿈의 정원 그대로. 공중에 멈춘 꽃잎(이동을 막지 않는 장식), 가운데 돌 의자, 둘레에 정원지기 석상 여섯(돌 골렘 — 평소 장식). 전투 구역 `garden`(거부 시). `docs/story/02_act2.md:319`
- 등장: 베스페론(인간 위저드 왕 — 이 장면에선 전투 불가 환영에 가까운 실체: 거부 시 사라짐), 정원지기 석상×6(돌 골렘 바탕 '정원 수호자' CR 4) `docs/story/02_act2.md:326`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 굳은 꽃 정원 | 50,70 | `gardener` | 중립 | 항상 | [st_gardener](../04_Dialogue_Database/st_gardener.md) | `data/maps/house_of_evening.json:591` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_gardener

전체 분기: [st_gardener](../04_Dialogue_Database/st_gardener.md)

- 언제: 저녁의 집 본원의 정원지기 수사에게 말 걸기(칸 50,70) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_gardener.md#node-greet) | 시작 | 「밟지 마시오, 거기 무요. 무! 이 집에서 유일하게 자라는 거란 말이오. 밭이 담 쪽으로 붙어 있어서 해가 하루에 요만큼 움직입니다.」 | `q0` |
| [q0](../04_Dialogue_Database/st_gardener.md#node-q0) | `greet` 1번 | 「부엌만 압니다. 원장님이 아시면 여길 '돌보실' 거요. 그럼 무도 끝이지.」 그가 흙 묻은 손가락을 입에 댑니다. | — |
