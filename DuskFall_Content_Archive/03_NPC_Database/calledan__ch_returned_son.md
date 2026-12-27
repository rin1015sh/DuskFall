# 돌아온 아들 하인 (calledan.ch_returned_son)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 돌아온 아들 하인 |
| 영어 이름 | Hein, the Son Come Home |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `folk` — 공동체 별난파 해변 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 선행 조건: 장원에 들어가는 길 셋 — ① 정문: 레오닉 동행이면 경비가 비켜 줌 ② 담 넘기: 운동 DC 13(북쪽 담 오르기 지점) + 은신 DC 13(경비 6의 시야) ③ 하인 문: 자물쇠 DC 15 또는 [기만] 하인에게 "영주님 손님" (바크 판정 — 엔진: 대화 없는 NPC 판정 → 작은 대화 `manor_servant` 2노드, 1단계 범위 밖이므로 companions 단계에서 추가) `docs/story/01_act1.md:398`
- 전투: 조우 `vm_manor`(들켰을 때만) — 경비×4, Lv4. 피하는 법: 정문(레오닉)·잠입·하인 문. `docs/story/01_act1.md:409`
- · `vm_manor` · [1-17] · vartan_march / manor · 경비 4 · 4 · 정문(레오닉)·잠입·하인 문 · `docs/story/01_act1.md:499`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 남쪽 거리 집 1 | 64,116 | `ch_returned_son` | 중립 | 항상 | [st_returned_son](../04_Dialogue_Database/st_returned_son.md) | `data/maps/calledan.json:2979` |

겉모습: 인형 설정 `{"hair": "#7a3a1e", "skin": "#d8b088", "tunic": "#5a5a6a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_returned_son

전체 분기: [st_returned_son](../04_Dialogue_Database/st_returned_son.md)

- 언제: 왕도 칼레단의 돌아온 아들 하인에게 말 걸기(칸 64,116) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_returned_son.md#node-greet) | 시작 | 남자가 굳은 여자 앞에 의자를 놓고 마주 앉아 있습니다. 여자가 가리키는 손끝이 남자의 이마에 닿을 듯합니다. 「[smile]밥 먹기 전에 손 씻으래요. 지금 저 손가락이 그 말이에요.[/smile]」 | `q0`, `q1` |
| [q0](../04_Dialogue_Database/st_returned_son.md#node-q0) | `greet` 1번; `q1` 1번 | 「물 뜨러 우물에 갔었어요. 열두 살 때. 성문 밖 우물이 더 시원해서요. 그게 다예요. 정말 그게 다예요.」 | `q1` |
| [q1](../04_Dialogue_Database/st_returned_son.md#node-q1) | `greet` 2번; `q0` 1번 | 「세 번이요.」 그가 두 손을 펴 여자 앞에 보여 줍니다. | `q0` |
