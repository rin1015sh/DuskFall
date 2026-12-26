# 부엌 수사 (house_of_evening.cook)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 부엌 수사 |
| 영어 이름 | Kitchen Brother |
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

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 수사 숙소·부엌 > (이름 없는 구역 `dormitory`) | 112,98 | `cook` | 중립 | 항상 | [house_cook](../04_Dialogue_Database/house_cook.md) | `data/maps/house_of_evening.json:466` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 house_cook

전체 분기: [house_cook](../04_Dialogue_Database/house_cook.md) · 기획 메모: 저녁의 집 부엌 수사(기획서 7-1) — house_bread_count(빵은 마흔, 자리는 삼백) → 세레이에게 내미는 말

- 언제: 저녁의 집 본원의 부엌 수사에게 말 걸기(칸 112,98) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `house_kept_freed`이면 → `freed`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/house_cook.md#node-greet) | `fewer` 1번; `abbess` 1번; `bread` 1번 | 큰 솥 네 개는 텅 비어 있고 작은 솥 하나만 끓고 있습니다. 부엌 수사는 그 옆에서 반죽을 내리칩니다. 「[tired]빵은 마흔 개. 매일 마흔 개. 예전엔 삼백을 구웠는데. 손목은 편하지, 뭐.[/tired]」 | `abbess`, `bread`, `fewer`, `leave` |
| [fewer](../04_Dialogue_Database/house_cook.md#node-fewer) | `greet` 1번 | 「늘었지. 아래층이 꽉 찼는데.」 그렇게 말하던 수사가 반죽하던 손을 멈춥니다. 「[wary]…꽉 찼는데 안 먹어. 나는 부엌 사람이라 그것만 알아. 삼백이 들어갔는데 빵이 안 줄어.[/wary]」 그러고는 아까보다 더 세게 반죽을 내리칩니다. 「[angry]젠장, 배고프단 소리를 한 번만 들었으면 좋겠어.[/angry]」 | `greet` |
| [abbess](../04_Dialogue_Database/house_cook.md#node-abbess) | `greet` 2번 | 수사가 턱으로 식은 접시 하나를 가리킵니다. 손댄 흔적이 없습니다. 「두 사람분을 올리라고 하셔. 한 접시는 늘 그대로 내려와. 누구 거냐고 물었더니, 올 사람이 있대. 십구 년째래. 전임 부엌 수사가 그랬어. 버리질 못해서 내가 먹어.」 | `greet` |
| [bread](../04_Dialogue_Database/house_cook.md#node-bread) | `greet` 3번 | 수사는 빵을 세 개나 두드려 본 다음에야 제일 잘 부푼 놈을 골라 당신에게 쥐여 줍니다. 「[smile]뜨거워. 지금 먹어. 지금. …그렇지. 그 소리. 바삭하는 거.[/smile]」 | `greet` |
| [leave](../04_Dialogue_Database/house_cook.md#node-leave) | `greet` 4번 | 당신의 등 뒤로 반죽 치는 소리가 따라옵니다. 세어 보면 마흔 번에서 멎습니다. | 끝 |
| [freed](../04_Dialogue_Database/house_cook.md#node-freed) | 시작 | 솥 다섯 개가 한꺼번에 끓고 있습니다. 밀가루를 뒤집어쓴 수사의 얼굴에는 땀이 흘러 두 줄로 길이 났습니다. 「[grin][shout]삼백 개![/shout] 모자라! 짜다고 욕하는 놈도 있어! 소금 좀 집어 줘, 거기![/grin]」 | 끝 |
