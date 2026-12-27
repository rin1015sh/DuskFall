# 문 닫아 주는 앤 (calledan.ch_porter)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 문 닫아 주는 앤 |
| 영어 이름 | Ann, Who Shuts Doors |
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

- 한 줄:** 명령대로 관문을 닫아 다섯 살 딸을 황혼 안에 두고 나온 경비병. 서른일곱인데 쉰처럼 산다. `docs/story/companions.md:39`
- 역사**: 올루네의 저녁 종을 부어 온 종장이 마을. 15년 전 모든 저녁 종이 한꺼번에 울린 날 구덩이의 큰 종이 멈추지 않았고, 소리가 닿은 이들이 하나씩 굳기 시작했다. 촌장 오다의 말로 종장이 하겐이 수문을 닫아 마을째 물에 묻었다. 쉰둘이 못 나왔다. 오다는 15년 동안 "도둑이 수문을 망가뜨렸다"고 말해 왔다. `docs/content_expansion/DESIGN.md:28`
- 핵심 대사(cost): "끝은 원래 하루에 하나씩 오는 거다. 한꺼번에 오면 버티지 못하는 이가 많을 거다 — 절반쯤. 나라면 천천히 닫아 주겠지만… 이 손으로는 이제 못 한다. 누군가 내 손을 이어받는다면 모를까." — E5(브루나가 빛을 받음)의 이유를 여기서 준다. `docs/story/02_act2.md:308`
- 목적(디자인): 2막 반전의 문을 플레이어가 미리 열지, 닫아 줄지. 둘 다 정답이 아니다 — 몰아붙이면 진실이 빨리 오지만 그녀가 마음을 닫고, 넘어가 주면 2막에 그녀가 스스로 말한다(더 무겁게). `docs/story/companions.md:226`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 뜰 옆 집 3 | 149,100 | `ch_porter` | 중립 | 항상 | [st_porter](../04_Dialogue_Database/st_porter.md) | `data/maps/calledan.json:3244` |

겉모습: 인형 설정 `{"hair": "#8a8078", "skin": "#e0bc98", "tunic": "#6a5a4a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 st_porter

전체 분기: [st_porter](../04_Dialogue_Database/st_porter.md)

- 언제: 왕도 칼레단의 문 닫아 주는 앤에게 말 걸기(칸 149,100) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_porter.md#node-greet) | 시작 | 「발 닦고 들어와요. 아니, 우리 집 말고, 앞으로 남의 집 들어갈 때요. 나올 때 문도 닫고. 바람 들어가면 먼지가 앉아서 내가 또 닦아야 돼요.」 | `q0`, `q1` |
| [q0](../04_Dialogue_Database/st_porter.md#node-q0) | `greet` 1번; `q1` 1번 | 「얼굴만요. 눈을 뜨고 있잖아요. 먼지 앉으면 따갑지.」 | `q1` |
| [q1](../04_Dialogue_Database/st_porter.md#node-q1) | `greet` 2번; `q0` 1번 | 「하루에 네 집. 아흐레면 한 바퀴예요. 한 바퀴 돌면 첫 집에 또 먼지가 있고. 사는 게 원래 그런 거지, 뭐.」 | `q0` |
