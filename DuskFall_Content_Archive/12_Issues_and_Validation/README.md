# 문제와 누락 감사

자동 검사 18가지와 손으로 확인한 항목 44개다. 이 가운데 10개는 고쳤고, 제목에 「고침」이라고 적었다.

| 분류 | 뜻 | 수 |
|---|---|---|
| A | 확실한 오류 | 8 |
| B | 콘텐츠 연결 누락 | 10 |
| C | 분기 설계상 문제 | 13 |
| D | 구현 여부 확인 필요 | 7 |
| E | 의도된 설계일 가능성 | 6 |

파일: [issues.json](issues.json) · [issues.csv](issues.csv) · [검증 결과](validation.md)

## 자동 검사

| 검사 | 본 수 | 걸린 수 | 걸린 것 | 방법 |
|---|---|---|---|---|
| 존재하지 않는 대화 노드 참조 | 4922 | 0 | 없음 | 모든 goto·success·fail·start를 노드 목록과 대조 |
| 겹치는 노드 id | 3154 | 0 | 없음 | 대화 안에서 id가 두 번 나오는지 |
| 엔진에서 선택지 실행 실패 | 4604 | 0 | 없음 | 모든 선택지를 dialogue.gd로 실행(판정은 20과 1 두 번) |
| 도달할 수 없는 노드와 선택지 | 7477 | 32 | ff_hruna/family 선택지 4<br>gs_chimera/lion_y 선택지 1<br>gs_chimera/lion_y 선택지 6<br>gs_chimera/lion_n 선택지 1<br>gs_chimera/lion_n 선택지 4<br>gs_chimera/lion_n 선택지 5<br>gs_chimera/goat_y 선택지 2<br>gs_chimera/goat_y 선택지 5<br>gs_chimera/goat_n 선택지 2<br>gs_chimera/goat_n 선택지 4<br>gs_chimera/goat_n 선택지 6<br>gs_chimera/dragon_y 선택지 3<br>gs_chimera/dragon_n 선택지 3<br>gs_chimera/dragon_n 선택지 5<br>gs_chimera/dragon_n 선택지 6<br>tc_odile/who 선택지 1<br>tc_odile/rest 선택지 2<br>tc_odile/gone 선택지 3<br>tc_odile/come 선택지 3<br>tc_odile/come 선택지 4<br>tc_revolt/oil 선택지 2<br>tc_revolt/jent_ok 선택지 3<br>tc_revolt/jent_no 선택지 3<br>tc_tis/where 선택지 1<br>tc_tis/quake 선택지 2<br>tc_tis/bait 선택지 2<br>tc_tis/bait 선택지 6<br>tc_tis/no_bait 선택지 2<br>tc_tis/no_bait 선택지 6<br>tc_tis/tools 선택지 4<br>그 밖의 2개 | 대화 안의 조건을 함께 들고 모든 길을 따라감 |
| 여는 곳이 없는 대화 | 472 | 0 | 없음 | 배치·구역·깃발·휴식·코드 트리거를 모두 모음 |
| 채울 수 없는 퀘스트 단계 | 577 | 0 | 없음 | 단계 조건의 깃발·구역을 켜는 곳이 있는지 |
| 끝낼 수 없는 퀘스트 | 69 | 0 | 없음 | 채울 수 있는 완료 단계가 하나도 없는지 |
| 잘못된 맵·인물·물체·구역 참조 | 1549 | 0 | 없음 | 이동 도착 자리, 맵 변화 대상, 구역, 조우 소환자, 배치 몬스터·대화 |
| 스스로 어긋나는 조건 | 5519 | 0 | 없음 | 같은 조건 안에서 켜짐과 꺼짐을 함께 요구하는지 |
| 정의되지 않은 아이템 참조 | 1045 | 3 | 배경 acolyte 장비 holy_symbol<br>배경 acolyte 장비 robe<br>배경 sage 장비 robe | 조건·열쇠·대화 보상·배경 장비의 아이템 id를 아이템 데이터와 대조 |
| 여러 맵에 나오는데 죽음이 기록되지 않는 인물 | 30 | 0 | 없음 | story_id가 없으면 dead_ 깃발이 켜지지 않는다 |
| 보상을 되풀이해 받는 선택지 | 83 | 0 | 없음 | 보상을 받은 상태로 대화를 다시 열어 같은 선택지에 닿는지. 엔진이 한 번만 주는 보상은 뺀다 |
| 배타여야 할 결과가 함께 켜짐 | 15 | 1 | seventh_anchor_kept 뒤에 seventh_anchor_cut(node:seventh_anchor/cut) | 큰 갈림길 15묶음에서 한 결과를 낸 뒤 다른 결과에 닿는지 |
| `!a\|b` 조건(엔진은 「둘 다 꺼짐」으로 읽는다) | 7 | 0 | 없음 | 나온 곳을 모두 찾아 앞뒤 내용과 대조. 여기 적은 것은 뜻이 어긋난 것만이다 |
| 없는 리소스 경로 | 222 | 0 | 없음 | 데이터 JSON의 res:// 경로가 파일로 있는지 |
| 재료를 얻을 곳이 없는 연금술 | 29 | 9 | 상급 치유 물약 ← 흐르는 물방울<br>최상급 치유 물약 ← 흐르는 물방울<br>화염 저항의 영약 ← 꺼지지 않는 불씨<br>냉기 저항의 영약 ← 꺼지지 않는 불씨<br>나무껍질의 영약 ← 두근거리는 돌<br>영웅의 영약 ← 꺼지지 않는 불씨<br>연금술사의 불 ← 꺼지지 않는 불씨<br>성수 ← 흐르는 물방울<br>연기 화약 폭탄 ← 꺼지지 않는 불씨 | 재료마다 전리품(실제로 굴린 결과)·상점·상자·대화 보상을 확인 |
| 이룰 곳이 없는 배경 영감 목표 | 35 | 30 | appraise_goods<br>calm_beast<br>command_respect<br>con_a_mark<br>daring_stunt<br>defend_commoners<br>escape_pursuit<br>face_the_dark<br>false_identity<br>forage_wilds<br>help_the_poor<br>hold_the_line<br>honor_contract<br>identify_magic<br>learn_secret<br>lie_successfully<br>perform_crowd<br>protect_ally<br>resist_whispers<br>respect_nature<br>save_a_victim<br>show_mercy<br>show_noblesse<br>stand_up_to_tyrant<br>strike_bargain<br>talk_out_of_trouble<br>track_quarry<br>uphold_faith<br>use_family_name<br>win_audience | 살펴보기 goal, 대화 inspiration_goal, 코드의 Goals.complete를 확인 |
| 한 사람이 죽으면 끝낼 길이 없고 실패 단계도 없는 퀘스트 | 69 | 11 | sq_swallowed_vartan: 오드릭 바르탄<br>sq_left_boot: 맨발의 농부<br>sq_wages: 느린 일꾼<br>sq_last_cup: 눈먼 셀마<br>sq_soy_crock: 간장독 할머니, 간장독 할머니<br>sq_cat_council: 그릇 장수 밀라<br>sq_star_picker: 별 줍는 노인<br>sq_quiet_bells: 종지기 그렌<br>sq_bell_below: 뱃사공 핌<br>sq_kings_victories: 기록관 에벤<br>sq_two_blanks: 이름 없는 남자 | 완료 단계를 켜는 모든 곳에 같은 인물이 필요한지 |

