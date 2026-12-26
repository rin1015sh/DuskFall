# 별심장 파수 (heart_warden)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 별심장 파수 |
| 영어 이름 | Warden of the Starheart |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `sw_heart` |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 처음 태도 | 적 |
| 전투 능력 | [별심장 파수](../08_Combat_and_Character_Database/monsters.md#heart_warden) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_heart_warden`](../10_World_State_and_Flags/flags_def.md#dead_heart_warden), [`sw_warden_down`](../10_World_State_and_Flags/flags_stuv.md#sw_warden_down)이(가) 켜진다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 별심장 파수 · 별배 · 별심장 방 · 기둥 둘을 끄고 이김(⑩) · 별쇠 무기 · `docs/content_expansion/DESIGN.md:94`
- · R3 별배 무덤 `starwreck` · 됨 — 62×48 + 배 세 층·뱃머리·분화구 굴·떠 있는 파편 다리. 호박 평원 북쪽에서 · `sq_long_fall`·`sq_navigator` · 별심장 파수(기둥 둘) · tests/test_starwreck.gd · 시뮬(보통 100%, 어려움 100%·파수 평균 3.6명 쓰러짐) · `docs/content_expansion/DESIGN.md:116`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 별심장 방 > 별배 | 41,18 | `heart_warden` | 적 | 항상 | [sw_warden](../04_Dialogue_Database/sw_warden.md) | `data/maps/starwreck.json:130` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/copper_golem.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`sw_warden_down`](../10_World_State_and_Flags/flags_stuv.md#sw_warden_down) | 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [sw_warden](../04_Dialogue_Database/sw_warden.md) — 구역 진입 대화 조건(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [sw_warden/stand](../04_Dialogue_Database/sw_warden.md#node-stand) | 평화: 세력 `sw_heart` 전체이(가) 중립이 됨 |
| [sw_warden/fight](../04_Dialogue_Database/sw_warden.md#node-fight) | **전투 시작/적대**: 세력 `sw_heart` |

## 상황별 대사 전문

### 대화 sw_warden

전체 분기: [sw_warden](../04_Dialogue_Database/sw_warden.md) · 기획 메모: 우두머리. 암호(아인)·속임수로 물러나거나 싸움. 기둥 둘 = 비전 14.

- 언제: 별배 무덤의 별심장 파수에게 말 걸기(칸 41,18) — 조건 없음(항상)
- 언제: 구역 진입: 별배 무덤 구역 「별심장 방」(`heart_hold`) · 필요한 인물 `heart_warden` — 꺼짐(`sw_warden_stood`) 그리고 꺼짐(`sw_warden_down`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `sw_warden_stood`이면 → `idle`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sw_warden.md#node-greet) | 시작 | 쇠로 된 거인이 [gold]푸른 구슬[/gold] 앞을 막고 서 있습니다. 입은 움직이지 않는데, 가슴 속에서 녹슨 목소리가 갈려 나옵니다. 「[slow]심장실. 승무원만. 암호.[/slow]」 | `fight`, `stand` |
| [stand](../04_Dialogue_Database/sw_warden.md#node-stand) | `greet` 1번; `greet` 2번 성공 | 거인의 눈에서 빛이 두 번 깜박입니다. 「[slow]승무원 확인. 스무 해. …늦은 교대.[/slow]」 거인이 무릎을 꿇고 팔을 내리는데, 한쪽 팔이 어깨에서 떨어져 나와 바닥에 [b]쿵[/b] 꽂힙니다. 스무 해를 버티는 동안 이음매가 닳아 칼날처럼 갈려 있습니다. | — |
| [idle](../04_Dialogue_Database/sw_warden.md#node-idle) | 시작 | 거인은 아직도 무릎을 꿇고 있습니다. 하나 남은 팔은 구슬을 가려 주려는 듯 들려 있습니다. 「[slow]교대. 확인. …쉬어.[/slow]」 아무래도 자기 자신에게 하는 말 같습니다. | — |
| [fight](../04_Dialogue_Database/sw_warden.md#node-fight) | `greet` 2번 실패; `greet` 4번 | 「[calm][slow]암호 불일치. 침입자.[/slow] 심장을 지킨다. 심장을 지킨다. [fade]심장을….[/fade][/calm]」 같은 말이 뚝 끊기더니, 양쪽의 기둥 둘이 환하게 밝아집니다. | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 60% — 「별심장이 파수병을 깨운다 — 파수병이 서 있는 동안 빛이 몸을 감싼다」 | (말 없음) | `data/monsters/heart_warden.json:1` |
| HP 30% — 「별심장이 벌어진다」 | (말 없음) | `data/monsters/heart_warden.json:1` |
