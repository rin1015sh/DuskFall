# 언덕길 (ember_road)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Hill Road |
| 상태 | **구현 완료** |
| 위치 | 1막 |
| 크기 | 162×80칸(층·굴 자리 포함, 바깥 112×80) |
| 권장 레벨 | 3(진행표 레벨 3, 경험치 배율 4.2) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/ember_road.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 1막 4절(112×80): 잿개울 동쪽에서 바르탄 영지로 오르는 언덕길. 높이 3(들머리)·7(길)·8(마차 터·돌다리·섬)·9(바위 턱·언덕·능선)·10(사이라 바위)·12~14(산줄기)·0(협곡 바닥)·허공(남쪽 낭떠러지). 전투 3곳 — ambush(재망토 매복: 정면 길·남동 능선 몰래 길·서쪽 언덕 높은 길, 오르기 2곳, 마른 덤불·기름통, 턱 절벽 낙하), wreck(불탄 마차·어둠·늘어진 그림자 — 빛이 해법), wolf_den(절벽 골짜기 — 위에서 내려다봄). |

## 배치도

![언덕길 배치도](images/ember_road.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 잿개울 골짜기로 [2, 76] | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | `ember_road_entry` | 조건 없음(항상) | `data/maps/ember_road.json:635` |
| 바르탄 영지로 [110, 14] | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | `ember_road_entry` | 조건 없음(항상) | `data/maps/ember_road.json:637` |
| 천 계단으로 [56, 1] | [한낮 수도원](../02_World_and_Maps/noonhold.md) | `ember_entry` | 조건 없음(항상) | `data/maps/ember_road.json:640` |
| 숯굽는 숲으로 [25, 1] | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | `ember_entry` | 조건 없음(항상) | `data/maps/ember_road.json:643` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 언덕길로 | 조건 없음(항상) |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 언덕길로 | 조건 없음(항상) |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 언덕길로 | 조건 없음(항상) |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 언덕길로 | 조건 없음(항상) |

## 안의 장소

### 통행세 걷는 셋

`er_fury` · 구역 · `data/maps/ember_road.json:650`

- 적: 왈패 ×2; 광전사 ×1
- 살펴볼 것: 통행세 표(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`er_fury_crate`)
- 사건: 조우 `er_fury`

### 뼈를 묻는 언덕

`er_hounds` · 구역 · `data/maps/ember_road.json:651`

- 적: 큰하이에나 ×1; 쌍두견 ×2
- 살펴볼 것: 두 번 물린 뼈(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`er_hounds_crate`)
- 드나드는 길: 재 덮인 굴로 들어가기
- 사건: 조우 `er_hounds`

### 노래가 들리는 벼랑

`er_harpies` · 구역 · `data/maps/ember_road.json:652`

- 적: 하피 ×3
- 살펴볼 것: 밀랍 한 덩이(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`er_harpies_crate`)
- 사건: 조우 `er_harpies`

### 바위 협로

`ambush` · 구역 · `data/maps/ember_road.json:653`

- 사람: [사이라 벨](../03_NPC_Database/sayra.md)
- 적: 재망토 기사 ×4
- 살펴볼 것: 재망토 가방(조사 DC 8), 괴어 둔 바위(조사 DC 10), 괴어 둔 바위(조사 DC 10), 숯 부스러기가 떨어진 길(생존 DC 9)
- 물체·장치: 상자·담긴 물건 2개(`ashcloak_satchel`, `ledge_lookout_kit`); 쏟아지는 통 1개(`oil_barrel`); 굴릴 수 있는 바위 2개(`nw_boulder`, `se_boulder`); 부수면 일이 생기는 물체 2개(`nw_wedge`, `se_wedge`); 터지는 물체 1개(`ambush_keg`)
- 함정: `road_trip_b`
- 사건: 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md); 컷신 `ember_ashcloaks`([언덕길](../02_World_and_Maps/ember_road.md)); 조우 `er_ambush`

### 불탄 마차 행렬

`wreck` · 구역 · `data/maps/ember_road.json:654`

- 적: 늘어진 그림자 ×4
- 살펴볼 것: 불탄 문서함(조사 DC 12), 벼랑에 걸린 마차(조사 DC 10)
- 물체·장치: 쏟아지는 통 2개(`isern_lamp_oil`, `wreck_water`); 상자·담긴 물건(잠김) 1개(`wagon_strongbox`); 상자·담긴 물건 1개(`wreck_spill`)
- 드나드는 길: 마차 밧줄을 타고 협곡으로
- 사건: 조우 `er_wreck`

### 늑대 굴

`wolf_den` · 구역 · `data/maps/ember_road.json:655`

- 적: 다이어 울프 ×1; 늑대 ×3
- 살펴볼 것: 새끼 늑대(동물 조련 DC 10), 돌무더기 밑(감지 DC 15), 갉힌 뼈(생존 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`den_hoard`)
- 함정: `den_trap_b`
- 드나드는 길: 굴 안쪽 틈으로
- 사건: 조우 `er_den`