## A. 확실한 오류

### A-01 (고침) 사당의 무덤: 브루나와 싸워 이겨도 퀘스트가 끝나지 않음

**고침(2026-12-26):** 단계 `laid`가 무덤을 다시 눕힌 기록 `bruna_graves_laid`에서 끝난다. 예전에 함께 막고 브루나가 합류한 저장 파일도 닫힌다.

고치기 전의 기록:

단계 `laid`는 `zone_cleared: shrine`을 기다린다. 잿개울 골짜기의 `zone_rewards`에 `shrine`이 없어 이 기록이 켜지지 않는다.

- 위치: `data/content/quests.json:234`, `data/content/quests.json:242`
- 근거: 구역 정리 기록은 `zone_rewards`에 적힌 구역만 남긴다(`scripts/rules/exploration.gd:560`~584). 노래를 함께 부른 길(`bruna_song_sung`)만 완료된다.
- 영향: 싸우는 길을 고르면 일지에 끝없이 진행 중으로 남는다.
- 확인 방법: 정적 분석. 엔진 코드로 조건 확인
- 관련: [사당의 무덤](../05_Quest_Database/shrine_graves.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)

### A-02 (고침) 하루를 닫는 노래: 대사제 브루나와 싸운 결말이 기록되지 않음

**고침(2026-12-26):** 단계 `end_hp_fought`가 대사제 브루나의 죽음 깃발 `dead_bruna_foe`를 본다.

고치기 전의 기록:

단계 `end_hp_fought`는 `zone_cleared: gn_floor4`를 기다리는데 해시계탑의 `zone_rewards`에 그 구역이 없다.

- 위치: `data/content/quests.json:445`, `data/content/quests.json:463`
- 근거: 위와 같은 까닭이다. 브루나 퀘스트의 다른 완료 단계는 정상이다.
- 영향: 4층에서 대사제 브루나를 쓰러뜨린 길에서 퀘스트가 끝나지 않는다.
- 확인 방법: 정적 분석
- 관련: [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md), [해시계탑](../02_World_and_Maps/gnomon.md)

