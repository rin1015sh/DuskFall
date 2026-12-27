# 우편지기 도린 (hp_dorrin)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 우편지기 도린 |
| 영어 이름 | Dorrin the Mail Keeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `hp_folk` |
| 맵 | [고갯길](../02_World_and_Maps/high_pass.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_hp_dorrin`](../10_World_State_and_Flags/flags_def.md#dead_hp_dorrin)이(가) 켜진다. |
| 관련 퀘스트 | [늦은 편지](../05_Quest_Database/sq_late_mail.md)(퀘스트 단계 bag, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 sent (완료), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [고갯길](../02_World_and_Maps/high_pass.md) | 고개 쉼터 | 52,17 | `dorrin` | 중립 | 꺼짐(`dead_hp_dorrin`) | [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) | `data/maps/high_pass.json:23` |

겉모습: 인형 설정 `{"accent": "#a0522d", "accent2": "#3a3028", "beard": "beard_short", "body_type": "body_m", "hair": "#8a8078", "hair_style": "hair_short", "outfit_parts": ["scarf", "belt"], "skin": "#c89a78", "tunic": "#5a6a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_hp_dorrin`](../10_World_State_and_Flags/flags_def.md#dead_hp_dorrin) | [고갯길](../02_World_and_Maps/high_pass.md)의 [우편지기 도린](../03_NPC_Database/hp_dorrin.md)(`dorrin`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [늦은 편지](../05_Quest_Database/sq_late_mail.md) — 퀘스트 단계 lost (실패) |

## 상황별 대사 전문

### 대화 hp_dorrin

전체 분기: [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) · 기획 메모: 고갯길 — 우편지기. 관문 마을이 깨어나면(seventh_anchor_cut) 편지 주인이 온다.

- 언제: 고갯길의 우편지기 도린에게 말 걸기(칸 52,17) — 꺼짐(`dead_hp_dorrin`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `hp_bag` 그리고 꺼짐(`hp_bag_back`)이면 → `found`
- 말머리: `seventh_anchor_cut`이면 → `awake`
- 말머리: `hp_kept`이면 → `kept`
- 말머리: `hp_sent`이면 → `sent`
- 말머리: `hp_asked` 그리고 꺼짐(`hp_bag`)이면 → `wait`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/hp_dorrin.md#node-greet) | 시작 | 「발 조심해요. [grin]편지는 다시 쓰면 되지만 사람은 안 되니까.[/grin] 관문 마을 가는 길이면, 거긴 아무도 안 나와요. 열다섯 해째.」 | `bag`, `bye`, `letters` |
| [letters](../04_Dialogue_Database/hp_dorrin.md#node-letters) | `greet` 1번 | 「관문 마을 앞으로 온 거예요. 찾으러 오는 사람이 없으니 쌓아 두죠. 버리라는 사람도 있었어요. [slow]근데 부치는 사람은 아직 부치거든요.[/slow]」 | `bag`, `bye` |
| [bag](../04_Dialogue_Database/hp_dorrin.md#node-bag) | `greet` 2번; `letters` 1번 | 「올해 자루를 와이번이 채 갔어요. 돌다리 건너 저 바위에 둥지가 있어요. [worry]다리 위에서 날개 치면 피할 데가 없어요.[/worry] 굳이 거기로 갈 일 없으면 아래 염소길로 돌아가요.」 | `bye`, `promise` |
| [promise](../04_Dialogue_Database/hp_dorrin.md#node-promise) | `bag` 1번 | 「정말요? …둥지에 가죽 자루가 있을 거예요. 갈색이고, 끈이 빨개요. [smile]내가 묶었어요.[/smile]」 | 끝 |
| [kept](../04_Dialogue_Database/hp_dorrin.md#node-kept) | 시작 | 도린이 널빤지에 줄을 긋고 있습니다. 「열일곱째 칸이에요. [grin]미리 짜 두려고.[/grin]」 | `bye` |
| [sent](../04_Dialogue_Database/hp_dorrin.md#node-sent) | 시작 | 「돌려보낸 편지 중에 한 통이 벌써 또 왔어요. 봉투에 「[slow]나도[/slow]」라고만 적혀 있네요.」 | `bye` |
| [wait](../04_Dialogue_Database/hp_dorrin.md#node-wait) | 시작 | 「자루는 아직이죠? 괜찮아요. 편지는 원래 늦는 거니까.」 | `bye` |
| [found](../04_Dialogue_Database/hp_dorrin.md#node-found) | 시작 | 도린이 자루를 받아 안고 끈부터 살핍니다. 「…내 매듭 그대로네.」 편지를 한 통씩 털던 손이 멈춥니다. 「열여섯째 칸이네요. [slow]칸이 모자라면 어쩌나, 그 생각은 안 해 봤어요.[/slow]」 | `send`, `shelve` |
| [shelve](../04_Dialogue_Database/hp_dorrin.md#node-shelve) | `found` 1번 | 「그렇죠? [smile]칸이야 더 짜면 되지.[/smile] 이거 받아요. 겨울마다 한 병씩 아껴 둔 거예요.」 | `bye` |
| [send](../04_Dialogue_Database/hp_dorrin.md#node-send) | `found` 2번 | 도린이 한참 말이 없다가 붓을 듭니다. 봉투마다 「[slow]아직 기다리는 중[/slow]」이라고 적습니다. 「받을 사람이 없다고는 안 쓸래요. 그건 모르는 거니까. 이거 받아요. 겨울마다 한 병씩 아껴 둔 거예요.」 | `bye` |
| [awake](../04_Dialogue_Database/hp_dorrin.md#node-awake) | 시작 | 선반 아래쪽 여섯 칸이 비었습니다. 「[surprise]왔어요.[/surprise] 어제 어떤 아주머니가 올라와서, 어제 부친 편지 답장 왔냐고… [slow]열다섯 통 드렸어요.[/slow]」 | `awake2`, `bye` |
| [awake2](../04_Dialogue_Database/hp_dorrin.md#node-awake2) | `awake` 1번 | 「아무 말도요. 첫 장부터 앉아서 읽었어요. 저기 불가에서. 해가 안 지니까 [slow]등불도 필요 없었죠.[/slow]」 | `bye` |
| [bye](../04_Dialogue_Database/hp_dorrin.md#node-bye) | `greet` 3번; `letters` 2번; `bag` 2번; `kept` 1번; `sent` 1번; `wait` 1번 | 「바람 불면 벽에 붙어요. 고리 잡고.」 | 끝 |
