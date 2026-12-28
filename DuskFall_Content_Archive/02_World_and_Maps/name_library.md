# 이름의 서고 (name_library)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Library of Names |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 93×42칸(층·굴 자리 포함, 바깥 48×42) |
| 권장 레벨 | 11(진행표 레벨 11, 경험치 배율 0.8) |
| 빛 | dim |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/name_library.json` |
| 기획 메모(원본 note_ko) | 3막 곁 지역(48×42, 11레벨, 숙영 금지) — 왕립 서고 1층 서쪽 방의 계단에서 내려온다. 대출대(남) → 열람실(가운데, 사서 골렘) → 서: 기다리는 방 · 동: 되돌아온 책 서가(판 책의 증거) → 북: 이름 대부계(뿔 악마 벨리크) → 북동: 감사관의 방(얼음 악마) · 북서: 이름장(이름병). 이름장 문은 자물쇠(25)나 대부계의 지레로. |

## 배치도

![이름의 서고 배치도](images/name_library.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 왕립 서고로 올라가기 [22, 39] | [왕도 칼레단](../02_World_and_Maps/calledan.md) | `library_entry` | 조건 없음(항상) | `data/maps/name_library.json:67` |
| 책 속으로 들어가기 — 『왕이 이긴 싸움들』 [14, 22] | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | `page_entry` | 조건 없음(항상) | `data/maps/name_library.json:70` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 서고 아래로 내려가기 | 조건 없음(항상) |
| [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 책을 덮고 나가기 | 조건 없음(항상) |

## 안의 장소

### 대출대

`nl_loan` · 구역 · 이동 지점 이름의 서고 대출대 · `data/maps/name_library.json:180`

- 사람: [이름 없는 여자](../03_NPC_Database/nl_marthe.md) (`nl_names_free` 그리고 꺼짐(`dead_nl_marthe`))
- 살펴볼 것: 도서관 규칙(감지 DC 10), 대출 카드(조사 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`nl_loan_box`)

### 조용한 열람실

`nl_reading` · 구역 · `data/maps/name_library.json:181`

- 사람: [사서](../03_NPC_Database/nl_golem.md) (꺼짐(`dead_nl_golem`))
- 살펴볼 것: 펼쳐진 책 『왕이 이긴 싸움들』(역사 DC 12)
- 사건: 조우 `nl_reading`

### 기다리는 방

`nl_waiting` · 구역 · `data/maps/name_library.json:182`

- 사람: [이름 없는 여자](../03_NPC_Database/nl_marthe.md) (꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`)); [이름 없는 남자](../03_NPC_Database/nl_cornel.md) (꺼짐(`dead_nl_cornel`))
- 물체·장치: 상자·담긴 물건 1개(`nl_lost`)

### 되돌아온 책

`nl_stacks` · 구역 · `data/maps/name_library.json:183`

- 적: 못 갚은 것 ×3 (꺼짐(`nl_names_free`))
- 살펴볼 것: 『계약법 총론』(조사 DC 13)
- 물체·장치: 상자·담긴 물건 1개(`nl_returns`)
- 사건: 조우 `nl_stacks`

### 이름 대부계

`nl_office` · 구역 · `data/maps/name_library.json:184`