### A-03 (고침) 하루장터 사람들이 해방 뒤에 사라짐

**고침(2026-12-26):** 조건 문법에 `a|!b`(a가 있거나 b가 없거나)를 더하고 네 사람의 조건을 `lm_market_freed|!lm_uprising`으로 바꿨다.

고치기 전의 기록:

하루장터 사람 네 무리의 등장 조건 `!lm_uprising|lm_market_freed`를 엔진은 「봉기도 해방도 없을 때」로 읽는다. 해방 뒤를 위해 써 둔 대사 `freed`가 `lm_folk_0`~`lm_folk_3`에 있는 것으로 보아, 뜻은 「봉기 전이거나 해방 뒤」로 보인다.

- 위치: `data/maps/lent_market.json:363`, `data/maps/lent_market.json:375`, `data/maps/lent_market.json:387`, `data/maps/lent_market.json:399`
- 근거: `!`는 `|` 전체에 걸린다(`scripts/rules/dialogue.gd` requires_met). 그래서 `lm_market_freed`가 켜지면 네 무리가 모두 사라진다.
- 영향: 장터를 해방해도 고마워하는 사람들의 대사 네 벌을 볼 수 없다.
- 확인 방법: 정적 분석(도달할 수 없는 노드 4개). 엔진의 조건 함수로 확인
- 관련: [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md), [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md), [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md), [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md), [하루장터](../02_World_and_Maps/lent_market.md)

### A-04 (고침) 페넬: 살려 준 뒤의 대사를 볼 수 없음

**고침(2026-12-26):** 조건을 `spared_fenel|!dead_fenel`로 바꾸고, 살려 준 기록이 남도록 호박 평원의 페넬에 `story_id`를 달았다.

고치기 전의 기록:

페넬의 등장 조건 `!dead_fenel|spared_fenel`이 같은 까닭으로 「죽지도 살려 주지도 않았을 때」가 된다. 비살상으로 쓰러뜨려 `spared_fenel`이 켜지면 페넬이 나오지 않는다.

- 위치: `data/maps/calledan.json:3835`, `data/maps/lightless_gaol.json:406`, `data/dialogues/fenel_note.json:78`
- 근거: 그래서 `fenel_last/greet` 1번 선택지와 `spared` 노드는 조건이 채워질 수 없다.
- 영향: 페넬을 살려 준 플레이어는 칼레단의 마지막 만남과 옥의 만남, 쪽지를 모두 놓친다.
- 확인 방법: 정적 분석(도달할 수 없는 노드·선택지)
- 관련: [fenel_last](../04_Dialogue_Database/fenel_last.md), [fenel_note](../04_Dialogue_Database/fenel_note.md), [수금 수사 페넬](../03_NPC_Database/fenel.md)

### A-05 (고침) 약탈자 상자의 열쇠가 없음

**고침(2026-12-26):** 처음에는 열쇠 아이템을 만들어 고쳤다. 뒤에 맵 `fallen_watch`(무너진 초소)를 게임에서 통째로 빼면서 상자와 열쇠도 함께 없어졌다.

고치기 전의 기록:

무너진 초소의 절벽 위 상자 `raider_chest`는 열쇠 `raider_key`를 요구하지만 그런 아이템은 정의되지 않았고 누구도 지니지 않는다. 벽의 글은 「절벽 위 큰 놈은 열쇠를 목에 건다」고 알려 준다.

- 위치: `scripts/rules/save_migrate.gd`
- 근거: 아이템 데이터 전체와 오우거 두 마리의 실제 소지품(`13_Raw_Data/engine/loot_rolled.json`)에 열쇠가 없다.
- 영향: 단서를 따라가도 열쇠를 못 얻는다. DC 20 자물쇠 따기나 부수기로만 열 수 있다.
- 확인 방법: 정적 분석 + 엔진에서 만든 소지품 확인

### A-06 (고침) 가마 부부가 주는 냄비가 정의되지 않은 아이템

**고침(2026-12-26):** 남겨 둔 죽 한 그릇이라는 대사에 맞춰 이미 있는 아이템 `gruel`(묽은 죽)을 준다.

고치기 전의 기록:

`kiln_couple`의 노드 `eaten`이 `stew_pot`을 준다. 이 id는 아이템 데이터에 없다.

- 위치: `data/dialogues/kiln_couple.json:241`
- 근거: 엔진에서 그 선택지를 실행하면 소지품에 `stew_pot` 1개가 생기지만 이름·그림·무게·값을 읽을 곳이 없다(`13_Raw_Data/engine/dialogue_exec.json`).
- 영향: 소지품 창에 이름 없는 물건이 생기거나 보이지 않을 수 있다. 화면에서 어떻게 보이는지는 확인 불가.
- 확인 방법: 엔진 실행
- 관련: [kiln_couple](../04_Dialogue_Database/kiln_couple.md)

