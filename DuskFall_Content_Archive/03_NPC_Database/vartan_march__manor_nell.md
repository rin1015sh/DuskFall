# 넬 (vartan_march.manor_nell)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 넬 |
| 영어 이름 | Nell |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `vartan_kitchen` |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | — | 48,35 | `manor_nell` | 중립 | 항상 | [manor_servant](../04_Dialogue_Database/manor_servant.md) | `data/maps/vartan_march.json:105` |

겉모습: 인형 설정 `{"accent": "#d8d0c0", "hair": "#6a4a30", "hair_style": "hair_bun", "outfit_parts": ["apron"], "skin": "#d8a884", "tunic": "#8a7a62", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 manor_servant

전체 분기: [manor_servant](../04_Dialogue_Database/manor_servant.md) · 기획 메모: [1-17] 바르탄 장원 하인 문. 말이 통하면 vm_servant_let_in(맵 flag_effects가 servant_door를 연다), 자루를 날라 주면 vm_apron(장원 무단 침입 허락).

- 언제: 바르탄 영지의 넬에게 말 걸기(칸 48,35) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `vm_apron`이면 → `apron_again`
- 말머리: `vm_servant_let_in`이면 → `open_again`
- 말머리: `vm_servant_shut`이면 → `shut`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/manor_servant.md#node-greet) | 시작 | 주방 하인이 밀가루 자루 셋을 문 앞에 쌓아 놓고 허리를 두드리고 있습니다. 「정문은 저쪽 돌아서요. 여긴 자루만 들어가는 문이에요.」 | `carried`, `flour`, `let_in`, `no`, `spilled` |
| [flour](../04_Dialogue_Database/manor_servant.md#node-flour) | `greet` 3번 | 넬이 문 쪽을 한 번 돌아봅니다. 「사흘이에요. 제가 세어 봤어요. 위에서는 버리라고 하는 껍질도 제가 밤에 갖다 줘요. 들키면 저도 그 밧줄에 묶이겠죠.」 | `carried`, `let_in`, `no`, `spilled` |
| [let_in](../04_Dialogue_Database/manor_servant.md#node-let_in) | `greet` 1번 성공; `flour` 1번 성공 | 넬이 앞치마에서 열쇠를 꺼내 자물쇠를 풉니다. 「복도에서 누가 물으면 저는 못 본 거예요. 서고는 북쪽 끝 방이고요.」 | — |
| [carried](../04_Dialogue_Database/manor_servant.md#node-carried) | `greet` 2번 성공; `flour` 2번 성공 | 자루 셋이 한 번에 들립니다. 넬이 입을 벌리고 보다가, 문을 열고 못에 걸린 앞치마를 던져 줍니다. 「이거 둘러요. 자루 멘 사람 얼굴은 아무도 안 봐요. 제가 삼 년째 그래요.」 | — |
| [spilled](../04_Dialogue_Database/manor_servant.md#node-spilled) | `greet` 2번 실패; `flour` 2번 실패 | 자루 귀퉁이가 터져 밀가루가 바지로 쏟아집니다. 넬이 한숨을 쉬고 빗자루를 듭니다. 「마음은 받을게요. 문은 못 열어요. 이거 쓸어 담는 동안 누가 나오면 저 큰일 나요.」 | — |
| [no](../04_Dialogue_Database/manor_servant.md#node-no) | `greet` 1번 실패; `flour` 1번 실패 | 「그런 손님이 오시면 부엌이 제일 먼저 알아요. 고기를 꺼내야 하니까.」 넬이 문에 등을 기댑니다. | — |
| [shut](../04_Dialogue_Database/manor_servant.md#node-shut) | 시작 | 「저 아무 말도 안 할 테니까, 자물쇠에 무슨 일이 생겨도 저는 몰라요. 지금은 콩을 까야 해서요.」 | — |
| [open_again](../04_Dialogue_Database/manor_servant.md#node-open_again) | 시작 | 「문 열려 있어요. 빨리요.」 | — |
| [apron_again](../04_Dialogue_Database/manor_servant.md#node-apron_again) | 시작 | 「앞치마 끈, 뒤에서 매야죠. 앞에서 매면 딱 봐도 손님이에요.」 | — |
