# 루오 (amber_fields.gd_ruo)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 루오 |
| 영어 이름 | Ruo |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gate_out` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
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
| [호박 평원](../02_World_and_Maps/amber_fields.md) | — | 151,134 | `gd_ruo` | 중립 | `gd_out_ruo` | [gd_ruo](../04_Dialogue_Database/gd_ruo.md) | `data/maps/amber_fields.json:1466` |

겉모습: 인형 설정 `{"hair": "#3a2a1e", "hair_style": "hair_messy", "skin": "#d0a888", "tunic": "#5a6a50", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 gd_ruo

전체 분기: [gd_ruo](../04_Dialogue_Database/gd_ruo.md) · 기획 메모: 문을 닫은 날에 먼저 나간 사람 — 뒤에 할머니가 있던 아이. 스물둘이 됐다

- 언제: 호박 평원의 루오에게 말 걸기(칸 151,134) — `gd_out_ruo`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `seventh_anchor_cut`이면 → `open`
- 말머리: [동행: torvan]이면 → `torvan`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gd_ruo.md#node-greet) | 시작 | 젊은 남자가 관문 쪽 길을 보며 앉아 있습니다. 「할머니 기다려요. 일곱 살 때 헤어졌는데, 저 길로밖에 못 나오시거든요.」 | `how` |
| [how](../04_Dialogue_Database/gd_ruo.md#node-how) | `greet` 1번 | 「하사 아저씨가 저를 옆구리에 끼고 뛰었어요. 할머니가 뒤에 있다고 세 번 말했는데, 세 번 다 '알았다'고 했어요.」 | 끝 |
| [torvan](../04_Dialogue_Database/gd_ruo.md#node-torvan) | 시작 | 길가에 앉은 젊은 남자가 토르방을 올려다봅니다. 루오: 「할머니가 뒤에 있다고 했잖아요.」 인사도 없습니다. 루오: 「세 번 말했어요.」 토르방: 「…알았다고 했지.」 | `torvan2` |
| [torvan2](../04_Dialogue_Database/gd_ruo.md#node-torvan2) | `torvan` 1번 | 토르방이 그 옆에 앉습니다. 둘 다 길을 봅니다. 루오: 「회색 숄이에요. 나오시면요.」 토르방: 「회색. 알았다.」 이번에는 한 번 더 말합니다. 토르방: 「회색 숄.」 | 끝 |
| [open](../04_Dialogue_Database/gd_ruo.md#node-open) | 시작 | 루오 옆에 회색 숄을 두른 할머니가 앉아 사과를 깎고 있습니다. 할머니: 「루오 아버지인가? 우리 루오 못 봤수?」 루오가 사과 한 쪽을 받아 듭니다. 루오: 「…조금 있으면 와요.」 | 끝 |
