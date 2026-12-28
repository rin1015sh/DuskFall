# 옛 천문관 (old_observatory)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Old Observatory |
| 상태 | **구현 완료** |
| 위치 | 2막 |
| 크기 | 192×80칸(층·굴 자리 포함, 바깥 80×80) |
| 권장 레벨 | 7(진행표 레벨 7, 경험치 배율 3.5) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/old_observatory.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 2막 5절(80×80) — 호박 평원 협곡 길 끝. 숲길을 올라 앞마당, 문은 자물쇠 DC 20·오드릭의 열쇠·이세른의 인장. 여덟모 탑: 1층 서고(ob_stacks)·2층 계산실(ob_calc, 오스렐)·꼭대기 고리 길(렌즈). 층마다 길 둘(계단 / 사다리), 꼭대기에서 돔 바깥길로 나가 밧줄로 마당에 내린다. |

## 배치도

![옛 천문관 배치도](images/old_observatory.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 평원으로 [39, 78] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `observatory_entry` | 조건 없음(항상) | `data/maps/old_observatory.json:46` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 옛 천문관으로 | 조건 없음(항상) |

## 안의 장소

### 가시 박힌 바위

`ob_manticores` · 구역 · `data/maps/old_observatory.json:13`

- 적: 만티코어 ×2
- 살펴볼 것: 고슴도치가 된 허수아비(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`ob_manticores_crate`)
- 사건: 조우 `ob_manticores`

### 조각상이 하나 많은 뜰

`ob_gargoyles` · 구역 · `data/maps/old_observatory.json:14`

- 적: 가고일 ×3
- 살펴볼 것: 빈 받침대 셋(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`ob_gargoyles_crate`)
- 사건: 조우 `ob_gargoyles`

### 꿰맨 사람

`ob_golem` · 구역 · `data/maps/old_observatory.json:15`

- 적: 호문쿨루스 ×2; 살 골렘 ×1
- 살펴볼 것: 이름표 여섯 장(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ob_golem_chest`)
- 사건: 조우 `ob_golem`

### 끊어졌다 이어지는 거미줄

`ob_phase` · 구역 · `data/maps/old_observatory.json:16`

- 적: 위상거미 ×3
- 살펴볼 것: 한가운데가 없는 거미줄(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`ob_phase_crate`)
- 사건: 조우 `ob_phase`

### 바람이 잠긴 자리

`ob_wind` · 구역 · `data/maps/old_observatory.json:17`

- 적: 공기 정령 ×1
- 살펴볼 것: 부러진 풍향계(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`ob_wind_crate`)
- 사건: 조우 `ob_wind`

### 두고 간 연구실

`ob_mage` · 구역 · `data/maps/old_observatory.json:18`

- 적: 나는 칼 ×1; 움직이는 갑옷 ×1; 마법사 ×1
- 살펴볼 것: 혼자 도는 부엌칼(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ob_mage_chest`)
- 사건: 조우 `ob_mage`

### 협곡 숲길

`observatory_path` · 구역 · 이동 지점 협곡 숲길 · `data/maps/old_observatory.json:19`

- 배치된 콘텐츠 없음

### 옛 천문관

`forecourt` · 구역 · 이동 지점 천문관 앞마당 · `data/maps/old_observatory.json:20`

- 살펴볼 것: 버려진 천막(통찰 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`student_pack`)

### (이름 없는 구역 observatory_door)

`observatory_door` · 구역 · `data/maps/old_observatory.json:21`

- 사건: 대화 [isern_observatory_door](../04_Dialogue_Database/isern_observatory_door.md)

### 해 돌

`sun_stones` · 구역 · `data/maps/old_observatory.json:22`

- 살펴볼 것: 해 돌(역사 DC 12)

### (이름 없는 구역 stacks)

`stacks` · 구역 · `data/maps/old_observatory.json:11`

- 적: 황혼 물든 마법사 ×3
- 살펴볼 것: 일곱 닻 명부(역사 DC 13), 일곱 닻 명부(역사 DC 5)
- 물체·장치: 쏟아지는 통 2개(`stacks_oil_a`, `stacks_oil_b`); 상자·담긴 물건(잠김) 1개(`stacks_chest`); 상자·담긴 물건 1개(`stacks_larder`)
- 드나드는 길: 위층으로 올라가기; 천장 구멍으로 올라가기
- 사건: 조우 `ob_stacks`

### (이름 없는 구역 calc_room)

`calc_room` · 구역 · `data/maps/old_observatory.json:11`

- 사람: [천문원장 오스렐](../03_NPC_Database/osrel.md)
- 적: 황혼 물든 마법사 ×3
- 살펴볼 것: 오스렐의 계산(비전학 DC 13), 오스렐의 계산(비전학 DC 5)
- 사건: 대화 [osrel](../04_Dialogue_Database/osrel.md); 조우 `ob_calc`

### (이름 없는 구역 calc_landing)

`calc_landing` · 구역 · `data/maps/old_observatory.json:11`

- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기; 천장 구멍으로 올라가기

### (이름 없는 구역 calc_office)

`calc_office` · 구역 · `data/maps/old_observatory.json:11`

- 물체·장치: 상자·담긴 물건(잠김) 1개(`calc_office_chest`)
- 드나드는 길: 부원장의 사다리 오르기
- 사건: 대화 [isern_letter](../04_Dialogue_Database/isern_letter.md)

### 관측대

`observatory_top` · 구역 · `data/maps/old_observatory.json:11`

- 살펴볼 것: 멈춘 해(통찰 DC 5), 고리 길의 별자리(비전학 DC 13)
- 물체·장치: 장치 3개(`ring_crank_a`, `ring_crank_b`, `sun_lens`); 상자·담긴 물건(잠김) 1개(`ring_chest`)
- 드나드는 길: 창으로 돔 바깥길에 나가기; 위층으로 올라가기; 부원장의 사다리 오르기
- 사건: 대화 [isern_letter](../04_Dialogue_Database/isern_letter.md)

### 돔 바깥길

`dome_walk` · 구역 · `data/maps/old_observatory.json:11`

- 살펴볼 것: 돔 위에서 보기(감지 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`dome_chest`)
- 드나드는 길: 창으로 돔 바깥길에 나가기; 밧줄 타고 돔에 오르기 🔒

### 계산실

`observatory_f2` · 층·지하·굴 · `data/maps/old_observatory.json:1`

- 사람: [천문원장 오스렐](../03_NPC_Database/osrel.md)
- 적: 황혼 물든 마법사 ×3
- 살펴볼 것: 오스렐의 계산(비전학 DC 13), 오스렐의 계산(비전학 DC 5)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`calc_office_chest`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기; 천장 구멍으로 올라가기; 부원장의 사다리 오르기

### 관측대

`observatory_f3` · 층·지하·굴 · `data/maps/old_observatory.json:1`

- 살펴볼 것: 멈춘 해(통찰 DC 5), 고리 길의 별자리(비전학 DC 13)
- 물체·장치: 장치 3개(`ring_crank_a`, `ring_crank_b`, `sun_lens`); 상자·담긴 물건(잠김) 1개(`ring_chest`)
- 드나드는 길: 창으로 돔 바깥길에 나가기; 위층으로 올라가기; 부원장의 사다리 오르기

### 돔 바깥길

`dome_walk_f2` · 층·지하·굴 · `data/maps/old_observatory.json:1`

- 살펴볼 것: 돔 위에서 보기(감지 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`dome_chest`)
- 드나드는 길: 창으로 돔 바깥길에 나가기; 밧줄 타고 돔에 오르기 🔒

### 옛 천문관

`observatory` · 건물 1층 · `data/maps/old_observatory.json:11`

도면 메모: 옛 천문관 — 여덟모 탑. 1층 서고(하늘 모형 둘레의 둥근 책장), 2층 계산실, 꼭대기 관측대(허공에 뜬 고리 길 셋). 바깥은 갈라지는 구리 돔

- 적: 황혼 물든 마법사 ×3
- 살펴볼 것: 일곱 닻 명부(역사 DC 13), 일곱 닻 명부(역사 DC 5)
- 물체·장치: 문(잠김) 1개(`observatory_door`); 쏟아지는 통 2개(`stacks_oil_a`, `stacks_oil_b`); 상자·담긴 물건(잠김) 1개(`stacks_chest`); 상자·담긴 물건 1개(`stacks_larder`)
- 드나드는 길: 위층으로 올라가기; 천장 구멍으로 올라가기

## 등장 인물

없다.

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 가시 박힌 바위 | 만티코어 (`manticore`) | 2 | 항상 | — | `25` |
| 조각상이 하나 많은 뜰 | 가고일 (`gargoyle`) | 3 | 항상 | 매복 | `27` |
| 꿰맨 사람 | 호문쿨루스 (`homunculus`) | 2 | 항상 | — | `30` |
| 꿰맨 사람 | 살 골렘 (`flesh_golem`) | 1 | 항상 | — | `32` |
| 끊어졌다 이어지는 거미줄 | 위상거미 (`phase_spider`) | 3 | 항상 | 매복 | `33` |
| 바람이 잠긴 자리 | 공기 정령 (`air_elemental`) | 1 | 항상 | — | `36` |
| 두고 간 연구실 | 나는 칼 (`flying_sword`) | 1 | 항상 | — | `37` |
| 두고 간 연구실 | 움직이는 갑옷 (`animated_armor`) | 1 | 항상 | — | `38` |
| 두고 간 연구실 | 마법사 (`mage`) | 1 | 항상 | — | `39` |
| (이름 없는 구역 `stacks`) | 황혼 물든 마법사 (`dusk_mage`) | 3 | 항상 | 순찰 | `11` |
| (이름 없는 구역 `calc_room`) | [천문원장 오스렐](../03_NPC_Database/osrel.md) (`osrel`) | 1 | 항상 | — | `11` |
| (이름 없는 구역 `calc_room`) | 황혼 물든 마법사 (`dusk_mage`) | 3 | 항상 | — | `11` |

### 조우 덧붙임(증원·정예·전리품)

**ob_stacks** 구역 「stacks」 `data/content/encounters.json:112`

- 어려운 난이도 정예 배율 {"hp": 1.15, "dmg": 1.3, "hit": 1}
- 3라운드 증원(난이도 normal 이상, `stacks_mage_0`가 살아 있으면): 황혼 물든 마법사 ×1 — 예고 「마법사 하나가 서가를 두드립니다. 그자를 쓰러뜨리지 않으면 뒤에서 하나가 더 나옵니다」 → 「서가 뒤에서 마법사가 나타납니다」
- 전리품: [예리한 학자의 모자](../07_Item_and_Equipment_Database/magic_accessories.md#keen_scholars_cap) — `stacks_mage_0`가 지님

**ob_calc** 구역 「calc_room」 `data/content/encounters.json:118`

- 어려운 난이도 정예 배율 {"hp": 1.05, "dmg": 1.1, "hit": 0}
- 3라운드 증원(난이도 hard 이상, `osrel`가 살아 있으면): 황혼 물든 마법사 ×1 — 예고 「오스렐이 탁자를 내리칩니다. 오스렐을 쓰러뜨리지 않으면 제자가 뛰어옵니다」 → 「계산실로 마법사가 뛰어듭니다」
- 전리품: [비탄의 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#lament_staff) — `osrel`가 지님

**ob_mage** 구역 「두고 간 연구실」 `data/content/regions/wild_more_encounters.json:197`


**ob_wind** 구역 「바람이 잠긴 자리」 `data/content/regions/wild_more_encounters.json:203`


**ob_phase** 구역 「끊어졌다 이어지는 거미줄」 `data/content/regions/wild_more_encounters.json:209`


**ob_golem** 구역 「꿰맨 사람」 `data/content/regions/wild_more_encounters.json:215`


**ob_gargoyles** 구역 「조각상이 하나 많은 뜰」 `data/content/regions/wild_more_encounters.json:221`


**ob_manticores** 구역 「가시 박힌 바위」 `data/content/regions/wild_more_encounters.json:269`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 가시 박힌 바위(`ob_manticores`), 조각상이 하나 많은 뜰(`ob_gargoyles`), 꿰맨 사람(`ob_golem`), 끊어졌다 이어지는 거미줄(`ob_phase`), 바람이 잠긴 자리(`ob_wind`), 두고 간 연구실(`ob_mage`), (이름 없는 구역 `stacks`)(`stacks`), (이름 없는 구역 `calc_room`)(`calc_room`)

## 살펴보기

**고슴도치가 된 허수아비** `ob_manticores_sign` — 감지 DC 12 · 칸 53,57 · 가시 박힌 바위 · `data/maps/old_observatory.json:76`

- 성공: 누가 방패를 든 허수아비를 세워 두었습니다. 가시가 마흔 개쯤 박혔습니다. 꾀는 좋았는데 본인은 밖에 있었습니다.
- 실패: 가시투성이 허수아비입니다.

**빈 받침대 셋** `ob_gargoyles_sign` — 감지 DC 12 · 칸 56,17 · 조각상이 하나 많은 뜰 · `data/maps/old_observatory.json:77`

- 성공: 받침대에 이끼가 없습니다. 석상이 방금까지 앉아 있었다는 뜻입니다.
- 실패: 석상이 없는 받침대입니다.

**이름표 여섯 장** `ob_golem_sign` — 감지 DC 12 · 칸 57,39 · 꿰맨 사람 · `data/maps/old_observatory.json:78`

- 성공: 팔, 다리, 몸통, 머리. 부위마다 이름이 다릅니다. 여섯째 장에는 「나」라고만 적혀 있는데 글씨가 서툽니다.
- 실패: 낡은 이름표들입니다.

**한가운데가 없는 거미줄** `ob_phase_sign` — 감지 DC 12 · 칸 21,39 · 끊어졌다 이어지는 거미줄 · `data/maps/old_observatory.json:79`

- 성공: 거미줄이 허공에서 끊겼다가 두 걸음 뒤에서 이어집니다. 사이의 두 걸음은 다른 곳에 있습니다.
- 실패: 끊어진 거미줄입니다.

**부러진 풍향계** `ob_wind_sign` — 감지 DC 12 · 칸 68,17 · 바람이 잠긴 자리 · `data/maps/old_observatory.json:80`

- 성공: 화살이 한 방향을 가리키다 멈춘 게 아니라 사방으로 감겨 있습니다. 바람이 안쪽에서 나가려고 했습니다.
- 실패: 망가진 풍향계입니다.

**혼자 도는 부엌칼** `ob_mage_sign` — 감지 DC 12 · 칸 4,53 · 두고 간 연구실 · `data/maps/old_observatory.json:81`

- 성공: 칼이 도마 위에서 혼자 당근을 썹니다. 주인은 이런 것까지 살려 놓고 창문은 닦지 않았습니다.
- 실패: 도마와 당근이 놓여 있습니다.

**해 돌** `sun_stones` — 역사 DC 12 · 칸 23,19 · 해 돌 · `data/maps/old_observatory.json:22`

- 성공: 둥글게 선 돌 일곱에 해가 지나는 자리가 하나씩 새겨져 있습니다. 그런데 일곱 모두 같은 날 같은 시각에 맞춰져 있습니다. [gold]큰 해넘이제 날의 해넘이[/gold]입니다.
- 실패: 둥글게 선 돌들은 해가 가는 길을 재던 것 같은데, 눈금이 다 닳았습니다. 돌끼리 서로 무언가를 맞춰 보고 있는 것처럼도 보입니다.

**버려진 천막** `student_camp` — 통찰 DC 10 · 칸 51,37 · 옛 천문관 · `data/maps/old_observatory.json:98`

- 성공: 천문원 학생이 쓰던 천막입니다. 두고 간 공책의 마지막 장에 이렇게 적혀 있습니다. 「[letter]부원장님이 문을 잠갔다. 안에서 다들 같은 식을 쓰고 있다. 나는 셈이 느려서 살았다.[/letter]」
- 실패: 천문원 학생이 쓰던 천막입니다. 급히 떠난 흔적 말고는 알아낼 것이 없습니다.

**일곱 닻 명부** `anchor_roster` — 역사 DC 13 · 칸 40,11 · (이름 없는 구역 `stacks`) · 조건 꺼짐([동행: isern]) · `data/maps/old_observatory.json:11`

- 성공: 왕의 인장이 찍힌 명부에서 별 이름을 걷어 내자 사람 이름이 남습니다. 「[letter]왕명에 의한 일곱 닻. 해의 길 일곱 점에 각 한 사람. / 첫째 — 궁정 마법사 테반 루크(서쪽 망루) / 둘째 — 기사 카스 엘스(일곱째 관문 탑) / 셋째 — 음유시인 마렌(해시계탑 중층) ※ 수석 천문학자의 반려. 왕께서 직접 지명. / 넷째~일곱째 — (칼레단 안. 이름 지워짐) / 닻은 깨어 있으되 늙지 않는다. 해가 지는 날까지.[/letter]」 — 켜지는 태그 [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors)
- 실패: 왕의 인장이 찍힌 명부인데, 별 이름과 사람 이름이 뒤섞여 있습니다. 무엇의 명단인지는 별을 읽는 사람이라야 알겠습니다.

**일곱 닻 명부** `anchor_roster_isern` — 역사 DC 5 · 칸 40,11 · (이름 없는 구역 `stacks`) · 조건 [동행: isern] · `data/maps/old_observatory.json:11`

- 성공: 이세른이 별 이름을 걷어 내며 명부를 읽어 줍니다. 「[letter]왕명에 의한 일곱 닻. 해의 길 일곱 점에 각 한 사람. / 첫째 — 궁정 마법사 테반 루크(서쪽 망루) / 둘째 — 기사 카스 엘스(일곱째 관문 탑) / 셋째 — 음유시인 마렌(해시계탑 중층) ※ 수석 천문학자의 반려. 왕께서 직접 지명. / 넷째~일곱째 — (칼레단 안. 이름 지워짐) / 닻은 깨어 있으되 늙지 않는다. 해가 지는 날까지.[/letter]」 셋째 줄을 짚은 손가락이 떨어질 줄을 모릅니다. — 켜지는 태그 [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors)
- 실패: 이세른이 별 이름을 걷어 내며 읽어 줍니다. 해의 길 일곱 점에 사람이 하나씩인데, 첫째가 테반 루크, 둘째가 카스 엘스, 셋째가 마렌입니다. 거기서 손가락이 멎습니다. 나머지 이름은 지워졌습니다. — 켜지는 태그 [`knows_seven_anchors`](../10_World_State_and_Flags/flags_klmn.md#knows_seven_anchors)

**오스렐의 계산** `osrel_calc` — 비전학 DC 13 · 칸 131,3 · (이름 없는 구역 `calc_room`) · 조건 꺼짐(`isern_memory_restored`) · `data/maps/old_observatory.json:11`

- 성공: 벽을 뒤덮은 식은 모두 같은 셈입니다. 당신은 그 결론을 짚어 냅니다. 「자연 해넘이 시 멈춘 자의 예후. 15년 치 끝이 한 번에 도달. / 1년째 계산: 생존 0.52. 2년째: 0.51. … 15년째: 0.50. / 틀렸다. 틀렸어야 한다. 다시 한다. / (같은 식이 벽 전체에 수백 번. 답은 언제나 절반.) / 여백: 천천히 지게 할 손이 있다면 — 그 손은 이미 죽어 가고 있다.」 — 켜지는 태그 [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost)
- 실패: 똑같은 식이 벽을 몇백 번이나 덮고 있어서, 어디가 시작이고 어디가 끝인지 모르겠습니다. 이 셈을 해 본 사람이 보면 다를 겁니다.

**오스렐의 계산** `osrel_calc_isern` — 비전학 DC 5 · 칸 131,3 · (이름 없는 구역 `calc_room`) · 조건 `isern_memory_restored` · `data/maps/old_observatory.json:11`

- 성공: 이세른은 이 셈을 압니다. 벽을 따라 걸으며 한 줄씩 소리 내어 읽습니다. 「자연 해넘이 시 멈춘 자의 예후. 15년 치 끝이 한 번에 도달. / 1년째 계산: 생존 0.52. 2년째: 0.51. … 15년째: 0.50. / 틀렸다. 틀렸어야 한다. 다시 한다. / (같은 식이 벽 전체에 수백 번. 답은 언제나 절반.) / 여백: 천천히 지게 할 손이 있다면 — 그 손은 이미 죽어 가고 있다.」 — 켜지는 태그 [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost)
- 실패: 이세른이 벽을 따라 걸으며 읽어 줍니다. 해가 그냥 지면 멈춘 이들에게 열다섯 해 치 끝이 한꺼번에 온답니다. 어느 줄이나 답은 절반입니다. 여백에 작은 글씨가 있는데 번져서 읽을 수 없습니다. — 켜지는 태그 [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost)

**멈춘 해** `observatory_sun` — 통찰 DC 5 · 칸 136,57 · 관측대 · `data/maps/old_observatory.json:11`

- 성공: 난간 너머, 렌즈가 향한 곳에 15년 동안 한 치도 움직이지 않은 해가 걸려 있습니다. 렌즈 받침에는 거울 통로가 나 있습니다. 해의 빛을 아래층 계산실로 떨어뜨리는 길입니다.
- 실패: 난간 너머의 해는 눈이 부셔 똑바로 볼 수가 없습니다. 렌즈 밑에서도 뭔가 반짝였는데, 눈에 빛이 남아 가려내지 못하겠습니다.

**고리 길의 별자리** `ring_chart` — 비전학 DC 13 · 칸 133,46 · 관측대 · `data/maps/old_observatory.json:11`

- 성공: 고리 바닥에 박힌 놋쇠 별을 따라가 보니 한 바퀴가 하룻밤입니다. 학생들은 밤마다 이 고리를 밀며 계절을 걸었습니다. 마지막 바퀴는 가을에 멈춰 있습니다.
- 실패: 고리 바닥에 놋쇠가 점점이 박혀 있습니다. 무늬를 따라 걷다 보니 어디서 시작했는지 잊어버렸습니다.

**돔 위에서 보기** `dome_view` — 감지 DC 10 · 칸 177,22 · 돔 바깥길 · `data/maps/old_observatory.json:11`

- 성공: 호박 평원이 한눈에 들어옵니다. 굳은 밀밭이 파도처럼 겹쳤고, 가운데 구덩이에서 빛이 한 줄기 솟고, 멀리 칼레단의 바늘이 서 있습니다. 그런데 그림자가 전부 같은 쪽으로 누워 있네요.
- 실패: 들판이 끝없이 펼쳐져 있어 눈 둘 데를 모르겠습니다. 분명 어딘가 이상한데, 짚으려고 하면 달아납니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `ob_manticores_crate` | 상자·담긴 물건 | 가시 박힌 바위 | 58,57 | 안에 든 것: [괴물 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_monstrosity_slaying) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×112, [반판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#half_plate_armor) ×1<br>내구 8 · AC 15 | `51` |
| `ob_gargoyles_crate` | 상자·담긴 물건 | 조각상이 하나 많은 뜰 | 64,17 | 안에 든 것: [꿰뚫는 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_piercing) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×108, [전쟁 곡괭이](../07_Item_and_Equipment_Database/basic_weapons_armor.md#war_pick) ×1<br>내구 8 · AC 15 | `52` |
| `ob_golem_chest` | 상자·담긴 물건(잠김) | 꿰맨 사람 | 65,39 | 잠김 DC 15<br>안에 든 것: [번개 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_lightning_resistance) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×135, [주문 두루마리: 번개 줄기](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_lightning_bolt) ×1<br>내구 12 · AC 15 | `53` |
| `ob_phase_crate` | 상자·담긴 물건 | 끊어졌다 이어지는 거미줄 | 27,39 | 안에 든 것: [기어다니는 자 점액](../07_Item_and_Equipment_Database/item_gear.md#crawler_mucus) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×115, [주문 두루마리: 점멸](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_blink) ×1<br>내구 8 · AC 15 | `54` |
| `ob_wind_crate` | 상자·담긴 물건 | 바람이 잠긴 자리 | 76,17 | 안에 든 것: [원소 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_elemental_slaying) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×140, [비행 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_flying) ×1<br>내구 8 · AC 15 | `55` |
| `ob_mage_chest` | 상자·담긴 물건(잠김) | 두고 간 연구실 | 12,53 | 잠김 DC 15<br>안에 든 것: [구조물 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_construct_slaying) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×180, [육척봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#quarterstaff) ×1, [주문 두루마리: 냉기 분사](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cone_of_cold) ×1<br>내구 12 · AC 15 | `56` |
| `observatory_door` | 문(잠김) | 옛 천문관 | 40,29 | 잠김 DC 20<br>내구 40 · AC 15 | `21` |
| `student_pack` | 상자·담긴 물건 | 옛 천문관 | 53,37 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×35, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×1, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>내구 8 · AC 15 | `66` |
| `stacks_oil_a` | 쏟아지는 통 | (이름 없는 구역 `stacks`) | 45,12 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `11` |
| `stacks_oil_b` | 쏟아지는 통 | (이름 없는 구역 `stacks`) | 48,27 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `11` |
| `stacks_chest` | 상자·담긴 물건(잠김) | (이름 없는 구역 `stacks`) | 33,27 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120, [주문 두루마리: 마력탄](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_magic_missile) ×1<br>내구 12 · AC 15 | `11` |
| `stacks_larder` | 상자·담긴 물건 | (이름 없는 구역 `stacks`) | 51,24 | 안에 든 것: [단단한 치즈 덩이](../07_Item_and_Equipment_Database/item_food.md#hard_cheese_wheel) ×2, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×1, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×3<br>내구 8 · AC 15 | `11` |
| `calc_office_chest` | 상자·담긴 물건(잠김) | (이름 없는 구역 `calc_office`) | 143,21 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×220, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2<br>정해진 전리품: [주문검사의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_spellblade)<br>내구 12 · AC 15 | `11` |
| `ring_crank_a` | 장치 | 관측대 | 141,56 | 작동 → 깃발 `ob_ring_a` 켬<br>내구 40 · AC 19 | `11` |
| `ring_crank_b` | 장치 | 관측대 | 141,50 | 작동 → 깃발 `ob_ring_b` 켬<br>내구 40 · AC 19 | `11` |
| `sun_lens` | 장치 | 관측대 | 137,48 | 판정 손재주 DC 14<br>작동 → 빛 calc_sunbeam<br>작동 → 표면 fire<br>작동 → 깃발 `ob_dome_open` 켬<br>내구 30 · AC 15 | `11` |
| `ring_chest` | 상자·담긴 물건(잠김) | 관측대 | 137,43 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×180, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [주문 두루마리: 안개 걸음](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_misty_step) ×1<br>정해진 전리품: [마음읽기 펜던트](../07_Item_and_Equipment_Database/magic_accessories.md#mindreaders_pendant)<br>내구 12 · AC 15 | `11` |
| `dome_chest` | 상자·담긴 물건(잠김) | 돔 바깥길 | 184,20 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×140, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>정해진 전리품: [저녁 그림자 창](../07_Item_and_Equipment_Database/magic_weapons.md#eventide_shadow_spear)<br>내구 12 · AC 15 | `11` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 창으로 돔 바깥길에 나가기 | 창으로 관측대에 들어가기 | 사다리 | 관측대 148,51 | 돔 바깥길 187,15 | 항상 |
| 밧줄 타고 돔에 오르기 | 밧줄 타고 마당으로 내려가기 | 밧줄 | 구역 밖 56,24 | 돔 바깥길 187,13 | 이쪽 끝에서만 열 수 있음 → [`ob_dome_rope`](../10_World_State_and_Flags/flags_opqr.md#ob_dome_rope)<br>막힌 쪽 글: 「밧줄이 돔 난간에 감겨 있습니다. 누가 위에서 풀어 주어야 내려올 겁니다.」<br>열릴 때: 「」 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `stacks`) 45,8 | (이름 없는 구역 `calc_landing`) 142,2 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `calc_landing`) 140,2 | 관측대 140,38 | 항상 |
| 천장 구멍으로 올라가기 | 등유 창고로 내려가기 | 사다리 | (이름 없는 구역 `stacks`) 49,25 | (이름 없는 구역 `calc_landing`) 148,14 | 항상 |
| 부원장의 사다리 오르기 | 부원장실로 내려가기 | 사다리 | (이름 없는 구역 `calc_office`) 126,17 | 관측대 126,51 | 항상 |

## 숨은 것과 함정

- 한쪽에서만 열리는 지름길: 밧줄 타고 돔에 오르기
- 판정으로만 드러나는 단서: 일곱 닻 명부(역사 DC 13) → `knows_seven_anchors`
- 판정으로만 드러나는 단서: 일곱 닻 명부(역사 DC 5) → `knows_seven_anchors`
- 판정으로만 드러나는 단서: 오스렐의 계산(비전학 DC 13) → `knows_sunset_cost`
- 판정으로만 드러나는 단서: 오스렐의 계산(비전학 DC 5) → `knows_sunset_cost`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 자물쇠 열림 | {"object": "observatory_door"} | `data/maps/old_observatory.json:69` |
| 깃발이 켜지면 [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 지도 표시 | 오드릭의 서고 열쇠가 맞는다 {"object": "observatory_door"} | `data/maps/old_observatory.json:69` |
| 깃발이 켜지면 [`observatory_sealed_open`](../10_World_State_and_Flags/flags_opqr.md#observatory_sealed_open) | 자물쇠 열림 | {"object": "observatory_door"} | `data/maps/old_observatory.json:73` |
| 물이 빠짐 `ob_ring_a` | 물 | {"note": "바깥 고리 다리"} | `data/maps/old_observatory.json:182` |
| 물이 빠짐 `ob_ring_b` | 물 | {"note": "안쪽 고리 다리"} | `data/maps/old_observatory.json:183` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| 꺼짐(`ob_dome_open`) | 배경 `dome_w`(custom) — 이 나타남 |
| `ob_dome_open` | 배경 `dome_open_w`(custom) — 이 나타남 |
| 꺼짐(`ob_dome_open`) | 배경 `dome_e`(custom) — 이 나타남 |
| `ob_dome_open` | 배경 `dome_open_e`(custom) — 이 나타남 |
| `ob_dome_open` | 배경 `dome_beam`(shaft) — 이 나타남 |
| `ob_ring_a` | 배경 `ring_walk`(custom) 건물 `observatory` — 이 돌아감 |
| `ob_ring_b` | 배경 `ring_heart`(custom) 건물 `observatory` — 이 돌아감 |
| `ob_dome_open` | 배경 `top_beam`(shaft) 건물 `observatory` — 이 나타남 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [isern_letter](../04_Dialogue_Database/isern_letter.md) | 구역 진입:  구역 「calc_office」(`calc_office`) · 필요한 인물 `isern` · 우선순위 3 — `isern_pressed` 그리고 [동행: isern] 그리고 꺼짐(`isern_memory_restored`) 그리고 꺼짐(`isern_letter_burned`); 구역 진입:  구역 「관측대」(`observatory_top`) · 필요한 인물 `isern` · 우선순위 3 — [동행: isern] 그리고 꺼짐(`isern_memory_restored`) 그리고 꺼짐(`isern_letter_burned`) |
| 대화 | [isern_observatory_door](../04_Dialogue_Database/isern_observatory_door.md) | 구역 진입:  구역 「observatory_door」(`observatory_door`) · 필요한 인물 `isern` — [동행: isern] 그리고 꺼짐(`act1_odric_blackmailed`) |
| 대화 | [osrel](../04_Dialogue_Database/osrel.md) | 구역 진입:  구역 「calc_room」(`calc_room`) · 필요한 인물 `osrel` · 우선순위 5 — `isern_memory_restored` 그리고 [동행: isern] 그리고 꺼짐(`dead_osrel`) |
| 컷신 | [observatory_arrive](../06_Event_Database/cutscenes.md#observatory_arrive) | {"arrive": true} |
| 컷신 | [observatory_dome](../06_Event_Database/cutscenes.md#observatory_dome) | {"flags": true} — `ob_dome_open` |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [부치지 못한 편지](../05_Quest_Database/cq_isern.md) | 퀘스트 단계 burned, 퀘스트 단계 chose, 퀘스트 단계 restored |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 anchors, 퀘스트 단계 cost |
| [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) | 퀘스트 단계 list, 퀘스트 단계 list_read, 퀘스트 단계 maren, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 증원 시체 — 황혼 물든 마법사(조우 `ob_calc`) |
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 시체 — 황혼 물든 마법사 `calc_mage_2` |
| [괴물 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_monstrosity_slaying) | 물체·상자 `ob_manticores_crate` ×2 |
| [구조물 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_construct_slaying) | 물체·상자 `ob_mage_chest`(잠김 DC 15) ×2 |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 시체 — 황혼 물든 마법사 2명(총 ×3)<br>증원 시체 — 황혼 물든 마법사(조우 `ob_stacks`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `ob_manticores_crate` ×112<br>물체·상자 `ob_gargoyles_crate` ×108<br>물체·상자 `ob_golem_chest`(잠김 DC 15) ×135<br>물체·상자 `ob_phase_crate` ×115<br>물체·상자 `ob_wind_crate` ×140<br>물체·상자 `ob_mage_chest`(잠김 DC 15) ×180<br>물체·상자 `student_pack` ×35<br>물체·상자 `stacks_chest`(잠김 DC 15) ×120<br>물체·상자 `calc_office_chest`(잠김 DC 20) ×220<br>물체·상자 `ring_chest`(잠김 DC 20) ×180<br>물체·상자 `dome_chest`(잠김 DC 15) ×140<br>시체 — 황혼 물든 마법사 6명(총 ×120)<br>증원 시체 — 황혼 물든 마법사(조우 `ob_calc`) ×23<br>증원 시체 — 황혼 물든 마법사(조우 `ob_stacks`) ×19 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `stacks_larder` |
| [기어다니는 자 점액](../07_Item_and_Equipment_Database/item_gear.md#crawler_mucus) | 물체·상자 `ob_phase_crate` |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `student_pack` |
| [꿰뚫는 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_piercing) | 물체·상자 `ob_gargoyles_crate` ×3 |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 시체 — 황혼 물든 마법사 `stacks_mage_1` |
| [단단한 치즈 덩이](../07_Item_and_Equipment_Database/item_food.md#hard_cheese_wheel) | 물체·상자 `stacks_larder` ×2 |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 황혼 물든 마법사 `calc_mage_0` |
| [마법사의 잉크](../07_Item_and_Equipment_Database/item_material.md#star_ink) | 시체 — 황혼 물든 마법사 3명(총 ×3)<br>시체 — 부원장 오스렐 `osrel`<br>증원 시체 — 황혼 물든 마법사(조우 `ob_stacks`) |
| [마음읽기 펜던트](../07_Item_and_Equipment_Database/magic_accessories.md#mindreaders_pendant) | 정해진 상자 `ring_chest` |
| [반판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#half_plate_armor) | 물체·상자 `ob_manticores_crate` |
| [번개 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_lightning_resistance) | 물체·상자 `ob_golem_chest`(잠김 DC 15) |
| [별쇠 부스러기](../07_Item_and_Equipment_Database/item_material.md#star_iron_crumb) | 시체 — 황혼 물든 마법사 2명(총 ×2)<br>시체 — 가고일 `ob_gargoyles_2`<br>시체 — 나는 칼 `ob_mage_2`<br>시체 — 공기 정령 `ob_wind_0`<br>시체 — 부원장 오스렐 `osrel` |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 시체 — 황혼 물든 마법사 `stacks_mage_0` |
| [비탄의 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#lament_staff) | 이름 있는 전리품 — 부원장 오스렐 `osrel` |
| [비행 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_flying) | 물체·상자 `ob_wind_crate` |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `calc_office_chest`(잠김 DC 20) ×2<br>물체·상자 `ring_chest`(잠김 DC 20) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 시체 — 마법사 `ob_mage_0` |
| [예리한 학자의 모자](../07_Item_and_Equipment_Database/magic_accessories.md#keen_scholars_cap) | 이름 있는 전리품 — 황혼 물든 마법사 `stacks_mage_0` |
| [원소 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_elemental_slaying) | 물체·상자 `ob_wind_crate` ×2 |
| [육척봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#quarterstaff) | 물체·상자 `ob_mage_chest`(잠김 DC 15) |
| [인형의 쇳조각](../07_Item_and_Equipment_Database/item_material.md#construct_plate) | 시체 — 살 골렘 `ob_golem_0`<br>시체 — 움직이는 갑옷 `ob_mage_1`<br>시체 — 나는 칼 `ob_mage_2` |
| [저녁 그림자 창](../07_Item_and_Equipment_Database/magic_weapons.md#eventide_shadow_spear) | 정해진 상자 `dome_chest` |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 시체 — 마법사 `ob_mage_0` |
| [전쟁 곡괭이](../07_Item_and_Equipment_Database/basic_weapons_armor.md#war_pick) | 물체·상자 `ob_gargoyles_crate` |
| [주문 두루마리: 나무껍질 피부](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_barkskin) | 증원 시체 — 황혼 물든 마법사(조우 `ob_stacks`) |
| [주문 두루마리: 냉기 분사](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cone_of_cold) | 물체·상자 `ob_mage_chest`(잠김 DC 15) |
| [주문 두루마리: 도약](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_jump) | 시체 — 황혼 물든 마법사 `calc_mage_0` |
| [주문 두루마리: 독 광선](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_ray_of_sickness) | 시체 — 황혼 물든 마법사 `calc_mage_1` |
| [주문 두루마리: 마력탄](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_magic_missile) | 물체·상자 `stacks_chest`(잠김 DC 15) |
| [주문 두루마리: 번개 줄기](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_lightning_bolt) | 물체·상자 `ob_golem_chest`(잠김 DC 15) |
| [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) | 시체 — 황혼 물든 마법사 `calc_mage_2` |
| [주문 두루마리: 신의 은총](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_divine_favor) | 시체 — 황혼 물든 마법사 `stacks_mage_0` |
| [주문 두루마리: 안개 걸음](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_misty_step) | 물체·상자 `ring_chest`(잠김 DC 20) |
| [주문 두루마리: 저주 부여](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bestow_curse) | 시체 — 황혼 물든 마법사 `stacks_mage_1` |
| [주문 두루마리: 점멸](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_blink) | 물체·상자 `ob_phase_crate` |
| [주문 두루마리: 최면 문양](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_hypnotic_pattern) | 증원 시체 — 황혼 물든 마법사(조우 `ob_calc`) |
| [주문검사의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_spellblade) | 정해진 상자 `calc_office_chest` |
| [주문서 낱장](../07_Item_and_Equipment_Database/item_material.md#loose_pages) | 시체 — 황혼 물든 마법사 3명(총 ×3) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `dome_chest`(잠김 DC 15) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `student_pack` ×2 |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 살 골렘 `ob_golem_0`<br>시체 — 호문쿨루스 `ob_golem_1`<br>시체 — 나는 칼 `ob_mage_2` |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 시체 — 황혼 물든 마법사 `stacks_mage_0` |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `stacks_larder` ×3 |
