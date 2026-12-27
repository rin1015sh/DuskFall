# 오스크의 손녀 (calledan.gd_osk)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 오스크의 손녀 |
| 영어 이름 | Osk's Granddaughter |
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

- · 브루나·이렌을 남성으로 · 대명사·호칭 전부 수정. 브루나: 결말 '새 어머니' → '새 아버지', 땋은 머리 → 짧게 친 머리, 세레이의 호칭 '자매님' → '형제님', 올루네의 "종 닦던 아이"(en boy). 이렌: 'Dame Iren' → 'Sir Iren'. 올루네·세레이·헤다·하스킨의 손녀 등 다른 인물의 대명사는 그대로 · `docs/story/00_overview.md:453`
- 대화: `iren_convoy` — greet(하스킨: "아파도 손녀 얼굴 보다 죽겠소.") → let_go(`iren_let_one_go`) / complete(`iren_convoy_complete`) / ask(이렌에게 묻기 — "누가 그걸 묻는 게 처음인 얼굴"). 어느 쪽이든 `iren_recruited`. `docs/story/companions.md:464`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 칼레단 성문 마당 | 22,125 | `gd_osk` | 중립 | `gd_out_osk` | [gd_osk](../04_Dialogue_Database/gd_osk.md) | `data/maps/calledan.json:3862` |

겉모습: 인형 설정 `{"hair": "#5a3a24", "hair_style": "hair_long", "skin": "#c89878", "tunic": "#4a5a72", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 gd_osk

전체 분기: [gd_osk](../04_Dialogue_Database/gd_osk.md) · 기획 메모: 문을 닫은 날에 먼저 나간 사람 — 영감은 세 해 더 살고 죽었다

- 언제: 왕도 칼레단의 오스크의 손녀에게 말 걸기(칸 22,125) — `gd_out_osk`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [동행: torvan]이면 → `torvan`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gd_osk.md#node-greet) | 시작 | 젊은 여자가 지팡이를 들고 있습니다. 다리는 멀쩡합니다. 「할아버지 거예요. 일곱째 관문에서 나와서 세 해 더 사셨어요. 저녁마다 문 쪽으로 의자를 돌려놓으셨고요.」 | `why` |
| [why](../04_Dialogue_Database/gd_osk.md#node-why) | `greet` 1번 | 「자기 걸음이 느려서 뒤에 둘은 못 나왔다고요. 세어 보셨대요.」 여자가 지팡이로 바닥을 한 번 짚습니다. 「저는 그 세 해가 좋았는데.」 | 끝 |
| [torvan](../04_Dialogue_Database/gd_osk.md#node-torvan) | 시작 | 젊은 여자가 지팡이로 토르방의 갑옷을 가리킵니다. 「그 끈. 할아버지가 말한 하사님 맞죠? 왜 할아버지였어요? 따지는 게 아니라 여쭤보는 거예요.」 토르방: 「앞에 있었다.」 | `torvan2` |
| [torvan2](../04_Dialogue_Database/gd_osk.md#node-torvan2) | `torvan` 1번 | 토르방: 「지팡이를 떨어뜨렸다. 줍지 말라고 했는데 줍더군.」 여자가 지팡이를 내려다봅니다. 손잡이에 문틈에 긁힌 자국이 있습니다. 「…이거예요. 그 자국.」 | 끝 |
