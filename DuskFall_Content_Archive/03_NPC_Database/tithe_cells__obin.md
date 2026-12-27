# 오빈 (tithe_cells.obin)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 오빈 |
| 영어 이름 | Obin |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `tc_rebels` |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [수금꾼](../08_Combat_and_Character_Database/monsters.md#tithe_collector) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md)(퀘스트 단계 free, 퀘스트 단계 revolt) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 기름 창고 > 초소 지하 | 53,25 | `obin` | 중립 | 항상 | [tc_revolt](../04_Dialogue_Database/tc_revolt.md) | `data/maps/tithe_cells.json:121` |

겉모습: 인형 설정 `{"accent": "#7a7a4a", "hair": "#c8c0b0", "outfit_parts": ["scarf"], "skin": "#d8b090", "tunic": "#6a5a6a", "weapon": "club"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 tc_revolt

전체 분기: [tc_revolt](../04_Dialogue_Database/tc_revolt.md) · 기획 메모: 기름 창고 어귀 — 의자 다리를 든 죄수 셋. 함께 싸우기로 하면 맵 allies로 전투에 낀다(깃발 tc_revolt). 쓰러져도 죽지 않는다(downs).

- 언제: 초소 지하 감방의 하다에게 말 걸기(칸 53,23) — 조건 없음(항상)
- 언제: 초소 지하 감방의 오빈에게 말 걸기(칸 53,25) — 조건 없음(항상)
- 언제: 초소 지하 감방의 젠트에게 말 걸기(칸 55,25) — 조건 없음(항상)
- 언제: 구역 진입: 초소 지하 감방 구역 「기름 창고」(`oil_store`) · 필요한 인물 `hada` — 꺼짐(`tc_oil_won`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `tc_rebels_free`이면 → `bye`
- 말머리: `tc_oil_won`이면 → `won`
- 말머리: `tc_revolt_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tc_revolt.md#node-greet) | 시작 | 짐짝 뒤에 세 사람이 웅크리고 있습니다. 광부처럼 어깨가 벌어진 여자가 의자 다리를 당신 목에 겨누었다가 내립니다. 「[whisper]…머리 숙여. 저 안에 셋이야. 다락에 하나, 쇠뇌.[/whisper]」 노인이 옆에서 손가락을 꼽습니다. 오빈: 「[whisper]우리는 셋이었는데, 이제 셋보다 많구먼.[/whisper]」<br>— `tc_tis_joined`일 때: 짐짝 뒤에 세 사람이 웅크리고 있습니다. 광부처럼 어깨가 벌어진 여자가 의자 다리를 당신 목에 겨누었다가 내립니다. 「[whisper]…머리 숙여. 저 안에 넷이야. 다락에 하나, 쇠뇌.[/whisper]」 노인이 옆에서 손가락을 꼽습니다. 오빈: 「[whisper]우리는 셋이었는데, 이제 다섯이구먼. 하나 남네.[/whisper]」 | `alone`, `jent_no`, `jent_ok`, `oil`, `together` |
| [again](../04_Dialogue_Database/tc_revolt.md#node-again) | 시작 | 「[whisper]마음 정했어? 다리 저려 죽겠어.[/whisper]」 | `alone`, `jent_no`, `jent_ok`, `oil`, `together` |
| [oil](../04_Dialogue_Database/tc_revolt.md#node-oil) | `greet` 2번; `again` 2번; `oil` 2번; `jent_ok` 2번; `jent_no` 2번 | 하다가 짐짝 틈으로 바닥을 내다봅니다. 「[whisper]…저 멍청이들, 기름통 옆에 등잔을 놨네. 갱도에서 저랬으면 내가 먼저 때려죽였어.[/whisper] 좋아. 불은 네가 질러. 우리는 그쪽으로 안 갈게.」 | `alone`, `jent_no`, `jent_ok`, `oil`, `together` |
| [jent_ok](../04_Dialogue_Database/tc_revolt.md#node-jent_ok) | `greet` 3번 성공; `again` 3번 성공; `oil` 3번 성공; `jent_ok` 3번 성공; `jent_no` 3번 성공 | 젠트가 숨을 크게 들이쉽니다. 의자 다리를 쥔 손이 조금 덜 떨립니다. 젠트: 「[whisper]뒤에요. 네. 뒤는 잘해요.[/whisper]」 | `alone`, `jent_no`, `jent_ok`, `oil`, `together` |
| [jent_no](../04_Dialogue_Database/tc_revolt.md#node-jent_no) | `greet` 3번 실패; `again` 3번 실패; `oil` 3번 실패; `jent_ok` 3번 실패; `jent_no` 3번 실패 | 젠트가 고개를 젓습니다. 젠트: 「[tremble]뒤에 있어도 무서워요. 그래도 갈 거예요. 여기 혼자 있는 게 더 무서워요.[/tremble]」 | `alone`, `jent_no`, `jent_ok`, `oil`, `together` |
| [together](../04_Dialogue_Database/tc_revolt.md#node-together) | `greet` 1번; `again` 1번; `oil` 1번; `jent_ok` 1번; `jent_no` 1번 | 하다가 의자 다리에 침을 뱉고 고쳐 쥡니다. 「[drop]하나. 둘.[/drop] …너 먼저 나가. 네가 시작하면 우리가 따라붙을게.」 | 끝 |
| [alone](../04_Dialogue_Database/tc_revolt.md#node-alone) | `greet` 4번; `again` 4번; `oil` 4번; `jent_ok` 4번; `jent_no` 4번 | 하다가 당신을 빤히 봅니다. 「…혼자 멋진 척하네. 좋아. 마음 바뀌면 다시 와. [stern]우리는 여기서 의자 다리나 갈고 있을게.[/stern]」 | 끝 |
| [won](../04_Dialogue_Database/tc_revolt.md#node-won) | 시작 | 하다가 의자 다리를 바닥에 던집니다. 손바닥이 까져 있습니다. 「[slow]…이겼네.[/slow] 이길 줄 몰랐어. 그래서 이긴 다음에 뭘 할지 안 정했네.」 오빈이 수금꾼의 허리띠에서 하모니카를 찾아 제 주머니에 넣습니다. 오빈: 「내 것일세. 석 달 만이구먼.」 | `names`, `part`, `west` |
| [names](../04_Dialogue_Database/tc_revolt.md#node-names) | `won` 1번 | 하다의 얼굴이 굳습니다. 「열넷이 먼저 갔어. 그 이름도 있겠네.」 당신이 고개를 끄덕이자 하다가 젠트의 뒷덜미를 잡아 일으킵니다. 「우리는 그거 챙겨서 나간다. [b]누가 물어보면 대 줄 이름이 있어야지.[/b] 먼저 가. 언젠가 갚는다.」 | 끝 |
| [west](../04_Dialogue_Database/tc_revolt.md#node-west) | `won` 2번 | 하다가 무너진 통로 쪽을 봅니다. 천장에서 흙이 쏟아지고 있습니다. 「너희 먼저. 우리는 오딜을 데리고 따라갈게. 그 아줌마, 안 부르면 거기서 이불 개다가 죽을 사람이야.」 | 끝 |
| [part](../04_Dialogue_Database/tc_revolt.md#node-part) | `won` 3번 | 「그래. 뭉쳐 다니면 한꺼번에 잡히지.」 하다가 손을 내밉니다. 손바닥의 피가 당신 손에 묻습니다. 「[slow]열일곱 번째라며. 이름은?[/slow] …잊지 않을게.」 | 끝 |
| [bye](../04_Dialogue_Database/tc_revolt.md#node-bye) | 시작 | 「먼저 가. 우리도 곧 나갈 거야.」 하다가 턱으로 서쪽 문을 가리킵니다. 「오빈이 그거 불면서 나가재. [grin]미친 노인네.[/grin]」 | 끝 |