- 사람: [채권관 벨리크](../03_NPC_Database/nl_belic.md) (꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`))
- 살펴볼 것: 대부 약정서(역사 DC 14)
- 물체·장치: 장치 1개(`nl_vault_bar`); 상자·담긴 물건(잠김) 1개(`nl_safe`)
- 사건: 조우 `nl_office`

### 감사관의 방

`nl_audit` · 구역 · `data/maps/name_library.json:185`

- 사람: [감사관 시세라](../03_NPC_Database/nl_sissera.md) (꺼짐(`dead_nl_sissera`))
- 사건: 조우 `nl_audit`

### 이름장

`nl_vault` · 구역 · `data/maps/name_library.json:186`

- 살펴볼 것: 이름병(통찰 DC 13)
- 물체·장치: 장치 1개(`nl_jars`)

### 이름의 서고

`library` · 건물 1층 · 이동 지점 이름의 서고 대출대 · `data/maps/name_library.json:193`

도면 메모: 이름의 서고 — 대출대·열람실·기다리는 방·되돌아온 책·대부계·감사관의 방·이름장

- 사람: [사서](../03_NPC_Database/nl_golem.md) (꺼짐(`dead_nl_golem`)); [채권관 벨리크](../03_NPC_Database/nl_belic.md) (꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`)); [감사관 시세라](../03_NPC_Database/nl_sissera.md) (꺼짐(`dead_nl_sissera`)); [이름 없는 여자](../03_NPC_Database/nl_marthe.md) 2명 (조건에 따라); [이름 없는 남자](../03_NPC_Database/nl_cornel.md) (꺼짐(`dead_nl_cornel`))
- 적: 못 갚은 것 ×3 (꺼짐(`nl_names_free`))
- 살펴볼 것: 도서관 규칙(감지 DC 10), 대출 카드(조사 DC 12), 『계약법 총론』(조사 DC 13), 대부 약정서(역사 DC 14), 이름병(통찰 DC 13), 펼쳐진 책 『왕이 이긴 싸움들』(역사 DC 12)
- 물체·장치: 문 2개(`nl_door_a`, `nl_door_b`); 문(잠김) 1개(`nl_vault_door`); 장치 2개(`nl_vault_bar`, `nl_jars`); 상자·담긴 물건(잠김) 1개(`nl_safe`); 상자·담긴 물건 3개(`nl_returns`, `nl_lost`, `nl_loan_box`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [사서](../03_NPC_Database/nl_golem.md) | 조용한 열람실 | 23,27 | nl_library | 꺼짐(`dead_nl_golem`) | [nl_golem](../04_Dialogue_Database/nl_golem.md) | `16` |
| [채권관 벨리크](../03_NPC_Database/nl_belic.md) | 이름 대부계 | 23,6 | nl_debt | 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`) | [nl_belic](../04_Dialogue_Database/nl_belic.md) | `17` |
| [감사관 시세라](../03_NPC_Database/nl_sissera.md) | 감사관의 방 | 41,8 | nl_audit | 꺼짐(`dead_nl_sissera`) | [nl_sissera](../04_Dialogue_Database/nl_sissera.md) | `18` |
| [이름 없는 여자](../03_NPC_Database/nl_marthe.md) | 기다리는 방 | 5,22 | nl_folk | 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`) | [nl_marthe](../04_Dialogue_Database/nl_marthe.md) | `19` |
| [이름 없는 여자](../03_NPC_Database/nl_marthe.md) | 대출대 | 25,35 | nl_folk | `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`) | [nl_marthe](../04_Dialogue_Database/nl_marthe.md) | `20` |
| [이름 없는 남자](../03_NPC_Database/nl_cornel.md) | 기다리는 방 | 8,26 | nl_folk | 꺼짐(`dead_nl_cornel`) | [nl_cornel](../04_Dialogue_Database/nl_cornel.md) | `21` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `nl_waiting_0` | — | 기다리는 방 | 3,22 | 꺼짐(`nl_names_free`) |
| `nl_waiting_1` | — | 기다리는 방 | 4,26 | 꺼짐(`nl_names_free`) |
| `nl_waiting_2` | — | 기다리는 방 | 7,22 | 꺼짐(`nl_names_free`) |
| `nl_waiting_3` | — | 기다리는 방 | 3,30 | 꺼짐(`nl_names_free`) |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 되돌아온 책 | 못 갚은 것 (`unpaid`) | 3 | 꺼짐(`nl_names_free`) | — | `22` |

### 조우 덧붙임(증원·정예·전리품)