### A-07 (고침) 하루장터 핌에게 말을 걸 때마다 경험치를 받음

**고침(2026-12-26):** 선택지에 붙은 보상도 상대마다 한 번만 준다(`scripts/rules/dialogue.gd` `choose`). 물건을 내주고 받는 거래는 그대로다.

고치기 전의 기록:

노드 보상은 한 번만 주지만(`scripts/rules/dialogue.gd` `_first_time`) 선택지에 붙은 보상에는 그 막음이 없다. `lm_pim/cart` 1번 선택지의 경험치 20은 다시 말을 걸면 또 받는다.

- 위치: `data/dialogues/lm_pim.json:13`, `scripts/rules/dialogue.gd:214`
- 근거: 엔진에서 세 번 되풀이해 경험치가 13000 → 13012 → 13024 → 13036으로 늘었다(`_tools/probe_repeat.gd`, 맵 배율 0.6).
- 영향: 끝없이 경험치를 받을 수 있다. 다른 선택지 보상은 모두 첫 번 뒤에 말머리가 갈려 되풀이되지 않는다.
- 확인 방법: 엔진 실행
- 관련: [lm_pim](../04_Dialogue_Database/lm_pim.md)

### A-08 (고침) 남쪽 길의 고블린: 싸우거나 통행세를 내면 퀘스트가 끝나지 않음

**고침(2026-12-26):** `zone_rewards`에 `south_road`를 넣었다. 쓰러뜨림·물러남·통행세 세 길을 시험으로 지킨다.

고치기 전의 기록:

단계 `clear`는 `zone_cleared: south_road`를 기다리는데, 시작을 감옥으로 옮기며 새로 만든 남쪽 길 구역이 잿개울 골짜기의 `zone_rewards`에 없었다.

- 위치: `data/content/quests.json:139`, `data/maps/ashbrook_vale.json:2187`
- 근거: A-01과 같은 까닭이다. 식량을 나누는 길(`goblins_fed_watch`)만 끝났다.
- 영향: 일지에 끝없이 진행 중으로 남았다.
- 확인 방법: 아카이브를 다시 만들며 자동 검사 「채울 수 없는 퀘스트 단계」가 찾았다
- 관련: [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)

## B. 콘텐츠 연결 누락

### B-01 (고침) 사당의 죽은 이들이 실제로는 일어나지 않음

**고침(2026-12-26):** 브루나와 함께 막기로 하면 사당에 좀비 4와 해골 2가 일어난다. 다 눕혀야 다음 이야기로 간다.

고치기 전의 기록:

브루나는 무덤에서 죽은 이들이 일어난다며 칼을 들라고 하지만, 잿개울 골짜기의 사당 둘레에는 적이 한 명도 놓여 있지 않다. 말을 다시 걸면 「다 눕혔어요」를 바로 고를 수 있다.

