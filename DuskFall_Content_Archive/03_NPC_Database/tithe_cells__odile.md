# 오딜 (tithe_cells.odile)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 오딜 |
| 영어 이름 | Odile |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `tc_prisoners` |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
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
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 의무실 > 초소 지하 | 54,4 | `odile` | 중립 | 항상 | [tc_odile](../04_Dialogue_Database/tc_odile.md) | `data/maps/tithe_cells.json:145` |

겉모습: 인형 설정 `{"accent": "#a84038", "hair": "#8a8074", "hair_style": "hair_bun", "outfit_parts": ["apron"], "skin": "#c09070", "tunic": "#d8d0c0"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 tc_odile

전체 분기: [tc_odile](../04_Dialogue_Database/tc_odile.md) · 기획 메모: 의무실 — 갇힌 채로 갇힌 사람을 돌보는 약초꾼. 짧은 휴식·긴 휴식·야영 물자를 겪어 보는 방(bunks). 셋이 기름 창고에서 기다린다고 알려 준다.

- 언제: 초소 지하 감방의 오딜에게 말 걸기(칸 54,4) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `tc_oil_won`이면 → `after`
- 말머리: `tc_od_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tc_odile.md#node-greet) | 시작 | 당신이 문을 닫자 복도의 돌 떨어지는 소리가 멀어집니다. 침대 사이에서 앞치마를 두른 여자가 가위를 들고 돌아봅니다. 당신의 얼굴을, 다음에 신발을, 마지막으로 손등을 봅니다. 「[tired]…수금꾼은 아니네요. 수금꾼은 문을 안 닫거든요.[/tired]」 | `bye`, `come`, `gone`, `rest`, `who` |
| [again](../04_Dialogue_Database/tc_odile.md#node-again) | 시작 | 「아직 안 갔어요? 천장이 잠잠해졌어요. 그렇다고 믿지는 말고요.」 | `bye`, `come`, `gone`, `rest`, `who` |
| [who](../04_Dialogue_Database/tc_odile.md#node-who) | `greet` 1번; `again` 1번; `who` 1번; `rest` 1번; `gone` 1번; `come` 1번 | 「오딜이에요. 약초를 팔았어요. 지금은 팔릴 사람을 고치고 있고요.」 가위를 앞치마에 넣습니다. 「걷지 못하면 값이 안 나가니까. 그래서 저만 여기 오래 있었어요. [slow]고치는 사람은 안 데려가더라고요.[/slow]」 | `bye`, `come`, `gone`, `rest`, `who` |
| [rest](../04_Dialogue_Database/tc_odile.md#node-rest) | `greet` 2번; `again` 2번; `who` 2번; `rest` 2번; `gone` 2번; `come` 2번 | 「침대는 많아요. 주인이 없어서.」 오딜이 이불을 하나 털어 줍니다. 「한 시간쯤 숨만 돌려도 상처는 반쯤 아물어요. 하룻밤 푹 자면 다 나을 거고. 자려면 먹을 게 있어야 하는데… 저기 구석 상자에 그 사람들 [gold]식량[/gold]이 있어요. 제가 못 본 걸로 할게요. 문에 빗장 걸면 아침까지는 아무도 안 와요. [wary]복도가 저 모양이라 올 길도 없고.[/wary]」 | `bye`, `come`, `gone`, `rest`, `who` |
| [gone](../04_Dialogue_Database/tc_odile.md#node-gone) | `greet` 3번; `again` 3번; `who` 3번; `rest` 3번; `gone` 3번; `come` 3번 | 「걸을 수 있는 사람은 어젯밤에 셋 남았어요. 광부 하나, 노인 하나, 겁 많은 애 하나.」 오딜이 남쪽 문을 턱으로 가리킵니다. 「하늘이 꿀렁하니까 셋이 의자 다리를 분질러 들고 저리 갔어요. 기름 창고. 거길 지나야 계단이거든요. 안 돌아왔고, 조용해요. [whisper]아직 안 싸운 거예요. 숨어서 기다리는 거지.[/whisper]」 | `bye`, `come`, `gone`, `rest`, `who` |
| [come](../04_Dialogue_Database/tc_odile.md#node-come) | `greet` 4번; `again` 4번; `who` 4번; `rest` 4번; `gone` 4번; `come` 4번 | 오딜이 침대를 하나씩 봅니다. 다 비어 있습니다. 「…아직 하나 들어올 것 같아서요. 저기서 싸우면 누가 다칠 거잖아요.」 오딜은 붕대를 둘둘 감아 당신 손에 물약과 함께 쥐여 줍니다. 「끝나면 불러요. 그때는 저도 갈게요. [slow]이번에는 고쳐서 내보내는 게 아니라, 같이 나가는 거니까.[/slow]」 | `bye`, `come`, `gone`, `rest`, `who` |
| [bye](../04_Dialogue_Database/tc_odile.md#node-bye) | `greet` 5번; `again` 5번; `who` 5번; `rest` 5번; `gone` 5번; `come` 5번 | 「발밑 조심해요. 저 방은 기름이 새요.」 오딜은 벌써 다음 붕대를 자르고 있습니다. | 끝 |
| [after](../04_Dialogue_Database/tc_odile.md#node-after) | 시작 | 오딜이 문턱에 서서 기름 창고 쪽을 봅니다. 가위는 앞치마에 들어 있습니다. 「끝났어요? 다 걸어서 나왔어요?」 당신이 고개를 끄덕이자 오딜은 빈 침대의 이불을 전부 개기 시작합니다. 「먼저 가요. 이거만 개고 갈게요. [smile]다음에 누울 사람이 없게.[/smile]」 | 끝 |
