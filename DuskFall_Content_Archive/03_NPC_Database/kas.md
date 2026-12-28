# 카스 엘스 (kas)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 카스 엘스 |
| 영어 이름 | Kas Els |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | — |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_kas`](../10_World_State_and_Flags/flags_def.md#dead_kas), [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens), [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut)이(가) 켜진다. |
| 관련 퀘스트 | [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 hastens); [일곱 닻](../05_Quest_Database/mq_seven_anchors.md)(퀘스트 단계 cut, 퀘스트 단계 end_cut (완료), 퀘스트 단계 hastens, 퀘스트 단계 kept); [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md)(퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 15년 전 그날 · 동쪽 일곱째 관문. 왕실 기사 **마로크 엘스**가 천문원 경고("지금 나오는 자는 왕의 씨앗을 품는다")를 전하며 관문 폐쇄 명령. 하사관 토르방 하르크가 문을 닫음. 딸 리네가 안쪽에 남음 · `docs/story/00_overview.md:56`
- · **재망토 기사단** (에셀모어 잔당) · 낙인자를 모두 죽여 베스페론이 해를 못 잡게 함. 사실 틀리지 않았다 — 방법이 잔인할 뿐 · 기사단장 마로크 엘스(인간 팔라딘, 61세 — 토르방에게 명령을 전한 그 사람), 부관 사이라 벨(하프엘프 파이터) · 1막 매복에서 말로 휴전(`ashcloak_truce`) → 2막 닻 정보 제공. 3막 수도 공성에서 연합 · 1막 매복에서 몰살(`ashcloak_slain`), 낙인을 3단계까지 번지게 하면 3막에 재적대 · `docs/story/00_overview.md:203`
- · 토르방 — 관문 폐쇄 명령의 출처 · **받아들이되 고침** · 명령은 천문원 경고를 들고 온 왕실 기사 **마로크 엘스**(지금의 재망토 기사단장)가 전함. 경고는 **반만 사실** — 그 시각 빠져나온 이 중 소수만 낙인을 지녔다. 토르방은 반쪽짜리 진실 때문에 문을 닫았다. 1막 옛 대장 보르스 데일은 "명령은 위에서 왔다"까지만 알고, 그 위가 마로크라는 건 1막 매복/2막 재망토 야영지에서 이어짐 · `docs/story/00_overview.md:294`
- 6. 캠프지기 이름(우르사), 재망토 기사단장(마로크 엘스), 저녁의 집 원장(세레이 담), 점등인(카일렌 모르), 수도(칼레단) 같은 새 고유명. `docs/story/00_overview.md:393`
- 놓치면: 놓칠 수 없음(길목). 전투로 끝나도 기사 시체에서 읽을거리 `ashcloak_orders`: 「낙인자는 보는 즉시. 말을 섞지 말 것. 그들은 자기가 무엇인지 모른다 — 그래서 위험하다. 왕은 다시 고르고 있다. — 마로크 엘스」 → 이름(베스페론)은 사이라의 일지 `sayra_journal`에: 「베스페론. 오늘도 그 이름을 쓰지 않으려고 '왕'이라고 썼다.」 `docs/story/01_act1.md:324`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 관문 탑 꼭대기 > 탑 꼭대기 | 129,54 | `kas` | 중립 | 꺼짐(`seventh_anchor_cut`) | [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md) | `data/maps/seventh_gate.json:429` |

겉모습: 인형 설정 `{"armor": "chain_mail", "cloak": "cloak_of_protection", "cloak_color": "#c08a3a", "hair": "#6a4a2a", "skin": "#d8a860", "tunic": "#7a2f28", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_kas`](../10_World_State_and_Flags/flags_def.md#dead_kas) | 이름의 책 `kas` — 이름의 책에 적힘 |
| [`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 hastens<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 hastens |
| [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [gd_ruo](../04_Dialogue_Database/gd_ruo.md) — 시작 노드 갈림(open)<br>대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(awake)<br>대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 8 — 선택지 조건<br>대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)<br>대화 [sky_sinks](../04_Dialogue_Database/sky_sinks.md) — 구역 진입 대화 조건<br>대화 [torvan_faces](../04_Dialogue_Database/torvan_faces.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건<br>대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 시작 노드 갈림(greet_cut)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 무너진 망루 `tower_shut` — 살펴보기 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [성문 밑에서 굶던 이](../03_NPC_Database/_groups.md#seventh_gatesquare_wraith_4)(`square_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_0`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_1`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_2`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_3`) — 인물·적 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `mother` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `carter` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `baker` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `clothseller` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_w` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_e` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_0` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_1` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_2` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_mira` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_osk` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_ruo` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_jon` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_nella` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_dell` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_teo` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `kas_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `kas_rest` — 굳은 사람·장면 인물 등장 조건<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 손을 뻗은 아이 `rine_frozen` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 미라 `gd_look_mira` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 오스크 영감 `gd_look_osk` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 루오 `gd_look_ruo` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 대장간 욘 `gd_look_jon` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 산파 넬라 `gd_look_nella` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 우편꾼 델 `gd_look_dell` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 병사 테오 `gd_look_teo` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 해까지 이어진 빛 `anchor_sun` — 살펴보기 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mood0` — 빛과 색이 바뀜<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover2_weight_w` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover3_weight_chain_w` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover4_weight_down_w` — 움직이는 배경이 나타남<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover7_weight_e` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover8_weight_chain_e` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover9_weight_down_e` — 움직이는 배경이 나타남<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover12_chain_square` — 움직이는 배경이 나타남(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover13_heap_a` — 움직이는 배경이 나타남<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover14_heap_b` — 움직이는 배경이 나타남<br>컷신 `seventh_falls`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건<br>컷신 `seventh_rine`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 cut<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 kept(꺼져 있어야 함)<br>퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 end_cut (완료)<br>에필로그 `regions/gate_village` — 에필로그 장면<br>에필로그 `regions/gate_evening` — 에필로그 장면(꺼져 있어야 함)<br>종 `bell_4` — 종이 울리는 조건<br>종 `bell_4` — 종소식 조건<br>종 `bell_4` — 종소식 조건(꺼져 있어야 함)<br>사건 장부 `d_seventh_anchor_cut` — 사건 장부 |
| [`spared_kas`](../10_World_State_and_Flags/flags_stuv.md#spared_kas) | 이름의 책 `kas` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 seventh_anchor

전체 분기: [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md) · 기획 메모: [2-12] 일곱째 관문 탑 꼭대기의 닻 카스 엘스. B2-2 끊기/지키기. 어느 쪽이든 '끊으면 해넘이가 빨라진다'(진실 10·반전 2).

- 언제: 일곱째 관문의 카스 엘스에게 말 걸기(칸 129,54) — 꺼짐(`seventh_anchor_cut`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) | `father` 1번; `want` 1번 | 관문 탑 꼭대기에 젊은 기사가 한 사람 있습니다. 몸은 반쯤 [gold]호박빛[/gold]으로 굳었고, 하늘의 해에서 내려온 빛줄기에 묶여 있습니다. 「…사람이군요. 15년 만입니다. 일어서서 맞지 못해 죄송합니다. 혹시, 아버지가 보내셨습니까?」 | `cut`, `father`, `kept`, `want` |
| [father](../04_Dialogue_Database/seventh_anchor.md#node-father) | `greet` 1번; `greet` 5번 | 카스가 웃습니다. 놀란 얼굴은 아닙니다. 「[smile]그분답습니다. 직접은 못 오시고. 끊으시면 저는 끝납니다. 그건 괜찮습니다. 문제는 [b]해가 빨리 진다는 겁니다.[/b] 아버지는 그걸 해방이라고 믿으십니다. 왕은 그날을 기다립니다. 지는 해를 잡으려고요. 닻이 빨리 끊길수록 그날도 빨리 옵니다.[/smile]」 | `greet` |
| [want](../04_Dialogue_Database/seventh_anchor.md#node-want) | `greet` 2번 | 「[surprise]…그걸 물어보신 분은 처음입니다.[/surprise]」 카스는 한동안 대답을 찾지 못합니다. 「[slow]끝내고 싶습니다.[/slow] 근무가 이렇게 길 줄은 몰랐습니다. 하지만 원하는 것과 해야 하는 건 다릅니다. 아버지도 그걸 아셔서 못 올라오시는 겁니다.」 | `greet` |
| [cut](../04_Dialogue_Database/seventh_anchor.md#node-cut) | `greet` 3번 | 「고맙습니다. 아버지께… 아니, 됐습니다. [slow]말 안 해도 아실 겁니다.[/slow]」 빛줄기가 끊어집니다. 하늘이 손가락 한 마디만큼 내려앉고, 멀리서 [gold]종이 한 번 웁니다.[/gold] 탑 아래 관문 마을에서 누군가 막혔던 숨을 몰아쉽니다. 이어서 또 한 사람이 숨을 쉽니다. 카스의 얼굴에서 호박빛이 빠져나갑니다. 그는 15년 전의 젊은 얼굴 그대로 눈을 감습니다. | 끝 |
| [kept](../04_Dialogue_Database/seventh_anchor.md#node-kept) | `greet` 4번 | 「예. 그럼 계속 붙들고 있겠습니다. 제 근무니까요.」 카스가 굳은 어깨를 펴 보려 하지만 잘 되지 않습니다. 「다만 알아 두십시오. 끊으면 [b]해가 빨리 집니다.[/b] 왕이 기다리는 게 그겁니다. 끊으실 땐 그걸 알고 끊으십시오.」 | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 재 망토를 벗고 싶어 했다.

`data/content/name_lines.json:24`