- 위치: `data/dialogues/recruit_bruna.json:8`, `docs/story/01_act1.md:240`
- 근거: 기획 문서에는 조우 `ab_shrine`(좀비 4, 해골 2, 권장 2레벨)과 구역 `shrine`이 있지만 맵 데이터에는 둘 다 없다.
- 영향: 싸움 없이 브루나가 합류하고 퀘스트가 끝난다.
- 확인 방법: 정적 분석. A-01을 고치며 확인했다
- 관련: [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md), [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [사당의 무덤](../05_Quest_Database/shrine_graves.md)

### B-02 배경 영감 목표 대부분이 이루어질 곳이 없음

배경마다 목표가 셋씩 있다. 그 가운데 달성을 기록하는 곳이 있는 것은 자물쇠 따기·들키지 않고 훔치기·글 풀기·위협하기 등 몇 가지뿐이다.

- 위치: `data/content/backgrounds.json`, `scripts/rules/goals.gd:20`, `scripts/rules/interact.gd:300`
- 근거: 맵 살펴보기의 `goal`, 대화 효과 `inspiration_goal`, 코드의 `Goals.complete`를 모두 찾았다. 목록은 자동 검사 표에 있다.
- 영향: 여러 배경은 영감을 얻을 방법이 없거나 거의 없다.
- 확인 방법: 정적 분석

### B-03 배경의 시작 장비와 금화가 쓰이지 않음

배경 12개에 `equipment`와 `gold`가 적혀 있지만 이 값을 읽는 코드가 없다. 복사의 `holy_symbol`, 복사와 현자의 `robe`는 아이템으로 정의되어 있지도 않다.

- 위치: `data/content/backgrounds.json:16`, `data/content/backgrounds.json:61`, `scripts/rules/character_builder.gd:231`
- 근거: 캐릭터 만들기는 배경에서 기술만 가져온다(`scripts/rules/character_builder.gd`, `scripts/rules/goals.gd`, `scenes/ui/character_creation.gd`를 모두 확인). 시작 장비는 클래스 데이터에서 온다.
- 영향: 배경을 골라도 장비와 금화는 달라지지 않는다.
- 확인 방법: 정적 분석(코드 전체 검색)

### B-04 연금술 9가지는 재료를 구할 수 없음

불·물·흙의 정수는 정령의 전리품으로만 정해져 있는데, 정령은 어느 맵에도 적으로 놓이지 않았다.

- 위치: `data/content/loot_tables.json:1018`, `data/content/loot_tables.json:1031`, `data/content/loot_tables.json:1044`
- 근거: 엔진으로 만든 모든 적·증원의 소지품과 상점·상자·대화 보상에 세 재료가 없다.
- 영향: 상급·최상급 치유 물약, 화염·냉기 저항, 나무껍질, 영웅심, 연금술사의 불, 성수, 연막탄을 만들 수 없다(다른 데서 완제품을 얻을 수는 있다).
- 확인 방법: 정적 분석 + 엔진에서 굴린 전리품

### B-05 장면 일러스트 16장이 없음

`data/content/plates.json`에 그림 자리 16곳의 글과 그림 지시가 있지만 그림 파일이 없다.

- 위치: `data/content/plates.json`, `scenes/battle/scene_dialog.gd:131`, `docs/ROADMAP.md`
- 근거: `assets`에 해당 그림이 없고 ROADMAP도 남은 일로 적는다. 그림이 없으면 화면에 띄우지 않는다.
- 영향: 글과 함께 그 장면이 통째로 나오지 않는다.
- 확인 방법: 파일 확인

### B-06 주문으로 켜지는 대화 표시를 읽는 대화가 없음

매혹·변장·암시·언어 이해 주문은 대화 표시 `charmed`, `disguised`, `suggested`, `ancient_text`를 켠다. 꼬리표 이름까지 있지만 이 표시를 조건으로 쓰는 선택지는 없다. 주문 데이터의 `truth`, `omen`, `any_creature`도 같다.

- 위치: `scripts/rules/talk_tokens.gd:19`, `scripts/rules/effects/charm.gd:24`, `scripts/rules/effects/disguise.gd:19`, `scripts/rules/effects/suggestion.gd:28`
- 근거: 대화·맵 조건 전체에서 이 이름을 찾았다. 짐승의 말(`animals`), 죽은 자의 말(`corpse`), 생각 읽기(`thoughts`)는 쓰인다.
- 영향: 이 주문들을 대화에서 쓰는 보람이 없다.
- 확인 방법: 정적 분석
- 관련: [`charmed`](../10_World_State_and_Flags/flags_abc.md#charmed), [`disguised`](../10_World_State_and_Flags/flags_def.md#disguised), [`suggested`](../10_World_State_and_Flags/flags_stuv.md#suggested), [`ancient_text`](../10_World_State_and_Flags/flags_abc.md#ancient_text)

### B-07 스스로 「나중에」라고 적은 클래스 기능 8개

성직자의 생각 읽기, 드루이드의 곰팡이 감염, 로그의 손재주·위장 신분, 워락의 저주받은 망령, 위저드의 언데드 노예·실험적 연금술·셰이프 체인저는 동작 장치가 없고 메모에 보류라고 적혀 있다.

- 위치: `data/classes/cleric.json`, `data/classes/druid.json`, `data/classes/rogue.json`, `data/classes/warlock.json`, `data/classes/wizard.json`
- 근거: 기능 데이터에 script·caps·grants 등 동작 항목이 하나도 없다.
- 영향: 레벨이 올라도 이름만 생기고 하는 일이 없다.
- 확인 방법: 정적 분석

### B-08 일지의 「따라가기」가 찾지 못하는 자리

`scripts/rules/quest_track.gd`는 대화의 `on_enter`가 한 덩이일 때와 `on_spot`만 자리로 친다. `on_enter`가 목록인 대화, `on_flags`·`on_long_rest`·캠프 대화, 컷신, 버티기 전투, 물러남이 켜는 깃발은 목적지가 되지 않는다.

- 위치: `scripts/rules/quest_track.gd:120`
- 근거: 해당 대화: `isern_letter`, `torvan_rine`(목록형 on_enter) 등.
- 영향: 그 단계를 따라가면 지도에 표시가 뜨지 않는다.
- 확인 방법: 정적 분석
- 관련: [isern_letter](../04_Dialogue_Database/isern_letter.md), [torvan_rine](../04_Dialogue_Database/torvan_rine.md)

### B-09 켜지지만 아무도 읽지 않는 깃발

이야기 결과를 적는 깃발 가운데 뒤 콘텐츠가 읽지 않는 것이 있다. 예: `farm_cellar_known`, `den_wolves_spared`, `gw_grushak_home`, `mio_mother_keeps_bell`, `orel_sent_away`, `sw_madi_offer`, `lm_heist_gift`, `renna_told`.

- 위치: [10_World_State_and_Flags](../10_World_State_and_Flags/README.md)
- 근거: 전체 목록은 월드 상태 문서에 있다. 기록용 깃발(본 컷신, 구역 정리, 지켜진 약속)도 섞여 있다.
- 영향: 플레이어가 고른 일이 뒤에서 언급되지 않는다. 오류는 아니다.
- 확인 방법: 정적 분석
- 관련: [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared), [`gw_grushak_home`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_home)

### B-10 (고침) 페넬을 호박 평원에서 죽여도 기록되지 않음

**고침(2026-12-26):** 호박 평원의 페넬에 `story_id: fenel`을 달았다.

고치기 전의 기록:

호박 평원의 수금 수사 페넬에는 `story_id`가 없다. 칼레단과 빛 없는 옥의 페넬에는 있다.

- 위치: `data/maps/amber_fields.json:1168`
- 근거: `dead_`/`spared_` 깃발은 `story_id`가 있는 인물만 켠다(`scripts/rules/battle_results.gd:30`).
- 영향: 호박 평원에서 페넬을 죽여도 다른 조건이 맞으면 빛 없는 옥과 칼레단에 살아서 나온다.
- 확인 방법: 정적 분석
- 관련: [수금 수사 페넬](../03_NPC_Database/fenel.md), [호박 평원](../02_World_and_Maps/amber_fields.md)

## C. 분기 설계상 문제

### C-01 토르방과 리네: 앞 말머리에 가려진 선택지

`torvan_rine/greet` 1번 선택지는 `seventh_anchor_cut`이 켜져 있어야 보이는데, 그 깃발이 켜져 있으면 말머리가 `greet_cut`으로 갈린다.

- 위치: `data/dialogues/torvan_rine.json:1`
- 근거: 같은 뜻의 길이 `greet_cut`에 따로 있어 내용은 잃지 않는다.
- 영향: 플레이에는 영향이 없다. 남은 데이터다.
- 확인 방법: 정적 분석
- 관련: [torvan_rine](../04_Dialogue_Database/torvan_rine.md)

### C-02 마지막 갈래 가운데 「혼자 간다」의 첫 판정이 사실상 실패뿐

`calledan_factions/alone` 1번 선택지는 엔진에서 주사위 20을 내도 실패했다.

- 위치: `data/dialogues/calledan_factions.json:192`
- 근거: 시험 파티(레벨 6 기본 네 명)로 20과 1을 모두 굴린 결과다. 3막 권장 레벨의 숙련·장비라면 넘을 수도 있다.
- 영향: 다른 갈래가 있어 진행은 막히지 않는다. 의도한 난도인지 확인이 필요하다.
- 확인 방법: 엔진 실행(레벨 6 파티)
- 관련: [calledan_factions](../04_Dialogue_Database/calledan_factions.md)

### C-03 등을 켜 둔 집: 오드릭 바르탄이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/quests.json:559`
- 근거: 완료 단계: returned
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md), [오드릭 바르탄](../03_NPC_Database/odric.md)

### C-04 왼짝 장화: 맨발의 농부이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/quests.json:561`
- 근거: 완료 단계: buried, done
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [왼짝 장화](../05_Quest_Database/sq_left_boot.md), [맨발의 농부](../03_NPC_Database/ashbrook_vale__felik.md)

### C-05 받지 못한 품삯: 느린 일꾼이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/quests.json:563`
- 근거: 완료 단계: done
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [받지 못한 품삯](../05_Quest_Database/sq_wages.md), [느린 일꾼](../03_NPC_Database/lent_market__duncan.md)

### C-06 마지막 손님: 눈먼 셀마이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/quests.json:564`
- 근거: 완료 단계: done
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [마지막 손님](../05_Quest_Database/sq_last_cup.md), [눈먼 셀마](../03_NPC_Database/calledan__lc_selma.md)

### C-07 할머니의 간장독: 간장독 할머니, 간장독 할머니이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/quests.json:566`
- 근거: 완료 단계: done
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md), [간장독 할머니](../03_NPC_Database/vartan_march__denna.md), [간장독 할머니](../03_NPC_Database/amber_fields__denna_mill.md)

