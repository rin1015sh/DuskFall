# 관문 마을 사람 (seventh_gate.awake_0)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 관문 마을 사람 |
| 영어 이름 | Gate Villager |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gate_village` |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 일곱째 관문 광장 | 38,55 | `awake_0` | 중립 | `seventh_anchor_cut` | [gate_villager](../04_Dialogue_Database/gate_villager.md) | `data/maps/seventh_gate.json:797` |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 일곱째 관문 광장 | 42,53 | `awake_1` | 중립 | `seventh_anchor_cut` | [gate_villager](../04_Dialogue_Database/gate_villager.md) | `data/maps/seventh_gate.json:809` |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 일곱째 관문 광장 | 33,46 | `awake_2` | 중립 | `seventh_anchor_cut` | [gate_villager](../04_Dialogue_Database/gate_villager.md) | `data/maps/seventh_gate.json:821` |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 일곱째 관문 광장 | 47,46 | `awake_3` | 중립 | `seventh_anchor_cut` | [gate_villager](../04_Dialogue_Database/gate_villager.md) | `data/maps/seventh_gate.json:833` |

겉모습: 인형 설정 `{"hair": "#4a3020", "skin": "#c8a080", "tunic": "#5a6a50", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 gate_villager

전체 분기: [gate_villager](../04_Dialogue_Database/gate_villager.md) · 기획 메모: [2-13] 깨어난 관문 마을 사람(닻을 끊은 뒤).

- 언제: 일곱째 관문의 관문 마을 사람에게 말 걸기(칸 38,55) — `seventh_anchor_cut`
- 언제: 일곱째 관문의 관문 마을 사람에게 말 걸기(칸 42,53) — `seventh_anchor_cut`
- 언제: 일곱째 관문의 관문 마을 사람에게 말 걸기(칸 33,46) — `seventh_anchor_cut`
- 언제: 일곱째 관문의 관문 마을 사람에게 말 걸기(칸 47,46) — `seventh_anchor_cut`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gate_villager.md#node-greet) | 시작 | 마을 사람이 빵을 쪼개 옆 사람에게 나눠 주다가 당신을 봅니다. 「[smile]빵이 아직 따뜻해요. 15년 됐다는데. 해가 조금 내려갔죠? 나만 그렇게 보이나.[/smile]」 | `bye`, `go` |
| [go](../04_Dialogue_Database/gate_villager.md#node-go) | `greet` 1번 | 「[sad]문이 열렸으니 나가야죠. 근데 다들 문 앞까지 갔다가 돌아와요. 빵 두고 왔다, 문 안 잠갔다, 하면서요. …밖에서 우리를 기다린 사람이 있을까요?[/sad]」 | 끝 |
| [bye](../04_Dialogue_Database/gate_villager.md#node-bye) | `greet` 2번 | 「당신들도요. 손등이 빛나네요. 예쁘다고 하면 안 되는 거죠?」 | 끝 |

### 대화 sky_sinks

전체 분기: [sky_sinks](../04_Dialogue_Database/sky_sinks.md) · 기획 메모: [2-13] 닻을 끊고 탑을 내려올 때: 하늘이 내려앉고 종이 한 번, 마을이 깨어난다. 자연 해넘이의 대가를 작게 먼저 보여 준다(knows_sunset_cost는 켜지 않는다).

- 언제: 구역 진입: 일곱째 관문 구역 「tower_foot」(`tower_foot`) · 우선순위 8 — `seventh_anchor_cut`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sky_sinks.md#node-greet) | 시작 | 하늘이 손가락 한 마디만큼 내려앉았습니다. 멀리 해시계탑에서 [gold]종[/gold]이 한 번 웁니다. 탑 밖에서는 사람들이 숨을 몰아쉬고 넘어지면서, 15년이나 늦어진 하루를 이어 가고 있습니다. 문가에는 바구니를 든 여자가 서 있습니다. 「[surprise]…방금까지 저녁이었는데. 아직 저녁이네요.[/surprise]」 | `cost` |
| [cost](../04_Dialogue_Database/sky_sinks.md#node-cost) | `greet` 1번; `greet` 2번 | 여자가 누운 사람들을 세어 봅니다. 다 세고 나서 다시 셉니다. 「[sad]저는 멀쩡해요. 저 사람들은… 15년 치가 한꺼번에 왔나 봐요. 깨자마자 졸리다고 하더니 눕고는… [tremble]안 일어나요.[/tremble] 버틴 사람이 반쯤. 나는 왜 버텼는지 모르겠어요.[/sad]」 | `quiet`, `truth` |
| [truth](../04_Dialogue_Database/sky_sinks.md#node-truth) | `cost` 1번 | 여자가 탑 꼭대기를 올려다봅니다. 「[surprise]…카스 도련님이 저기 있었어요? 해 질 때마다 손을 흔들어 주던 분인데.[/surprise]」 그러고는 들고 있던 바구니를 내려놓습니다. 「[slow]그럼 이제 좀 쉬시겠네.[/slow]」 | 끝 |
| [quiet](../04_Dialogue_Database/sky_sinks.md#node-quiet) | `cost` 2번 | 여자도 더 묻지 않습니다. 겉옷을 벗어 누운 사람 하나에게 덮어 줄 뿐입니다. 「문이 열려 있네요. 늘 열려 있었나요?」 | 끝 |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_seventh_gate_17` | 항상 · 일곱째 관문 | 관문 마을 사람: 우리 애가 나보다 나이가 많아졌어.<br>관문 마을 사람: 인사는 했고?<br>관문 마을 사람: 존댓말이 나오더라고. |
| `gossip_seventh_gate_18` | `bell_5` · 일곱째 관문 | 관문 마을 사람: 바르탄 쪽에서 아무도 안 와.<br>관문 마을 사람: 올 사람이 다 온 거겠지. |
