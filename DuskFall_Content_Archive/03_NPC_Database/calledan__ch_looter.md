# 빈집 도는 셉 (calledan.ch_looter)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 빈집 도는 셉 |
| 영어 이름 | Sepp the House-Picker |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `folk` — 공동체 별난파 해변 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [산적 칼잡이](../08_Combat_and_Character_Database/monsters.md#bandit) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 black, king, seat, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 뒤집기의 대가(플레이어에게 그 자리에서 말함):** 지는 해의 각도는 누군가 해가 다 질 때까지 계산의 방에서 붙들고 있어야 한다. 이세른이 남는다 → **파티에서 빠진다**(`isern_holds_angle` — engine `leave_party`). 그녀의 생사는 꼭대기에서 고르는 해넘이 방식이 정한다: 다정한 해넘이(E5)면 저녁 하나를 받고 내려온다 / 한꺼번에 지는 해넘이(E1·E1b·E2)면 그 무게를 붙든 채 끝난다(속죄) / 해가 지지 않으면(E3b·E4) 그 자리에 영원히 서 있다. `docs/story/03_act3.md:202`
- 이세른: "그림자 길이로 보면 해의 고도는 1.7도. 15년 전과 같소. 정확히." / "Judging by the shadows, the sun's altitude is 1.7 degrees. The same as fifteen years ago. Exactly." `docs/story/02_act2.md:85`
- 핵심 대사: (마렌) "이세른. 늦었네. 근데 너 고맙다는 말 할 줄 알게 됐다며? 해 봐." / (이세른) "고맙다, 마렌. 15년 동안 미안했고." (마렌) "순서가 틀렸어. 미안이 먼저지. 고쳐 줄까?" / (reversed) "각도는 내가 붙든다. 일곱째 자리에서. …고쳐 주시오. 틀렸으면." `docs/story/03_act3.md:200`
- · (그 밖) · 브루나는 장례 노래만 부른다. 기도는 하지 않는다. "듣는 사람 없어도 돼요. 노래는 원래 죽은 사람 들으라고 부르는 거니까." · Bruna sings only funeral songs now. He doesn't pray. "Doesn't matter if no one's listening. Songs are for the dead to hear anyway." · `docs/story/03_act3.md:388`
- 베스페론(목소리): "내 가장 좋은 학생. 이번엔 끝까지 계산해 보겠느냐? 해가 질 각도는 너만 안다." `docs/story/companions.md:273`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 거리 서 1 | 16,69 | `ch_looter` | 중립 | 꺼짐(`square_blocked`) | [st_looter](../04_Dialogue_Database/st_looter.md) | `data/maps/calledan.json:11` |

겉모습: 인형 설정 `{"hair": "#3a2a20", "skin": "#b08060", "tunic": "#4a4a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_looter

전체 분기: [st_looter](../04_Dialogue_Database/st_looter.md)

- 언제: 왕도 칼레단의 빈집 도는 셉에게 말 걸기(칸 16,69) — 꺼짐(`square_blocked`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_looter.md#node-greet) | 시작 | 자루를 멘 남자가 화들짝 놀라 두 손을 듭니다. 자루가 떨어지며 숟가락 소리가 납니다. 「[fear]안 훔쳤어요. 아니, 훔쳤는데, 주인이 저기 서 있어서 물어는 봤어요.[/fear]」 | `q0`, `q1` |
| [q0](../04_Dialogue_Database/st_looter.md#node-q0) | `greet` 1번; `q1` 1번 | 「…아무 말도 안 하죠. 그래서 숟가락만 가져가려고요. 말리면 두고 가고.」 그는 정말로 잠시 기다려 봅니다. | `q1` |
| [q1](../04_Dialogue_Database/st_looter.md#node-q1) | `greet` 2번; `q0` 1번 | 「[sad]…우리 애 거예요. 여기, 우리 집이었거든요. 그날 나는 성 밖에 술 마시러 나가 있었고요.[/sad]」 | `q0` |