### C-08 고양이 회의: 그릇 장수 밀라이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/quests.json:568`
- 근거: 완료 단계: done
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [고양이 회의](../05_Quest_Database/sq_cat_council.md), [그릇 장수 밀라](../03_NPC_Database/lent_market__mila.md)

### C-09 별 줍는 사람: 별 줍는 노인이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/quests.json:569`
- 근거: 완료 단계: done
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [별 줍는 사람](../05_Quest_Database/sq_star_picker.md), [별 줍는 노인](../03_NPC_Database/starwreck__osk.md)

### C-10 조용한 종: 종지기 그렌이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/quests.json:570`
- 근거: 완료 단계: done
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [조용한 종](../05_Quest_Database/sq_quiet_bells.md), [종지기 그렌](../03_NPC_Database/drowned_bells__gren.md)

### C-11 물 밑의 종: 뱃사공 핌이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/regions/drowned_bells_quests.json:5`
- 근거: 완료 단계: right, broken, sold
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [물 밑의 종](../05_Quest_Database/sq_bell_below.md), [뱃사공 핌](../03_NPC_Database/pim.md)

### C-12 왕이 이긴 싸움들: 기록관 에벤이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/regions/memory_arena_quests.json:5`
- 근거: 완료 단계: wrote, left
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md), [기록관 에벤](../03_NPC_Database/ma_eben.md)

