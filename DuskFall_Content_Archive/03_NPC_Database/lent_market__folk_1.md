# 하루를 사는 노인 (lent_market.folk_1)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 하루를 사는 노인 |
| 영어 이름 | Old Man Buying a Day |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_folk` — 공동체 하루장터 |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 15년 전, 에셀모어의 마법사 왕 베스페론은 **"아무것도 끝나지 않는 세상"**을 만들려고 해를 지평선에 묶었다. 해넘이와 끝맺음의 여신 올루네는 하루를 닫지 못해 죽어 가고, `docs/story/00_overview.md:13`
- · **저녁 종** · 올루네의 사제가 하루를 닫을 때 치는 종. 끝맺음의 소리 · 브루나의 허리 종, 15년 전 모든 종이 한꺼번에 울리고 멈춘 일, 3막 시한 "일곱 번의 종" · `docs/story/00_overview.md:34`
- 올루네(Olune), 모든 하루를 닫는 어머니** — 해넘이·쉼·끝맺음. 죽은 이를 눕히고, 하루를 끝내 다음 날을 가능하게 한다. `docs/story/00_overview.md:43`
- · E3a · **새 저녁의 주인 — 끝을 남긴 신** · `act3_player_caught_sun` + `player_kept_endings` · 주인공이 끝맺음의 자리에 앉아 하루를 닫는다. · `docs/story/03_act3.md:296`
- · 1단계 「멈춘 저녁」(15년 전) · 일곱 닻이 해를 지평선 한 점에 묶음. 해가 지지 않으니 올루네는 하루를 닫지 못하고 서서히 죽어 감 · 경계 안 모든 사람이 굳음. 마법사의 힘이 다시 차지 않아 황혼 물든 마법사들이 미쳐 감 · `docs/story/00_overview.md:87`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | (이름 없는 구역 `debtor_inn`) > 빚꾼 여인숙 | 22,35 | `folk_1` | 중립 | (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) | [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) | `data/maps/lent_market.json:120` |

겉모습: 인형 설정 `{"hair": "#8a8074", "skin": "#d8b090", "tunic": "#6a5a48"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 lm_folk_1

전체 분기: [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md)

- 언제: 하루장터의 하루를 사는 노인에게 말 걸기(칸 22,35) — (`lm_market_freed` 또는 꺼짐(`lm_uprising`))
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `a`
- 말머리: `lm_sand_burned`이면 → `dark`
- 말머리: `lm_market_freed`이면 → `freed`
- 말머리: `lm_share`이면 → `share`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [a](../04_Dialogue_Database/lm_folk_1.md#node-a) | 시작 | 노인이 편지 한 장을 쥐고 있습니다. 얼마나 자주 펴 보았는지 접힌 자리가 닳아서 갈라졌습니다. 「[smile]손주가 온다고 했어. 편지에 그랬지. 그래서 하루씩 사 두는 거야. 오는 날 굳어 있으면 안 되잖아.[/smile]」 | 끝 |
| [freed](../04_Dialogue_Database/lm_folk_1.md#node-freed) | 시작 | 노인이 텅 빈 모래 주머니를 만지작거립니다. 「[sad]여태 사다 쓴 날들 말이야. 그게 다 누구 거였는지, 이름이라도 알면 좋겠는데.[/sad]」 | 끝 |
| [dark](../04_Dialogue_Database/lm_folk_1.md#node-dark) | 시작 | 노인은 북문을 바라보고 앉아 있습니다. 손주가 온다면 그리로 올 겁니다. 당신을 알아보고 아주 천천히 웃습니다. 「[smile][slow]…굳어도… 이쪽을 보고… 굳을 거야.[/slow][/smile]」 | 끝 |
| [share](../04_Dialogue_Database/lm_folk_1.md#node-share) | 시작 | 「조합에 말 좀 전해 주게. 하루 값이 또 올랐어.」 | 끝 |
