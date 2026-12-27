# 숯쟁이 벤노 (charcoal_wood.benno)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 숯쟁이 벤노 |
| 영어 이름 | Benno the Burner |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `cw_burners` |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 숯마당 | 24,32 | `benno` | 중립 | 항상 | [cw_benno](../04_Dialogue_Database/cw_benno.md) | `data/maps/charcoal_wood.json:48` |

겉모습: 인형 설정 `{"accent": "#3a302a", "body_type": "body_m", "hair": "#5a3a24", "hair_style": "hair_short_curly", "outfit_parts": ["rolled_sleeves", "suspenders"], "skin": "#c09070", "tunic": "#5a4a3a", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## 상황별 대사 전문

### 대화 cw_benno

전체 분기: [cw_benno](../04_Dialogue_Database/cw_benno.md) · 기획 메모: 숯굽는 숲 — 겁 많은 젊은 숯쟁이. 가마 연기 읽는 법을 알려 주고, 토비 이야기를 한다.

- 언제: 숯굽는 숲의 숯쟁이 벤노에게 말 걸기(칸 24,32) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `cw_tobi_home`이면 → `after`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/cw_benno.md#node-greet) | 시작 | 젊은 숯쟁이가 장작을 세고 있습니다. 같은 장작을 세 번째 세는 중입니다. 「마흔둘, 마흔셋… 아, [fear]저한테 말 걸지 마세요.[/fear] 저는 연기만 봐요. 연기 보는 사람이에요.」 | `bye`, `smoke`, `tobi` |
| [smoke](../04_Dialogue_Database/cw_benno.md#node-smoke) | `greet` 1번 | 벤노의 얼굴이 환해집니다. 「[b]흰색[/b]은 물. 아직 멀었어요. [b]누런색[/b]은 반. 열면 불나요. [b]푸른색[/b]이면 다 된 거예요. 그때 열면 숯이 쨍그랑 해요. [smile]되게 예쁜 소리예요.[/smile]」 | `bye`, `tobi` |
| [tobi](../04_Dialogue_Database/cw_benno.md#node-tobi) | `greet` 2번; `smoke` 1번 | 벤노가 장작을 떨어뜨립니다. 「[whisper]동쪽 끝 식은 가마에 토비가 있어요.[/whisper] 고블린들이 왔을 때 숨었는데, 그 뒤로 한 번도 안 나왔어요. 제가 밤마다 빵을 넣어 줘요. [tremble]마고 아줌마한테는 말 못 했어요. 토비가 못 나오겠대서.[/tremble]」 | `brave`, `bye2` |
| [brave](../04_Dialogue_Database/cw_benno.md#node-brave) | `tobi` 2번 | 「숨겨 준 거 아니에요. 저도 무서워서 말 못 한 거예요.」 벤노가 장작을 다시 줍습니다. 「…빵은, 근데, 제 거였어요.」 | `bye2` |
| [bye2](../04_Dialogue_Database/cw_benno.md#node-bye2) | `tobi` 1번; `brave` 1번 | 「[tremble]조용히 부르세요. 크게 부르면 더 들어가요.[/tremble]」 | 끝 |
| [bye](../04_Dialogue_Database/cw_benno.md#node-bye) | `greet` 3번; `smoke` 2번 | 「마흔넷, 마흔… 아. [tired]처음부터.[/tired]」 | 끝 |
| [after](../04_Dialogue_Database/cw_benno.md#node-after) | 시작 | 「토비가 제 이불을 다 가져가요.」 벤노가 투덜거립니다. [smile]하나도 안 싫은 얼굴입니다.[/smile] | 끝 |