### C-13 빈 이름표: 이름 없는 남자이(가) 먼저 죽으면 끝낼 길이 없음

이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.

- 위치: `data/content/regions/name_library_quests.json:6`
- 근거: 완료 단계: named, unnamed
- 영향: 그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).
- 확인 방법: 정적 분석
- 관련: [빈 이름표](../05_Quest_Database/sq_two_blanks.md), [이름 없는 남자](../03_NPC_Database/nl_cornel.md)

## D. 구현 여부 확인 필요

### D-01 닻을 남긴 뒤에도 다시 끊을 수 있음

일곱째 닻을 두기로(`seventh_anchor_kept`) 한 뒤 다시 말을 걸면 끊을(`seventh_anchor_cut`) 수 있다. 두 깃발이 함께 켜진다.

- 위치: `data/dialogues/seventh_anchor.json:1`
- 근거: 배타 결과 자동 검사에서 나온 유일한 묶음이다. 반대 방향(끊은 뒤 두기)은 막혀 있다.
- 영향: 마음을 바꾸게 한 설계로 보이지만, `kept`를 읽는 뒤 콘텐츠가 끊은 뒤에도 남는다.
- 확인 방법: 정적 분석
- 관련: [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md), [`seventh_anchor_kept`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_kept), [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut)

### D-02 이세른의 영어 성이 두 가지

맵 배치에는 Mollas, 대화에는 Molas로 적힌 곳이 있다.

- 위치: `data/maps/ember_road.json:584`, `data/dialogues/recruit_isern.json`
- 근거: 한국어 이름은 모두 몰라스다.
- 영향: 영어 화면에서 이름표가 달라 보인다.
- 확인 방법: 글 비교
- 관련: [이세른 몰라스](../03_NPC_Database/isern.md)

### D-03 배치되지 않은 몬스터 28종

용·거인·악마 등은 데이터와 전투 시험에는 있지만 본편 맵·증원·소환 어디에도 없다.

- 위치: `data/monsters`
- 근거: 목록: 키메라, 광신도, 놀 전사, 뿔 악마, 코볼트 전사, 구덩이 악마, 허수아비, 트롤, 젊은 녹룡, 젊은 적룡, 젊은 백룡
- 영향: 앞으로 쓸 재고인지 버린 것인지 데이터로는 알 수 없다.
- 확인 방법: 정적 분석

### D-04 얻는 곳이 없는 아이템 199개

아이템 데이터에는 있지만 상점·전리품·상자·대화·제작·주문 어디서도 나오지 않는다.

- 위치: `data/content/items.json`
- 근거: 갈래별: 주문 두루마리 114, 음식(야영 보급) 51, 도구·잡화 9, martial_melee 8, heavy 4, 물약 3, 연금술 재료 3, medium 3, 이야기 물건 1, simple_melee 1, simple_ranged 1, light 1
- 영향: 음식과 두루마리가 대부분이다. 디버그 창으로는 넣을 수 있다. 재고로 둔 것인지 확인이 필요하다.
- 확인 방법: 정적 분석 + 엔진에서 굴린 전리품

### D-05 아무 맵에서도 갈 수 없는 맵 6개

`sandbox`, `test_arena`, `terrain_presets_demo`는 이름으로 보아 개발용이다. `forest_ford`, `hill_path`, `sunken_ruin`은 전투 구역과 적까지 있지만 이어진 길이 없다.

