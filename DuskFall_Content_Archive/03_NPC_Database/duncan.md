# 느린 일꾼 (duncan)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 느린 일꾼 |
| 영어 이름 | A Slow Laborer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lm_small` |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_duncan`](../10_World_State_and_Flags/flags_def.md#dead_duncan)이(가) 켜진다. |
| 관련 퀘스트 | [받지 못한 품삯](../05_Quest_Database/sq_wages.md)(퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 전투(거부 시): 조우 `ag_keepers` — 정원 수호자×6(돌 골렘 바탕, CR 4), Lv8. **해법:** ① 정면 ② 떠 있는 꽃잎 구역 = 수호자의 이동을 늦추는 장식이 아니라 '시간이 느린 표면'(새 표면: 느림 — 이동 반, engine_needs 낮음; 없으면 진흙으로 대체) ③ 정원을 그냥 빠져나가기(입구까지 12칸 — 수호자는 정원 밖으로 안 나옴). `docs/story/02_act2.md:338`
- > 새 맵: `amber_fields` — 큰 160×140. 2막 허브. 서쪽(경계 진입점, 빛의 벽 안쪽) → 중앙 들판(굳은 추수꾼들, 멈춘 수레, 공중에 뜬 새 떼) → 남서 **버려진 물방앗간**(선 루트 피난처) / 서쪽 **출장 수도원**(악 루트 은신처) → 남쪽 **고요골**(저녁의 집이 돌보는 느린 마을) → 북쪽 **재망토 야영지**(바위 언덕) → 중앙 북동 **떨어진 해 구덩이**(셋째 닻의 조각이 떨어진 곳) → 동쪽 **왕도**(꺼진 가로등 줄, 끝에 칼레단 성벽이 보이는 언덕). 맵 가장자리 출구: 북서 `old_observatory`, 남동 `seventh_gate`, 북동 `olune_sanctum`, 동쪽 들판 끝 `amber_garden`(꿈 3 뒤 표시), 서쪽 깊은 곳 `house_of_evening`, 남서 `greyear_warren`(선택). 전투 구역: `crater`, `field_wraiths_a/b`, `royal_road`, `debt_ambush`, `ashcloak_hunt`, `ashcloak_camp`. 그림자 구역(flag_rects로 표시 — 호박 망령이 움직이는 곳): 들판 동쪽 절반. `docs/story/02_act2.md:74`
- 등장: 로웨나 마르로우(friendly, 세력 `house`), 느린 마을 사람들 `docs/story/02_act2.md:194`
- 목적(디자인): 신이 대답하지 않을 때, 다른 무언가가 대답한다면. 쉬운 기적과 느린 돌봄. **어느 쪽도 아이는 산다**(아동 피해 금지) — 대가는 브루나에게 온다. `docs/story/companions.md:311`
- · 로웨나 · 느린 해요체 → 티스에게 해체 · 0 · 문장 사이가 길다 · `docs/story/VOICE_GUIDE.md:341`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) | 하루장터 | 33,38 | `duncan` | 중립 | 항상 | [sq_duncan](../04_Dialogue_Database/sq_duncan.md) | `data/maps/lent_market.json:189` |

겉모습: 인형 설정 `{"hair": "#6a3a1e", "skin": "#c89a78", "tunic": "#7a6a4a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_duncan`](../10_World_State_and_Flags/flags_def.md#dead_duncan) | 퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 단계 lost (실패) |

## 상황별 대사 전문

### 대화 sq_duncan

전체 분기: [sq_duncan](../04_Dialogue_Database/sq_duncan.md) · 기획 메모: 작은 퀘스트 '받지 못한 품삯' — 하루를 일하고 하루를 받지 못한 일꾼. 형 코빈은 칼레단에 갔다(8).

- 언제: 하루장터의 느린 일꾼에게 말 걸기(칸 33,38) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `dn_done`이면 → `done`
- 말머리: `lm_market_freed`이면 → `freed`
- 말머리: `dn_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/sq_duncan.md#node-greet) | 시작 | 젊은 일꾼이 짐짝에 기대앉아 있습니다. 당신이 인사를 하자, 대답이 돌아오기까지 세 번 숨 쉴 만큼 걸립니다. 「[slow]…어… 안녕… 하세요.[/slow] 미안해요. 어제 하루치를… 못 받아서… 느려요.」 | `leave`, `what`, `who` |
| [what](../04_Dialogue_Database/sq_duncan.md#node-what) | `greet` 1번 | 「여기선… 품삯을 하루로… 줘요. 하루를 일하면… [b]모래 한 병[/b]. 그걸 안 마시면… 굳어요. 조금씩.」 그가 손가락을 구부려 보입니다. 다 구부리는 데 한참 걸립니다. 「병에 제 이름까지… 적혀 있었는데.」 | `who` |
| [who](../04_Dialogue_Database/sq_duncan.md#node-who) | `greet` 2번; `what` 1번 | 「감독… [b]바스코[/b]. 장부에는 줬다고… 적혀 있대요.」 그가 웃으려고 하는데, 웃음이 도착하기 전에 다른 생각이 먼저 온 것 같습니다. 「형한테 가려고… 모으고 있었어요. 형이 칼레단에… [slow]하루만 벌고 온다고 했거든요.[/slow]」 | `bro`, `leave`, `ok` |
| [bro](../04_Dialogue_Database/sq_duncan.md#node-bro) | `who` 2번; `again` 3번 | 「[b]코빈[/b]이요. 저보다 목소리가… 커요. 노래도… 하고.」 그가 천천히 숨을 들이쉽니다. 「혹시… 만나면요. 둔칸은… 아직 일하고 있다고… 전해 주세요.」 | `leave`, `ok` |
| [ok](../04_Dialogue_Database/sq_duncan.md#node-ok) | `who` 1번; `bro` 1번 | 「[slow]…정말요?[/slow]」 당신이 돌아서서 다섯 걸음을 걷고 나서야 등 뒤에서 목소리가 들립니다. 「[smile]고맙습니다![/smile]」 | 끝 |
| [again](../04_Dialogue_Database/sq_duncan.md#node-again) | 시작 | 둔칸의 눈이 천천히 당신을 찾아옵니다. 「[slow]…아. 오셨네요.[/slow]」 | `bro`, `leave`, `morning`, `paid` |
| [paid](../04_Dialogue_Database/sq_duncan.md#node-paid) | `again` 1번 | 둔칸이 병을 비웁니다. 한 모금에 눈이 빨라지고, 두 모금에 어깨가 펴지고, 세 모금째에 말이 터져 나옵니다. 「[surprise]와! 와, 파리가 원래 이렇게 느렸어요? 아니, 제가, 제가 빨라진 거죠?[/surprise]」 그는 짐짝을 세 개나 들어 올렸다가 내려놓고, 당신의 손을 잡고 흔듭니다. 「형한테 갈 수 있어요. [b]갈 수 있다고요![/b]」 | 끝 |
| [morning](../04_Dialogue_Database/sq_duncan.md#node-morning) | `again` 2번 | 봉인이 뜯기자 짐짝 사이로 흰 빛이 새어 나옵니다. 둔칸은 처음에 눈을 가렸다가, 손가락을 하나씩 폅니다. 새 한 마리가 그의 무릎에 앉습니다. 「[slow]…이거 제 어제예요.[/slow] 아니, 제 어제보다 좋은데.」 그가 웃습니다. 이번에는 웃음이 제때 도착합니다. | 끝 |
| [done](../04_Dialogue_Database/sq_duncan.md#node-done) | 시작 | 「[smile]안녕하세요![/smile]」 대답이 바로 돌아옵니다. 그는 스스로도 그게 좋은지 한 번 더 말합니다. 「안녕하세요!」 | 끝 |
| [freed](../04_Dialogue_Database/sq_duncan.md#node-freed) | 시작 | 「[smile]조합이 문을 닫았다면서요! 저 오늘 것도, 어제 것도 다 돌려받았어요![/smile] 어제 걸 오늘 쓰니까 이상해요. 하루가 너무 [b]길어요.[/b]」 형 코빈을 만나거든 전해 달라고, 그는 세 번이나 말합니다. 「둔칸이 간다고요!」 | 끝 |
| [leave](../04_Dialogue_Database/sq_duncan.md#node-leave) | `greet` 3번; `who` 3번; `bro` 2번; `again` 4번 | 「[slow]…네.[/slow]」 대답이 들렸을 때 당신은 이미 다른 곳을 보고 있습니다. | 끝 |