### 마차 떨어진 골

`gorge` · 구역 · `data/maps/ember_road.json:656`

- 물체·장치: 상자·담긴 물건(잠김) 1개(`gorge_strongbox`)
- 드나드는 길: 마차 밧줄을 타고 협곡으로; 바위 틈으로 내려가기; 바위 다리 밑으로 지나가기

### 재가 스민 굴

`wolf_tunnel` · 층·지하·굴 · 어두움 · `data/maps/ember_road.json:657`

- 살펴볼 것: 한 방향으로 난 발자국(생존 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`burrow_pack`)
- 드나드는 길: 굴 안쪽 틈으로; 재 덮인 굴로 들어가기

### 외딴 바위 섬

`stone_span` · 구역 · `data/maps/ember_road.json:658`

- 살펴볼 것: 허물어진 망루(조사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`stack_crate`)

### 그 밖의 자리

`_outside` · 나머지

- 사람: [다친 전령](../03_NPC_Database/ember_road__rund.md); [이세른 몰라스](../03_NPC_Database/isern.md) (꺼짐(`isern_recruited`) 그리고 꺼짐(`dead_isern`)); [숯쟁이 도반](../03_NPC_Database/ember_road__kiln_man.md); [숯쟁이 메라](../03_NPC_Database/ember_road__kiln_wife.md)
- 살펴볼 것: 길 위의 발자국(생존 DC 12), 엎어진 전령(조사 DC 12), 길가 사당(종교 DC 10), 해를 새긴 이정표(종교 DC 9), 다리 앞 바퀴 자국(생존 DC 11)
- 물체·장치: 상자·담긴 물건 2개(`ridge_cache`, `wayside_supplies`); 쏟아지는 통 1개(`wayside_water`)
- 함정: `road_trip_a`, `den_trap_a`
- 드나드는 길: 바위 틈으로 내려가기; 바위 다리 밑으로 지나가기

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [다친 전령](../03_NPC_Database/ember_road__rund.md) | 구역 밖 | 18,68 | courier | 항상 | [sq_rund](../04_Dialogue_Database/sq_rund.md) | `554` |
| [이세른 몰라스](../03_NPC_Database/isern.md) | 구역 밖 | 58,28 | — | 꺼짐(`isern_recruited`) 그리고 꺼짐(`dead_isern`) | [recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md) | `588` |
| [숯쟁이 도반](../03_NPC_Database/ember_road__kiln_man.md) | 구역 밖 | 24,64 | kiln | 항상 | [kiln_couple](../04_Dialogue_Database/kiln_couple.md) | `602` |
| [숯쟁이 메라](../03_NPC_Database/ember_road__kiln_wife.md) | 구역 밖 | 22,65 | kiln | 항상 | [kiln_couple](../04_Dialogue_Database/kiln_couple.md) | `613` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 통행세 걷는 셋 | 왈패 (`tough`) | 2 | 항상 | — | `544` |
| 통행세 걷는 셋 | 광전사 (`berserker`) | 1 | 항상 | — | `546` |
| 뼈를 묻는 언덕 | 큰하이에나 (`giant_hyena`) | 1 | 항상 | — | `547` |
| 뼈를 묻는 언덕 | 쌍두견 (`death_dog`) | 2 | 항상 | — | `548` |
| 노래가 들리는 벼랑 | 하피 (`harpy`) | 3 | 항상 | — | `550` |
| 바위 협로 | [사이라 벨](../03_NPC_Database/sayra.md) (`sayra_bell`) | 1 | 항상 | HP 50%에 물러남 | `571` |
| 바위 협로 | 재망토 기사 (`ashcloak_knight`) | 4 | 항상 | — | `579` |
| 불탄 마차 행렬 | 늘어진 그림자 (`long_shadow`) | 4 | 항상 | 매복 | `583` |
| 늑대 굴 | 다이어 울프 (`dire_wolf`) | 1 | 항상 | — | `596` |
| 늑대 굴 | 늑대 (`wolf`) | 3 | 항상 | — | `597` |

### 조우 덧붙임(증원·정예·전리품)

**er_ambush** 구역 「바위 협로」 `data/content/encounters.json:37`

