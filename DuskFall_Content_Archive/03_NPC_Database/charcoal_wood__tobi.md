# 가마 속의 아이 토비 (charcoal_wood.tobi)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 가마 속의 아이 토비 |
| 영어 이름 | Tobi, the Boy in the Kiln |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `cw_burners` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md)(퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 공간**: 물가 들머리 · 말뚝마을(거점) · 둑마루(높이 7) · 인양꾼 뗏목터 · 물에 잠긴 아랫마을(1단계 배수) · 주물 공방(2층 + 가마 지하) · 잠긴 종탑 · 종 구덩이(2단계 배수) · 옛 채석 벼랑길(숨은 길) `docs/content_expansion/DESIGN.md:29`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 숯마당 | 39,31 | `tobi` | 중립 | `cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`) | [cw_tobi](../04_Dialogue_Database/cw_tobi.md) | `data/maps/charcoal_wood.json:94` |

겉모습: 인형 설정 `{"body_mul": {"head_r": 1.1}, "hair": "#3a2a1e", "hair_style": "hair_bob", "skin": "#c09070", "tunic": "#3e5a7a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 cw_tobi

전체 분기: [cw_tobi](../04_Dialogue_Database/cw_tobi.md) · 기획 메모: 숯굽는 숲 — 한 달째 식은 가마에 숨어 있는 아이.

- 언제: 숯굽는 숲의 가마 속의 아이 토비에게 말 걸기(칸 39,31) — `cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`)
- 언제: 숯굽는 숲의 토비에게 말 걸기(칸 29,31) — `cw_tobi_home`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `cw_tobi_home`이면 → `home`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_tobi.md#node-greet) | 시작 | 새까만 얼굴에서 눈만 하얗습니다. 아이가 빵 껍질을 방패처럼 들고 있습니다. 「벤노 형이야? …[fear]아니네.[/fear]」 | `deep`, `out`, `stay`, `wait` |
| [wait](../04_Dialogue_Database/cw_tobi.md#node-wait) | `greet` 2번 성공 | 한참 뒤에 빵 껍질이 조금 내려갑니다. 「안 물어봐? 왜 숨었냐고.」 「…」 「다들 물어봐. [whisper]나만 안 잡혔거든. 그래서 못 나가겠어.[/whisper]」 | `out` |
| [out](../04_Dialogue_Database/cw_tobi.md#node-out) | `greet` 1번; `greet` 3번; `wait` 1번; `wait` 2번 | 아이가 기어 나와 햇빛에 눈을 찡그립니다. 노을인데도 그렇습니다. 「[grin]나 한 달 동안 여기서 자랐어. 봐, 머리가 닿아.[/grin]」 그러고는 마고가 있는 쪽으로 뛰어갑니다. | 끝 |
| [deep](../04_Dialogue_Database/cw_tobi.md#node-deep) | `greet` 2번 실패; `greet` 4번 | 아이가 더 안쪽으로 들어갑니다. 빵 껍질만 남았습니다. | 끝 |
| [stay](../04_Dialogue_Database/cw_tobi.md#node-stay) | `greet` 5번 | 등 뒤에서 가마 문이 [whisper]아주 조용히[/whisper] 닫힙니다. | 끝 |
| [home](../04_Dialogue_Database/cw_tobi.md#node-home) | 시작 | 「나 이제 연기 볼 줄 알아. 저건 [b]파란색.[/b] 저건… [slow]비밀이야.[/slow]」 | 끝 |
