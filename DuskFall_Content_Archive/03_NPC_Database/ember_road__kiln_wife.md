# 숯쟁이 메라 (ember_road.kiln_wife)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 숯쟁이 메라 |
| 영어 이름 | Mera the Charcoal Burner |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `kiln` |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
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
| [언덕길](../02_World_and_Maps/ember_road.md) | — | 22,65 | `kiln_wife` | 중립 | 항상 | [kiln_couple](../04_Dialogue_Database/kiln_couple.md) | `data/maps/ember_road.json:613` |

겉모습: 인형 설정 `{"hair": "#6a4a30", "skin": "#d8a078", "tunic": "#5a4638", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 kiln_couple

전체 분기: [kiln_couple](../04_Dialogue_Database/kiln_couple.md) · 기획 메모: 언덕길 숯쟁이 부부(기획서 7-1) — 재망토 다섯에게 물을 준 사람들. ember_warned(매복을 안다) · kiln_message(안부 → 매복 대화 선택지) · kiln_told_on(재망토에게 팔림)

- 언제: 언덕길의 숯쟁이 도반에게 말 걸기(칸 24,64) — 조건 없음(항상)
- 언제: 언덕길의 숯쟁이 메라에게 말 걸기(칸 22,65) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `ashcloak_truce` 그리고 `kiln_message` 그리고 꺼짐(`kiln_porridge`)이면 → `after_truce`
- 말머리: `ashcloak_slain`이면 → `after_slain`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/kiln_couple.md#node-greet) | `hand` 1번; `ahead` 2번 | 숯가마에서 연기가 가늘게 오르고, 그 앞에 손끝이 까만 부부가 있습니다. 여자가 물 사발을 내밀다가 당신 손등을 보고 멈칫합니다. 그래도 사발은 거두지 않습니다. 「길이 멀죠. 앉아요. 재 묻어요, 거긴.」 | `ahead`, `bowls`, `hand`, `leave` |
| [hand](../04_Dialogue_Database/kiln_couple.md#node-hand) | `greet` 1번; `greet` 3번 실패 | 남자가 껄껄 웃습니다. 웃는 입에 이가 하나 비어 있습니다. 「[grin]우리 손은 뭐 하얗소? 물은 색을 안 가려요. 목이 마른가 안 마른가만 보지.[/grin]」 | `greet` |
| [bowls](../04_Dialogue_Database/kiln_couple.md#node-bowls) | `greet` 3번 성공; `ahead` 1번 | 여자는 이미 깨끗한 사발을 앞치마로 닦고 또 닦습니다. 「[wary]…다섯이 자고 갔어요. 재 묻은 망토에. 예의 바른 애들이에요. 설거지도 하고.[/wary]」 그러고는 남편을 봅니다. 남편은 말리지 않습니다. 「[b]바위 위에 있어요. 양쪽에.[/b] 당신 같은 손을 기다려요.」 | `rocks`, `why` |
| [ahead](../04_Dialogue_Database/kiln_couple.md#node-ahead) | `greet` 2번 | 두 사람이 서로 눈치를 봅니다. 남자는 괜히 부지깽이로 재를 뒤적입니다. 「[wary]바위요. 바위가 많아요. 요즘은 바위를 잘 보고 다녀야 해요. 위쪽을.[/wary]」 | `bowls`, `greet` |
| [why](../04_Dialogue_Database/kiln_couple.md#node-why) | `bowls` 1번; `rocks` 1번 | 「걔들 활 드는 애가 물을 두 번 마시더라고요. 한 번은 목말라서. [slow]한 번은 가기 싫어서.[/slow]」 여자가 다 닦은 사발을 엎어 놓습니다. 「안부 전해 줘요. 메라가 그랬다고. 죽 남았다고.」 | `leave`, `rocks` |
| [rocks](../04_Dialogue_Database/kiln_couple.md#node-rocks) | `bowls` 2번; `why` 1번 | 바위 이야기가 나오자 남자는 갑자기 전문가 같은 얼굴이 됩니다. 「[proud]길 서쪽 것 말이오, [b]쐐기 하나[/b]로 버텨요. 내가 받쳐 놨으니 알지. 동쪽 것도. 우리 마차 지나갈 때 구를까 봐. …빼면 굴러요. [whisper]그 말은 내가 안 한 걸로 합시다.[/whisper][/proud]」 | `leave`, `why` |
| [leave](../04_Dialogue_Database/kiln_couple.md#node-leave) | `greet` 4번; `why` 2번; `rocks` 2번 | 떠나는 당신 뒤에서 여자가 사발 헹구는 소리가 들립니다. 두 사람이 사는 집인데, 일곱 개를 다 헹굽니다. | 끝 |
| [after_truce](../04_Dialogue_Database/kiln_couple.md#node-after_truce) | 시작 | 사발이 여덟 개로 늘었습니다. 여자가 그중 하나를 채워 당신에게 줍니다. 「다 먹고 갔어요, 죽. 활 든 애가 세 그릇. 그 말 전한 사람도 먹으라고, 한 그릇 남겨 뒀어요.」 | `eaten` |
| [eaten](../04_Dialogue_Database/kiln_couple.md#node-eaten) | `after_truce` 1번 | 「[smile]짜죠? 걔가 울면서 먹어서 그래요.[/smile]」 | 끝 |
| [after_slain](../04_Dialogue_Database/kiln_couple.md#node-after_slain) | 시작 | 나와 있는 사발은 두 개뿐입니다. 나머지 다섯은 씻어서 엎어 놓았습니다. 여자가 당신 신발에 묻은 피를 보고 고개를 돌립니다. 그래도 물은 따라 줍니다. 「[sad]…마시고 가요.[/sad]」 | 끝 |