- 3라운드 증원(난이도 hard 이상, `sayra`가 살아 있으면): 재망토 기사 ×1 — 예고 「재망토 부관이 손가락을 물고 휘파람을 붑니다. 부관을 쓰러뜨리지 않으면 바위 뒤에서 기사가 옵니다」 → 「바위 뒤에서 재망토 기사가 나와 합류합니다」
- 전리품: [성큼걸음 반지](../07_Item_and_Equipment_Database/magic_accessories.md#striders_band) — `ashcloak_nw_a`가 지님

**er_wreck** 구역 「불탄 마차 행렬」 `data/content/encounters.json:43`

- 어려운 난이도 정예 배율 {"hp": 1.4, "dmg": 1.85, "hit": 2}
- 2라운드 증원(난이도 normal 이상): 늘어진 그림자 ×2 — 예고 「불탄 마차의 그림자가 마차보다 깁니다. 게다가 아직도 길어지고 있습니다」 → 「불탄 마차 밑에서 그림자들이 더 늘어져 나옵니다」
- 3라운드 증원(난이도 hard 이상): 늘어진 그림자 ×1 — 예고 「불탄 마차의 그림자가 마차보다 깁니다. 게다가 아직도 길어지고 있습니다」 → 「재 속에서 그림자가 일어섭니다」

**er_den** 구역 「늑대 굴」 `data/content/encounters.json:49`

- 어려운 난이도 정예 배율 {"hp": 1.25, "dmg": 1.5, "hit": 1}
- 2라운드 증원(난이도 normal 이상): 늑대 ×2 — 예고 「굴 밖에서 다른 울음소리가 답합니다. 사냥 나간 늑대들이 돌아오고 있습니다」 → 「사냥 나갔던 늑대들이 굴로 돌아옵니다」
- 3라운드 증원(난이도 hard 이상): 다이어 울프 ×1 — 예고 「굴 밖에서 다른 울음소리가 답합니다. 사냥 나간 늑대들이 돌아오고 있습니다」 → 「굴 안에서 우두머리의 짝이 나옵니다」

**er_harpies** 구역 「노래가 들리는 벼랑」 `data/content/regions/wild_more_encounters.json:47`


**er_hounds** 구역 「뼈를 묻는 언덕」 `data/content/regions/wild_more_encounters.json:53`


**er_fury** 구역 「통행세 걷는 셋」 `data/content/regions/wild_more_encounters.json:59`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 통행세 걷는 셋(`er_fury`), 뼈를 묻는 언덕(`er_hounds`), 노래가 들리는 벼랑(`er_harpies`), 바위 협로(`ambush`), 불탄 마차 행렬(`wreck`), 늑대 굴(`wolf_den`)

## 살펴보기

**통행세 표** `er_fury_sign` — 감지 DC 12 · 칸 7,60 · 통행세 걷는 셋 · `data/maps/ember_road.json:796`

- 성공: 「사람 은화 하나. 말 은화 둘. 웃으면 은화 셋.」 마지막 줄은 다른 글씨로, 세게 눌러 썼습니다.
- 실패: 판자에 숫자가 적혀 있습니다.

**두 번 물린 뼈** `er_hounds_sign` — 감지 DC 12 · 칸 43,20 · 뼈를 묻는 언덕 · `data/maps/ember_road.json:797`

- 성공: 양쪽 끝을 한꺼번에 문 자국입니다. 개 두 마리가 다툰 자국인데, 발자국은 네 개씩만 찍혔습니다.
- 실패: 씹다 만 뼈입니다.

**밀랍 한 덩이** `er_harpies_sign` — 감지 DC 12 · 칸 39,72 · 노래가 들리는 벼랑 · `data/maps/ember_road.json:798`

- 성공: 귀 모양이 찍힌 밀랍입니다. 한 짝뿐입니다. 다른 한 짝은 못 찾았던 모양입니다.
- 실패: 더러운 밀랍 덩어리입니다.

**불탄 문서함** `wreck_chest` — 조사 DC 12 · 칸 71,24 · 불탄 마차 행렬 · `data/maps/ember_road.json:800`

- 성공: 불탄 문서함에서 글씨가 남은 종이 한 장이 나옵니다. 「[letter]…해의 길 계산, 제7항. 기울기 0.0037. 일곱 점에서 묶을 것. 서명: I. M.[/letter]」 — 켜지는 태그 [`wreck_calc_found`](../10_World_State_and_Flags/flags_wxyz.md#wreck_calc_found)
- 실패: 문서함의 종이는 대부분 재가 됐습니다. 숫자 몇 개와 'I.'로 시작하는 서명만 겨우 알아볼 수 있습니다. — 켜지는 태그 [`wreck_calc_found`](../10_World_State_and_Flags/flags_wxyz.md#wreck_calc_found)

**재망토 가방** `ashcloak_orders` — 조사 DC 8 · 칸 44,30 · 바위 협로 · `data/maps/ember_road.json:822`

- 성공: 가방에서 명령서가 나옵니다. 「[letter]낙인자는 [red]보는 즉시.[/red] 말을 섞지 말 것. 그들은 자기가 무엇인지 모른다 — 그래서 위험하다. 왕은 다시 고르고 있다. — 마로크 엘스[/letter]」 함께 든 일지에는 이렇게 적혀 있습니다. 「베스페론. 오늘도 그 이름을 쓰지 않으려고 '왕'이라고 썼다.」 — 켜지는 태그 [`knows_vesperon_name`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_name)
- 실패: 마로크 엘스가 서명한 명령서에 「낙인자는 보는 즉시.」라고 적혀 있습니다. 함께 든 일지는 반쯤 탔는데, 이름 하나를 자꾸 피해서 쓴 것 같습니다.

**새끼 늑대** `amber_pup` — 동물 조련 DC 10 · 칸 9,23 · 늑대 굴 · `data/maps/ember_road.json:843`

- 성공: 새끼 늑대의 눈이 호박빛입니다. 울지도 않는데 숨은 쉬고 있습니다. 해가 지는 것처럼 아주 느리게 쉽니다.
- 실패: 새끼 늑대입니다. 당신이 손을 내밀어도 피하지 않는데, 눈을 한 번 깜빡이는 데 이상할 만큼 시간이 걸립니다.

**길 위의 발자국** `ambush_tracks` — 생존 DC 12 · 칸 30,52 · 구역 밖 · `data/maps/ember_road.json:857`

- 성공: 장화 다섯 켤레가 길을 벗어나 양쪽 바위로 올라갔습니다. 그중 하나는 가벼운 사람인데 큰 바위 쪽으로 갔군요. 활시위에 먹이는 밀랍 냄새가 납니다.
- 실패: 수레 자국 위로 발자국이 어지럽게 찍혀 있습니다. 그중 몇은 길 한가운데서 뚝 끊깁니다.

**괴어 둔 바위** `nw_boulder_look` — 조사 DC 10 · 칸 26,38 · 바위 협로 · `data/maps/ember_road.json:872`

- 성공: 이 바위는 쐐기 하나로 버티고 있습니다. 쐐기를 부수면 동쪽 바위 턱을 지나 그 아래 길까지 굴러갈 겁니다.
- 실패: 바위가 금방이라도 구를 것 같은데 구르지 않습니다. 밑이 그늘져서 무엇이 받치고 있는지는 보이지 않습니다.

**괴어 둔 바위** `se_boulder_look` — 조사 DC 10 · 칸 54,46 · 바위 협로 · `data/maps/ember_road.json:892`

- 성공: 누군가 일부러 괴어 둔 바위입니다. 쐐기를 치우면 서쪽 바위 턱 위를 쓸고 지나갈 겁니다.
- 실패: 둥근 바위 하나가 길 위쪽에 얹혀 있고, 둘레의 흙이 파헤쳐져 있습니다.

**돌무더기 밑** `hill_cache` — 감지 DC 15 · 칸 24,33 · 늑대 굴 · `data/maps/ember_road.json:902`

- 성공: 돌 밑에서 기름 먹인 천 꾸러미가 나옵니다. 누군가 피난길에 숨겨 두고, 찾으러 오지 않았습니다. — 얻는 것 [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire), [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire), [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing)
- 실패: 돌무더기가 하나 있습니다. 길 표시로 쌓은 것치고는 낮고, 무덤이라고 하기에는 작습니다.

**엎어진 전령** `dead_courier` — 조사 DC 12 · 칸 56,36 · 구역 밖 · `data/maps/ember_road.json:915`

- 성공: 전령 한 사람이 재에 반쯤 묻혀 있습니다. 가방 속 편지는 다 타 버렸지만, 허리띠에 찬 주머니는 멀쩡합니다. — 얻는 것 [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing), [주문 두루마리: 축복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bless)
- 실패: 누군가 재에 반쯤 묻혀 있고, 타 버린 가방에서는 종이 재가 날립니다. 냄새가 지독해서 더 뒤질 수가 없습니다.

**길가 사당** `roadside_shrine` — 종교 DC 10 · 칸 19,66 · 구역 밖 · `data/maps/ember_road.json:936`

- 성공: 해 질 녘에게 바친 작은 사당인데, 누군가 오늘도 초를 새로 갈아 놓았습니다. 이 길에 아직 사람이 다닌다는 뜻이지요.
- 실패: 해 질 녘에게 바친 작은 사당입니다. 버려진 길가에 있는 것치고는 어쩐지 깨끗하군요.

**갉힌 뼈** `den_bones` — 생존 DC 12 · 칸 19,30 · 늑대 굴 · `data/maps/ember_road.json:951`

- 성공: 사람 뼈인가 했는데 소와 사슴의 뼈입니다. 이 늑대들은 사람을 피해 온 겁니다. 굴 안쪽에는 새끼들이 있습니다.
- 실패: 뼈가 수북이 쌓였고 이빨 자국이 깊은데, 무엇의 뼈인지는 가려내지 못하겠습니다. 굴 안쪽에서 가느다란 숨소리가 들립니다.

**한 방향으로 난 발자국** `burrow_marks` — 생존 DC 12 · 칸 147,11 · 재가 스민 굴 · `data/maps/ember_road.json:971`

- 성공: 늑대 발자국이 모두 서쪽으로만 나 있습니다. 불이 산을 타던 밤에 난 자국입니다. 앞발 자국 사이로 새끼를 물고 간 침 자국이 점점이 떨어져 있습니다.
- 실패: 발자국이 서로 밟고 밟혀 있는 것을 보니 여러 마리가 한꺼번에 지나갔습니다. 무엇이 그렇게 급했는지는 흙만 봐서는 모르겠군요.

**벼랑에 걸린 마차** `hanging_wagon` — 조사 DC 10 · 칸 68,32 · 불탄 마차 행렬 · `data/maps/ember_road.json:991`

- 성공: 밧줄 두 가닥이 십오 년째 마차를 붙들고 있습니다. 짐칸에는 이름표가 달린 신발이 가지런히 놓여 있네요. 아이 것이 넷이고, 어른 것이 하나입니다.
- 실패: 마차가 벼랑 밖으로 반쯤 나가 있습니다. 당신이 다가설 때마다 밧줄이 삐걱거려서, 짐칸은 들여다보지 못했습니다.

**해를 새긴 이정표** `noon_milestone` — 종교 DC 9 · 칸 59,12 · 구역 밖 · `data/maps/ember_road.json:1011`

- 성공: 이정표에 「한낮 수도원 — 천 계단. 브란의 집에는 저녁이 없다.」라고 적혀 있고, 밑에 새로 판 글이 있습니다. 「손등에 표식 든 이는 올라오라. 정오가 태워 준다.」 그 밑에는 누가 숯으로 서툴게 써 놓았습니다. 「내려온 사람 못 봄.」 — 켜지는 태그 [`nh_heard_road`](../10_World_State_and_Flags/flags_klmn.md#nh_heard_road)
- 실패: 해를 새긴 이정표에 「한낮 수도원 — 천 계단」이라고 적혀 있습니다. 그 밑은 끌 자국과 숯 글씨가 겹쳐서 둘 다 알아볼 수가 없습니다.

**숯 부스러기가 떨어진 길** `charcoal_track_sign` — 생존 DC 9 · 칸 29,30 · 바위 협로 · `data/maps/ember_road.json:1032`

- 성공: 북쪽으로 난 길에 숯 부스러기가 떨어져 있습니다. 숯을 실은 썰매가 여러 번 [b]북쪽으로[/b] 갔습니다. 돌아온 자국에는 숯이 없는데도 더 깊습니다. 그 옆에 맨발 자국이 몇 번 내렸다 탔습니다. — 켜지는 태그 [`cw_sled_seen`](../10_World_State_and_Flags/flags_abc.md#cw_sled_seen)
- 실패: 북쪽으로 난 길에 숯 부스러기가 떨어져 있습니다. 저 너머 나무들 위로 연기 네 줄기가 보입니다. 하나는 아주 가늡니다.

**허물어진 망루** `stack_tower_marks` — 조사 DC 10 · 칸 82,61 · 외딴 바위 섬 · `data/maps/ember_road.json:1053`

- 성공: 안벽에 날짜를 센 금이 칠십 줄 넘게 그어져 있습니다. 마지막 줄 옆에 「아직 아무도 안 옴」이라고 적혀 있습니다.
- 실패: 안벽에 금이 빽빽하게 그어져 있습니다.

**다리 앞 바퀴 자국** `span_ruts` — 생존 DC 11 · 칸 89,13 · 구역 밖 · `data/maps/ember_road.json:1065`

- 성공: 깊은 바퀴 자국이 돌다리 앞에서 모두 되돌아섰습니다. 건너간 마차는 한 대도 없습니다.
- 실패: 바퀴 자국이 어지럽게 얽혀 있습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `er_fury_crate` | 상자·담긴 물건 | 통행세 걷는 셋 | 15,60 | 안에 든 것: [호박빛 에일](../07_Item_and_Equipment_Database/item_food.md#amber_ale) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×52, [대도끼](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greataxe) ×1<br>내구 8 · AC 15 | `661` |
| `er_hounds_crate` | 상자·담긴 물건 | 뼈를 묻는 언덕 | 51,20 | 안에 든 것: [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×35, [손도끼](../07_Item_and_Equipment_Database/basic_weapons_armor.md#handaxe) ×2<br>내구 8 · AC 15 | `662` |
| `er_harpies_crate` | 상자·담긴 물건 | 노래가 들리는 벼랑 | 47,72 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×38, [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) ×1, [주문 두루마리: 침묵](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_silence) ×1<br>내구 8 · AC 15 | `663` |
| `ashcloak_satchel` | 상자·담긴 물건 | 바위 협로 | 43,31 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×25, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 4 · AC 10 | `664` |
| `isern_lamp_oil` | 쏟아지는 통 | 불탄 마차 행렬 | 61,30 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `665` |
| `oil_barrel` | 쏟아지는 통 | 바위 협로 | 40,46 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `666` |
| `den_hoard` | 상자·담긴 물건 | 늑대 굴 | 7,26 | 안에 든 것: [보호의 망토](../07_Item_and_Equipment_Database/magic_accessories.md#cloak_of_protection) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×35<br>내구 4 · AC 10 | `667` |
| `wagon_strongbox` | 상자·담긴 물건(잠김) | 불탄 마차 행렬 | 66,31 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×60, [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) ×1<br>내구 12 · AC 15 | `670` |
| `ridge_cache` | 상자·담긴 물건 | 구역 밖 | 50,62 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 8 · AC 15 | `680` |
| `wayside_supplies` | 상자·담긴 물건 | 구역 밖 | 24,61 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2<br>내구 8 · AC 15 | `681` |
| `nw_boulder` | 굴릴 수 있는 바위 | 바위 협로 | 27,39 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 14칸)<br>내구 60 · AC 17 | `683` |
| `nw_wedge` | 부수면 일이 생기는 물체 | 바위 협로 | 27,40 | 부수면 → 굴러가는 바위 nw_boulder<br>내구 6 · AC 12 | `692` |
| `se_boulder` | 굴릴 수 있는 바위 | 바위 협로 | 53,44 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 14칸)<br>내구 60 · AC 17 | `694` |
| `se_wedge` | 부수면 일이 생기는 물체 | 바위 협로 | 53,45 | 부수면 → 굴러가는 바위 se_boulder<br>내구 6 · AC 12 | `703` |
| `ambush_keg` | 터지는 물체 | 바위 협로 | 44,36 | 부서지면 반경 2칸 3d6 fire(DC 13) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `705` |
| `wayside_water` | 쏟아지는 통 | 구역 밖 | 22,62 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `715` |
| `wreck_water` | 쏟아지는 통 | 불탄 마차 행렬 | 63,26 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `716` |
| `ledge_lookout_kit` | 상자·담긴 물건 | 바위 협로 | 36,35 | 안에 든 것: [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18<br>정해진 전리품: [흔들림 없는 시위 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_steady_draw)<br>내구 12 · AC 15 | `718` |
| `wreck_spill` | 상자·담긴 물건 | 불탄 마차 행렬 | 72,28 | 안에 든 것: [말린 소시지 꿰미](../07_Item_and_Equipment_Database/item_food.md#dried_sausage_links) ×1, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×2<br>내구 4 · AC 10 | `728` |
| `burrow_pack` | 상자·담긴 물건 | 재가 스민 굴 | 156,18 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×22, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 8 · AC 15 | `729` |
| `gorge_strongbox` | 상자·담긴 물건(잠김) | 마차 떨어진 골 | 70,40 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×70, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>정해진 전리품: [도약꾼의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#leapers_ring)<br>내구 12 · AC 15 | `732` |
| `stack_crate` | 상자·담긴 물건 | 외딴 바위 섬 | 78,62 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×28, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 8 · AC 15 | `742` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 마차 밧줄을 타고 협곡으로 | 마차 밧줄을 타고 오르기 | 밧줄 | 불탄 마차 행렬 64,32 | 마차 떨어진 골 64,35 | 항상 |
| 바위 틈으로 내려가기 | 바위 틈으로 고갯마루에 | 계단 | 구역 밖 75,12 | 마차 떨어진 골 74,37 | 항상 |
| 굴 안쪽 틈으로 | 늑대 굴로 | 굴 입구 | 늑대 굴 18,19 | 재가 스민 굴 130,17 | 항상 |
| 재 덮인 굴로 들어가기 | 협로 북쪽으로 나가기 | 굴 입구 | 뼈를 묻는 언덕 47,12 | 재가 스민 굴 156,14 | 항상 |
| 바위 다리 밑으로 지나가기 | 바위 다리 밑으로 지나가기 | 굴 입구 | 구역 밖 59,63 | 마차 떨어진 골 62,57 | 항상 |

## 숨은 것과 함정

- 함정 `road_trip_a` 칸 29,52 — 발견 DC 13, 해체 DC 12, 내성 민첩 DC 12,  prone
- 함정 `road_trip_b` 칸 31,50 — 발견 DC 14, 해체 DC 12, 내성 민첩 DC 12,  prone
- 함정 `den_trap_a` 칸 13,44 — 발견 DC 14, 해체 DC 13, 내성 민첩 DC 13, 2d6 piercing
- 함정 `den_trap_b` 칸 14,40 — 발견 DC 15, 해체 DC 13, 내성 민첩 DC 13, 2d6 piercing
- 판정으로만 드러나는 단서: 불탄 문서함(조사 DC 12) → `wreck_calc_found`
- 판정으로만 드러나는 단서: 재망토 가방(조사 DC 8) → `knows_vesperon_name`
- 판정으로만 드러나는 단서: 해를 새긴 이정표(종교 DC 9) → `nh_heard_road`
- 판정으로만 드러나는 단서: 숯 부스러기가 떨어진 길(생존 DC 9) → `cw_sled_seen`

## 상태 변화

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| 꺼짐(`cut_ember_ashcloaks`) | 배경 `ash_heap_0`(custom) — 이 나타남 |
| 꺼짐(`cut_ember_ashcloaks`) | 배경 `ash_heap_1`(custom) — 이 나타남 |
| 꺼짐(`cut_ember_ashcloaks`) | 배경 `ash_heap_2`(custom) — 이 나타남 |
| 꺼짐(`cut_ember_ashcloaks`) | 배경 `ash_heap_3`(custom) — 이 나타남 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_isern`](../10_World_State_and_Flags/flags_def.md#dead_isern) | 사라짐: 이세른 몰라스 |
| [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) | 사라짐: 이세른 몰라스 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) | 의 재망토 부관 사이라에게 말 걸기(칸 40,29); 구역 진입:  구역 「바위 협로」(`ambush`) · 필요한 인물 `sayra` |
| 대화 | [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md) | 자리·물건에 말 걸기(살펴보기):  세력 `den_wolves` — (`animals` 또는 [숙련: animal_handling] 또는 [직업: druid] 또는 [직업: ranger]) |
| 대화 | [dead_courier_talk](../04_Dialogue_Database/dead_courier_talk.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `dead_courier` — `corpse` 그리고 꺼짐(`dead_courier_talk_done`) |
| 대화 | [kiln_couple](../04_Dialogue_Database/kiln_couple.md) | 의 숯쟁이 도반에게 말 걸기(칸 24,64); 의 숯쟁이 메라에게 말 걸기(칸 22,65) |
| 대화 | [recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md) | 의 이세른 몰라스에게 말 걸기(칸 58,28) — 꺼짐(`isern_recruited`) 그리고 꺼짐(`dead_isern`) |
| 대화 | [sq_rund](../04_Dialogue_Database/sq_rund.md) | 의 다친 전령에게 말 걸기(칸 18,68) |
| 컷신 | [ember_arrive](../06_Event_Database/cutscenes.md#ember_arrive) | {"arrive": true} |
| 컷신 | [ember_ashcloaks](../06_Event_Database/cutscenes.md#ember_ashcloaks) | {"zone": "ambush"} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [부치지 못한 편지](../05_Quest_Database/cq_isern.md) | 퀘스트 시작 |
| [재 망토](../05_Quest_Database/mq_ashcloak.md) | 퀘스트 단계 ambush, 퀘스트 단계 fled, 퀘스트 단계 slain, 퀘스트 단계 truce, 퀘스트 시작 |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 name |
| [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | 퀘스트 단계 sled, 퀘스트 시작 |
| [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) | 퀘스트 단계 ask, 퀘스트 단계 taken, 퀘스트 시작 |
| [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 퀘스트 시작 |
| [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) | 퀘스트 단계 wagon (완료), 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 시체 — 재망토 기사 `ashcloak_nw_a`<br>시체 — 광전사 `er_fury_0` |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 숯쟁이 도반 `kiln_man`<br>품·시체 — 숯쟁이 메라 `kiln_wife`<br>품·시체 — 다친 전령 `rund` |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `er_fury_crate` ×52<br>물체·상자 `er_hounds_crate` ×35<br>물체·상자 `er_harpies_crate` ×38<br>물체·상자 `ashcloak_satchel` ×25<br>물체·상자 `den_hoard` ×35<br>물체·상자 `wagon_strongbox`(잠김 DC 10) ×60<br>물체·상자 `ledge_lookout_kit` ×18<br>물체·상자 `burrow_pack` ×22<br>물체·상자 `gorge_strongbox`(잠김 DC 15) ×70<br>물체·상자 `stack_crate` ×28<br>시체 — 재망토 기사 4명(총 ×38)<br>품·시체 — 숯쟁이 도반 `kiln_man` ×9<br>품·시체 — 숯쟁이 메라 `kiln_wife` ×7<br>품·시체 — 다친 전령 `rund` ×4<br>시체 — 재망토 부관 사이라 `sayra` ×14<br>증원 시체 — 재망토 기사(조우 `er_ambush`) ×13 |
| [깨끗한 붕대](../07_Item_and_Equipment_Database/item_misc.md#bandage) | 시체 — 왈패 `er_fury_1` |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `ridge_cache` ×2<br>물체·상자 `wayside_supplies` ×2 |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 시체 — 왈패 `er_fury_2` |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 시체 — 재망토 기사 `ashcloak_se_a`<br>품·시체 — 숯쟁이 메라 `kiln_wife`<br>시체 — 재망토 부관 사이라 `sayra` |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 품·시체 — 다친 전령 `rund`<br>증원 시체 — 재망토 기사(조우 `er_ambush`) |
| [늑대 가죽](../07_Item_and_Equipment_Database/item_material.md#wolf_pelt) | 시체 — 다이어 울프 `den_alpha`<br>시체 — 늑대 2명(총 ×2)<br>증원 시체 — 늑대(조우 `er_den`) |
| [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) | 물체·상자 `er_harpies_crate` |
| [대도끼](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greataxe) | 물체·상자 `er_fury_crate`<br>시체 — 광전사 `er_fury_0` |
| [대충 썬 햄](../07_Item_and_Equipment_Database/item_food.md#roughly_cut_ham) | 시체 — 재망토 기사 `ashcloak_se_b` |
| [도약꾼의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#leapers_ring) | 정해진 상자 `gorge_strongbox` |
| [돼지 머리](../07_Item_and_Equipment_Database/item_food.md#pigs_head) | 증원 시체 — 재망토 기사(조우 `er_ambush`) |
| [마늘](../07_Item_and_Equipment_Database/item_food.md#garlic) | 시체 — 재망토 기사 `ashcloak_se_b` |
| [말린 소시지 꿰미](../07_Item_and_Equipment_Database/item_food.md#dried_sausage_links) | 물체·상자 `wreck_spill`<br>품·시체 — 숯쟁이 메라 `kiln_wife` |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 시체 — 왈패 2명(총 ×2) |
| [묽은 죽](../07_Item_and_Equipment_Database/item_food.md#gruel) | 대화 [kiln_couple/eaten](../04_Dialogue_Database/kiln_couple.md#node-eaten) |
| [병사의 허리띠 고리](../07_Item_and_Equipment_Database/item_material.md#soldier_buckle) | 시체 — 재망토 기사 2명(총 ×2)<br>시체 — 재망토 부관 사이라 `sayra`<br>증원 시체 — 재망토 기사(조우 `er_ambush`) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 시체 — 재망토 기사 `ashcloak_se_a` |
| [보호의 망토](../07_Item_and_Equipment_Database/magic_accessories.md#cloak_of_protection) | 물체·상자 `den_hoard` |
| [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) | 대화 [sq_rund/take](../04_Dialogue_Database/sq_rund.md#node-take) |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 시체 — 재망토 기사 `ashcloak_se_a` |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 늘어진 그림자 3명(총 ×4) |
| [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) | 물체·상자 `ledge_lookout_kit` ×3 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 숯쟁이 도반 `kiln_man` |
| [뼈 호루라기](../07_Item_and_Equipment_Database/item_material.md#bone_whistle) | 시체 — 하피 `er_harpies_2` |
| [성큼걸음 반지](../07_Item_and_Equipment_Database/magic_accessories.md#striders_band) | 이름 있는 전리품 — 재망토 기사 `ashcloak_nw_a` |
| [소검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortsword) | 시체 — 재망토 부관 사이라 `sayra` |
| [손도끼](../07_Item_and_Equipment_Database/basic_weapons_armor.md#handaxe) | 물체·상자 `er_hounds_crate` ×2 |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 증원 시체 — 재망토 기사(조우 `er_ambush`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 증원 시체 — 늘어진 그림자(조우 `er_wreck`) 2명(총 ×2) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 증원 시체 — 늘어진 그림자(조우 `er_wreck`) |
| [숲지기 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#grovewarden_amulet) | 이름 있는 전리품 — 다이어 울프 `den_alpha` |
| [양파](../07_Item_and_Equipment_Database/item_food.md#onion) | 시체 — 재망토 부관 사이라 `sayra` |
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 시체 — 늘어진 그림자 `shade_c`<br>증원 시체 — 늘어진 그림자(조우 `er_wreck`) 2명(총 ×2) |
| [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) | 살펴보기 「돌무더기 밑」 성공<br>살펴보기 「돌무더기 밑」 성공 |
| [장검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longsword) | 시체 — 재망토 기사 4명(총 ×4)<br>증원 시체 — 재망토 기사(조우 `er_ambush`) |
| [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) | 시체 — 재망토 기사 4명(총 ×4)<br>시체 — 재망토 부관 사이라 `sayra`<br>증원 시체 — 재망토 기사(조우 `er_ambush`) |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 시체 — 재망토 기사 `ashcloak_nw_b`<br>시체 — 늘어진 그림자 `shade_d` |
| [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) | 물체·상자 `wagon_strongbox`(잠김 DC 10) |
| [주문 두루마리: 축복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bless) | 살펴보기 「엎어진 전령」 성공 |
| [주문 두루마리: 침묵](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_silence) | 물체·상자 `er_harpies_crate` |
| [중쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#heavy_crossbow) | 시체 — 왈패 2명(총 ×2) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 다이어 울프 `den_alpha`<br>시체 — 늑대 `den_wolf_a`<br>증원 시체 — 늑대(조우 `er_den`) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `ashcloak_satchel`<br>물체·상자 `ridge_cache`<br>물체·상자 `burrow_pack`<br>물체·상자 `gorge_strongbox`(잠김 DC 15)<br>물체·상자 `stack_crate`<br>살펴보기 「돌무더기 밑」 성공<br>살펴보기 「엎어진 전령」 성공 |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 물체·상자 `er_hounds_crate` |
| [호박빛 에일](../07_Item_and_Equipment_Database/item_food.md#amber_ale) | 물체·상자 `er_fury_crate` ×3 |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 시체 — 늘어진 그림자 `shade_b` |
| [흔들림 없는 시위 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_steady_draw) | 정해진 상자 `ledge_lookout_kit` |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `wreck_spill` ×2 |
