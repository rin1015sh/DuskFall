# 돌 놓는 페코 (lent_market.peco)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 돌 놓는 페코 |
| 영어 이름 | Peco the Stone Player |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lm_small` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **왕의 학생** · `isern_took_heir` (E3·E4) · 새 질서의 대마법사. 편지는 더 쓰지 않는다. 마렌은 그의 곁에서 류트를 놓는다. · `docs/story/companions.md:285`
- 거부: 막마다 한 번 "낙인을 쓰지 않겠다"는 선택(`mark_refused_1~3`). 거부를 셋 다 하면 3막 [3-11] 베스페론 앞에서 손을 펴 낙인을 재로 떨어뜨릴 수 있다 — 심지가 없으니 그는 해를 잡지 못하고, 스스로 내려놓는다(`act3_vesperon_yielded`, E1b). `docs/story/00_overview.md:126`
- "그 목소리의 제안을 받아들여." (`bruna_voice_answered` 필요) → `bruna_voice_embraced`: 브루나가 여신의 손을 놓는다. 목소리가 크게 대답한다. 그는 끝나지 않는 저녁의 첫 사제가 된다. (악 루트가 아니어도 가능 — 이 경우 브루나는 떠나 3막에 적으로: 저녁의 대사제) `docs/story/companions.md:335`
- 점등인 전투(보스 — 해법 셋): ① 정면 ② 빛 — 광장의 꺼진 가로등 일곱을 켜면(손재주 DC 13 ×7, 전투 중 행동) 점등인이 '불을 켜는 자'로 돌아가 멈춘다(그는 원래 궁정 점등관이었다) ③ 레오닉의 등불 끄기(위 — 대가 큼) ④ [설득 20] "카일렌 모르. 궁정 점등관. 해 질 녘마다 등을 켜던 사람." (`leonic_pact_broken`이면 18) → 그가 등을 내려놓는다. `docs/story/companions.md:430`
- 챙기기 `orso_took_loot`(+250) — 오르소가 아주 작은 털실 모자 하나만 되돌려 놓는다 / 피난민 캠프에 돌려주기 `orso_returned_relics` / 두기 `orso_left_relics`. 티스가 있으면 이다 아줌마 남편 '바렌'의 반지를 알아본다. `docs/story/companions.md:587`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 29,46 | `peco` | 중립 | 항상 | [sq_peco](../04_Dialogue_Database/sq_peco.md) | `data/maps/lent_market.json:166` |

겉모습: 인형 설정 `{"hair": "#d8d4c8", "skin": "#c8a080", "tunic": "#4a5a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 sq_peco

전체 분기: [sq_peco](../04_Dialogue_Database/sq_peco.md) · 기획 메모: 하루장터의 세 돌 잇기 상대(market_stones).

- 언제: 하루장터의 돌 놓는 페코에게 말 걸기(칸 29,46) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_peco.md#node-greet) | 시작 | 노인이 물통을 엎어 놓고 그 위에 분필로 아홉 칸을 그렸습니다. 흰 돌 셋, 검은 돌 셋. 「[grin]앉아, 앉아.[/grin] 하루를 걸면 조합이 잡아가니까, 돈만 받아.」 | `bye`, `play`, `rule` |
| [rule](../04_Dialogue_Database/sq_peco.md#node-rule) | `greet` 2번 | 「돌 셋을 번갈아 놓아. 한 줄이 되면 이겨. 다 놓고도 줄이 안 나오면? [b]한 칸씩 밀어.[/b] 그래서 비기는 법이 없지. 첫 돌은 가운데 못 놔. 그건 어머니가 정한 거야. 안 그러면 내가 맨날 이겼거든.」 | `bye`, `play` |
| [play](../04_Dialogue_Database/sq_peco.md#node-play) | `greet` 1번; `rule` 1번 | 노인이 손바닥으로 판을 쓱 문지릅니다. | 끝 |
| [bye](../04_Dialogue_Database/sq_peco.md#node-bye) | `greet` 3번; `rule` 2번 | 「돌은 어디 안 가.」 노인이 돌 하나를 딱 소리 나게 내려놓습니다. | 끝 |