- 위치: `data/maps/forest_ford.json`, `data/maps/hill_path.json`, `data/maps/sunken_ruin.json`
- 근거: 모든 맵 이동과 대화의 travel 효과를 확인했다.
- 영향: 본편에서는 볼 수 없다.
- 확인 방법: 정적 분석
- 관련: [숲 여울](../02_World_and_Maps/forest_ford.md), [바위 언덕길](../02_World_and_Maps/hill_path.md), [가라앉은 성소 협곡](../02_World_and_Maps/sunken_ruin.md)

### D-06 게임에서 빠진 주문 119개

주문 데이터에 `excluded_v1`, `excluded_not_bg3`, `candidate_exclusion`으로 표시되어 배우거나 쓸 수 없다.

- 위치: `data/content/spells.json`, `scripts/rules/spellcasting.gd:452`
- 근거: 일부러 뺀 표시다. 이 주문의 두루마리가 아이템으로 남아 있을 수 있다.
- 영향: 플레이에는 나오지 않는다.
- 확인 방법: 정적 분석

### D-07 쓰이지 않는 대화 효과 `leave_camp`

대화 스키마에는 있지만 처리하는 코드도, 쓰는 대화도 없다.

- 위치: `data/schema/dialogue.schema.json:364`
- 근거: 코드와 대화 전체 검색.
- 영향: 영향 없음.
- 확인 방법: 정적 분석

## E. 의도된 설계일 가능성

### E-01 보통 난이도와 다른 조우 구성

증원과 정예는 난이도에 따라 달라진다. 이야기 난이도에서는 증원이 없다.

- 위치: `data/rules/difficulty.json`, `scripts/rules/encounters.gd`
- 근거: 난이도 데이터의 `waves`, `roles` 값.
- 영향: 낮은 난이도에서 증원이 안 보여도 오류가 아니다.
- 확인 방법: 정적 분석

### E-02 판정에 실패하면 그 선택지가 사라짐

실패한 판정 선택지는 다시 고를 수 없다. 고를 것이 하나도 남지 않을 때만 되살아난다.

- 위치: `scripts/rules/dialogue.gd`
- 근거: 엔진 코드.
- 영향: 선택지가 줄어든 것은 설계다.
- 확인 방법: 엔진 코드

### E-03 전리품이 새로 시작해도 같음

적의 소지품은 맵과 배치 이름으로 정한 씨앗으로 굴린다.

- 위치: `scripts/rules/loot.gd`
- 근거: `13_Raw_Data/engine/loot_rolled.json`이 모든 플레이에서 같은 결과다.
- 영향: 몇 번을 새로 해도 같은 적은 같은 물건을 지닌다.
- 확인 방법: 엔진 실행

### E-04 방금 물은 말은 그 자리에서 숨음(감방의 티스·오딜, 세 머리)

`tc_tis`·`tc_odile`·`tc_revolt`·`gs_chimera`의 답 노드마다 같은 물음 목록이 붙어 있고, 물은 말은 깃발로 숨긴다. 그래서 답을 들은 바로 그 노드에서는 그 물음이 절대 보이지 않는다.

- 위치: `data/dialogues/tc_tis.json:1`
- 근거: 자동 검사 「도달할 수 없는 노드와 선택지」의 `tc_tis` 7개가 모두 이것이다.
- 영향: 플레이에는 영향이 없다. 물음 목록을 되풀이해 적은 결과다.
- 확인 방법: 정적 분석
- 관련: [tc_tis](../04_Dialogue_Database/tc_tis.md)

### E-05 에필로그 두 장면의 id가 같음

「탑을 떠났다」 결말에서 세상 장면과 마지막 장면의 id가 둘 다 `walked`다. 글은 서로 다르다.

- 위치: `data/content/epilogue.json:8`, `data/content/epilogue.json:147`
- 근거: 통주행 x_walk에서 두 장면이 모두 나왔다.
- 영향: 게임에서는 문제가 없다. 기록에서 같은 장면이 두 번 나온 것처럼 보일 뿐이다.
- 확인 방법: 통주행

### E-06 이야기 도중 닫히는 콘텐츠

종(`bell_5` 등)과 3막 시작이 호박 평원의 인물과 바르탄 영지를 바꾼다. 바르탄은 종 5 뒤 「먹힌 뒤」 맵으로만 갈 수 있다.

- 위치: `data/content/bells.json`
- 근거: 맵 문서의 등장 조건 표.
- 영향: 늦게 돌아오면 사람이 없다. 설계된 시간 흐름이다.
- 확인 방법: 정적 분석 + 시뮬레이션
- 관련: [`bell_5`](../10_World_State_and_Flags/flags_abc.md#bell_5)
