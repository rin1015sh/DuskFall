# 황혼 물든 마법사 (calledan.square_mage_1)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 황혼 물든 마법사 |
| 영어 이름 | Dusk-Stained Mage |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `mage_square` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [황혼 물든 마법사](../08_Combat_and_Character_Database/monsters.md#dusk_mage) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 king, seat, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **15년 전 — 황혼낙하 1단계 「멈춘 저녁」** · 해가 지평선에 반쯤 걸린 채 멈춤. 나라의 모든 저녁 종이 한꺼번에 울리고 멈춤. 경계 안 사람 대부분이 **그 순간 그대로 굳음**(호박). 닻과 낙인자, 강한 마법사만 움직임 — 마법사 다수는 황혼에 물든 채 미쳐 감. 첫 한 시간 동안 관문으로 빠져나온 사람들이 있었다 · `docs/story/00_overview.md:55`
- · **미친 시간** · 15년 전 강한 마법사 — 마법이 다시 차지 않은 채 굳지도 못한 이들 · 같은 주문·같은 말을 영원히 되풀이 · 황혼 물든 마법사, 오스렐 · `docs/story/00_overview.md:100`
- · **황혼 물든 천문원** (미친 마법사들) · 각자 다른 광기 — 일부는 왕을 지키고, 일부는 해를 자기가 잡으려 함 · 부원장 오스렐(엘프, 이세른의 옛 동료 — 위저드), 망령들 · 2막 천문관에서 이세른이 기억을 되찾으면 일부 대화 가능 · 기본 적대 · `docs/story/00_overview.md:206`
- 새 몬스터(개념만):** 호박 망령(굳은 사람이 그림자가 길어질 때 움직임 — 바탕 좀비/와이트, CR 1~4), 늘어진 그림자(바탕 구울+은신, CR 1/2~2), 황혼 물든 마법사(바탕 priest/cultist_fanatic, CR 3~7), 재망토 기사(바탕 bandit_captain+팔라딘 주문, CR 3~5), 점등인 카일렌(바탕 와이트+마법, CR 9), 해시계 수호자(바탕 쇠 골렘, CR 10), 베스페론(새, CR 12 — 전투는 피할 수 있음). `docs/story/00_overview.md:343`
- 5. 세력 5개 중 **황혼 물든 천문원**은 손잡기 어려운 적대 세력으로 뒀습니다. 동맹 가능 세력으로 바꿀지. `docs/story/00_overview.md:392`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 80,76 | `square_mage_1` | 중립 | 꺼짐(`square_blocked`) | [st_square_mage_b](../04_Dialogue_Database/st_square_mage_b.md) | `data/maps/calledan.json:3394` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

## 상황별 대사 전문

### 대화 st_square_mage_b

전체 분기: [st_square_mage_b](../04_Dialogue_Database/st_square_mage_b.md)

- 언제: 왕도 칼레단의 황혼 물든 마법사에게 말 걸기(칸 80,76) — 꺼짐(`square_blocked`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_square_mage_b.md#node-greet) | 시작 | 「그날 축제 주문이 내 담당이었소. 불꽃이오. 하늘에 해바라기를 터뜨리는. 아직 손에 반이 남아 있소. 놓으면 터질 텐데, 놓을 하늘이 없었지.」 | `q0` |
| [q0](../04_Dialogue_Database/st_square_mage_b.md#node-q0) | `greet` 1번 | 마법사가 주먹 쥔 손을 내려다봅니다. 손가락 사이로 노란빛이 샙니다. 「[smile]…그러리다. 귀 막고 계시오.[/smile]」 | — |
