# 검증 결과

원본 수는 추출기와 다른 코드(`_tools/verify_archive.py`)로 원본 JSON을 다시 세었다.

| 항목 | 원본 | 아카이브 | 빠짐 | 방법 |
|---|---|---|---|---|
| 대화 | 475 | 475 | 0 | data/dialogues/*.json 파일 |
| 대화 노드 | 3,190 | 3,190 | 0 | nodes[] |
| 선택지 | 4,383 | 4,383 | 0 | options[] |
| 대사와 선택지 글(원문 그대로) | 7,938 | 7,938 | 0 | 한국어 글이 문서에 한 글자도 빠짐없이 있는지 |
| 선택지의 조건·판정·이동·효과 | 7,573 | 7,573 | 0 | 원본 값과 dialogues.json 값을 하나씩 비교 |
| 대화 흐름도의 화살표 | 475 | 475 | 0 | 원본의 이동 수와 그림의 화살표 수 |
| 맵 | 41 | 41 | 0 | data/maps/*.json 파일 |
| 배치된 인물과 적 | 1,162 | 1,162 | 0 | 맵 JSON(도면 안까지) `spawns`, 맵마다 id로 셈 |
| 인물상 | 304 | 304 | 0 | 맵 JSON(도면 안까지) `figures`, 맵마다 id로 셈 |
| 살펴보기 | 432 | 432 | 0 | 맵 JSON(도면 안까지) `examines`, 맵마다 id로 셈 |
| 장치와 물체 | 606 | 606 | 0 | 맵 JSON(도면 안까지) `objects`, 맵마다 id로 셈 |
| 함정 | 29 | 29 | 0 | 맵 JSON(도면 안까지) `traps`, 맵마다 id로 셈 |
| 지름길 | 74 | 137 | 0 | 맵 JSON(도면 안까지) `links`, 맵마다 id로 셈 |
| 숨긴 곳 | 7 | 7 | 0 | 맵 JSON(도면 안까지) `secrets`, 맵마다 id로 셈 |
| 말하거나 이야기에 이름이 있는 배치 | 490 | 490 | 0 | dialogue·companion·story_id가 있는 배치 |
| 말하는 사람이 정해진 대화 | 475 | 415 | 60(참고) | 대화마다 인물이 있는지. 해설이나 자리에 붙은 장면은 사람이 없다 |
| 퀘스트 | 69 | 69 | 0 | quests.json과 지역 파일 |
| 퀘스트 단계 | 588 | 588 | 0 | steps[] |
| 아이템(글로 적힌 것) | 1,045 | 1,045 | 0 | items·weapons·armor 목록(지역 파일 포함) |
| 주문 | 310 | 310 | 0 | spells.json |
| 몬스터 | 239 | 239 | 0 | data/monsters/*.json |
| 클래스 | 12 | 12 | 0 | data/classes/*.json |
| 대화와 효과가 켜는 깃발 | 985 | 985 | 0 | 데이터 전체의 set_flag |
| JSON 문법 | 81 | 81 | 0 | 파이썬 json으로 읽기 |
| 문서 사이 연결 | 31,387 | 31,387 | 0 | 모든 상대 연결의 파일과 머리글 |
| 원본 위치(파일:줄) | 21,245 | 21,245 | 0 | 적어 둔 위치의 파일과 줄이 있는지 |
| 이야기 흐름도의 화살표 | 1,927 | 1,927 | 0 | 화살표마다 근거 줄이 있는 원본 파일에 그 깃발이 있는지 |

지름길의 원본 수는 맵에 직접 적힌 것만이다. 아카이브 수에는 건물 도면이 만들어 내는 계단도 들어 있다.

## 빠진 것과 까닭

### 말하는 사람이 정해진 대화

해설이나 자리에 붙은 장면이라 말하는 인물이 따로 없다. 대화 자체는 모두 추출했다.

`bond_two`, `border_threshold`, `calledan_arrival`, `calledan_factions`, `calledan_threshold`, `camp_last_night`, `camp_party`, `db_arrive`, `eve_of_border`, `favor_bruna`, `favor_iren`, `favor_isern`, `favor_leonic`, `favor_orso`, `favor_sayra`, `favor_tis`, `favor_torvan`, `gnomon_threshold`, `last_bell`, `law_body`, `lg_after`, `lg_descend`, `lg_well`, `lm_after`, `lm_rally_talk`, `lm_ring_talk`, `night_anchor`, `night_border`, `night_tithe`, `night_well`, `sd_wake`, `sd_wall`, `sq_box_night`, `sq_well`, `st_back_a`, `st_back_b`, `st_bound_land_a`, `st_bound_land_b`, `st_bound_land_c`, `st_bound_land_d`, `st_giant_child`, `st_gob_kid_a`, `st_gob_kid_b`, `st_gob_kid_c`, `st_held_a`, `st_held_b`, `st_returned_a`, `st_returned_b`, `st_returned_c`, `st_returned_d`, `st_returned_e`, `st_returned_f`, `st_rine_awake`, `st_waiting_a`, `st_waiting_b`, `st_waiting_c`, `st_waiting_d`, `trial_end`, `trial_stair`, `vm_camp_night`


## 게임을 띄워 확인한 것

빠른 시작 명령 두 가지를 실제 화면으로 띄웠다. 깃발과 자리를 넣는 `--map=ember_road --level=3 --create=0 --goto=40,29`와 저장 파일을 읽는 `--load=talk_10_seventh_gate`가 모두 그 맵에서 시작했다. 나머지 명령은 같은 인자를 쓰지만 하나씩 띄워 보지는 않았다.

## 완료 전 점검

| 물음 | 답 |
|---|---|
| 프로젝트의 콘텐츠 데이터 폴더를 모두 조사했는가 | 예. `data/` 아래 JSON을 모두 읽었고, 코드에 박힌 대사와 트리거도 찾았다 |
| 모든 인물을 목록에 넣었는가 | 예. 말하거나 이름이 있는 배치는 빠짐없이 들어 있다 |
| 모든 대화 노드를 추출했는가 | 예 |
| 선택지의 조건과 결과를 확인했는가 | 예. 원본과 값을 비교했고 엔진에서도 실행했다 |
| 퀘스트를 목록에 넣었는가 | 예 |
| 맵과 상호작용 대상을 등록했는가 | 예. 건물 도면 안의 것까지 넣었다 |
| 아이템을 목록에 넣었는가 | 예. 엔진이 시체마다 만드는 `corpse_` 물건은 뺐다 |
| 참조가 유효한가 | 문서 연결과 원본 위치를 모두 확인했다. 게임 데이터의 끊긴 참조는 문제 감사에 있다 |
| JSON이 올바른가 | 예 |
| 흐름도가 원본과 맞는가 | 대화 흐름도의 화살표 수를 원본과 비교했고, 이야기 흐름도는 화살표마다 근거 줄을 다시 확인했다 |
| 구현되지 않은 것을 구현으로 적지 않았는가 | 기획만 있는 것은 [따로](planned_not_implemented.md) 적었고 수에 넣지 않았다 |

## 확인 불가

- 그림, 소리, 화면 배치가 의도대로인지
- 실제 전투에서의 난이도와 전투 중에만 열리는 연출의 느낌
- 하루 이상 이어지는 긴 플레이에서 앞선 선택이 겹친 모든 조합
- 원본에 메모가 없는 미사용 데이터가 앞으로 쓸 재고인지 버린 것인지