**nl_office** 구역 「이름 대부계」 `data/content/regions/name_library_encounters.json:5`

- 2라운드 증원(난이도 normal 이상, `nl_belic`가 살아 있으면): 못 갚은 것 ×2 — 예고 「보관함이 안쪽에서 덜컹거립니다」 → 「못 갚은 것들이 보관함에서 기어 나옵니다」

**nl_stacks** 구역 「되돌아온 책」 `data/content/regions/name_library_encounters.json:6`


**nl_audit** 구역 「감사관의 방」 `data/content/regions/name_library_encounters.json:7`


**nl_reading** 구역 「조용한 열람실」 `data/content/regions/name_library_encounters.json:8`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 되돌아온 책(`nl_stacks`), 이름 대부계(`nl_office`), 감사관의 방(`nl_audit`)

## 살펴보기

**도서관 규칙** `nl_rules` — 감지 DC 10 · 칸 22,33 · 대출대 · `data/maps/name_library.json:172`

- 성공: 「하나. 정숙. 둘. 불을 가지고 들어오지 말 것. 셋. 책을 [b]훼손한 자[/b]는 신분을 가리지 않고 퇴실시킨다. 넷. 연체료는 하루 한 닢.」 넷째 줄 밑에 다른 글씨가 있습니다. 「해가 멈춰서 하루가 안 감. 연체료 없음. —학생 일동」 — 켜지는 태그 [`nl_rules`](../10_World_State_and_Flags/flags_klmn.md#nl_rules)
- 실패: 규칙 네 가지가 적혀 있습니다. 조용히 하고, 불을 들이지 말고, 책을 훼손하지 말고, 제때 돌려줄 것.

**대출 카드** `nl_cards` — 조사 DC 12 · 칸 21,35 · 대출대 · `data/maps/name_library.json:173`

- 성공: 벨리크라는 이름의 카드가 있습니다. 『계약법 총론』 한 권. 반납일은 '큰 해넘이제 다음 날'입니다. 그다음 날은 오지 않았습니다. 이자 받는 사람답게 딱 맞춰 빌렸군요. 책은 카드에 '되돌아온 책' 칸으로 적혀 있습니다. — 켜지는 태그 [`nl_card`](../10_World_State_and_Flags/flags_klmn.md#nl_card)
- 실패: 벨리크라는 이름의 카드가 있습니다. 『계약법 총론』. 책은 '되돌아온 책' 칸에 있습니다.

**『계약법 총론』** `nl_margin` — 조사 DC 13 · 칸 44,19 · 되돌아온 책 · `data/maps/name_library.json:174`

- 성공: 여백마다 붉은 잉크로 [b]빽빽하게[/b] 메모가 적혀 있습니다. 「이 해석은 틀렸음.」 「이것도.」 「저자는 지옥에서 하루도 못 버틸 것.」 마지막 장은 찢겨 나갔고, 그 자리에 서명까지 있습니다. 「필요해서 가져감. 벨리크.」 — 켜지는 태그 [`nl_margin`](../10_World_State_and_Flags/flags_klmn.md#nl_margin)
- 실패: 여백마다 붉은 잉크로 메모가 적혀 있습니다. 도서관 책인데 말입니다. 서명까지 있습니다. 「벨리크.」

**대부 약정서** `nl_contract` — 역사 DC 14 · 칸 22,12 · 이름 대부계 · `data/maps/name_library.json:175`

- 성공: 「담보: 채무자의 이름. 단, [b]왕의 이름책에 오를 수 있는 이름[/b]에 한한다. 만기: 다음 해가 뜰 때. 만기에 갚지 못한 이름은 채권자의 것이 된다.」 글씨가 갈수록 작아져서 마지막 줄은 개미만 합니다. 이 약정은 해를 풀어 주는 날 삼천 명에게 한꺼번에 돌아옵니다. — 켜지는 태그 [`nl_clause`](../10_World_State_and_Flags/flags_klmn.md#nl_clause)
- 실패: 「담보: 채무자의 이름, [b]왕의 이름책에 오를 수 있는 이름[/b]에 한한다. 만기: 다음 해가 뜰 때.」 그 뒤는 글씨가 너무 작습니다.

**이름병** `nl_jar_look` — 통찰 DC 13 · 칸 6,10 · 이름장 · `data/maps/name_library.json:176`

- 성공: 병마다 귀를 대면 한 사람의 이름이 들립니다. 부르는 목소리는 저마다 다릅니다. 저녁 먹으라고 부르는 소리, 야단치는 소리, 잠결에 부르는 소리. 맡긴 것은 이름만이 아니었습니다. 그 이름을 [b]불러 주던 목소리[/b]까지였습니다.
- 실패: 병마다 귀를 대면 이름 하나가 들립니다. 삼천 개쯤 됩니다.

**펼쳐진 책 『왕이 이긴 싸움들』** `ma_book_look` — 역사 DC 12 · 칸 15,22 · 조용한 열람실 · `data/maps/name_library.json:177`

- 성공: 글자가 조금씩 움직입니다. 용이 불을 뿜는 대목에서는 종이가 따뜻합니다. 책갈피 자리에 사서의 쪽지가 있습니다. 「[whisper]열람 주의. 읽던 사람이 [b]안 나옴.[/b] 노련한 이용자만.[/whisper]」 — 켜지는 태그 [`ma_book_seen`](../10_World_State_and_Flags/flags_klmn.md#ma_book_seen)
- 실패: 글자가 조금씩 움직입니다. 사서의 쪽지가 끼워져 있습니다. 「[whisper]열람 주의. 노련한 이용자만.[/whisper]」

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `nl_door_a` | 문 | 이름의 서고 | 23,16 | 내구 60 · AC 19 | `74` |
| `nl_door_b` | 문 | 이름의 서고 | 24,16 | 내구 60 · AC 19 | `84` |
| `nl_vault_door` | 문(잠김) | 이름의 서고 | 12,9 | 잠김 DC 25<br>내구 60 · AC 19 | `94` |
| `nl_vault_bar` | 장치 | 이름 대부계 | 17,6 | 쓸 수 있는 조건: (`nl_void` 또는 `nl_evicted` 또는 `dead_nl_belic`)<br>작동 → 문 [12.0, 9.0]<br>내구 30 · AC 19 | `105` |
| `nl_jars` | 장치 | 이름장 | 6,7 | 작동 → 깃발 `nl_names_free` 켬 · note {"en": "Three thousand names whisper at once. Then they seep up through the ceiling, each looking for its owner", "ko": "삼천 개의 이름이 한꺼번에 속삭인다. 그리고 저마다 주인을 찾아 천장으로 스며든다"}<br>내구 30 · AC 19 | `124` |
| `nl_safe` | 상자·담긴 물건(잠김) | 이름 대부계 | 30,4 | 잠김 DC 25<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×900, [주문 두루마리: 분해](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_disintegrate) ×1, [주문 두루마리: 참을 수 없는 춤](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_irresistible_dance) ×1<br>내구 12 · AC 15 | `148` |
| `nl_returns` | 상자·담긴 물건 | 되돌아온 책 | 45,29 | 안에 든 것: [기괴체 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_aberration_slaying) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×60, [주문 두루마리: 석화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_flesh_to_stone) ×1<br>내구 8 · AC 15 | `160` |
| `nl_lost` | 상자·담긴 물건 | 기다리는 방 | 10,21 | 안에 든 것: [기어다니는 자 점액](../07_Item_and_Equipment_Database/item_gear.md#crawler_mucus) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×35, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 8 · AC 15 | `168` |
| `nl_loan_box` | 상자·담긴 물건 | 대출대 | 18,33 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×48, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 8 · AC 15 | `169` |

## 숨은 것과 함정

- 판정으로만 드러나는 단서: 도서관 규칙(감지 DC 10) → `nl_rules`
- 판정으로만 드러나는 단서: 대출 카드(조사 DC 12) → `nl_card`
- 판정으로만 드러나는 단서: 『계약법 총론』(조사 DC 13) → `nl_margin`
- 판정으로만 드러나는 단서: 대부 약정서(역사 DC 14) → `nl_clause`
- 판정으로만 드러나는 단서: 펼쳐진 책 『왕이 이긴 싸움들』(역사 DC 12) → `ma_book_seen`

## 상태 변화

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_nl_belic`](../10_World_State_and_Flags/flags_def.md#dead_nl_belic) | 사라짐: 채권관 벨리크 |
| [`dead_nl_cornel`](../10_World_State_and_Flags/flags_def.md#dead_nl_cornel) | 사라짐: 이름 없는 남자 |
| [`dead_nl_golem`](../10_World_State_and_Flags/flags_def.md#dead_nl_golem) | 사라짐: 사서 |
| [`dead_nl_marthe`](../10_World_State_and_Flags/flags_def.md#dead_nl_marthe) | 사라짐: 이름 없는 여자; 사라짐: 마르테 |
| [`dead_nl_sissera`](../10_World_State_and_Flags/flags_def.md#dead_nl_sissera) | 사라짐: 감사관 시세라 |
| [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) | 사라짐: 채권관 벨리크 |
| [`nl_names_free`](../10_World_State_and_Flags/flags_klmn.md#nl_names_free) | 사라짐: 이름 없는 여자; 나타남: 마르테; 사라짐: 못 갚은 것 ×3; 사라짐: 장면 인물 nl_waiting_0; 사라짐: 장면 인물 nl_waiting_1; 사라짐: 장면 인물 nl_waiting_2; 사라짐: 장면 인물 nl_waiting_3 |
| [`nl_void`](../10_World_State_and_Flags/flags_klmn.md#nl_void) | 사라짐: 채권관 벨리크 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [nl_belic](../04_Dialogue_Database/nl_belic.md) | 의 채권관 벨리크에게 말 걸기(칸 23,6) — 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`) |
| 대화 | [nl_cornel](../04_Dialogue_Database/nl_cornel.md) | 의 이름 없는 남자에게 말 걸기(칸 8,26) — 꺼짐(`dead_nl_cornel`) |
| 대화 | [nl_golem](../04_Dialogue_Database/nl_golem.md) | 의 사서에게 말 걸기(칸 23,27) — 꺼짐(`dead_nl_golem`) |
| 대화 | [nl_marthe](../04_Dialogue_Database/nl_marthe.md) | 의 이름 없는 여자에게 말 걸기(칸 5,22) — 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`); 의 마르테에게 말 걸기(칸 25,35) — `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`) |
| 대화 | [nl_sissera](../04_Dialogue_Database/nl_sissera.md) | 의 감사관 시세라에게 말 걸기(칸 41,8) — 꺼짐(`dead_nl_sissera`) |
| 대화 | [st_waiting_a](../04_Dialogue_Database/st_waiting_a.md) | 그 자리의 사람에게 말 걸기(칸 3,22) — 꺼짐(`nl_names_free`) |
| 대화 | [st_waiting_b](../04_Dialogue_Database/st_waiting_b.md) | 그 자리의 사람에게 말 걸기(칸 4,26) — 꺼짐(`nl_names_free`) |
| 대화 | [st_waiting_c](../04_Dialogue_Database/st_waiting_c.md) | 그 자리의 사람에게 말 걸기(칸 7,22) — 꺼짐(`nl_names_free`) |
| 대화 | [st_waiting_d](../04_Dialogue_Database/st_waiting_d.md) | 그 자리의 사람에게 말 걸기(칸 3,30) — 꺼짐(`nl_names_free`) |
| 컷신 | [name_library_arrive](../06_Event_Database/cutscenes.md#name_library_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [이름 대부계](../05_Quest_Database/sq_name_loans.md) | 퀘스트 단계 belic, 퀘스트 단계 bribed (완료), 퀘스트 단계 clause, 퀘스트 단계 free_dead (완료), 퀘스트 단계 free_evicted (완료), 퀘스트 단계 free_stolen (완료), 퀘스트 단계 free_void (완료), 퀘스트 단계 gone, 퀘스트 단계 margin, 퀘스트 단계 marthe, 퀘스트 시작 |
| [빈 이름표](../05_Quest_Database/sq_two_blanks.md) | 퀘스트 단계 lost (실패), 퀘스트 단계 met, 퀘스트 단계 named (완료), 퀘스트 단계 told, 퀘스트 단계 unnamed (완료), 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 품·시체 — 이름 없는 남자 `nl_cornel` — 조건: 꺼짐(`dead_nl_cornel`) |
| [고래뼈 향신 럼](../07_Item_and_Equipment_Database/item_food.md#whalebone_spiced_rum) | 품·시체 — 이름 없는 여자 `nl_marthe` — 조건: 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 이름 없는 남자 `nl_cornel` — 조건: 꺼짐(`dead_nl_cornel`)<br>품·시체 — 이름 없는 여자 `nl_marthe` — 조건: 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`)<br>품·시체 — 마르테 `nl_marthe_named` — 조건: `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`) |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 품·시체 — 마르테 `nl_marthe_named` — 조건: `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `nl_safe`(잠김 DC 25) ×900<br>물체·상자 `nl_returns` ×60<br>물체·상자 `nl_lost` ×35<br>물체·상자 `nl_loan_box` ×48<br>품·시체 — 이름 없는 남자 `nl_cornel` ×12 — 조건: 꺼짐(`dead_nl_cornel`)<br>품·시체 — 이름 없는 여자 `nl_marthe` ×13 — 조건: 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`)<br>품·시체 — 마르테 `nl_marthe_named` ×12 — 조건: `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`) |
| [기괴체 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_aberration_slaying) | 물체·상자 `nl_returns` ×3 |
| [기어다니는 자 점액](../07_Item_and_Equipment_Database/item_gear.md#crawler_mucus) | 물체·상자 `nl_lost` |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 못 갚은 것 2명(총 ×3)<br>증원 시체 — 못 갚은 것(조우 `nl_office`) |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 이름 없는 여자 `nl_marthe` — 조건: 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `nl_lost` |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 증원 시체 — 못 갚은 것(조우 `nl_office`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 증원 시체 — 못 갚은 것(조우 `nl_office`) |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 시체 — 못 갚은 것 `nl_unpaid_0` — 조건: 꺼짐(`nl_names_free`) |
| [주문 두루마리: 분해](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_disintegrate) | 물체·상자 `nl_safe`(잠김 DC 25) |
| [주문 두루마리: 석화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_flesh_to_stone) | 물체·상자 `nl_returns` |
| [주문 두루마리: 영웅의 연회](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_heroes_feast) | 이름 있는 전리품 — 사서 `nl_golem` — 조건: 꺼짐(`dead_nl_golem`)<br>대화 [nl_golem/after](../04_Dialogue_Database/nl_golem.md#node-after) |
| [주문 두루마리: 참을 수 없는 춤](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_irresistible_dance) | 물체·상자 `nl_safe`(잠김 DC 25) |
| [지옥 단조 판금 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#hellforged_plate) | 이름 있는 전리품 — 채권관 벨리크 `nl_belic` — 조건: 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`)<br>대화 [nl_sissera/void2](../04_Dialogue_Database/nl_sissera.md#node-void2) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `nl_loan_box` |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 품·시체 — 이름 없는 여자 `nl_marthe` — 조건: 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`) |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 사서 `nl_golem` — 조건: 꺼짐(`dead_nl_golem`) |
