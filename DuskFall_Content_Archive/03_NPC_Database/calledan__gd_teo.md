# 테오 (calledan.gd_teo)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 테오 |
| 영어 이름 | Teo |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gate_out` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 사람 일곱: 미라·오스크·루오(두 턴), 욘·넬라·델·테오(한 턴). 나가면 `gd_out_<id>` — 지금 만난다(`gd_<id>`). 남으면 광장에 굳어 있다. `docs/story/02_act2.md:269`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 칼레단 성문 마당 | 36,126 | `gd_teo` | 중립 | `gd_out_teo` | [gd_teo](../04_Dialogue_Database/gd_teo.md) | `data/maps/calledan.json:3865` |

겉모습: 인형 설정 `{"beard": "beard_short", "hair": "#a09a90", "hair_style": "hair_short", "skin": "#c09070", "tunic": "#4a3a34", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 gd_teo

전체 분기: [gd_teo](../04_Dialogue_Database/gd_teo.md) · 기획 메모: 문을 닫은 날에 먼저 나간 사람 — 토르방의 동료 병사. 다음에 나가겠다던 사람

- 언제: 왕도 칼레단의 테오에게 말 걸기(칸 36,126) — `gd_out_teo`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `gd_teo_gift`이면 → `again`
- 말머리: [동행: torvan]이면 → `torvan`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gd_teo.md#node-greet) | 시작 | 수염이 센 남자가 빈 허리춤을 더듬다가 맙니다. 「일곱째 관문 근무였소. 난 다음에 나간다고 했지. 그 말을 네 번 했고, 다섯 번째에 걷어차였소.」 | `grudge` |
| [grudge](../04_Dialogue_Database/gd_teo.md#node-grudge) | `greet` 1번 | 「그 자리에 애 하나쯤 더 넣을 수 있었소.」 남자가 입가를 문지릅니다. 「그 생각을 안 하는 날도 있소. 어제가 그랬지.」 | 끝 |
| [torvan](../04_Dialogue_Database/gd_teo.md#node-torvan) | 시작 | 테오: 「하르크.」 토르방: 「테오.」 두 사람은 거기까지 말하고 한동안 서 있습니다. 테오: 「내 창은 어쨌냐.」 토르방: 「팔았다. 밥 사 먹었다.」 | `torvan2` |
| [torvan2](../04_Dialogue_Database/gd_teo.md#node-torvan2) | `torvan` 1번 | 테오가 숨이 넘어가게 웃습니다. 그러고는 품에서 병 하나를 꺼내 당신에게 던집니다. 테오: 「저놈 옆에 있으면 필요할 거요. 저놈은 자기 차례를 안 챙겨.」 | 끝 |
| [again](../04_Dialogue_Database/gd_teo.md#node-again) | 시작 | 테오와 토르방이 고개만 끄덕입니다. 테오: 「창값은 달아 둔다.」 | 끝 |
