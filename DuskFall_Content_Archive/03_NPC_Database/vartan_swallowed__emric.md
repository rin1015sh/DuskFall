# 집사 엠릭 (vartan_swallowed.emric)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 집사 엠릭 |
| 영어 이름 | Emric the Steward |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `vartan_after` |
| 맵 | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md)(퀘스트 단계 lamp) |
| 실행 확인 | 엔진 단위 실행 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) | 등을 켜 둔 장원 | 70,38 | `emric` | 중립 | 꺼짐(`vs_steward_rested`) | [vartan_steward](../04_Dialogue_Database/vartan_steward.md) | `data/maps/vartan_swallowed.json:1` |

겉모습: 인형 설정 `{"hair": "#c8c4bc", "skin": "#d8b090", "tunic": "#3a3440", "weapon": "apprentice_acid_staff"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 vartan_steward

전체 분기: [vartan_steward](../04_Dialogue_Database/vartan_steward.md) · 기획 메모: 먹힌 바르탄의 집사(기획서 7-2 ⑤) — 등을 넘겨받으면 vs_lamp_carried(홀의 망령이 빛에 굳는다 — 싸움 없이) · 거짓이 들키면 vs_steward_knows

- 언제: 바르탄, 먹힌 뒤의 집사 엠릭에게 말 걸기(칸 70,38) — 꺼짐(`vs_steward_rested`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/vartan_steward.md#node-greet) | `why` 1번; `inside` 1번; `home` 3번; `given` 2번; `caught` 1번 | 현관 앞에 노인이 등을 들고 서 있습니다. 노인이 말 한마디를 꺼내는 데 숨 세 번은 걸립니다. 「[slow]어서… 오십시오.[/slow] …나가시는 분은… 저쪽입니다.」 노인은 등을 들어 정문을 가리킵니다. 그 팔이 다 올라가기도 전에 당신은 벌써 계단을 다 올라왔습니다. | `caught`, `given`, `home`, `inside`, `leave`, `leonic`, `lied`, `saved`, `why` |
| [why](../04_Dialogue_Database/vartan_steward.md#node-why) | `greet` 1번 | 들여다보니 등에는 기름이 가득합니다. 줄어드는 기색이 없습니다. 「[calm]문간이… 어두우면… 못 찾습니다. 다 나가시면… 끄려고요. …몇 분이… 남으셨는지… [fade]제가… 셈이 느려서.[/fade][/calm]」 | `greet` |
| [inside](../04_Dialogue_Database/vartan_steward.md#node-inside) | `greet` 2번 | 홀 쪽에서 무언가가 마룻바닥을 끄는 소리가 들립니다. 「전에 가신… 분들입니다. 명단에… 계시던. [red]어두우면… 걸으십니다.[/red] 불이 있으면… 그냥… 사람이십니다. 홀의 등은… [b]난로 옆에… 줄이[/b] 있습니다.」 | `greet` |
| [leonic](../04_Dialogue_Database/vartan_steward.md#node-leonic) | `greet` 3번 | 노인이 든 등이 흔들립니다. 「[smile]아가씨. …모자가… 크십니다. 아버님 것을… 또.[/smile]」 레오닉은 벗은 모자를 가슴에 댑니다. 레오닉: 「[sad]…엠릭. 이제 나오셔도 됩니다. [slow]제가 마지막입니다.[/slow][/sad]」 엠릭이 고개를 기울여 레오닉의 뒤를 살핍니다. 정말 남은 사람이 없는지 확인하려는 모양입니다. | `lamp` |
| [saved](../04_Dialogue_Database/vartan_steward.md#node-saved) | `greet` 4번 | 노인은 셈을 합니다. 입술이 일흔 번 움직이는 동안 당신은 끝까지 기다려 줍니다. 「…[slow]맞습니다.[/slow] 그럼… 여섯이군요. 저희는… 원래… 문 닫는 사람들이라.」 노인은 웃는 데도 시간이 걸립니다. 다 웃고 나서 당신에게 등을 내밉니다. | `lamp` |
| [home](../04_Dialogue_Database/vartan_steward.md#node-home) | `greet` 5번; `stay` 1번 | 노인이 캠프 쪽을 봅니다. 등을 든 손이 떨리고 있습니다. 「[sad]예. …올해는 아무도… 안 부르셔서… 다들 저녁을… 드시고 계셨지요. 국이… 식기 전에… 앉으라고… [tremble]제가… 종을 쳤습니다.[/tremble][/sad]」 | `greet`, `home_lamp`, `stay` |
| [home_lamp](../04_Dialogue_Database/vartan_steward.md#node-home_lamp) | `home` 1번 성공; `home` 2번 | 당신의 말이 노인에게 닿는 데도 시간이 걸립니다. 떨리던 등이 천천히 멎습니다. 「[smile]…[slow]웃고… 계셨군요.[/slow] 그럼… 상은… 안 치워도… 되겠습니다.[/smile]」 노인이 당신에게 등을 내밉니다. | `lamp` |
| [given](../04_Dialogue_Database/vartan_steward.md#node-given) | `greet` 6번 | 노인이 안주머니에서 접은 종이를 꺼냅니다. 접힌 자리가 닳은 걸 보니 여러 번 펴 본 모양입니다. 「[sad]압니다. [slow]제가… 깨끗이… 옮겨 적었으니까요.[/slow] 글씨가… 좋다고… 하셔서. …그분들 몫으로… 켜 둔 겁니다. 이건… 못… 드립니다.[/sad]」 | `greet`, `keep` |
| [keep](../04_Dialogue_Database/vartan_steward.md#node-keep) | `given` 1번 | 「예.」 노인이 등을 조금 더 높이 듭니다. 그 빛이 당신에게도 비칩니다. 「…안은… [b]난로 옆… 줄을…[/b] 당기십시오.」 | 끝 |
| [lied](../04_Dialogue_Database/vartan_steward.md#node-lied) | `greet` 7번 성공 | 노인이 눈을 감습니다. 다 감는 데 숨 다섯 번이 걸립니다. 「[smile]…[slow]다행… 입니다.[/slow] 제가… 적은… 이름들이라.[/smile]」 노인은 가벼운 손짓으로 등을 내밉니다. 하지만 받아 들 당신에게 그 등은 가볍지 않을 겁니다. | `lamp` |
| [caught](../04_Dialogue_Database/vartan_steward.md#node-caught) | `greet` 7번 실패 | 노인이 당신을 봅니다. 등은 내밀지 않습니다. 「…명단은… 제가… 적었습니다. 돌아온 분이… 없는 건… [b]제가… 압니다.[/b]」 | `greet` |
| [stay](../04_Dialogue_Database/vartan_steward.md#node-stay) | `home` 1번 실패 | 노인이 고개를 젓습니다. 한 번 젓는 동안 구름 하나가 지나갈 만큼 느립니다. 「[sad]…저는… 등을… 돌리고 있어서… [tremble]얼굴은… 못… 뵈었습니다.[/tremble][/sad]」 | `home` |
| [lamp](../04_Dialogue_Database/vartan_steward.md#node-lamp) | `leonic` 1번; `saved` 1번; `home_lamp` 1번; `lied` 1번 | 당신의 손으로 넘어온 등은 [gold]따뜻합니다.[/gold] 엠릭이 현관 계단에 앉습니다. 무릎 굽히는 법을 잊었던 사람처럼 조심스럽습니다. 노인은 눈을 감고, [slow]다시 뜨지 않습니다.[/slow] 홀 안에서 무언가 끌리던 소리가 멎고, 등불 빛이 문턱을 넘어 안으로 들어갑니다. | 끝 |
| [leave](../04_Dialogue_Database/vartan_steward.md#node-leave) | `greet` 8번 | 「살펴…」 노인의 인사가 끝나기도 전에 당신은 벌써 안에 들어와 있습니다. 「[calm][fade]…가십시오.[/fade][/calm]」 | 끝 |
