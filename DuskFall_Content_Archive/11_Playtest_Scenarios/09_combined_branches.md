# 여러 분기가 겹칠 때

시험 124개.

## MX-001 대화 ashcloak_hunt/greet 선택지 1: ashcloak_fled + 꺼짐 mark_spread_2

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-001 |
| 목적 | 대화 ashcloak_hunt/greet 선택지 1: ashcloak_fled + 꺼짐 mark_spread_2 |
| 시작 조건 | 호박 평원. 켤 깃발: `ashcloak_fled` · 끌 깃발: `mark_spread_2` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_fled --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_fled`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/withdraw` 「활 내려. 다섯으로는 우리 못 막아.」 / 언덕길의 사이라 벨(`sayra`)(`sayra` 물러남(HP 50%))<br>`mark_spread_2`을(를) 켜는 곳: 베스페론 대화 `dream_garden_3/accept` 「(손을 잡는다)」 |
| 대화 선택지 | 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「(손등을 들어 보인다)」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `ashcloak_fled` 그리고 꺼짐(`mark_spread_2`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/ashcloak_hunt.json:27` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) |

## MX-002 대화 ashcloak_hunt/greet 선택지 2: ashcloak_fled + mark_spread_2

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-002 |
| 목적 | 대화 ashcloak_hunt/greet 선택지 2: ashcloak_fled + mark_spread_2 |
| 시작 조건 | 호박 평원. 켤 깃발: `ashcloak_fled`, `mark_spread_2` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_fled,mark_spread_2 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_fled`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/withdraw` 「활 내려. 다섯으로는 우리 못 막아.」 / 언덕길의 사이라 벨(`sayra`)(`sayra` 물러남(HP 50%))<br>`mark_spread_2`을(를) 켜는 곳: 베스페론 대화 `dream_garden_3/accept` 「(손을 잡는다)」 |
| 대화 선택지 | 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「(소매를 내려 손등을 가린다)」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `ashcloak_fled` 그리고 `mark_spread_2` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/ashcloak_hunt.json:38` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) |

## MX-003 대화 ashcloak_hunt: ashcloak_fled + ashcloak_slain

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-003 |
| 목적 | 대화 ashcloak_hunt: ashcloak_fled + ashcloak_slain |
| 시작 조건 | 호박 평원. 켤 깃발: `ashcloak_fled` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_fled --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_fled`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/withdraw` 「활 내려. 다섯으로는 우리 못 막아.」 / 언덕길의 사이라 벨(`sayra`)(`sayra` 물러남(HP 50%))<br>`ashcloak_slain`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/fight` 「활 내려. 다섯으로는 우리 못 막아.」 전투 뒤 |
| 대화 선택지 | 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `ashcloak_hunt`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`ashcloak_fled` 또는 `ashcloak_slain`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/ashcloak_hunt.json:9` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) |

## MX-004 대화 border_threshold: 꺼짐 act2_started + act1_refugees_saved + act1_refugees_given + act1_odric_blackmailed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-004 |
| 목적 | 대화 border_threshold: 꺼짐 act2_started + act1_refugees_saved + act1_refugees_given + act1_odric_blackmailed |
| 시작 조건 | 바르탄 영지. 켤 깃발: `act1_refugees_saved` · 끌 깃발: `act2_started` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=act1_refugees_saved --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act2_started`을(를) 켜는 곳: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`act1_refugees_given`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/given` 「좋아요. 이백에 하죠.」<br>`act1_odric_blackmailed`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 |
| 대화 선택지 | 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `border_threshold`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`act2_started`) 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/border_threshold.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [border_threshold](../04_Dialogue_Database/border_threshold.md) |

## MX-005 대화 bruna_bell: act3_vesperon_fell + act3_vesperon_yielded + act3_sided_with_vesperon + act3_claimed_seat

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-005 |
| 목적 | 대화 bruna_bell: act3_vesperon_fell + act3_vesperon_yielded + act3_sided_with_vesperon + act3_claimed_seat |
| 시작 조건 | 해시계탑. 켤 깃발: `act3_vesperon_fell` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --flags=act3_vesperon_fell --debug=1` |
| 필요한 캐릭터·아이템 | 브루나 오스케 동행 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act3_vesperon_fell`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/fight` 「더 들을 말 없어. (칼을 뽑는다)」 전투 뒤 / 베스페론 대화 `vesperon_last/shaken` 「(왜 끝나야 하는지, 그 답만 닿았다. 칼을 뽑는다)」 전투 뒤<br>`act3_vesperon_yielded`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/yield` 「(그의 손이 내려오기를 기다린다)」<br>`act3_sided_with_vesperon`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/sided` 「당신을 도울게요. 같이 멈춰요, 영영.」<br>`act3_claimed_seat`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/claim` 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」 |
| 대화 선택지 | 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `bruna_bell`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) 그리고 [동행: bruna] |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/bruna_bell.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [bruna_bell](../04_Dialogue_Database/bruna_bell.md) |

## MX-006 대화 calledan_factions/greet 선택지 1: ashcloak_allied + 꺼짐 dead_marok + 꺼짐 seventh_anchor_cut

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-006 |
| 목적 | 대화 calledan_factions/greet 선택지 1: ashcloak_allied + 꺼짐 dead_marok + 꺼짐 seventh_anchor_cut |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `ashcloak_allied` · 끌 깃발: `dead_marok`, `seventh_anchor_cut` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=ashcloak_allied --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_allied`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/truce` 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 / 재망토 단장 마로크 대화 `marok_camp/allied` 「언덕길에선 서로 물러섰잖아요. 이번엔 같은 쪽에 서요.」<br>`dead_marok`을(를) 켜는 곳: 호박 평원의 재망토 단장 마로크(`marok`)(`marok` 죽음) / 왕도 칼레단의 재망토 단장 마로크(`marok_square`)(`marok_square` 죽음)<br>`seventh_anchor_cut`을(를) 켜는 곳: 카스 엘스 대화 `seventh_anchor/cut` 「끊을게요. 전할 말 있어요?」 / 일곱째 관문의 카스 엘스(`kas`)(`kas` 죽음(death_flags)) |
| 대화 선택지 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「(마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요?」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`seventh_anchor_cut`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/calledan_factions.json:24` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md) |

## MX-007 대화 calledan_factions/greet 선택지 2: ashcloak_allied + 꺼짐 dead_marok + seventh_anchor_cut

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-007 |
| 목적 | 대화 calledan_factions/greet 선택지 2: ashcloak_allied + 꺼짐 dead_marok + seventh_anchor_cut |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `ashcloak_allied`, `seventh_anchor_cut` · 끌 깃발: `dead_marok` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=ashcloak_allied,seventh_anchor_cut --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_allied`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/truce` 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 / 재망토 단장 마로크 대화 `marok_camp/allied` 「언덕길에선 서로 물러섰잖아요. 이번엔 같은 쪽에 서요.」<br>`dead_marok`을(를) 켜는 곳: 호박 평원의 재망토 단장 마로크(`marok`)(`marok` 죽음) / 왕도 칼레단의 재망토 단장 마로크(`marok_square`)(`marok_square` 죽음)<br>`seventh_anchor_cut`을(를) 켜는 곳: 카스 엘스 대화 `seventh_anchor/cut` 「끊을게요. 전할 말 있어요?」 / 일곱째 관문의 카스 엘스(`kas`)(`kas` 죽음(death_flags)) |
| 대화 선택지 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「(마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 `seventh_anchor_cut` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/calledan_factions.json:36` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md) |

## MX-008 대화 calledan_factions/greet 선택지 3: ashcloak_allied + dead_marok

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-008 |
| 목적 | 대화 calledan_factions/greet 선택지 3: ashcloak_allied + dead_marok |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `ashcloak_allied`, `dead_marok` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=ashcloak_allied,dead_marok --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_allied`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/truce` 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 / 재망토 단장 마로크 대화 `marok_camp/allied` 「언덕길에선 서로 물러섰잖아요. 이번엔 같은 쪽에 서요.」<br>`dead_marok`을(를) 켜는 곳: 호박 평원의 재망토 단장 마로크(`marok`)(`marok` 죽음) / 왕도 칼레단의 재망토 단장 마로크(`marok_square`)(`marok_square` 죽음) |
| 대화 선택지 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3 |
| 예상 결과 | 조건이 다 맞으면 말 「(재망토 부관들에게) 단장이 한 약속은 아직 살아 있어요?」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `ashcloak_allied` 그리고 `dead_marok` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/calledan_factions.json:48` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md) |

## MX-009 대화 calledan_factions/greet 선택지 4: house_protected + 꺼짐 dead_serei

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-009 |
| 목적 | 대화 calledan_factions/greet 선택지 4: house_protected + 꺼짐 dead_serei |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `house_protected` · 끌 깃발: `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=house_protected --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`house_protected`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/protected` 「그대로 두세요. 대신 왕께 가는 길을 열어 주세요.」<br>`dead_serei`을(를) 켜는 곳: 왕도 칼레단의 원장 세레이 담(`serei_square`)(`serei_square` 죽음) / 왕도 칼레단의 원장 세레이 담(`block_serei`)(`block_serei` 죽음) |
| 대화 선택지 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4 |
| 예상 결과 | 조건이 다 맞으면 말 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `house_protected` 그리고 꺼짐(`dead_serei`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/calledan_factions.json:59` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md) |

## MX-010 대화 calledan_factions/greet 선택지 5: house_protected + dead_serei + 꺼짐 dead_orel

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-010 |
| 목적 | 대화 calledan_factions/greet 선택지 5: house_protected + dead_serei + 꺼짐 dead_orel |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `house_protected`, `dead_serei` · 끌 깃발: `dead_orel` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=house_protected,dead_serei --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`house_protected`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/protected` 「그대로 두세요. 대신 왕께 가는 길을 열어 주세요.」<br>`dead_serei`을(를) 켜는 곳: 왕도 칼레단의 원장 세레이 담(`serei_square`)(`serei_square` 죽음) / 왕도 칼레단의 원장 세레이 담(`block_serei`)(`block_serei` 죽음)<br>`dead_orel`을(를) 켜는 곳: 호박 평원의 오렐 수사(`orel`)(`orel` 죽음) / 왕도 칼레단의 오렐 수사(`inn_orel`)(`inn_orel` 죽음) |
| 대화 선택지 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 |
| 예상 결과 | 조건이 다 맞으면 말 「(오렐 수사에게) 원장님 열쇠, 당신이 갖고 있죠. 문을 열…」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `house_protected` 그리고 `dead_serei` 그리고 꺼짐(`dead_orel`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/calledan_factions.json:70` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md) |

## MX-011 대화 calledan_factions/greet 선택지 7: isern_memory_restored + 꺼짐 dead_osrel

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-011 |
| 목적 | 대화 calledan_factions/greet 선택지 7: isern_memory_restored + 꺼짐 dead_osrel |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `isern_memory_restored` · 끌 깃발: `dead_osrel` |
| 빠른 시작 | `godot --path . -- --load=talk_16_calledan --flags=isern_memory_restored --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스 동행 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`isern_memory_restored`을(를) 켜는 곳: 이세른 몰라스 대화 `isern_letter/chose` 「당신이 당신한테 쓴 편지예요. 당신이 정해요.」 / 이세른 몰라스 대화 `isern_letter/restored` 「봉인을 깨요. 알아야 고칠 수 있어요.」<br>`dead_osrel`을(를) 켜는 곳: 왕도 칼레단의 부원장 오스렐(`osrel_square`)(`osrel_square` 죽음) / 옛 천문관의 부원장 오스렐(`osrel`)(`osrel` 죽음) |
| 대화 선택지 | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7 |
| 예상 결과 | 조건이 다 맞으면 말 「이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게…」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: [동행: isern] 그리고 `isern_memory_restored` 그리고 꺼짐(`dead_osrel`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/calledan_factions.json:92` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md) |

## MX-012 대화 camp_bruna_act2: act2_started + 꺼짐 act3_started

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-012 |
| 목적 | 대화 camp_bruna_act2: act2_started + 꺼짐 act3_started |
| 시작 조건 | 캠프. 켤 깃발: `act2_started` · 끌 깃발: `act3_started` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act2_started`을(를) 켜는 곳: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>`act3_started`을(를) 켜는 곳: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 대화 선택지 | 대화 [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `camp_bruna_act2`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act2_started` 그리고 꺼짐(`act3_started`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/camp_bruna_act2.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) |

## MX-013 대화 camp_iren_act2: act2_started + 꺼짐 act3_started

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-013 |
| 목적 | 대화 camp_iren_act2: act2_started + 꺼짐 act3_started |
| 시작 조건 | 캠프. 켤 깃발: `act2_started` · 끌 깃발: `act3_started` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act2_started`을(를) 켜는 곳: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>`act3_started`을(를) 켜는 곳: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 대화 선택지 | 대화 [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `camp_iren_act2`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act2_started` 그리고 꺼짐(`act3_started`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/camp_iren_act2.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) |

## MX-014 대화 camp_isern_act2: act2_started + 꺼짐 act3_started

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-014 |
| 목적 | 대화 camp_isern_act2: act2_started + 꺼짐 act3_started |
| 시작 조건 | 캠프. 켤 깃발: `act2_started` · 끌 깃발: `act3_started` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act2_started`을(를) 켜는 곳: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>`act3_started`을(를) 켜는 곳: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 대화 선택지 | 대화 [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `camp_isern_act2`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act2_started` 그리고 꺼짐(`act3_started`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/camp_isern_act2.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) |

## MX-015 대화 camp_last_night: dream4_seen + act3_alone + act3_with_ashcloak + act3_with_house + 꺼짐 last_night_seen

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-015 |
| 목적 | 대화 camp_last_night: dream4_seen + act3_alone + act3_with_ashcloak + act3_with_house + 꺼짐 last_night_seen |
| 시작 조건 | 캠프. 켤 깃발: `dream4_seen`, `act3_alone` · 끌 깃발: `last_night_seen` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=dream4_seen,act3_alone --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`dream4_seen`을(를) 켜는 곳: 베스페론 대화 `dream_garden_4/gift` 「이번엔 무슨 선물인데요?」<br>`act3_alone`을(를) 켜는 곳: 대화 `calledan_factions/osrel` 「이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게…」 / 대화 `calledan_factions/alone` 「어느 쪽 편도 안 들어요. 다들 비켜요.」<br>`act3_with_ashcloak`을(를) 켜는 곳: 대화 `calledan_factions/ashcloak` 「(마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요?」 / 대화 `calledan_factions/ashcloak_cut` 「(마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요.」<br>`act3_with_house`을(를) 켜는 곳: 대화 `calledan_factions/house` 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」 / 대화 `calledan_factions/house_seized` 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」<br>`last_night_seen`을(를) 켜는 곳: 대화 `camp_last_night/sleep` 「(불을 끄고 눕는다)」 |
| 대화 선택지 | 대화 [camp_last_night](../04_Dialogue_Database/camp_last_night.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `camp_last_night`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `dream4_seen` 그리고 (`act3_alone` 또는 `act3_with_ashcloak` 또는 `act3_with_house`) 그리고 꺼짐(`last_night_seen`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/camp_last_night.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [camp_last_night](../04_Dialogue_Database/camp_last_night.md) |

## MX-016 대화 camp_leonic_act2: act2_started + 꺼짐 act3_started

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-016 |
| 목적 | 대화 camp_leonic_act2: act2_started + 꺼짐 act3_started |
| 시작 조건 | 캠프. 켤 깃발: `act2_started` · 끌 깃발: `act3_started` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act2_started`을(를) 켜는 곳: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>`act3_started`을(를) 켜는 곳: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 대화 선택지 | 대화 [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `camp_leonic_act2`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act2_started` 그리고 꺼짐(`act3_started`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/camp_leonic_act2.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) |

## MX-017 대화 camp_orso_act2: act2_started + 꺼짐 act3_started

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-017 |
| 목적 | 대화 camp_orso_act2: act2_started + 꺼짐 act3_started |
| 시작 조건 | 캠프. 켤 깃발: `act2_started` · 끌 깃발: `act3_started` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act2_started`을(를) 켜는 곳: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>`act3_started`을(를) 켜는 곳: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 대화 선택지 | 대화 [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `camp_orso_act2`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act2_started` 그리고 꺼짐(`act3_started`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/camp_orso_act2.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) |

## MX-018 대화 camp_sayra_act2: act2_started + 꺼짐 act3_started

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-018 |
| 목적 | 대화 camp_sayra_act2: act2_started + 꺼짐 act3_started |
| 시작 조건 | 캠프. 켤 깃발: `act2_started` · 끌 깃발: `act3_started` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act2_started`을(를) 켜는 곳: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>`act3_started`을(를) 켜는 곳: 대화 `calledan_threshold/cross` 「넘는다. 저녁 들판에는 다시 못 온다.」 |
| 대화 선택지 | 대화 [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `camp_sayra_act2`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act2_started` 그리고 꺼짐(`act3_started`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/camp_sayra_act2.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) |

## MX-019 대화 camp_torvan_act2/greet 선택지 2: torvan_daughter_left + 꺼짐 torvan_daughter_woken

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-019 |
| 목적 | 대화 camp_torvan_act2/greet 선택지 2: torvan_daughter_left + 꺼짐 torvan_daughter_woken |
| 시작 조건 | 캠프. 켤 깃발: `torvan_daughter_left` · 끌 깃발: `torvan_daughter_woken` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started,torvan_daughter_left --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`torvan_daughter_left`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/left` 「지금은 두고, 해가 질 때까지 기다려요.」<br>`torvan_daughter_woken`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/woken` 「(뒤따라 뛴다)」 / 토르방 하르크 대화 `torvan_rine_alone/woken` 「(숨을 죽인다)」 |
| 대화 선택지 | 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「리네는 아직도 손을 뻗고 있겠죠.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/camp_torvan_act2.json:37` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [camp_torvan_act2](../04_Dialogue_Database/camp_torvan_act2.md) |

## MX-020 대화 camp_torvan_act2/greet 선택지 4: house_seized + torvan_daughter_woken

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-020 |
| 목적 | 대화 camp_torvan_act2/greet 선택지 4: house_seized + torvan_daughter_woken |
| 시작 조건 | 캠프. 켤 깃발: `house_seized`, `torvan_daughter_woken` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started,house_seized,torvan_daughter_woken --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`house_seized`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/seized` 「이제 이 집은 우리 거야. 수사들부터 물려.」 / 원장 세레이 담 대화 `abbess_serei/seize_fight` 「이제 이 집은 우리 거야. 수사들부터 물려.」 전투 뒤<br>`torvan_daughter_woken`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/woken` 「(뒤따라 뛴다)」 / 토르방 하르크 대화 `torvan_rine_alone/woken` 「(숨을 죽인다)」 |
| 대화 선택지 | 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 4 |
| 예상 결과 | 조건이 다 맞으면 말 「짐을 쌌네요. 저녁의 집 때문이에요?」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `house_seized` 그리고 `torvan_daughter_woken` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/camp_torvan_act2.json:58` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [camp_torvan_act2](../04_Dialogue_Database/camp_torvan_act2.md) |

## MX-021 대화 db_hagen/greet 선택지 2: db_letter + 꺼짐 db_oda_confessed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-021 |
| 목적 | 대화 db_hagen/greet 선택지 2: db_letter + 꺼짐 db_oda_confessed |
| 시작 조건 | 종골. 켤 깃발: `db_letter` · 끌 깃발: `db_oda_confessed` |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --flags=db_letter --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`db_letter`을(를) 켜는 곳: 종골 살펴보기 책상 위의 편지 `hagen_letter`(살펴보기 성공) / 종골 살펴보기 책상 위의 편지 `hagen_letter`(살펴보기 실패)<br>`db_oda_confessed`을(를) 켜는 곳: 촌장 오다 벨름 대화 `db_oda/confess/0` 「하겐한테도 전할게요.」 |
| 대화 선택지 | 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「(편지를 읽어 준다) 답장이 왔어요. '미안해요.'」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `db_letter` 그리고 꺼짐(`db_oda_confessed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/db_hagen.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [db_hagen](../04_Dialogue_Database/db_hagen.md) |

## MX-022 대화 dream_garden_3: act2_started + 꺼짐 dream3_seen + house_truth_seen + knows_seven_anchors + has_dawn_shard + vesperon_met

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-022 |
| 목적 | 대화 dream_garden_3: act2_started + 꺼짐 dream3_seen + house_truth_seen + knows_seven_anchors + has_dawn_shard + vesperon_met |
| 시작 조건 | 캠프. 켤 깃발: `act2_started`, `house_truth_seen` · 끌 깃발: `dream3_seen` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act2_started,house_truth_seen --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act2_started`을(를) 켜는 곳: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>`dream3_seen`을(를) 켜는 곳: 베스페론 대화 `dream_garden_3/greet`<br>`house_truth_seen`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/called` 「왕께서 부르신다고요?」 / 원장 세레이 담 대화 `abbess_serei/shelter`<br>`knows_seven_anchors`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/anchors` 「닻이 뭐예요?」 / 재망토 단장 마로크 대화 `marok_camp/son` 「일곱째 관문에도 닻이 있어요?」<br>`has_dawn_shard`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/truce` 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 / 호박 평원 살펴보기 유리 흙 `fallen_sunshard`(살펴보기 성공)<br>`vesperon_met`을(를) 켜는 곳: 베스페론 대화 `garden_vesperon/greet` |
| 대화 선택지 | 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `dream_garden_3`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act2_started` 그리고 꺼짐(`dream3_seen`) 그리고 (`house_truth_seen` 또는 `knows_seven_anchors` 또는 `has_dawn_shard` 또는 `met_rowena` 또는 `vesperon_met`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/dream_garden_3.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) |

## MX-023 대화 eve_of_border: act1_refugees_saved + act1_refugees_given + act1_odric_blackmailed + 꺼짐 act1_seven_truth

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-023 |
| 목적 | 대화 eve_of_border: act1_refugees_saved + act1_refugees_given + act1_odric_blackmailed + 꺼짐 act1_seven_truth |
| 시작 조건 | 캠프. 켤 깃발: `act1_refugees_saved` · 끌 깃발: `act1_seven_truth` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act1_refugees_saved --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`act1_refugees_given`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/given` 「좋아요. 이백에 하죠.」<br>`act1_odric_blackmailed`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」<br>`act1_seven_truth`을(를) 켜는 곳: 대화 `eve_of_border/letter` 「(사이라의 전령이 두고 간 편지를 편다)」 / 대화 `eve_of_border/hymn` 「(이렌이 건넨 낡은 찬송집을 편다)」 |
| 대화 선택지 | 대화 [eve_of_border](../04_Dialogue_Database/eve_of_border.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `eve_of_border`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed`) 그리고 꺼짐(`act1_seven_truth`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/eve_of_border.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [eve_of_border](../04_Dialogue_Database/eve_of_border.md) |

## MX-024 대화 gw_grushak_well/greet 선택지 2: gw_know_kids + 꺼짐 gw_kids_moved

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-024 |
| 목적 | 대화 gw_grushak_well/greet 선택지 2: gw_know_kids + 꺼짐 gw_kids_moved |
| 시작 조건 | 회색귀 옛 굴. 켤 깃발: `gw_know_kids` · 끌 깃발: `gw_kids_moved` |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --flags=goblins_resettled,gw_grushak_guides,gw_know_kids --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`gw_know_kids`을(를) 켜는 곳: 회색귀 두목 그루샥 대화 `gw_grushak/home/0` 「그래서 온 거구나. 부르러.」 / 회색귀 두목 그루샥 대화 `gw_grushak/way/0` 「앞장서 줘.」<br>`gw_kids_moved`을(를) 켜는 곳: 회색귀 두목 그루샥 대화 `gw_grushak_well/moved/0` 「(장갑을 받는다)」 / 잠든 채 걷는 핍 대화 `gw_pib/carry/0` 「(우물방에 줄을 세워 눕힌다)」 |
| 대화 선택지 | 대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「새끼들을 옮길 수 있을까?」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/gw_grushak_well.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) |

## MX-025 대화 gw_grushak_well: gw_kids_moved + gw_mother_burned + gw_mother_asleep + gw_mother_spared

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-025 |
| 목적 | 대화 gw_grushak_well: gw_kids_moved + gw_mother_burned + gw_mother_asleep + gw_mother_spared |
| 시작 조건 | 회색귀 옛 굴. 켤 깃발: `gw_kids_moved`, `gw_mother_burned` |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --flags=goblins_resettled,gw_grushak_guides,gw_kids_moved,gw_mother_burned --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`gw_kids_moved`을(를) 켜는 곳: 회색귀 두목 그루샥 대화 `gw_grushak_well/moved/0` 「(장갑을 받는다)」 / 잠든 채 걷는 핍 대화 `gw_pib/carry/0` 「(우물방에 줄을 세워 눕힌다)」<br>`gw_mother_burned`을(를) 켜는 곳: 회색귀 옛 굴의 어미버섯(`mother_cap`)(`mother_cap` 죽음(death_flags))<br>`gw_mother_asleep`을(를) 켜는 곳: 어미버섯 대화 `gw_mother/sleep/0` 「(심지를 거둔다)」<br>`gw_mother_spared`을(를) 켜는 곳: 어미버섯 대화 `gw_mother/spare/0` 「(갓을 집어 든다)」 |
| 대화 선택지 | 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) |
| 예상 결과 | 조건이 다 맞으면 대화가 `done` 노드에서 시작한다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `gw_kids_moved` 그리고 (`gw_mother_burned` 또는 `gw_mother_asleep` 또는 `gw_mother_spared`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/gw_grushak_well.json` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) |

## MX-026 대화 iren_hospice: iren_recruited + iren_withdrew

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-026 |
| 목적 | 대화 iren_hospice: iren_recruited + iren_withdrew |
| 시작 조건 | 저녁의 집 본원. 켤 깃발: `iren_recruited` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=iren_recruited --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`iren_recruited`을(를) 켜는 곳: 이렌 콜 대화 `recruit_iren_camp/join` 「그래요. 같이 가요.」<br>`iren_withdrew`을(를) 켜는 곳: 이렌 콜 대화 `iren_shelter_guard/stood_aside` 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 / 이렌 콜 대화 `iren_tithe/withdrew` 「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은 물어봤죠?」 |
| 대화 선택지 | 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `iren_hospice`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`iren_recruited` 또는 `iren_withdrew`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/iren_hospice.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [iren_hospice](../04_Dialogue_Database/iren_hospice.md) |

## MX-027 대화 iren_last: act3_vesperon_fell + act3_vesperon_yielded + act3_sided_with_vesperon + act3_claimed_seat

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-027 |
| 목적 | 대화 iren_last: act3_vesperon_fell + act3_vesperon_yielded + act3_sided_with_vesperon + act3_claimed_seat |
| 시작 조건 | 해시계탑. 켤 깃발: `act3_vesperon_fell` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --flags=act3_vesperon_fell --debug=1` |
| 필요한 캐릭터·아이템 | 이렌 콜 동행 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act3_vesperon_fell`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/fight` 「더 들을 말 없어. (칼을 뽑는다)」 전투 뒤 / 베스페론 대화 `vesperon_last/shaken` 「(왜 끝나야 하는지, 그 답만 닿았다. 칼을 뽑는다)」 전투 뒤<br>`act3_vesperon_yielded`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/yield` 「(그의 손이 내려오기를 기다린다)」<br>`act3_sided_with_vesperon`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/sided` 「당신을 도울게요. 같이 멈춰요, 영영.」<br>`act3_claimed_seat`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/claim` 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」 |
| 대화 선택지 | 대화 [iren_last](../04_Dialogue_Database/iren_last.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `iren_last`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) 그리고 [동행: iren] |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/iren_last.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [iren_last](../04_Dialogue_Database/iren_last.md) |

## MX-028 대화 last_bell/greet 선택지 3: act3_claimed_seat + mark_spread_3

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-028 |
| 목적 | 대화 last_bell/greet 선택지 3: act3_claimed_seat + mark_spread_3 |
| 시작 조건 | 해시계탑. 켤 깃발: `act3_claimed_seat`, `mark_spread_3` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=act3_vesperon_fell,act3_claimed_seat,mark_spread_3 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act3_claimed_seat`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/claim` 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」<br>`mark_spread_3`을(를) 켜는 곳: 베스페론 대화 `dream_garden_4/accept` 「(손을 잡는다)」 |
| 대화 선택지 | 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 3 |
| 예상 결과 | 조건이 다 맞으면 말 「(해를 잡는다)」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act3_claimed_seat` 그리고 `mark_spread_3` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/last_bell.json:47` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md) |

## MX-029 대화 last_bell/greet 선택지 4: act3_claimed_seat + 꺼짐 mark_spread_3

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-029 |
| 목적 | 대화 last_bell/greet 선택지 4: act3_claimed_seat + 꺼짐 mark_spread_3 |
| 시작 조건 | 해시계탑. 켤 깃발: `act3_claimed_seat` · 끌 깃발: `mark_spread_3` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=act3_vesperon_fell,act3_claimed_seat --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act3_claimed_seat`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/claim` 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」<br>`mark_spread_3`을(를) 켜는 곳: 베스페론 대화 `dream_garden_4/accept` 「(손을 잡는다)」 |
| 대화 선택지 | 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 4 |
| 예상 결과 | 조건이 다 맞으면 말 「(손을 뻗는다. 닿지 않는다. 해가 지게 둔다)」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act3_claimed_seat` 그리고 꺼짐(`mark_spread_3`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/last_bell.json:58` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md) |

## MX-030 대화 last_bell/greet 선택지 6: bruna_mantle_taken + isern_reversed_calc

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-030 |
| 목적 | 대화 last_bell/greet 선택지 6: bruna_mantle_taken + isern_reversed_calc |
| 시작 조건 | 해시계탑. 켤 깃발: `bruna_mantle_taken`, `isern_reversed_calc` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=act3_vesperon_fell,bruna_mantle_taken,isern_reversed_calc --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`bruna_mantle_taken`을(를) 켜는 곳: 올루네 대화 `olune_last/mantle` 「마지막 빛을 받아요, 브루나. 누군가는 이어야 해요.」<br>`isern_reversed_calc`을(를) 켜는 곳: 마렌 대화 `isern_maren/reversed` 「계산을 뒤집어요, 이세른.」 |
| 대화 선택지 | 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 6 |
| 예상 결과 | 조건이 다 맞으면 말 「(이세른의 계산대로, 지는 해를 브루나에게 보낸다)」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `bruna_mantle_taken` 그리고 `isern_reversed_calc` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/last_bell.json:79` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md) |

## MX-031 대화 last_bell: act3_vesperon_fell + act3_vesperon_yielded + act3_sided_with_vesperon + act3_claimed_seat

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-031 |
| 목적 | 대화 last_bell: act3_vesperon_fell + act3_vesperon_yielded + act3_sided_with_vesperon + act3_claimed_seat |
| 시작 조건 | 해시계탑. 켤 깃발: `act3_vesperon_fell` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=act3_vesperon_fell --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act3_vesperon_fell`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/fight` 「더 들을 말 없어. (칼을 뽑는다)」 전투 뒤 / 베스페론 대화 `vesperon_last/shaken` 「(왜 끝나야 하는지, 그 답만 닿았다. 칼을 뽑는다)」 전투 뒤<br>`act3_vesperon_yielded`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/yield` 「(그의 손이 내려오기를 기다린다)」<br>`act3_sided_with_vesperon`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/sided` 「당신을 도울게요. 같이 멈춰요, 영영.」<br>`act3_claimed_seat`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/claim` 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」 |
| 대화 선택지 | 대화 [last_bell](../04_Dialogue_Database/last_bell.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `last_bell`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/last_bell.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [last_bell](../04_Dialogue_Database/last_bell.md) |

## MX-032 대화 lg_bask/terms 선택지 1: lg_half + 꺼짐 lg_verdict + 꺼짐 lg_judge_free

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-032 |
| 목적 | 대화 lg_bask/terms 선택지 1: lg_half + 꺼짐 lg_verdict + 꺼짐 lg_judge_free |
| 시작 조건 | 빛 없는 옥. 켤 깃발: `lg_half` · 끌 깃발: `lg_verdict`, `lg_judge_free` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --flags=lg_half --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lg_half`을(를) 켜는 곳: 빛 없는 옥 살펴보기 심문실 화로 `ash_brazier`(살펴보기 성공) / 빛 없는 옥 살펴보기 심문실 화로 `ash_brazier`(살펴보기 실패)<br>`lg_verdict`을(를) 켜는 곳: 판사 로엔 하스트 대화 `lg_roen/stays/0` 「(고개를 숙인다)」<br>`lg_judge_free`을(를) 켜는 곳: 판사 로엔 하스트 대화 `lg_roen/come/0` 「배수로에서 봬요.」 |
| 대화 선택지 | 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「(타다 만 반쪽을 꺼낸다) 반쪽이라도 오백이지? 가져가.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lg_half` 그리고 꺼짐(`lg_verdict`) 그리고 꺼짐(`lg_judge_free`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lg_bask.json:23` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lg_bask](../04_Dialogue_Database/lg_bask.md) |

## MX-033 대화 lm_arrive: 꺼짐 lm_market_freed + 꺼짐 lm_sand_burned + 꺼짐 lm_dariya_met

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-033 |
| 목적 | 대화 lm_arrive: 꺼짐 lm_market_freed + 꺼짐 lm_sand_burned + 꺼짐 lm_dariya_met |
| 시작 조건 | 하루장터. 켤 깃발: 없음 · 끌 깃발: `lm_market_freed`, `lm_uprising`, `lm_sand_burned`, `lm_dariya_met` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_market_freed`을(를) 켜는 곳: 대화 `lm_rally_talk/peace/0` 「(보낸다)」 / 하루장터의 조합장 살로메 바인(`salome_plaza`)(`salome_plaza` 죽음(death_flags))<br>`lm_sand_burned`을(를) 켜는 곳: 하루장터 물체·장치 `sift_furnace`(장치 작동)<br>`lm_dariya_met`을(를) 켜는 곳: 다리야 대화 `lm_dariya/debt` 「무슨 일이 있었어요?」 / 다리야 대화 `lm_dariya/bye` 「금방 올게요.」 |
| 대화 선택지 | 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `lm_arrive`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_met`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lm_arrive.json:8` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_arrive](../04_Dialogue_Database/lm_arrive.md) |

## MX-034 대화 lm_berge/prize 선택지 4: lm_dariya_met + 꺼짐 lm_dariya_lost + 꺼짐 lm_market_freed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-034 |
| 목적 | 대화 lm_berge/prize 선택지 4: lm_dariya_met + 꺼짐 lm_dariya_lost + 꺼짐 lm_market_freed |
| 시작 조건 | 하루장터. 켤 깃발: `lm_dariya_met` · 끌 깃발: `lm_dariya_free`, `lm_dariya_lost`, `lm_market_freed` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_dariya_met --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_dariya_met`을(를) 켜는 곳: 다리야 대화 `lm_dariya/debt` 「무슨 일이 있었어요?」 / 다리야 대화 `lm_dariya/bye` 「금방 올게요.」<br>`lm_dariya_lost`을(를) 켜는 곳: 조합장 살로메 바인 대화 `lm_salome/sold/0` 「(금화를 챙긴다)」<br>`lm_market_freed`을(를) 켜는 곳: 대화 `lm_rally_talk/peace/0` 「(보낸다)」 / 하루장터의 조합장 살로메 바인(`salome_plaza`)(`salome_plaza` 죽음(death_flags)) |
| 대화 선택지 | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 |
| 예상 결과 | 조건이 다 맞으면 말 「다리야의 빚이요. 아무거나라고 했잖아요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`lm_market_freed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lm_berge.json:17` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_berge](../04_Dialogue_Database/lm_berge.md) |

## MX-035 대화 lm_dariya/debt 선택지 3: lm_nail + lm_sift_seen + lm_bern_told

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-035 |
| 목적 | 대화 lm_dariya/debt 선택지 3: lm_nail + lm_sift_seen + lm_bern_told |
| 시작 조건 | 하루장터. 켤 깃발: `lm_nail` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_nail --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_nail`을(를) 켜는 곳: 하루장터 살펴보기 깨진 모래등 `broken_lamp`(살펴보기 성공)<br>`lm_sift_seen`을(를) 켜는 곳: 하루장터 살펴보기 체질하는 상 `sift_tables`(살펴보기 성공) / 하루장터 살펴보기 체질하는 상 `sift_tables`(살펴보기 실패)<br>`lm_bern_told`을(를) 켜는 곳: 체질꾼 베른 대화 `lm_bern/told` 「(손톱을 보인다) 이런 걸 옮기시죠.」 |
| 대화 선택지 | 대화 [lm_dariya/debt](../04_Dialogue_Database/lm_dariya.md#node-debt) 선택지 3 |
| 예상 결과 | 조건이 다 맞으면 말 「모래를 뭘로 만드는지 알아요. 손 놓고, 앉아서 들어요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lm_dariya.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_dariya](../04_Dialogue_Database/lm_dariya.md) |

## MX-036 대화 lm_orven/later 선택지 1: 꺼짐 lm_market_freed + 꺼짐 lm_dariya_met

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-036 |
| 목적 | 대화 lm_orven/later 선택지 1: 꺼짐 lm_market_freed + 꺼짐 lm_dariya_met |
| 시작 조건 | 하루장터. 켤 깃발: 없음 · 끌 깃발: `lm_market_freed`, `lm_dariya_met` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_market_freed`을(를) 켜는 곳: 대화 `lm_rally_talk/peace/0` 「(보낸다)」 / 하루장터의 조합장 살로메 바인(`salome_plaza`)(`salome_plaza` 죽음(death_flags))<br>`lm_dariya_met`을(를) 켜는 곳: 다리야 대화 `lm_dariya/debt` 「무슨 일이 있었어요?」 / 다리야 대화 `lm_dariya/bye` 「금방 올게요.」 |
| 대화 선택지 | 대화 [lm_orven/later](../04_Dialogue_Database/lm_orven.md#node-later) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「방은 좀 찼어요?」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_dariya_met`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lm_orven.json:12` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_orven](../04_Dialogue_Database/lm_orven.md) |

## MX-037 대화 lm_rally_talk/start 선택지 1: lm_bern_witness + 꺼짐 dead_bern_sifter

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-037 |
| 목적 | 대화 lm_rally_talk/start 선택지 1: lm_bern_witness + 꺼짐 dead_bern_sifter |
| 시작 조건 | 하루장터. 켤 깃발: `lm_bern_witness` · 끌 깃발: `dead_bern_sifter` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_rally,lm_bern_witness --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_bern_witness`을(를) 켜는 곳: 체질꾼 베른 대화 `lm_bern/witness/0` 「고마워요.」<br>`dead_bern_sifter`을(를) 켜는 곳: 하루장터의 체질꾼 베른(`bern`)(`bern` 죽음) |
| 대화 선택지 | 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「(베른이 앞으로 나온다)」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lm_bern_witness` 그리고 꺼짐(`dead_bern_sifter`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lm_rally_talk.json:10` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md) |

## MX-038 대화 lm_salome/greet 선택지 2: lm_nail + lm_sift_seen + lm_bern_told + 꺼짐 lm_share

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-038 |
| 목적 | 대화 lm_salome/greet 선택지 2: lm_nail + lm_sift_seen + lm_bern_told + 꺼짐 lm_share |
| 시작 조건 | 하루장터. 켤 깃발: `lm_nail` · 끌 깃발: `lm_share` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_nail --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_nail`을(를) 켜는 곳: 하루장터 살펴보기 깨진 모래등 `broken_lamp`(살펴보기 성공)<br>`lm_sift_seen`을(를) 켜는 곳: 하루장터 살펴보기 체질하는 상 `sift_tables`(살펴보기 성공) / 하루장터 살펴보기 체질하는 상 `sift_tables`(살펴보기 실패)<br>`lm_bern_told`을(를) 켜는 곳: 체질꾼 베른 대화 `lm_bern/told` 「(손톱을 보인다) 이런 걸 옮기시죠.」<br>`lm_share`을(를) 켜는 곳: 조합장 살로메 바인 대화 `lm_salome/share/0` 「(인장을 목에 건다)」 |
| 대화 선택지 | 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「모래가 어디서 나는지 알아요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_share`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lm_salome.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_salome](../04_Dialogue_Database/lm_salome.md) |

## MX-039 대화 lm_salome/greet 선택지 3: lm_heist_known + 꺼짐 lm_heist_returned + 꺼짐 lm_heist_kept + 꺼짐 lm_heist_sold + 꺼짐 lm_first_hour

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-039 |
| 목적 | 대화 lm_salome/greet 선택지 3: lm_heist_known + 꺼짐 lm_heist_returned + 꺼짐 lm_heist_kept + 꺼짐 lm_heist_sold + 꺼짐 lm_first_hour |
| 시작 조건 | 하루장터. 켤 깃발: `lm_heist_known` · 끌 깃발: `lm_heist_returned`, `lm_heist_kept`, `lm_heist_sold`, `lm_first_hour` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_heist_known --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_heist_known`을(를) 켜는 곳: 거간꾼 트릭 대화 `lm_trick/offer/0` 「할게요.」 / 거간꾼 트릭 대화 `lm_trick/filed/0` 「…금고 일, 할게요.」<br>`lm_heist_returned`을(를) 켜는 곳: 거간꾼 트릭 대화 `lm_trick/given/0` 「(골목을 떠난다)」 / 거간꾼 트릭 대화 `lm_trick/gift/0` 「(받는다)」<br>`lm_heist_kept`을(를) 켜는 곳: 거간꾼 트릭 대화 `lm_trick/backed/0` 「(골목을 떠난다)」 / 거간꾼 트릭 대화 `lm_trick/fight` 「조합이 이 골목을 알면 곤란할 텐데. 칼 내려.」<br>`lm_heist_sold`을(를) 켜는 곳: 조합장 살로메 바인 대화 `lm_salome/inform/0` 「(받는다)」 / 조합장 살로메 바인 대화 `lm_salome/giveback/0` 「(받는다)」<br>`lm_first_hour`을(를) 켜는 곳: 하루장터 물체·장치 `first_hour_stand`(장치 작동) |
| 대화 선택지 | 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3 |
| 예상 결과 | 조건이 다 맞으면 말 「누가 금고를 노리고 있어요. 거간꾼 트릭이요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lm_heist_known` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_kept`) 그리고 꺼짐(`lm_heist_sold`) 그리고 꺼짐(`lm_first_hour`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lm_salome.json:14` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_salome](../04_Dialogue_Database/lm_salome.md) |

## MX-040 대화 lm_salome/greet 선택지 4: lm_first_hour + 꺼짐 lm_heist_returned + 꺼짐 lm_heist_sold

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-040 |
| 목적 | 대화 lm_salome/greet 선택지 4: lm_first_hour + 꺼짐 lm_heist_returned + 꺼짐 lm_heist_sold |
| 시작 조건 | 하루장터. 켤 깃발: `lm_first_hour` · 끌 깃발: `lm_heist_returned`, `lm_heist_sold` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_first_hour --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_first_hour`을(를) 켜는 곳: 하루장터 물체·장치 `first_hour_stand`(장치 작동)<br>`lm_heist_returned`을(를) 켜는 곳: 거간꾼 트릭 대화 `lm_trick/given/0` 「(골목을 떠난다)」 / 거간꾼 트릭 대화 `lm_trick/gift/0` 「(받는다)」<br>`lm_heist_sold`을(를) 켜는 곳: 조합장 살로메 바인 대화 `lm_salome/inform/0` 「(받는다)」 / 조합장 살로메 바인 대화 `lm_salome/giveback/0` 「(받는다)」 |
| 대화 선택지 | 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4 |
| 예상 결과 | 조건이 다 맞으면 말 「(첫 시간 반지를 내려놓는다)」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lm_first_hour` 그리고 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_heist_sold`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lm_salome.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_salome](../04_Dialogue_Database/lm_salome.md) |

## MX-041 대화 lm_trick: lm_first_hour + 꺼짐 lm_heist_sold

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-041 |
| 목적 | 대화 lm_trick: lm_first_hour + 꺼짐 lm_heist_sold |
| 시작 조건 | 하루장터. 켤 깃발: `lm_first_hour` · 끌 깃발: `lm_heist_sold` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --flags=lm_first_hour --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_first_hour`을(를) 켜는 곳: 하루장터 물체·장치 `first_hour_stand`(장치 작동)<br>`lm_heist_sold`을(를) 켜는 곳: 조합장 살로메 바인 대화 `lm_salome/inform/0` 「(받는다)」 / 조합장 살로메 바인 대화 `lm_salome/giveback/0` 「(받는다)」 |
| 대화 선택지 | 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) |
| 예상 결과 | 조건이 다 맞으면 대화가 `ring` 노드에서 시작한다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lm_first_hour` 그리고 꺼짐(`lm_heist_sold`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/lm_trick.json` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [lm_trick](../04_Dialogue_Database/lm_trick.md) |

## MX-042 대화 nh_harun/count 선택지 1: nh_register + nh_monks_told

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-042 |
| 목적 | 대화 nh_harun/count 선택지 1: nh_register + nh_monks_told |
| 시작 조건 | 한낮 수도원. 켤 깃발: `nh_altar_hands` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --flags=nh_altar_hands --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`nh_register`을(를) 켜는 곳: 한낮 수도원 살펴보기 순례 명부 `pilgrim_register`(살펴보기 성공) / 한낮 수도원 살펴보기 순례 명부 `pilgrim_register`(살펴보기 실패)<br>`nh_monks_told`을(를) 켜는 곳: 한낮의 파수 수사 대화 `nh_monk/told/0` 「문을 열어 주세요. 아직 갇힌 사람이 있어요.」 |
| 대화 선택지 | 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「그만둬도 돼요. 지금 끈만 놓으면 돼요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`nh_altar_hands` 또는 `nh_register` 또는 `nh_monks_told`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/nh_harun.json:23` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nh_harun](../04_Dialogue_Database/nh_harun.md) |

## MX-043 대화 nh_monk: nh_mirrors_dark + nh_mirror_broken

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-043 |
| 목적 | 대화 nh_monk: nh_mirrors_dark + nh_mirror_broken |
| 시작 조건 | 한낮 수도원. 켤 깃발: `nh_mirrors_dark` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --flags=nh_mirrors_dark --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`nh_mirrors_dark`을(를) 켜는 곳: 옛 원장 에드빈 대화 `nh_edwin_noon/cover/0` 「(받아 든다)」<br>`nh_mirror_broken`을(를) 켜는 곳: 옛 원장 에드빈 대화 `nh_edwin_noon/smash/0` 「(조각 하나를 집는다)」 / 한낮 수도원 물체·장치 `noon_great_mirror`(장치 작동) |
| 대화 선택지 | 대화 [nh_monk](../04_Dialogue_Database/nh_monk.md) |
| 예상 결과 | 조건이 다 맞으면 대화가 `dusk` 노드에서 시작한다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`nh_mirrors_dark` 또는 `nh_mirror_broken`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/nh_monk.json` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [nh_monk](../04_Dialogue_Database/nh_monk.md) |

## MX-044 대화 orel_letters/greet 선택지 1: dead_serei + house_seized + house_kept_freed + house_protected

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-044 |
| 목적 | 대화 orel_letters/greet 선택지 1: dead_serei + house_seized + house_kept_freed + house_protected |
| 시작 조건 | 저녁의 집 본원. 켤 깃발: `serei_went_down` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=serei_went_down --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`dead_serei`을(를) 켜는 곳: 왕도 칼레단의 원장 세레이 담(`serei_square`)(`serei_square` 죽음) / 왕도 칼레단의 원장 세레이 담(`block_serei`)(`block_serei` 죽음)<br>`house_seized`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/seized` 「이제 이 집은 우리 거야. 수사들부터 물려.」 / 원장 세레이 담 대화 `abbess_serei/seize_fight` 「이제 이 집은 우리 거야. 수사들부터 물려.」 전투 뒤<br>`house_kept_freed`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/freed_peace` 「이 사람들을 놓아주세요.」 / 원장 세레이 담 대화 `abbess_serei/freed_fight` 「(저녁 등불을 깬다)」 전투 뒤<br>`house_protected`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/protected` 「그대로 두세요. 대신 왕께 가는 길을 열어 주세요.」 |
| 대화 선택지 | 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「(묶음을 푼다)」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`serei_went_down` 또는 `dead_serei` 또는 `house_seized` 또는 `house_kept_freed` 또는 `house_protected`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/orel_letters.json:20` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [orel_letters](../04_Dialogue_Database/orel_letters.md) |

## MX-045 대화 orel_letters/greet 선택지 2: 꺼짐 dead_serei + 꺼짐 house_seized + 꺼짐 house_kept_freed + 꺼짐 house_protected

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-045 |
| 목적 | 대화 orel_letters/greet 선택지 2: 꺼짐 dead_serei + 꺼짐 house_seized + 꺼짐 house_kept_freed + 꺼짐 house_protected |
| 시작 조건 | 저녁의 집 본원. 켤 깃발: 없음 · 끌 깃발: `serei_went_down`, `dead_serei`, `house_seized`, `house_kept_freed`, `house_protected` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`dead_serei`을(를) 켜는 곳: 왕도 칼레단의 원장 세레이 담(`serei_square`)(`serei_square` 죽음) / 왕도 칼레단의 원장 세레이 담(`block_serei`)(`block_serei` 죽음)<br>`house_seized`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/seized` 「이제 이 집은 우리 거야. 수사들부터 물려.」 / 원장 세레이 담 대화 `abbess_serei/seize_fight` 「이제 이 집은 우리 거야. 수사들부터 물려.」 전투 뒤<br>`house_kept_freed`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/freed_peace` 「이 사람들을 놓아주세요.」 / 원장 세레이 담 대화 `abbess_serei/freed_fight` 「(저녁 등불을 깬다)」 전투 뒤<br>`house_protected`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/protected` 「그대로 두세요. 대신 왕께 가는 길을 열어 주세요.」 |
| 대화 선택지 | 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「(원장이 등을 돌린 사이 맨 위 것만 뺀다)」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`house_seized`) 그리고 꺼짐(`house_kept_freed`) 그리고 꺼짐(`house_protected`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/orel_letters.json:30` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [orel_letters](../04_Dialogue_Database/orel_letters.md) |

## MX-046 대화 ose_healer/greet 선택지 2: bell_5 + 꺼짐 dead_halda

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-046 |
| 목적 | 대화 ose_healer/greet 선택지 2: bell_5 + 꺼짐 dead_halda |
| 시작 조건 | 호박 평원. 켤 깃발: `bell_5` · 끌 깃발: `dead_halda` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_refugees_saved,bell_5 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`bell_5`을(를) 켜는 곳: 종 `bell_5`(종 5번째)<br>`dead_halda`을(를) 켜는 곳: 호박 평원의 할다(`halda`)(`halda` 죽음) / 왕도 칼레단의 할다(`halda`)(`halda` 죽음) |
| 대화 선택지 | 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「할다가 안 보이네요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `bell_5` 그리고 꺼짐(`dead_halda`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/ose_healer.json:13` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [ose_healer](../04_Dialogue_Database/ose_healer.md) |

## MX-047 대화 osrel: isern_memory_restored + 꺼짐 dead_osrel

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-047 |
| 목적 | 대화 osrel: isern_memory_restored + 꺼짐 dead_osrel |
| 시작 조건 | 옛 천문관. 켤 깃발: `isern_memory_restored` · 끌 깃발: `dead_osrel` |
| 빠른 시작 | `godot --path . -- --load=talk_08_old_observatory --flags=isern_memory_restored --debug=1` |
| 필요한 캐릭터·아이템 | 이세른 몰라스 동행 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`isern_memory_restored`을(를) 켜는 곳: 이세른 몰라스 대화 `isern_letter/chose` 「당신이 당신한테 쓴 편지예요. 당신이 정해요.」 / 이세른 몰라스 대화 `isern_letter/restored` 「봉인을 깨요. 알아야 고칠 수 있어요.」<br>`dead_osrel`을(를) 켜는 곳: 왕도 칼레단의 부원장 오스렐(`osrel_square`)(`osrel_square` 죽음) / 옛 천문관의 부원장 오스렐(`osrel`)(`osrel` 죽음) |
| 대화 선택지 | 대화 [osrel](../04_Dialogue_Database/osrel.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `osrel`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `isern_memory_restored` 그리고 [동행: isern] 그리고 꺼짐(`dead_osrel`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/osrel.json:12` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [osrel](../04_Dialogue_Database/osrel.md) |

## MX-048 대화 recruit_bruna/ask 선택지 3: bruna_names_found + 꺼짐 bruna_names_given

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-048 |
| 목적 | 대화 recruit_bruna/ask 선택지 3: bruna_names_found + 꺼짐 bruna_names_given |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: `bruna_names_found` · 끌 깃발: `cool:bruna`, `bruna_names_given` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bruna_names_found --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`bruna_names_found`을(를) 켜는 곳: 잿개울 골짜기 살펴보기 통행세 판 `toll_board`(살펴보기 성공)<br>`bruna_names_given`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/names` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 / 브루나 오스케 대화 `recruit_bruna/names_cold` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 |
| 대화 선택지 | 대화 [recruit_bruna/ask](../04_Dialogue_Database/recruit_bruna.md#node-ask) 선택지 3 |
| 예상 결과 | 조건이 다 맞으면 말 「이름은 벌써 봤어요. 여섯 다.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `bruna_names_found` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_bruna.json:66` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) |

## MX-049 대화 recruit_bruna/terms 선택지 2: goblins_resettled + 꺼짐 bruna_names_given

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-049 |
| 목적 | 대화 recruit_bruna/terms 선택지 2: goblins_resettled + 꺼짐 bruna_names_given |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: `goblins_resettled` · 끌 깃발: `cool:bruna`, `bruna_names_given` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=goblins_resettled --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`goblins_resettled`을(를) 켜는 곳: 이야기꾼 니브 대화 `greyear_hollow/resettle` 「남쪽에 불탄 농가가 비어 있어요. 거기라면 살 수 있을 거예…」<br>`bruna_names_given`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/names` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 / 브루나 오스케 대화 `recruit_bruna/names_cold` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 |
| 대화 선택지 | 대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「아랫마을 농가에 그런 할머니가 있어요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `goblins_resettled` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_bruna.json:71` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) |

## MX-050 대화 recruit_bruna/waiting 선택지 2: bruna_names_found + 꺼짐 bruna_names_given + 꺼짐 bruna_graves_minded

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-050 |
| 목적 | 대화 recruit_bruna/waiting 선택지 2: bruna_names_found + 꺼짐 bruna_names_given + 꺼짐 bruna_graves_minded |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: `bruna_names_found` · 끌 깃발: `cool:bruna`, `bruna_names_given`, `bruna_graves_minded` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bruna_names_found --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`bruna_names_found`을(를) 켜는 곳: 잿개울 골짜기 살펴보기 통행세 판 `toll_board`(살펴보기 성공)<br>`bruna_names_given`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/names` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 / 브루나 오스케 대화 `recruit_bruna/names_cold` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」<br>`bruna_graves_minded`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/keeper` 「농가에 고블린 할머니가 들어왔어요. 무덤을 봐 줄 수 있대요.」 |
| 대화 선택지 | 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `bruna_names_found` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐(`bruna_graves_minded`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_bruna.json:76` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) |

## MX-051 대화 recruit_bruna/waiting 선택지 3: bruna_names_found + 꺼짐 bruna_names_given

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-051 |
| 목적 | 대화 recruit_bruna/waiting 선택지 3: bruna_names_found + 꺼짐 bruna_names_given |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: `bruna_names_found` · 끌 깃발: `bruna_names_given` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bruna_names_found --debug=1` |
| 필요한 캐릭터·아이템 | [마음이 상함(호감 0 미만): bruna] |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`bruna_names_found`을(를) 켜는 곳: 잿개울 골짜기 살펴보기 통행세 판 `toll_board`(살펴보기 성공)<br>`bruna_names_given`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/names` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 / 브루나 오스케 대화 `recruit_bruna/names_cold` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 |
| 대화 선택지 | 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 3 |
| 예상 결과 | 조건이 다 맞으면 말 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `bruna_names_found` 그리고 [마음이 상함(호감 0 미만): bruna] 그리고 꺼짐(`bruna_names_given`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_bruna.json:77` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) |

## MX-052 대화 recruit_bruna/waiting 선택지 4: goblins_resettled + 꺼짐 bruna_names_given + 꺼짐 bruna_graves_minded

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-052 |
| 목적 | 대화 recruit_bruna/waiting 선택지 4: goblins_resettled + 꺼짐 bruna_names_given + 꺼짐 bruna_graves_minded |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: `goblins_resettled` · 끌 깃발: `cool:bruna`, `bruna_names_given`, `bruna_graves_minded` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=goblins_resettled --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`goblins_resettled`을(를) 켜는 곳: 이야기꾼 니브 대화 `greyear_hollow/resettle` 「남쪽에 불탄 농가가 비어 있어요. 거기라면 살 수 있을 거예…」<br>`bruna_names_given`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/names` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 / 브루나 오스케 대화 `recruit_bruna/names_cold` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」<br>`bruna_graves_minded`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/keeper` 「농가에 고블린 할머니가 들어왔어요. 무덤을 봐 줄 수 있대요.」 |
| 대화 선택지 | 대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 4 |
| 예상 결과 | 조건이 다 맞으면 말 「농가에 고블린 할머니가 들어왔어요. 무덤을 봐 줄 수 있대요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `goblins_resettled` 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐(`bruna_graves_minded`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_bruna.json:78` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) |

## MX-053 대화 recruit_bruna_camp/greet 선택지 2: bruna_names_found + bruna_asked + 꺼짐 bruna_names_given

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-053 |
| 목적 | 대화 recruit_bruna_camp/greet 선택지 2: bruna_names_found + bruna_asked + 꺼짐 bruna_names_given |
| 시작 조건 | 바르탄 영지. 켤 깃발: `bruna_names_found`, `bruna_asked` · 끌 깃발: `bruna_names_given`, `cool:bruna` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=bruna_names_found,bruna_asked --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`bruna_names_found`을(를) 켜는 곳: 잿개울 골짜기 살펴보기 통행세 판 `toll_board`(살펴보기 성공)<br>`bruna_asked`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/ask` 「여섯 맞아요. 이제 삽 내려놔도 돼요. 같이 가요.」<br>`bruna_names_given`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/names` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 / 브루나 오스케 대화 `recruit_bruna/names_cold` 「이름을 찾았어요. 다리 통행세 판에 적혀 있었어요. 여섯 다.」 |
| 대화 선택지 | 대화 [recruit_bruna_camp/greet](../04_Dialogue_Database/recruit_bruna_camp.md#node-greet) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「사당의 여섯 사람, 이름을 찾았어요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `bruna_names_found` 그리고 `bruna_asked` 그리고 꺼짐(`bruna_names_given`) 그리고 꺼짐([마음이 상함(호감 0 미만): bruna]) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_bruna_camp.json:11` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md) |

## MX-054 대화 recruit_leonic/ledger 선택지 1: 꺼짐 act1_refugees_saved + 꺼짐 act1_refugees_given + 꺼짐 act1_odric_blackmailed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-054 |
| 목적 | 대화 recruit_leonic/ledger 선택지 1: 꺼짐 act1_refugees_saved + 꺼짐 act1_refugees_given + 꺼짐 act1_odric_blackmailed |
| 시작 조건 | 바르탄 영지. 켤 깃발: 없음 · 끌 깃발: `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed`, `cool:leonic` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`act1_refugees_given`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/given` 「좋아요. 이백에 하죠.」<br>`act1_odric_blackmailed`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 |
| 대화 선택지 | 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「아버지한테 직접 물어봐요. 우리가 옆에 있을게요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_leonic.json:50` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) |

## MX-055 대화 recruit_leonic/ledger 선택지 2: act1_refugees_saved + act1_refugees_given + act1_odric_blackmailed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-055 |
| 목적 | 대화 recruit_leonic/ledger 선택지 2: act1_refugees_saved + act1_refugees_given + act1_odric_blackmailed |
| 시작 조건 | 바르탄 영지. 켤 깃발: `act1_refugees_saved` · 끌 깃발: `cool:leonic` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=act1_refugees_saved --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`act1_refugees_given`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/given` 「좋아요. 이백에 하죠.」<br>`act1_odric_blackmailed`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 |
| 대화 선택지 | 대화 [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「이제 어떻게 할래요?」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_leonic.json:51` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) |

## MX-056 대화 recruit_leonic: act1_refugees_saved + act1_odric_blackmailed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-056 |
| 목적 | 대화 recruit_leonic: act1_refugees_saved + act1_odric_blackmailed |
| 시작 조건 | 바르탄 영지. 켤 깃발: `act1_refugees_saved` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=act1_refugees_saved --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`act1_odric_blackmailed`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 |
| 대화 선택지 | 대화 [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) |
| 예상 결과 | 조건이 다 맞으면 대화가 `after_saved` 노드에서 시작한다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`act1_refugees_saved` 또는 `act1_odric_blackmailed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_leonic.json` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) |

## MX-057 대화 recruit_torvan/talk 선택지 3: tc_freed_corin + torvan_knows_cargo

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-057 |
| 목적 | 대화 recruit_torvan/talk 선택지 3: tc_freed_corin + torvan_knows_cargo |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: `tc_freed_corin`, `torvan_knows_cargo` · 끌 깃발: `torvan_told_freed` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=tc_freed_corin,torvan_knows_cargo --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`tc_freed_corin`을(를) 켜는 곳: 들보에 깔린 남자 대화 `tc_trapped/lifted` 「(들보를 어깨로 밀어 올린다)」 / 들보에 깔린 남자 대화 `tc_trapped/together` 「티스, 반대쪽 좀 잡아.」<br>`torvan_knows_cargo`을(를) 켜는 곳: 토르방 하르크 대화 `recruit_torvan/cargo` 「창살 달린 마차요. 저, 거기 실려 왔어요.」 / 토르방 하르크 대화 `recruit_torvan_march/one_of` 「그중 하나가 나예요.」 |
| 대화 선택지 | 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 |
| 예상 결과 | 조건이 다 맞으면 말 「지하에 있던 사람을 둘 꺼냈어요. 살아 있어요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `tc_freed_corin` 그리고 `torvan_knows_cargo` 그리고 꺼짐(`torvan_told_freed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_torvan.json:25` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) |

## MX-058 대화 recruit_torvan: 꺼짐 goblin_toll_passed + 꺼짐 dead_grushak + 꺼짐 grushak_ran

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-058 |
| 목적 | 대화 recruit_torvan: 꺼짐 goblin_toll_passed + 꺼짐 dead_grushak + 꺼짐 grushak_ran |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: 없음 · 끌 깃발: `goblin_toll_passed`, `dead_grushak`, `grushak_ran` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`goblin_toll_passed`을(를) 켜는 곳: 회색귀 두목 그루샥 대화 `goblin_toll/deal` 「상자를 열면 반은 너희 거야. 대신 길을 비켜.」 / 회색귀 두목 그루샥 대화 `goblin_toll/fed` 「내 식량 나눠 줄게. 지금, 여기서.」<br>`dead_grushak`을(를) 켜는 곳: 잿개울 골짜기의 회색귀 두목 그루샥(`grushak`)(`grushak` 죽음) / 회색귀 옛 굴의 회색귀 두목 그루샥(`grushak`)(`grushak` 죽음)<br>`grushak_ran`을(를) 켜는 곳: 잿개울 골짜기의 회색귀 두목 그루샥(`grushak`)(`grushak` 물러남(HP 50%)) |
| 대화 선택지 | 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) |
| 예상 결과 | 조건이 다 맞으면 대화가 `standoff` 노드에서 시작한다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`goblin_toll_passed`) 그리고 꺼짐(`dead_grushak`) 그리고 꺼짐(`grushak_ran`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/recruit_torvan.json` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) |

## MX-059 대화 sayra_gate: torvan_daughter_woken + seventh_anchor_cut

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-059 |
| 목적 | 대화 sayra_gate: torvan_daughter_woken + seventh_anchor_cut |
| 시작 조건 | 일곱째 관문. 켤 깃발: `torvan_daughter_woken` |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --flags=torvan_daughter_woken --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`torvan_daughter_woken`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/woken` 「(뒤따라 뛴다)」 / 토르방 하르크 대화 `torvan_rine_alone/woken` 「(숨을 죽인다)」<br>`seventh_anchor_cut`을(를) 켜는 곳: 카스 엘스 대화 `seventh_anchor/cut` 「끊을게요. 전할 말 있어요?」 / 일곱째 관문의 카스 엘스(`kas`)(`kas` 죽음(death_flags)) |
| 대화 선택지 | 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) |
| 예상 결과 | 조건이 다 맞으면 대화가 `greet_empty` 노드에서 시작한다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`torvan_daughter_woken` 또는 `seventh_anchor_cut`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/sayra_gate.json` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sayra_gate](../04_Dialogue_Database/sayra_gate.md) |

## MX-060 대화 sayra_last: act3_claimed_seat + sayra_took_oath

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-060 |
| 목적 | 대화 sayra_last: act3_claimed_seat + sayra_took_oath |
| 시작 조건 | 해시계탑. 켤 깃발: `act3_claimed_seat`, `sayra_took_oath` |
| 빠른 시작 | `godot --path . -- --load=talk_17_gnomon --flags=act3_claimed_seat,sayra_took_oath --debug=1` |
| 필요한 캐릭터·아이템 | 사이라 벨 동행 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act3_claimed_seat`을(를) 켜는 곳: 베스페론 대화 `vesperon_last/claim` 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」<br>`sayra_took_oath`을(를) 켜는 곳: 사이라 벨 대화 `camp_sayra_act3/oath` 「명령이잖아. 지켜도 돼.」 |
| 대화 선택지 | 대화 [sayra_last](../04_Dialogue_Database/sayra_last.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `sayra_last`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act3_claimed_seat` 그리고 `sayra_took_oath` 그리고 [동행: sayra] |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/sayra_last.json:5` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [sayra_last](../04_Dialogue_Database/sayra_last.md) |

## MX-061 대화 seventh_anchor/greet 선택지 1: marok_asked_cut + knows_marok_order

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-061 |
| 목적 | 대화 seventh_anchor/greet 선택지 1: marok_asked_cut + knows_marok_order |
| 시작 조건 | 일곱째 관문. 켤 깃발: `marok_asked_cut` |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --flags=marok_asked_cut --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`marok_asked_cut`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/son` 「일곱째 관문에도 닻이 있어요?」<br>`knows_marok_order`을(를) 켜는 곳: 보르스 데일 대화 `torvan_bors/order` 「그날 명령, 누가 내렸어요?」 |
| 대화 선택지 | 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「마로크가 보냈어요. 당신을 끊어 달라고.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`marok_asked_cut` 또는 `knows_marok_order`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/seventh_anchor.json:20` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md) |

## MX-062 대화 seventh_anchor/greet 선택지 5: 꺼짐 marok_asked_cut + 꺼짐 knows_marok_order

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-062 |
| 목적 | 대화 seventh_anchor/greet 선택지 5: 꺼짐 marok_asked_cut + 꺼짐 knows_marok_order |
| 시작 조건 | 일곱째 관문. 켤 깃발: 없음 · 끌 깃발: `marok_asked_cut`, `knows_marok_order` |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`marok_asked_cut`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/son` 「일곱째 관문에도 닻이 있어요?」<br>`knows_marok_order`을(를) 켜는 곳: 보르스 데일 대화 `torvan_bors/order` 「그날 명령, 누가 내렸어요?」 |
| 대화 선택지 | 대화 [seventh_anchor/greet](../04_Dialogue_Database/seventh_anchor.md#node-greet) 선택지 5 |
| 예상 결과 | 조건이 다 맞으면 말 「아버지라는 분은 만난 적이 없어요. 우리가 스스로 올라왔어요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`marok_asked_cut`) 그리고 꺼짐(`knows_marok_order`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/seventh_anchor.json:47` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md) |

## MX-063 대화 torvan_gate/greet 선택지 5: torvan_daughter_left + 꺼짐 torvan_daughter_woken

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-063 |
| 목적 | 대화 torvan_gate/greet 선택지 5: torvan_daughter_left + 꺼짐 torvan_daughter_woken |
| 시작 조건 | 캠프. 켤 깃발: `torvan_daughter_left` · 끌 깃발: `torvan_daughter_woken` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=last_night_seen,torvan_daughter_left --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`torvan_daughter_left`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/left` 「지금은 두고, 해가 질 때까지 기다려요.」<br>`torvan_daughter_woken`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/woken` 「(뒤따라 뛴다)」 / 토르방 하르크 대화 `torvan_rine_alone/woken` 「(숨을 죽인다)」 |
| 대화 선택지 | 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 5 |
| 예상 결과 | 조건이 다 맞으면 말 「리네 곁에 있으려면 해를 잡는 손부터 막아야죠. 같이 올라가…」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/torvan_gate.json:75` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [torvan_gate](../04_Dialogue_Database/torvan_gate.md) |

## MX-064 대화 torvan_graves/greet 선택지 6: tc_freed_corin + torvan_knows_cargo

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-064 |
| 목적 | 대화 torvan_graves/greet 선택지 6: tc_freed_corin + torvan_knows_cargo |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: `tc_freed_corin`, `torvan_knows_cargo` · 끌 깃발: `torvan_told_freed` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=torvan_met,tc_freed_corin,torvan_knows_cargo --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`tc_freed_corin`을(를) 켜는 곳: 들보에 깔린 남자 대화 `tc_trapped/lifted` 「(들보를 어깨로 밀어 올린다)」 / 들보에 깔린 남자 대화 `tc_trapped/together` 「티스, 반대쪽 좀 잡아.」<br>`torvan_knows_cargo`을(를) 켜는 곳: 토르방 하르크 대화 `recruit_torvan/cargo` 「창살 달린 마차요. 저, 거기 실려 왔어요.」 / 토르방 하르크 대화 `recruit_torvan_march/one_of` 「그중 하나가 나예요.」 |
| 대화 선택지 | 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 |
| 예상 결과 | 조건이 다 맞으면 말 「지하에 있던 사람을 둘 꺼냈어요. 살아 있어요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `tc_freed_corin` 그리고 `torvan_knows_cargo` 그리고 꺼짐(`torvan_told_freed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/torvan_graves.json:15` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [torvan_graves](../04_Dialogue_Database/torvan_graves.md) |

## MX-065 대화 torvan_rine: act2_started + 꺼짐 torvan_daughter_woken + 꺼짐 torvan_daughter_left

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-065 |
| 목적 | 대화 torvan_rine: act2_started + 꺼짐 torvan_daughter_woken + 꺼짐 torvan_daughter_left |
| 시작 조건 | 일곱째 관문. 켤 깃발: `act2_started` · 끌 깃발: `torvan_daughter_woken`, `torvan_daughter_left` |
| 빠른 시작 | `godot --path . -- --load=talk_10_seventh_gate --flags=seventh_anchor_cut,act2_started --debug=1` |
| 필요한 캐릭터·아이템 | 토르방 하르크 동행 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act2_started`을(를) 켜는 곳: 대화 `border_threshold/cross` 「넘는다. 남은 일은 여기 두고 간다.」<br>`torvan_daughter_woken`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/woken` 「(뒤따라 뛴다)」 / 토르방 하르크 대화 `torvan_rine_alone/woken` 「(숨을 죽인다)」<br>`torvan_daughter_left`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/left` 「지금은 두고, 해가 질 때까지 기다려요.」 |
| 대화 선택지 | 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `torvan_rine`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: [동행: torvan] 그리고 `act2_started` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`torvan_daughter_left`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/torvan_rine.json:6` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [torvan_rine](../04_Dialogue_Database/torvan_rine.md) |

## MX-066 대화 torvan_rine: seventh_anchor_cut + 꺼짐 torvan_daughter_woken

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-066 |
| 목적 | 대화 torvan_rine: seventh_anchor_cut + 꺼짐 torvan_daughter_woken |
| 시작 조건 | 일곱째 관문. 켤 깃발: `seventh_anchor_cut` · 끌 깃발: `torvan_daughter_woken` |
| 빠른 시작 | `godot --path . -- --load=talk_10_seventh_gate --flags=seventh_anchor_cut --debug=1` |
| 필요한 캐릭터·아이템 | 토르방 하르크 동행 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`seventh_anchor_cut`을(를) 켜는 곳: 카스 엘스 대화 `seventh_anchor/cut` 「끊을게요. 전할 말 있어요?」 / 일곱째 관문의 카스 엘스(`kas`)(`kas` 죽음(death_flags))<br>`torvan_daughter_woken`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/woken` 「(뒤따라 뛴다)」 / 토르방 하르크 대화 `torvan_rine_alone/woken` 「(숨을 죽인다)」 |
| 대화 선택지 | 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) |
| 예상 결과 | 조건이 다 맞으면 대화 `torvan_rine`이(가) 저절로 열린다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: [동행: torvan] 그리고 `seventh_anchor_cut` 그리고 꺼짐(`torvan_daughter_woken`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/torvan_rine.json:19` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [torvan_rine](../04_Dialogue_Database/torvan_rine.md) |

## MX-067 대화 vesperon_last/greet 선택지 5: knows_wick + mark_spread_3

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-067 |
| 목적 | 대화 vesperon_last/greet 선택지 5: knows_wick + mark_spread_3 |
| 시작 조건 | 해시계탑. 켤 깃발: `knows_wick`, `mark_spread_3` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=knows_wick,mark_spread_3 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`knows_wick`을(를) 켜는 곳: 점등인 카일렌 모르 대화 `lamplighter_bells/wick` 「내 손의 이 점, 뭔지 알아요?」 / 점등인 카일렌 모르 대화 `lamplighter_bells/leave` 「할 말 다 했으면 비켜 줘요. 칼레단으로 갈 거니까.」<br>`mark_spread_3`을(를) 켜는 곳: 베스페론 대화 `dream_garden_4/accept` 「(손을 잡는다)」 |
| 대화 선택지 | 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 5 |
| 예상 결과 | 조건이 다 맞으면 말 「그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요.」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `knows_wick` 그리고 `mark_spread_3` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/vesperon_last.json:67` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md) |

## MX-068 대화 vesperon_last/q2 선택지 1: lg_verdict + 꺼짐 lg_sold

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-068 |
| 목적 | 대화 vesperon_last/q2 선택지 1: lg_verdict + 꺼짐 lg_sold |
| 시작 조건 | 해시계탑. 켤 깃발: `lg_verdict`, `lg_verdict_sealed` · 끌 깃발: `lg_sold` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=lg_verdict,lg_verdict_sealed --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lg_verdict`을(를) 켜는 곳: 판사 로엔 하스트 대화 `lg_roen/stays/0` 「(고개를 숙인다)」<br>`lg_sold`을(를) 켜는 곳: 간수장 바스크 대화 `lg_bask/sell/0` 「(돈을 챙긴다)」 / 간수장 바스크 대화 `lg_bask/sell_full/0` 「(돈을 챙긴다)」 |
| 대화 선택지 | 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「(하스트의 인장이 찍힌 판결문을 편다) 왕은 백성의 끝을 세…」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lg_verdict` 그리고 `lg_verdict_sealed` 그리고 꺼짐(`lg_sold`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/vesperon_last.json:164` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md) |

## MX-069 대화 vesperon_last/q2 선택지 2: lg_verdict + 꺼짐 lg_sold

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-069 |
| 목적 | 대화 vesperon_last/q2 선택지 2: lg_verdict + 꺼짐 lg_sold |
| 시작 조건 | 해시계탑. 켤 깃발: `lg_verdict` · 끌 깃발: `lg_verdict_sealed`, `lg_sold` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=lg_verdict --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lg_verdict`을(를) 켜는 곳: 판사 로엔 하스트 대화 `lg_roen/stays/0` 「(고개를 숙인다)」<br>`lg_sold`을(를) 켜는 곳: 간수장 바스크 대화 `lg_bask/sell/0` 「(돈을 챙긴다)」 / 간수장 바스크 대화 `lg_bask/sell_full/0` 「(돈을 챙긴다)」 |
| 대화 선택지 | 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「(로엔의 판결문을 편다) 왕은 백성의 끝을 세금이라 부를 수…」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lg_verdict` 그리고 꺼짐(`lg_verdict_sealed`) 그리고 꺼짐(`lg_sold`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/vesperon_last.json:164` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md) |

## MX-070 대화 vesperon_last/q3 선택지 1: mark_refused_1 + mark_refused_2 + mark_refused_3

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-070 |
| 목적 | 대화 vesperon_last/q3 선택지 1: mark_refused_1 + mark_refused_2 + mark_refused_3 |
| 시작 조건 | 해시계탑. 켤 깃발: `mark_refused_1`, `mark_refused_2`, `mark_refused_3` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=mark_refused_1,mark_refused_2,mark_refused_3 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`mark_refused_1`을(를) 켜는 곳: 베스페론 대화 `dream_garden_1/refuse` 「(손을 뺀다) 내 것도 아닌 힘은 됐어요.」<br>`mark_refused_2`을(를) 켜는 곳: 베스페론 대화 `dream_garden_3/refuse` 「(손을 잡지 않는다) 내 발로 걸을게요.」<br>`mark_refused_3`을(를) 켜는 곳: 베스페론 대화 `dream_garden_4/refuse` 「(손을 잡지 않는다) 그런 건 쥐고 싶지 않아요.」 |
| 대화 선택지 | 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 1 |
| 예상 결과 | 조건이 다 맞으면 말 「(손을 펴 보인다) 당신이 내민 손, 세 번 다 뿌리쳤어요.…」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `mark_refused_1` 그리고 `mark_refused_2` 그리고 `mark_refused_3` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/vesperon_last.json:167` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md) |

## MX-071 대화 vesperon_last/q3 선택지 2: lg_judge_free + lg_home

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-071 |
| 목적 | 대화 vesperon_last/q3 선택지 2: lg_judge_free + lg_home |
| 시작 조건 | 해시계탑. 켤 깃발: `lg_judge_free`, `lg_home` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=lg_judge_free,lg_home --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lg_judge_free`을(를) 켜는 곳: 판사 로엔 하스트 대화 `lg_roen/come/0` 「배수로에서 봬요.」<br>`lg_home`을(를) 켜는 곳: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」 |
| 대화 선택지 | 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 |
| 예상 결과 | 조건이 다 맞으면 말 「(광장에서 글 읽는 소리가 올라온다) 들려요? 하스트 판사예…」이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lg_judge_free` 그리고 `lg_home` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/dialogues/vesperon_last.json:167` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md) |

## MX-072 호박 평원의 할다(`halda`): act1_refugees_saved + 꺼짐 bell_5

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-072 |
| 목적 | 호박 평원의 할다(`halda`): act1_refugees_saved + 꺼짐 bell_5 |
| 시작 조건 | 호박 평원. 켤 깃발: `act1_refugees_saved` · 끌 깃발: `bell_5` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_refugees_saved --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`bell_5`을(를) 켜는 곳: 종 `bell_5`(종 5번째) |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) |
| 예상 결과 | 조건이 다 맞으면 할다이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act1_refugees_saved` 그리고 꺼짐(`bell_5`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:573` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-073 호박 평원의 보르스 데일(`bors`): act1_refugees_saved + torvan_captain_spared

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-073 |
| 목적 | 호박 평원의 보르스 데일(`bors`): act1_refugees_saved + torvan_captain_spared |
| 시작 조건 | 호박 평원. 켤 깃발: `act1_refugees_saved`, `torvan_captain_spared` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_refugees_saved,torvan_captain_spared --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`torvan_captain_spared`을(를) 켜는 곳: 보르스 데일 대화 `torvan_bors/spared` 「명령은 위에서 왔어요. 이 사람도 도구였을 뿐이에요.」 / 보르스 데일 대화 `torvan_bors/spared_cold` 「명령은 위에서 왔어요. 이 사람도 도구였을 뿐이에요.」 |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) |
| 예상 결과 | 조건이 다 맞으면 보르스 데일이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act1_refugees_saved` 그리고 `torvan_captain_spared` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:576` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-074 호박 평원의 오렐 수사(`orel`): act1_refugees_given + 꺼짐 dead_orel

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-074 |
| 목적 | 호박 평원의 오렐 수사(`orel`): act1_refugees_given + 꺼짐 dead_orel |
| 시작 조건 | 호박 평원. 켤 깃발: `act1_refugees_given` · 끌 깃발: `dead_orel` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=act1_refugees_given --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_given`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/given` 「좋아요. 이백에 하죠.」<br>`dead_orel`을(를) 켜는 곳: 호박 평원의 오렐 수사(`orel`)(`orel` 죽음) / 왕도 칼레단의 오렐 수사(`inn_orel`)(`inn_orel` 죽음) |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) |
| 예상 결과 | 조건이 다 맞으면 오렐 수사이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act1_refugees_given` 그리고 꺼짐(`dead_orel`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:580` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-075 호박 평원의 재망토 정찰병(`crater_scout_0`): 꺼짐 ashcloak_truce + 꺼짐 ashcloak_allied

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-075 |
| 목적 | 호박 평원의 재망토 정찰병(`crater_scout_0`): 꺼짐 ashcloak_truce + 꺼짐 ashcloak_allied |
| 시작 조건 | 호박 평원. 켤 깃발: 없음 · 끌 깃발: `ashcloak_truce`, `ashcloak_allied` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_truce`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/truce` 「죽 식기 전에 같이 내려가요.」<br>`ashcloak_allied`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/truce` 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 / 재망토 단장 마로크 대화 `marok_camp/allied` 「언덕길에선 서로 물러섰잖아요. 이번엔 같은 쪽에 서요.」 |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0)(`crater_scout_0`) |
| 예상 결과 | 조건이 다 맞으면 재망토 정찰병이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:600` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-076 호박 평원의 재망토 정찰병(`crater_ally_0`): ashcloak_truce + ashcloak_allied

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-076 |
| 목적 | 호박 평원의 재망토 정찰병(`crater_ally_0`): ashcloak_truce + ashcloak_allied |
| 시작 조건 | 호박 평원. 켤 깃발: `ashcloak_truce` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_truce --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_truce`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/truce` 「죽 식기 전에 같이 내려가요.」<br>`ashcloak_allied`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/truce` 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 / 재망토 단장 마로크 대화 `marok_camp/allied` 「언덕길에선 서로 물러섰잖아요. 이번엔 같은 쪽에 서요.」 |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_ally_0)(`crater_ally_0`) |
| 예상 결과 | 조건이 다 맞으면 재망토 정찰병이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`ashcloak_truce` 또는 `ashcloak_allied`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:601` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-077 호박 평원의 재망토 복수조(`rr_ashcloak_0`): 꺼짐 house_kept_freed + ashcloak_slain + 꺼짐 marok_forgave

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-077 |
| 목적 | 호박 평원의 재망토 복수조(`rr_ashcloak_0`): 꺼짐 house_kept_freed + ashcloak_slain + 꺼짐 marok_forgave |
| 시작 조건 | 호박 평원. 켤 깃발: `ashcloak_slain` · 끌 깃발: `house_kept_freed`, `seen_ashcloak_hunt`, `marok_forgave`, `rr_house_done`, `rr_hounds_done` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_slain --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`house_kept_freed`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/freed_peace` 「이 사람들을 놓아주세요.」 / 원장 세레이 담 대화 `abbess_serei/freed_fight` 「(저녁 등불을 깬다)」 전투 뒤<br>`ashcloak_slain`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/fight` 「활 내려. 다섯으로는 우리 못 막아.」 전투 뒤<br>`marok_forgave`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/forgave` 「사이라가 먼저 겨눴어요. 그래도, 미안해요.」 |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) |
| 예상 결과 | 조건이 다 맞으면 재망토 복수조이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:634` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-078 호박 평원의 황혼 사냥개(`rr_hound_0`): 꺼짐 house_kept_freed + 꺼짐 ashcloak_slain

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-078 |
| 목적 | 호박 평원의 황혼 사냥개(`rr_hound_0`): 꺼짐 house_kept_freed + 꺼짐 ashcloak_slain |
| 시작 조건 | 호박 평원. 켤 깃발: 없음 · 끌 깃발: `house_kept_freed`, `rr_house_done`, `rr_ashcloak_done`, `ashcloak_slain` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`house_kept_freed`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/freed_peace` 「이 사람들을 놓아주세요.」 / 원장 세레이 담 대화 `abbess_serei/freed_fight` 「(저녁 등불을 깬다)」 전투 뒤<br>`ashcloak_slain`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/fight` 「활 내려. 다섯으로는 우리 못 막아.」 전투 뒤 |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) |
| 예상 결과 | 조건이 다 맞으면 황혼 사냥개이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:640` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-079 호박 평원의 황혼 사냥개(`rr_hound_late_0`): 꺼짐 house_kept_freed + ashcloak_slain + marok_forgave

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-079 |
| 목적 | 호박 평원의 황혼 사냥개(`rr_hound_late_0`): 꺼짐 house_kept_freed + ashcloak_slain + marok_forgave |
| 시작 조건 | 호박 평원. 켤 깃발: `ashcloak_slain`, `seen_ashcloak_hunt` · 끌 깃발: `house_kept_freed`, `rr_house_done`, `rr_ashcloak_done` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=ashcloak_slain,seen_ashcloak_hunt --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`house_kept_freed`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/freed_peace` 「이 사람들을 놓아주세요.」 / 원장 세레이 담 대화 `abbess_serei/freed_fight` 「(저녁 등불을 깬다)」 전투 뒤<br>`ashcloak_slain`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/fight` 「활 내려. 다섯으로는 우리 못 막아.」 전투 뒤<br>`marok_forgave`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/forgave` 「사이라가 먼저 겨눴어요. 그래도, 미안해요.」 |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) |
| 예상 결과 | 조건이 다 맞으면 황혼 사냥개이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:643` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-080 호박 평원의 치유사 유니(`yuni_mill`): nh_yuni_free + 꺼짐 dead_nh_yuni

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-080 |
| 목적 | 호박 평원의 치유사 유니(`yuni_mill`): nh_yuni_free + 꺼짐 dead_nh_yuni |
| 시작 조건 | 호박 평원. 켤 깃발: `nh_yuni_free` · 끌 깃발: `dead_nh_yuni` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=nh_yuni_free --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`nh_yuni_free`을(를) 켜는 곳: 치유사 유니 대화 `nh_yuni/free/0` 「처마에서 보자.」<br>`dead_nh_yuni`을(를) 켜는 곳: 호박 평원의 치유사 유니(`yuni_mill`)(`yuni_mill` 죽음) / 한낮 수도원의 치유사 유니(`yuni_eaves`)(`yuni_eaves` 죽음) |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) |
| 예상 결과 | 조건이 다 맞으면 치유사 유니이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:651` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-081 호박 평원의 미오의 어머니(`mio_mother`): act1_refugees_saved + bruna_voice_answered + bruna_voice_refused

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-081 |
| 목적 | 호박 평원의 미오의 어머니(`mio_mother`): act1_refugees_saved + bruna_voice_answered + bruna_voice_refused |
| 시작 조건 | 호박 평원. 켤 깃발: `bell_3`, `act1_refugees_saved`, `bruna_voice_answered` |
| 빠른 시작 | `godot --path . -- --map=amber_fields --level=5 --create=0 --flags=bell_3,act1_refugees_saved,bruna_voice_answered --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`bruna_voice_answered`을(를) 켜는 곳: 미오의 어머니 대화 `bruna_mio/answered` 「불러요, 브루나. 누구든 간에 애부터 살려야죠.」<br>`bruna_voice_refused`을(를) 켜는 곳: 미오의 어머니 대화 `bruna_mio/refused_ok` 「천은 제가 짤게요. 한숨이라도 자 둬요.」 / 미오의 어머니 대화 `bruna_mio/refused_long` 「천은 제가 짤게요. 한숨이라도 자 둬요.」 |
| 대화 선택지 | [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) |
| 예상 결과 | 조건이 다 맞으면 미오의 어머니이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/amber_fields.json:652` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [호박 평원](../02_World_and_Maps/amber_fields.md) |

## MX-082 잿개울 골짜기의 티스 마르로우(`tis`): 꺼짐 tis_fled_toll + 꺼짐 tis_recruited

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-082 |
| 목적 | 잿개울 골짜기의 티스 마르로우(`tis`): 꺼짐 tis_fled_toll + 꺼짐 tis_recruited |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: 없음 · 끌 깃발: `tis_fled_toll`, `tis_recruited`, `tis_at_march` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`tis_fled_toll`을(를) 켜는 곳: 티스 마르로우 대화 `recruit_tis/coerced` 「우리랑 가. 싫으면 지금 여기서 크게 말할게.」 / 티스 마르로우 대화 `recruit_tis/exposed` 「(산적들에게) 어이, 너희 점쟁이가 자루에 손을 대는데.」<br>`tis_recruited`을(를) 켜는 곳: 티스 마르로우 대화 `recruit_tis_camp/join` 「그 솥, 다 저으면 같이 가자.」 / 티스 마르로우 대화 `tis_road/join` 「그냥 '같이 가자' 하면 돼.」 |
| 대화 선택지 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) |
| 예상 결과 | 조건이 다 맞으면 티스 마르로우이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/ashbrook_vale.json:101` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## MX-083 잿개울 골짜기의 일어선 피난민(`shrine_dead_a`): bruna_fight_together + 꺼짐 bruna_recruited

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-083 |
| 목적 | 잿개울 골짜기의 일어선 피난민(`shrine_dead_a`): bruna_fight_together + 꺼짐 bruna_recruited |
| 시작 조건 | 잿개울 골짜기. 켤 깃발: `bruna_fight_together` · 끌 깃발: `bruna_recruited` |
| 빠른 시작 | `godot --path . -- --map=ashbrook_vale --level=2 --create=0 --flags=bruna_fight_together --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`bruna_fight_together`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/fight_prep` 「같이 막을게요.」 / 브루나 오스케 대화 `recruit_bruna/song_fail` 「(노래를 따라 부른다)」<br>`bruna_recruited`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/join` 「이제 갈 수 있겠어요?」 / 브루나 오스케 대화 `recruit_bruna_camp/cold` 「맞아요. 내가 했어요. 변명은 안 할게요.」 |
| 대화 선택지 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a)(`shrine_dead_a`) |
| 예상 결과 | 조건이 다 맞으면 일어선 피난민이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/ashbrook_vale.json:103` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |

## MX-084 왕도 칼레단의 재망토 단장 마로크(`marok_square`): ashcloak_allied + 꺼짐 dead_marok + 꺼짐 act3_with_ashcloak

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-084 |
| 목적 | 왕도 칼레단의 재망토 단장 마로크(`marok_square`): ashcloak_allied + 꺼짐 dead_marok + 꺼짐 act3_with_ashcloak |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `ashcloak_allied` · 끌 깃발: `dead_marok`, `act3_with_ashcloak`, `square_blocked` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=ashcloak_allied --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_allied`을(를) 켜는 곳: 재망토 단장 마로크 대화 `marok_camp/truce` 「사이라가 그랬어요. 경계 안에서 당신을 찾으라고.」 / 재망토 단장 마로크 대화 `marok_camp/allied` 「언덕길에선 서로 물러섰잖아요. 이번엔 같은 쪽에 서요.」<br>`dead_marok`을(를) 켜는 곳: 호박 평원의 재망토 단장 마로크(`marok`)(`marok` 죽음) / 왕도 칼레단의 재망토 단장 마로크(`marok_square`)(`marok_square` 죽음)<br>`act3_with_ashcloak`을(를) 켜는 곳: 대화 `calledan_factions/ashcloak` 「(마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요?」 / 대화 `calledan_factions/ashcloak_cut` 「(마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요.」 |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) |
| 예상 결과 | 조건이 다 맞으면 마로크 엘스이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1438` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-085 왕도 칼레단의 원장 세레이 담(`serei_square`): house_protected + house_seized + 꺼짐 dead_serei + 꺼짐 act3_with_house

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-085 |
| 목적 | 왕도 칼레단의 원장 세레이 담(`serei_square`): house_protected + house_seized + 꺼짐 dead_serei + 꺼짐 act3_with_house |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `house_protected` · 끌 깃발: `dead_serei`, `act3_with_house`, `square_blocked` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=house_protected --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`house_protected`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/protected` 「그대로 두세요. 대신 왕께 가는 길을 열어 주세요.」<br>`house_seized`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/seized` 「이제 이 집은 우리 거야. 수사들부터 물려.」 / 원장 세레이 담 대화 `abbess_serei/seize_fight` 「이제 이 집은 우리 거야. 수사들부터 물려.」 전투 뒤<br>`dead_serei`을(를) 켜는 곳: 왕도 칼레단의 원장 세레이 담(`serei_square`)(`serei_square` 죽음) / 왕도 칼레단의 원장 세레이 담(`block_serei`)(`block_serei` 죽음)<br>`act3_with_house`을(를) 켜는 곳: 대화 `calledan_factions/house` 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」 / 대화 `calledan_factions/house_seized` 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」 |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) |
| 예상 결과 | 조건이 다 맞으면 원장 세레이 담이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1442` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-086 왕도 칼레단의 원장 세레이 담(`block_serei`): 꺼짐 ashcloak_slain + house_kept_freed + 꺼짐 dead_serei

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-086 |
| 목적 | 왕도 칼레단의 원장 세레이 담(`block_serei`): 꺼짐 ashcloak_slain + house_kept_freed + 꺼짐 dead_serei |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `square_blocked`, `house_kept_freed` · 끌 깃발: `square_passed`, `ashcloak_slain`, `dead_serei` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=square_blocked,house_kept_freed --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_slain`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/fight` 「활 내려. 다섯으로는 우리 못 막아.」 전투 뒤<br>`house_kept_freed`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/freed_peace` 「이 사람들을 놓아주세요.」 / 원장 세레이 담 대화 `abbess_serei/freed_fight` 「(저녁 등불을 깬다)」 전투 뒤<br>`dead_serei`을(를) 켜는 곳: 왕도 칼레단의 원장 세레이 담(`serei_square`)(`serei_square` 죽음) / 왕도 칼레단의 원장 세레이 담(`block_serei`)(`block_serei` 죽음) |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`block_serei`) |
| 예상 결과 | 조건이 다 맞으면 원장 세레이 담이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1452` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-087 왕도 칼레단의 저녁의 집 수사(`block_priest_0`): 꺼짐 ashcloak_slain + house_kept_freed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-087 |
| 목적 | 왕도 칼레단의 저녁의 집 수사(`block_priest_0`): 꺼짐 ashcloak_slain + house_kept_freed |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `square_blocked`, `house_kept_freed` · 끌 깃발: `square_passed`, `ashcloak_slain` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=square_blocked,house_kept_freed --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_slain`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/fight` 「활 내려. 다섯으로는 우리 못 막아.」 전투 뒤<br>`house_kept_freed`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/freed_peace` 「이 사람들을 놓아주세요.」 / 원장 세레이 담 대화 `abbess_serei/freed_fight` 「(저녁 등불을 깬다)」 전투 뒤 |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_0`) |
| 예상 결과 | 조건이 다 맞으면 저녁의 집 수사이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1453` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-088 왕도 칼레단의 황혼 물든 마법사(`block_mage_0`): 꺼짐 ashcloak_slain + 꺼짐 house_kept_freed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-088 |
| 목적 | 왕도 칼레단의 황혼 물든 마법사(`block_mage_0`): 꺼짐 ashcloak_slain + 꺼짐 house_kept_freed |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `square_blocked` · 끌 깃발: `square_passed`, `ashcloak_slain`, `house_kept_freed` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=square_blocked --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`ashcloak_slain`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/fight` 「활 내려. 다섯으로는 우리 못 막아.」 전투 뒤<br>`house_kept_freed`을(를) 켜는 곳: 원장 세레이 담 대화 `abbess_serei/freed_peace` 「이 사람들을 놓아주세요.」 / 원장 세레이 담 대화 `abbess_serei/freed_fight` 「(저녁 등불을 깬다)」 전투 뒤 |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_0`) |
| 예상 결과 | 조건이 다 맞으면 황혼 물든 마법사이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1455` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-089 왕도 칼레단의 다리야(`dariya_square`): 꺼짐 lm_dariya_lost + 꺼짐 dead_dariya

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-089 |
| 목적 | 왕도 칼레단의 다리야(`dariya_square`): 꺼짐 lm_dariya_lost + 꺼짐 dead_dariya |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `lm_dariya_free`, `square_blocked` · 끌 깃발: `lm_dariya_lost`, `dead_dariya`, `square_passed` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lm_dariya_free,square_blocked --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_dariya_lost`을(를) 켜는 곳: 조합장 살로메 바인 대화 `lm_salome/sold/0` 「(금화를 챙긴다)」<br>`dead_dariya`을(를) 켜는 곳: 왕도 칼레단의 다리야(`dariya_square`)(`dariya_square` 죽음) / 왕도 칼레단의 다리야(`dariya_gate`)(`dariya_gate` 죽음) |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) |
| 예상 결과 | 조건이 다 맞으면 다리야이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1481` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-090 왕도 칼레단의 다리야(`dariya_gate`): 꺼짐 lm_dariya_lost + 꺼짐 dead_dariya + act3_with_ashcloak + act3_with_house + act3_alone

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-090 |
| 목적 | 왕도 칼레단의 다리야(`dariya_gate`): 꺼짐 lm_dariya_lost + 꺼짐 dead_dariya + act3_with_ashcloak + act3_with_house + act3_alone |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `lm_dariya_free`, `act3_with_ashcloak` · 끌 깃발: `lm_dariya_lost`, `dead_dariya` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lm_dariya_free,act3_with_ashcloak --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_dariya_lost`을(를) 켜는 곳: 조합장 살로메 바인 대화 `lm_salome/sold/0` 「(금화를 챙긴다)」<br>`dead_dariya`을(를) 켜는 곳: 왕도 칼레단의 다리야(`dariya_square`)(`dariya_square` 죽음) / 왕도 칼레단의 다리야(`dariya_gate`)(`dariya_gate` 죽음)<br>`act3_with_ashcloak`을(를) 켜는 곳: 대화 `calledan_factions/ashcloak` 「(마로크에게) 약속대로 왔어요. 우리가 설 자리는 어디예요?」 / 대화 `calledan_factions/ashcloak_cut` 「(마로크에게) 약속대로 왔어요. 카스가 지키던 데를 지나서요.」<br>`act3_with_house`을(를) 켜는 곳: 대화 `calledan_factions/house` 「(세레이에게) 원장님, 저 문 좀 열어 주시겠어요?」 / 대화 `calledan_factions/house_seized` 「(수사들에게) 이 집이 누구 말을 듣는지 잊었어? 문으로 가.」<br>`act3_alone`을(를) 켜는 곳: 대화 `calledan_factions/osrel` 「이세른, 저 마법사들 중에 오스렐이 있어요? 주문부터 멈추게…」 / 대화 `calledan_factions/alone` 「어느 쪽 편도 안 들어요. 다들 비켜요.」 |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) |
| 예상 결과 | 조건이 다 맞으면 다리야이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1483` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-091 왕도 칼레단의 재망토 하벨(`lg_face_havel`): lg_home + 꺼짐 dead_lg_havel

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-091 |
| 목적 | 왕도 칼레단의 재망토 하벨(`lg_face_havel`): lg_home + 꺼짐 dead_lg_havel |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `lg_home`, `lg_free_havel` · 끌 깃발: `dead_lg_havel` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lg_home,lg_free_havel --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lg_home`을(를) 켜는 곳: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」<br>`dead_lg_havel`을(를) 켜는 곳: 왕도 칼레단의 재망토 하벨(`lg_face_havel`)(`lg_face_havel` 죽음) / 빛 없는 옥의 재망토 하벨(`havel`)(`havel` 죽음) |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) |
| 예상 결과 | 조건이 다 맞으면 재망토 하벨이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1487` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-092 왕도 칼레단의 판사 로엔 하스트(`lg_face_roen`): lg_home + lg_judge_free

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-092 |
| 목적 | 왕도 칼레단의 판사 로엔 하스트(`lg_face_roen`): lg_home + lg_judge_free |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `lg_home`, `lg_judge_free` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=lg_home,lg_judge_free --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lg_home`을(를) 켜는 곳: 대화 `lg_after/six2/0` 「(받는다) 광장에서 봐요.」 / 대화 `lg_after/vera/0` 「(반지를 쥔다)」<br>`lg_judge_free`을(를) 켜는 곳: 판사 로엔 하스트 대화 `lg_roen/come/0` 「배수로에서 봬요.」 |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) |
| 예상 결과 | 조건이 다 맞으면 판사 로엔 하스트이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lg_home` 그리고 `lg_judge_free` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1493` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-093 왕도 칼레단의 할다(`halda`): bell_5 + act1_refugees_saved + 꺼짐 dead_halda

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-093 |
| 목적 | 왕도 칼레단의 할다(`halda`): bell_5 + act1_refugees_saved + 꺼짐 dead_halda |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `bell_5`, `act1_refugees_saved` · 끌 깃발: `dead_halda` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=bell_5,act1_refugees_saved --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`bell_5`을(를) 켜는 곳: 종 `bell_5`(종 5번째)<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`dead_halda`을(를) 켜는 곳: 호박 평원의 할다(`halda`)(`halda` 죽음) / 왕도 칼레단의 할다(`halda`)(`halda` 죽음) |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) |
| 예상 결과 | 조건이 다 맞으면 할다이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1495` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-094 왕도 칼레단의 수금 수사 페넬(`fenel_last`): debt_shifted_to_odric + debt_forged + orso_given_to_house + spared_fenel

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-094 |
| 목적 | 왕도 칼레단의 수금 수사 페넬(`fenel_last`): debt_shifted_to_odric + debt_forged + orso_given_to_house + spared_fenel |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `fenel_trail_1` · 끌 깃발: `fenel_closed` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=fenel_trail_1 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`debt_shifted_to_odric`을(를) 켜는 곳: 수금 수사 페넬 대화 `debt_collector/odric` 「빚은 영주가 졌잖아요. 서명한 사람한테 가서 받아요.」<br>`debt_forged`을(를) 켜는 곳: 수금 수사 페넬 대화 `debt_collector/forged` 「여기 영수증이에요. 영주가 벌써 치렀어요.」<br>`orso_given_to_house`을(를) 켜는 곳: 수금 수사 페넬 대화 `debt_collector/give_orso` 「[오르소] 이 사람으로 하죠. 오르소요. 반쪽 해도 있어요.」<br>`spared_fenel`을(를) 켜는 곳: 호박 평원의 수금 수사 페넬(`fenel`)(`fenel` 비살상으로 쓰러뜨림) / 왕도 칼레단의 수금 수사 페넬(`fenel_last`)(`fenel_last` 비살상으로 쓰러뜨림) |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) |
| 예상 결과 | 조건이 다 맞으면 수금 수사 페넬이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1496` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-095 왕도 칼레단의 베 짜는 레나(`renna_asks`): db_oda_covered + 꺼짐 dead_renna

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-095 |
| 목적 | 왕도 칼레단의 베 짜는 레나(`renna_asks`): db_oda_covered + 꺼짐 dead_renna |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `db_oda_covered` · 끌 깃발: `renna_answered`, `dead_renna` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=db_oda_covered --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`db_oda_covered`을(를) 켜는 곳: 촌장 오다 벨름 대화 `db_oda/cover/0` 「(받는다)」<br>`dead_renna`을(를) 켜는 곳: 왕도 칼레단의 베 짜는 레나(`renna_asks`)(`renna_asks` 죽음) / 종골의 베 짜는 레나(`renna`)(`renna` 죽음) |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) |
| 예상 결과 | 조건이 다 맞으면 베 짜는 레나이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:1497` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-096 왕도 칼레단의 오렐 수사(`inn_orel`): 꺼짐 act1_refugees_saved + 꺼짐 dead_orel

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-096 |
| 목적 | 왕도 칼레단의 오렐 수사(`inn_orel`): 꺼짐 act1_refugees_saved + 꺼짐 dead_orel |
| 시작 조건 | 왕도 칼레단. 켤 깃발: 없음 · 끌 깃발: `act1_refugees_saved`, `dead_orel` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`dead_orel`을(를) 켜는 곳: 호박 평원의 오렐 수사(`orel`)(`orel` 죽음) / 왕도 칼레단의 오렐 수사(`inn_orel`)(`inn_orel` 죽음) |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`) |
| 예상 결과 | 조건이 다 맞으면 오렐 수사이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:481` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-097 왕도 칼레단의 늦게 온 상인(`inn_keeper_other`): 꺼짐 act1_refugees_saved + dead_orel

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-097 |
| 목적 | 왕도 칼레단의 늦게 온 상인(`inn_keeper_other`): 꺼짐 act1_refugees_saved + dead_orel |
| 시작 조건 | 왕도 칼레단. 켤 깃발: `dead_orel` · 끌 깃발: `act1_refugees_saved` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --flags=dead_orel --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`dead_orel`을(를) 켜는 곳: 호박 평원의 오렐 수사(`orel`)(`orel` 죽음) / 왕도 칼레단의 오렐 수사(`inn_orel`)(`inn_orel` 죽음) |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`) |
| 예상 결과 | 조건이 다 맞으면 늦게 온 상인이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:493` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-098 왕도 칼레단의 테반 루크(`teven`): 꺼짐 first_anchor_cut + 꺼짐 seventh_anchor_cut

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-098 |
| 목적 | 왕도 칼레단의 테반 루크(`teven`): 꺼짐 first_anchor_cut + 꺼짐 seventh_anchor_cut |
| 시작 조건 | 왕도 칼레단. 켤 깃발: 없음 · 끌 깃발: `first_anchor_cut`, `seventh_anchor_cut` |
| 빠른 시작 | `godot --path . -- --map=calledan --level=9 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`first_anchor_cut`을(를) 켜는 곳: 테반 루크 대화 `first_anchor/cut` 「비슷해요. 당신을 끊으러 왔어요.」<br>`seventh_anchor_cut`을(를) 켜는 곳: 카스 엘스 대화 `seventh_anchor/cut` 「끊을게요. 전할 말 있어요?」 / 일곱째 관문의 카스 엘스(`kas`)(`kas` 죽음(death_flags)) |
| 대화 선택지 | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) |
| 예상 결과 | 조건이 다 맞으면 테반 루크이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/calledan.json:810` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |

## MX-099 캠프의 리네(`rine`): torvan_daughter_woken + 꺼짐 torvan_left

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-099 |
| 목적 | 캠프의 리네(`rine`): torvan_daughter_woken + 꺼짐 torvan_left |
| 시작 조건 | 캠프. 켤 깃발: `torvan_daughter_woken` · 끌 깃발: `torvan_left` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=torvan_daughter_woken --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`torvan_daughter_woken`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/woken` 「(뒤따라 뛴다)」 / 토르방 하르크 대화 `torvan_rine_alone/woken` 「(숨을 죽인다)」<br>`torvan_left`을(를) 켜는 곳: 토르방 하르크 대화 `camp_torvan_act1/gone` 「경계 안에 당신 딸이 있어요. 혼자 가서 어떻게 찾을 건데요?」 / 토르방 하르크 대화 `camp_torvan_act2/leave_seized` 「짐을 쌌네요. 저녁의 집 때문이에요?」 |
| 대화 선택지 | [캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine.md)(`rine`) |
| 예상 결과 | 조건이 다 맞으면 리네이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/camp.json:121` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [캠프](../02_World_and_Maps/camp.md) |

## MX-100 캠프의 사이라 벨(`sayra`): act1_refugees_saved + ashcloak_truce

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-100 |
| 목적 | 캠프의 사이라 벨(`sayra`): act1_refugees_saved + ashcloak_truce |
| 시작 조건 | 캠프. 켤 깃발: `act1_refugees_saved`, `ashcloak_truce` |
| 빠른 시작 | `godot --path . -- --map=camp --level=6 --create=0 --flags=act1_refugees_saved,ashcloak_truce --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`ashcloak_truce`을(를) 켜는 곳: 사이라 벨 대화 `ashcloak_ambush/truce` 「죽 식기 전에 같이 내려가요.」 |
| 대화 선택지 | [캠프](../02_World_and_Maps/camp.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra`) |
| 예상 결과 | 조건이 다 맞으면 사이라 벨이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act1_refugees_saved` 그리고 `ashcloak_truce` |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/camp.json:146` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [캠프](../02_World_and_Maps/camp.md) |

## MX-101 종골의 뱃사공 핌(`pim`): 꺼짐 db_hagen_done + 꺼짐 dead_pim

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-101 |
| 목적 | 종골의 뱃사공 핌(`pim`): 꺼짐 db_hagen_done + 꺼짐 dead_pim |
| 시작 조건 | 종골. 켤 깃발: 없음 · 끌 깃발: `db_hagen_done`, `dead_pim` |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`db_hagen_done`을(를) 켜는 곳: 물에 묻힌 종장이 하겐 대화 `db_hagen/peace/0` 「(눈을 감겨 준다)」 / 종골의 물에 묻힌 종장이 하겐(`hagen_rote`)(`hagen_rote` 죽음(death_flags))<br>`dead_pim`을(를) 켜는 곳: 종골의 뱃사공 핌(`pim`)(`pim` 죽음) / 종골의 뱃사공 핌(`pim_pit`)(`pim_pit` 죽음) |
| 대화 선택지 | [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) |
| 예상 결과 | 조건이 다 맞으면 뱃사공 핌이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/drowned_bells.json:43` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [종골](../02_World_and_Maps/drowned_bells.md) |

## MX-102 종골의 뱃사공 핌(`pim_pit`): db_hagen_done + 꺼짐 db_bell_right + 꺼짐 db_bell_broken + 꺼짐 db_bell_sold + 꺼짐 dead_pim

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-102 |
| 목적 | 종골의 뱃사공 핌(`pim_pit`): db_hagen_done + 꺼짐 db_bell_right + 꺼짐 db_bell_broken + 꺼짐 db_bell_sold + 꺼짐 dead_pim |
| 시작 조건 | 종골. 켤 깃발: `db_hagen_done` · 끌 깃발: `db_bell_right`, `db_bell_broken`, `db_bell_sold`, `dead_pim` |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --flags=db_hagen_done --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`db_hagen_done`을(를) 켜는 곳: 물에 묻힌 종장이 하겐 대화 `db_hagen/peace/0` 「(눈을 감겨 준다)」 / 종골의 물에 묻힌 종장이 하겐(`hagen_rote`)(`hagen_rote` 죽음(death_flags))<br>`db_bell_right`을(를) 켜는 곳: 뱃사공 핌 대화 `db_pim_bell/right/0` 「(이름을 듣는다)」<br>`db_bell_broken`을(를) 켜는 곳: 뱃사공 핌 대화 `db_pim_bell/broken/0` 「(종추를 집어 든다)」<br>`db_bell_sold`을(를) 켜는 곳: 뱃사공 핌 대화 `db_pim_bell/sell/0` 「(돈을 받는다)」<br>`dead_pim`을(를) 켜는 곳: 종골의 뱃사공 핌(`pim`)(`pim` 죽음) / 종골의 뱃사공 핌(`pim_pit`)(`pim_pit` 죽음) |
| 대화 선택지 | [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) |
| 예상 결과 | 조건이 다 맞으면 뱃사공 핌이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/drowned_bells.json:56` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [종골](../02_World_and_Maps/drowned_bells.md) |

## MX-103 종골의 뱃사공 핌(`pim_after`): db_bell_right + db_bell_broken + 꺼짐 dead_pim

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-103 |
| 목적 | 종골의 뱃사공 핌(`pim_after`): db_bell_right + db_bell_broken + 꺼짐 dead_pim |
| 시작 조건 | 종골. 켤 깃발: `db_bell_right` · 끌 깃발: `dead_pim` |
| 빠른 시작 | `godot --path . -- --map=drowned_bells --level=3 --create=0 --flags=db_bell_right --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`db_bell_right`을(를) 켜는 곳: 뱃사공 핌 대화 `db_pim_bell/right/0` 「(이름을 듣는다)」<br>`db_bell_broken`을(를) 켜는 곳: 뱃사공 핌 대화 `db_pim_bell/broken/0` 「(종추를 집어 든다)」<br>`dead_pim`을(를) 켜는 곳: 종골의 뱃사공 핌(`pim`)(`pim` 죽음) / 종골의 뱃사공 핌(`pim_pit`)(`pim_pit` 죽음) |
| 대화 선택지 | [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) |
| 예상 결과 | 조건이 다 맞으면 뱃사공 핌이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/drowned_bells.json:69` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [종골](../02_World_and_Maps/drowned_bells.md) |

## MX-104 언덕길의 이세른 몰라스(`isern`): 꺼짐 isern_recruited + 꺼짐 dead_isern

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-104 |
| 목적 | 언덕길의 이세른 몰라스(`isern`): 꺼짐 isern_recruited + 꺼짐 dead_isern |
| 시작 조건 | 언덕길. 켤 깃발: 없음 · 끌 깃발: `isern_recruited`, `dead_isern` |
| 빠른 시작 | `godot --path . -- --map=ember_road --level=3 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`isern_recruited`을(를) 켜는 곳: 이세른 몰라스 대화 `recruit_isern/whole` 「세 줄이 다 모였어요. 이제 뭐라고 읽혀요?」 / 이세른 몰라스 대화 `recruit_isern_wagon/join` 「같은 방향이네요. 우연히.」<br>`dead_isern`을(를) 켜는 곳: 잿개울 골짜기의 이세른 몰라스(`isern`)(`isern` 죽음) |
| 대화 선택지 | [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) |
| 예상 결과 | 조건이 다 맞으면 이세른 몰라스이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`isern_recruited`) 그리고 꺼짐(`dead_isern`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/ember_road.json:89` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [언덕길](../02_World_and_Maps/ember_road.md) |

## MX-105 회색귀 옛 굴의 회색귀 두목 그루샥(`grushak`): goblins_resettled + 꺼짐 gw_grushak_guides + 꺼짐 dead_grushak

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-105 |
| 목적 | 회색귀 옛 굴의 회색귀 두목 그루샥(`grushak`): goblins_resettled + 꺼짐 gw_grushak_guides + 꺼짐 dead_grushak |
| 시작 조건 | 회색귀 옛 굴. 켤 깃발: `goblins_resettled` · 끌 깃발: `gw_grushak_guides`, `dead_grushak` |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --flags=goblins_resettled --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`goblins_resettled`을(를) 켜는 곳: 이야기꾼 니브 대화 `greyear_hollow/resettle` 「남쪽에 불탄 농가가 비어 있어요. 거기라면 살 수 있을 거예…」<br>`gw_grushak_guides`을(를) 켜는 곳: 회색귀 두목 그루샥 대화 `gw_grushak/way/0` 「앞장서 줘.」 / 회색귀 두목 그루샥 대화 `gw_grushak/way/1` 「우리는 정면으로 갈게. 너는 우물방에서 기다려.」<br>`dead_grushak`을(를) 켜는 곳: 잿개울 골짜기의 회색귀 두목 그루샥(`grushak`)(`grushak` 죽음) / 회색귀 옛 굴의 회색귀 두목 그루샥(`grushak`)(`grushak` 죽음) |
| 대화 선택지 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) |
| 예상 결과 | 조건이 다 맞으면 회색귀 두목 그루샥이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/greyear_warren.json:27` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## MX-106 회색귀 옛 굴의 회색귀 두목 그루샥(`grushak_well`): goblins_resettled + gw_grushak_guides + 꺼짐 dead_grushak

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-106 |
| 목적 | 회색귀 옛 굴의 회색귀 두목 그루샥(`grushak_well`): goblins_resettled + gw_grushak_guides + 꺼짐 dead_grushak |
| 시작 조건 | 회색귀 옛 굴. 켤 깃발: `goblins_resettled`, `gw_grushak_guides` · 끌 깃발: `dead_grushak` |
| 빠른 시작 | `godot --path . -- --map=greyear_warren --level=7 --create=0 --flags=goblins_resettled,gw_grushak_guides --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`goblins_resettled`을(를) 켜는 곳: 이야기꾼 니브 대화 `greyear_hollow/resettle` 「남쪽에 불탄 농가가 비어 있어요. 거기라면 살 수 있을 거예…」<br>`gw_grushak_guides`을(를) 켜는 곳: 회색귀 두목 그루샥 대화 `gw_grushak/way/0` 「앞장서 줘.」 / 회색귀 두목 그루샥 대화 `gw_grushak/way/1` 「우리는 정면으로 갈게. 너는 우물방에서 기다려.」<br>`dead_grushak`을(를) 켜는 곳: 잿개울 골짜기의 회색귀 두목 그루샥(`grushak`)(`grushak` 죽음) / 회색귀 옛 굴의 회색귀 두목 그루샥(`grushak`)(`grushak` 죽음) |
| 대화 선택지 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) |
| 예상 결과 | 조건이 다 맞으면 회색귀 두목 그루샥이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/greyear_warren.json:40` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |

## MX-107 저녁의 집 본원의 이렌 콜(`iren_guard`): 꺼짐 iren_recruited + 꺼짐 iren_withdrew

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-107 |
| 목적 | 저녁의 집 본원의 이렌 콜(`iren_guard`): 꺼짐 iren_recruited + 꺼짐 iren_withdrew |
| 시작 조건 | 저녁의 집 본원. 켤 깃발: 없음 · 끌 깃발: `iren_recruited`, `iren_withdrew` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`iren_recruited`을(를) 켜는 곳: 이렌 콜 대화 `recruit_iren_camp/join` 「그래요. 같이 가요.」<br>`iren_withdrew`을(를) 켜는 곳: 이렌 콜 대화 `iren_shelter_guard/stood_aside` 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 / 이렌 콜 대화 `iren_tithe/withdrew` 「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은 물어봤죠?」 |
| 대화 선택지 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_guard`) |
| 예상 결과 | 조건이 다 맞으면 이렌 콜이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`iren_recruited`) 그리고 꺼짐(`iren_withdrew`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/house_of_evening.json:445` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## MX-108 저녁의 집 본원의 이렌 콜(`iren`): iren_withdrew + 꺼짐 iren_recruited

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-108 |
| 목적 | 저녁의 집 본원의 이렌 콜(`iren`): iren_withdrew + 꺼짐 iren_recruited |
| 시작 조건 | 저녁의 집 본원. 켤 깃발: `iren_withdrew` · 끌 깃발: `iren_recruited` |
| 빠른 시작 | `godot --path . -- --map=house_of_evening --level=6 --create=0 --flags=iren_withdrew --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`iren_withdrew`을(를) 켜는 곳: 이렌 콜 대화 `iren_shelter_guard/stood_aside` 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 / 이렌 콜 대화 `iren_tithe/withdrew` 「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은 물어봤죠?」<br>`iren_recruited`을(를) 켜는 곳: 이렌 콜 대화 `recruit_iren_camp/join` 「그래요. 같이 가요.」 |
| 대화 선택지 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) |
| 예상 결과 | 조건이 다 맞으면 이렌 콜이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `iren_withdrew` 그리고 꺼짐(`iren_recruited`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/house_of_evening.json:456` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |

## MX-109 하루장터의 다리야(`dariya`): 꺼짐 lm_dariya_lost + 꺼짐 dead_dariya

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-109 |
| 목적 | 하루장터의 다리야(`dariya`): 꺼짐 lm_dariya_lost + 꺼짐 dead_dariya |
| 시작 조건 | 하루장터. 켤 깃발: 없음 · 끌 깃발: `lm_dariya_lost`, `dead_dariya` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_dariya_lost`을(를) 켜는 곳: 조합장 살로메 바인 대화 `lm_salome/sold/0` 「(금화를 챙긴다)」<br>`dead_dariya`을(를) 켜는 곳: 왕도 칼레단의 다리야(`dariya_square`)(`dariya_square` 죽음) / 왕도 칼레단의 다리야(`dariya_gate`)(`dariya_gate` 죽음) |
| 대화 선택지 | [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) |
| 예상 결과 | 조건이 다 맞으면 빚꾼 다리야이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/lent_market.json:31` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [하루장터](../02_World_and_Maps/lent_market.md) |

## MX-110 하루장터의 거간꾼 트릭(`trick`): 꺼짐 lm_heist_returned + 꺼짐 lm_trick_gone

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-110 |
| 목적 | 하루장터의 거간꾼 트릭(`trick`): 꺼짐 lm_heist_returned + 꺼짐 lm_trick_gone |
| 시작 조건 | 하루장터. 켤 깃발: 없음 · 끌 깃발: `lm_heist_returned`, `lm_trick_gone` |
| 빠른 시작 | `godot --path . -- --map=lent_market --level=6 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lm_heist_returned`을(를) 켜는 곳: 거간꾼 트릭 대화 `lm_trick/given/0` 「(골목을 떠난다)」 / 거간꾼 트릭 대화 `lm_trick/gift/0` 「(받는다)」<br>`lm_trick_gone`을(를) 켜는 곳: 조합장 살로메 바인 대화 `lm_salome/inform/0` 「(받는다)」 / 조합장 살로메 바인 대화 `lm_salome/giveback/0` 「(받는다)」 |
| 대화 선택지 | [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) |
| 예상 결과 | 조건이 다 맞으면 거간꾼 트릭이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/lent_market.json:57` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [하루장터](../02_World_and_Maps/lent_market.md) |

## MX-111 빛 없는 옥의 판사 로엔 하스트(`roen`): 꺼짐 lg_judge_free + 꺼짐 dead_lg_roen

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-111 |
| 목적 | 빛 없는 옥의 판사 로엔 하스트(`roen`): 꺼짐 lg_judge_free + 꺼짐 dead_lg_roen |
| 시작 조건 | 빛 없는 옥. 켤 깃발: 없음 · 끌 깃발: `lg_judge_free`, `dead_lg_roen` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lg_judge_free`을(를) 켜는 곳: 판사 로엔 하스트 대화 `lg_roen/come/0` 「배수로에서 봬요.」<br>`dead_lg_roen`을(를) 켜는 곳: 왕도 칼레단의 판사 로엔 하스트(`lg_face_roen`)(`lg_face_roen` 죽음) / 빛 없는 옥의 판사 로엔 하스트(`roen`)(`roen` 죽음) |
| 대화 선택지 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) |
| 예상 결과 | 조건이 다 맞으면 판사 로엔 하스트이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/lightless_gaol.json:182` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## MX-112 빛 없는 옥의 판사 로엔 하스트(`roen_wait`): lg_judge_free + 꺼짐 lg_gate_up + 꺼짐 dead_lg_roen

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-112 |
| 목적 | 빛 없는 옥의 판사 로엔 하스트(`roen_wait`): lg_judge_free + 꺼짐 lg_gate_up + 꺼짐 dead_lg_roen |
| 시작 조건 | 빛 없는 옥. 켤 깃발: `lg_judge_free` · 끌 깃발: `lg_gate_up`, `dead_lg_roen` |
| 빠른 시작 | `godot --path . -- --map=lightless_gaol --level=8 --create=0 --flags=lg_judge_free --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`lg_judge_free`을(를) 켜는 곳: 판사 로엔 하스트 대화 `lg_roen/come/0` 「배수로에서 봬요.」<br>`lg_gate_up`을(를) 켜는 곳: 빛 없는 옥 물체·장치 `storm_winch`(장치 작동)<br>`dead_lg_roen`을(를) 켜는 곳: 왕도 칼레단의 판사 로엔 하스트(`lg_face_roen`)(`lg_face_roen` 죽음) / 빛 없는 옥의 판사 로엔 하스트(`roen`)(`roen` 죽음) |
| 대화 선택지 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) |
| 예상 결과 | 조건이 다 맞으면 판사 로엔 하스트이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/lightless_gaol.json:195` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |

## MX-113 한낮 수도원의 치유사 유니(`yuni_eaves`): nh_yuni_free + 꺼짐 dead_nh_yuni

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-113 |
| 목적 | 한낮 수도원의 치유사 유니(`yuni_eaves`): nh_yuni_free + 꺼짐 dead_nh_yuni |
| 시작 조건 | 한낮 수도원. 켤 깃발: `nh_yuni_free` · 끌 깃발: `dead_nh_yuni` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --flags=nh_yuni_free --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`nh_yuni_free`을(를) 켜는 곳: 치유사 유니 대화 `nh_yuni/free/0` 「처마에서 보자.」<br>`dead_nh_yuni`을(를) 켜는 곳: 호박 평원의 치유사 유니(`yuni_mill`)(`yuni_mill` 죽음) / 한낮 수도원의 치유사 유니(`yuni_eaves`)(`yuni_eaves` 죽음) |
| 대화 선택지 | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) |
| 예상 결과 | 조건이 다 맞으면 견습 수사 유니이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/noonhold.json:104` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## MX-114 한낮 수도원의 치유사 유니(`yuni_cell`): 꺼짐 nh_yuni_free + 꺼짐 dead_nh_yuni

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-114 |
| 목적 | 한낮 수도원의 치유사 유니(`yuni_cell`): 꺼짐 nh_yuni_free + 꺼짐 dead_nh_yuni |
| 시작 조건 | 한낮 수도원. 켤 깃발: 없음 · 끌 깃발: `nh_yuni_free`, `dead_nh_yuni` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`nh_yuni_free`을(를) 켜는 곳: 치유사 유니 대화 `nh_yuni/free/0` 「처마에서 보자.」<br>`dead_nh_yuni`을(를) 켜는 곳: 호박 평원의 치유사 유니(`yuni_mill`)(`yuni_mill` 죽음) / 한낮 수도원의 치유사 유니(`yuni_eaves`)(`yuni_eaves` 죽음) |
| 대화 선택지 | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) |
| 예상 결과 | 조건이 다 맞으면 견습 수사 유니이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/noonhold.json:117` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## MX-115 한낮 수도원의 옛 원장 에드빈(`edwin_noon`): nh_edwin_free + nh_harun_down + 꺼짐 nh_mirrors_dark + 꺼짐 nh_mirror_broken + 꺼짐 dead_edwin_sorel

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-115 |
| 목적 | 한낮 수도원의 옛 원장 에드빈(`edwin_noon`): nh_edwin_free + nh_harun_down + 꺼짐 nh_mirrors_dark + 꺼짐 nh_mirror_broken + 꺼짐 dead_edwin_sorel |
| 시작 조건 | 한낮 수도원. 켤 깃발: `nh_edwin_free`, `nh_harun_down` · 끌 깃발: `nh_mirrors_dark`, `nh_mirror_broken`, `dead_edwin_sorel` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --flags=nh_edwin_free,nh_harun_down --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`nh_edwin_free`을(를) 켜는 곳: 옛 원장 에드빈 대화 `nh_edwin/free/0` 「정오의 방에서 봬요.」<br>`nh_harun_down`을(를) 켜는 곳: 원장 하룬 벨 대화 `nh_harun/yield/0` 「(일으켜 세워 데리고 나간다)」 / 한낮 수도원의 원장 하룬 벨(`abbot_harun`)(`abbot_harun` 죽음(death_flags))<br>`nh_mirrors_dark`을(를) 켜는 곳: 옛 원장 에드빈 대화 `nh_edwin_noon/cover/0` 「(받아 든다)」<br>`nh_mirror_broken`을(를) 켜는 곳: 옛 원장 에드빈 대화 `nh_edwin_noon/smash/0` 「(조각 하나를 집는다)」 / 한낮 수도원 물체·장치 `noon_great_mirror`(장치 작동)<br>`dead_edwin_sorel`을(를) 켜는 곳: 한낮 수도원의 옛 원장 에드빈(`edwin`)(`edwin` 죽음) / 한낮 수도원의 옛 원장 에드빈(`edwin_noon`)(`edwin_noon` 죽음) |
| 대화 선택지 | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) |
| 예상 결과 | 조건이 다 맞으면 옛 원장 에드빈이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/noonhold.json:156` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## MX-116 한낮 수도원의 숙사 지기 수사(`dorm_monk`): 꺼짐 nh_mirror_broken + 꺼짐 nh_monks_told

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-116 |
| 목적 | 한낮 수도원의 숙사 지기 수사(`dorm_monk`): 꺼짐 nh_mirror_broken + 꺼짐 nh_monks_told |
| 시작 조건 | 한낮 수도원. 켤 깃발: 없음 · 끌 깃발: `nh_mirror_broken`, `nh_monks_told` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`nh_mirror_broken`을(를) 켜는 곳: 옛 원장 에드빈 대화 `nh_edwin_noon/smash/0` 「(조각 하나를 집는다)」 / 한낮 수도원 물체·장치 `noon_great_mirror`(장치 작동)<br>`nh_monks_told`을(를) 켜는 곳: 한낮의 파수 수사 대화 `nh_monk/told/0` 「문을 열어 주세요. 아직 갇힌 사람이 있어요.」 |
| 대화 선택지 | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md)(`dorm_monk`) |
| 예상 결과 | 조건이 다 맞으면 숙사 지기 수사이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/noonhold.json:247` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## MX-117 한낮 수도원의 한낮의 파수 수사(`abbot_guard_0`): 꺼짐 nh_harun_down + 꺼짐 nh_monks_told

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-117 |
| 목적 | 한낮 수도원의 한낮의 파수 수사(`abbot_guard_0`): 꺼짐 nh_harun_down + 꺼짐 nh_monks_told |
| 시작 조건 | 한낮 수도원. 켤 깃발: 없음 · 끌 깃발: `nh_harun_down`, `nh_monks_told` |
| 빠른 시작 | `godot --path . -- --map=noonhold --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`nh_harun_down`을(를) 켜는 곳: 원장 하룬 벨 대화 `nh_harun/yield/0` 「(일으켜 세워 데리고 나간다)」 / 한낮 수도원의 원장 하룬 벨(`abbot_harun`)(`abbot_harun` 죽음(death_flags))<br>`nh_monks_told`을(를) 켜는 곳: 한낮의 파수 수사 대화 `nh_monk/told/0` 「문을 열어 주세요. 아직 갇힌 사람이 있어요.」 |
| 대화 선택지 | [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [한낮의 파수 수사](../03_NPC_Database/_groups.md#noonholdabbot_guard_0)(`abbot_guard_0`) |
| 예상 결과 | 조건이 다 맞으면 한낮의 파수 수사이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/noonhold.json:271` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |

## MX-118 일곱째 관문의 토르방 하르크(`torvan_waiting`): torvan_left + 꺼짐 torvan_daughter_woken + 꺼짐 seventh_anchor_cut

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-118 |
| 목적 | 일곱째 관문의 토르방 하르크(`torvan_waiting`): torvan_left + 꺼짐 torvan_daughter_woken + 꺼짐 seventh_anchor_cut |
| 시작 조건 | 일곱째 관문. 켤 깃발: `torvan_left` · 끌 깃발: `torvan_daughter_woken`, `seventh_anchor_cut` |
| 빠른 시작 | `godot --path . -- --map=seventh_gate --level=8 --create=0 --flags=torvan_left --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`torvan_left`을(를) 켜는 곳: 토르방 하르크 대화 `camp_torvan_act1/gone` 「경계 안에 당신 딸이 있어요. 혼자 가서 어떻게 찾을 건데요?」 / 토르방 하르크 대화 `camp_torvan_act2/leave_seized` 「짐을 쌌네요. 저녁의 집 때문이에요?」<br>`torvan_daughter_woken`을(를) 켜는 곳: 토르방 하르크 대화 `torvan_rine/woken` 「(뒤따라 뛴다)」 / 토르방 하르크 대화 `torvan_rine_alone/woken` 「(숨을 죽인다)」<br>`seventh_anchor_cut`을(를) 켜는 곳: 카스 엘스 대화 `seventh_anchor/cut` 「끊을게요. 전할 말 있어요?」 / 일곱째 관문의 카스 엘스(`kas`)(`kas` 죽음(death_flags)) |
| 대화 선택지 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) |
| 예상 결과 | 조건이 다 맞으면 토르방 하르크이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `torvan_left` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`seventh_anchor_cut`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/seventh_gate.json:845` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |

## MX-119 바르탄 영지의 티스 마르로우(`tis`): 꺼짐 tis_recruited + 꺼짐 dead_tis

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-119 |
| 목적 | 바르탄 영지의 티스 마르로우(`tis`): 꺼짐 tis_recruited + 꺼짐 dead_tis |
| 시작 조건 | 바르탄 영지. 켤 깃발: 없음 · 끌 깃발: `tis_recruited`, `dead_tis` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`tis_recruited`을(를) 켜는 곳: 티스 마르로우 대화 `recruit_tis_camp/join` 「그 솥, 다 저으면 같이 가자.」 / 티스 마르로우 대화 `tis_road/join` 「그냥 '같이 가자' 하면 돼.」<br>`dead_tis`을(를) 켜는 곳: 잿개울 골짜기의 티스 마르로우(`tis`)(`tis` 죽음) / 초소 지하 감방의 티스 마르로우(`tis`)(`tis` 죽음) |
| 대화 선택지 | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) |
| 예상 결과 | 조건이 다 맞으면 티스 마르로우이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/vartan_march.json:310` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## MX-120 바르탄 영지의 토르방 하르크(`torvan`): 꺼짐 torvan_recruited + 꺼짐 dead_torvan

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-120 |
| 목적 | 바르탄 영지의 토르방 하르크(`torvan`): 꺼짐 torvan_recruited + 꺼짐 dead_torvan |
| 시작 조건 | 바르탄 영지. 켤 깃발: 없음 · 끌 깃발: `torvan_recruited`, `dead_torvan` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`torvan_recruited`을(를) 켜는 곳: 토르방 하르크 대화 `recruit_torvan_march/join` 「밀가루가 아니라는 거, 우리 둘은 알죠. 같이 알아봐요.」 / 토르방 하르크 대화 `recruit_torvan_march/join_cold` 「그거면 돼요.」<br>`dead_torvan`을(를) 켜는 곳: 잿개울 골짜기의 토르방 하르크(`torvan`)(`torvan` 죽음) |
| 대화 선택지 | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) |
| 예상 결과 | 조건이 다 맞으면 토르방 하르크이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`torvan_recruited`) 그리고 꺼짐(`dead_torvan`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/vartan_march.json:321` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## MX-121 바르탄 영지의 브루나 오스케(`bruna`): 꺼짐 bruna_recruited + 꺼짐 dead_bruna

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-121 |
| 목적 | 바르탄 영지의 브루나 오스케(`bruna`): 꺼짐 bruna_recruited + 꺼짐 dead_bruna |
| 시작 조건 | 바르탄 영지. 켤 깃발: 없음 · 끌 깃발: `bruna_recruited`, `dead_bruna` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`bruna_recruited`을(를) 켜는 곳: 브루나 오스케 대화 `recruit_bruna/join` 「이제 갈 수 있겠어요?」 / 브루나 오스케 대화 `recruit_bruna_camp/cold` 「맞아요. 내가 했어요. 변명은 안 할게요.」<br>`dead_bruna`을(를) 켜는 곳: 잿개울 골짜기의 브루나 오스케(`bruna`)(`bruna` 죽음) |
| 대화 선택지 | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) |
| 예상 결과 | 조건이 다 맞으면 브루나 오스케이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`bruna_recruited`) 그리고 꺼짐(`dead_bruna`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/vartan_march.json:330` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## MX-122 바르탄 영지의 오르소 케인(`orso`): act1_odric_blackmailed + 꺼짐 orso_recruited

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-122 |
| 목적 | 바르탄 영지의 오르소 케인(`orso`): act1_odric_blackmailed + 꺼짐 orso_recruited |
| 시작 조건 | 바르탄 영지. 켤 깃발: `act1_odric_blackmailed` · 끌 깃발: `orso_recruited`, `orso_came` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --flags=act1_odric_blackmailed --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`act1_odric_blackmailed`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」<br>`orso_recruited`을(를) 켜는 곳: 오르소 케인 대화 `recruit_orso_camp/join` 「그럼 같이 가는 거지?」 |
| 대화 선택지 | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) |
| 예상 결과 | 조건이 다 맞으면 오르소 케인이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: `act1_odric_blackmailed` 그리고 꺼짐(`orso_recruited`) 그리고 꺼짐(`orso_came`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/vartan_march.json:365` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## MX-123 바르탄 영지의 이렌 콜(`iren`): 꺼짐 iren_withdrew + 꺼짐 iren_recruited + 꺼짐 act1_refugees_saved + 꺼짐 act1_odric_blackmailed + 꺼짐 iren_let_one_go + 꺼짐 iren_convoy_complete

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-123 |
| 목적 | 바르탄 영지의 이렌 콜(`iren`): 꺼짐 iren_withdrew + 꺼짐 iren_recruited + 꺼짐 act1_refugees_saved + 꺼짐 act1_odric_blackmailed + 꺼짐 iren_let_one_go + 꺼짐 iren_convoy_complete |
| 시작 조건 | 바르탄 영지. 켤 깃발: 없음 · 끌 깃발: `iren_withdrew`, `iren_recruited`, `act1_refugees_saved`, `act1_odric_blackmailed`, `iren_let_one_go`, `iren_convoy_complete` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`iren_withdrew`을(를) 켜는 곳: 이렌 콜 대화 `iren_shelter_guard/stood_aside` 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 / 이렌 콜 대화 `iren_tithe/withdrew` 「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은 물어봤죠?」<br>`iren_recruited`을(를) 켜는 곳: 이렌 콜 대화 `recruit_iren_camp/join` 「그래요. 같이 가요.」<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`act1_odric_blackmailed`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」<br>`iren_let_one_go`을(를) 켜는 곳: 이렌 콜 대화 `iren_convoy/let_go` 「풀어 줘요. 손녀 보고 싶다잖아요.」<br>`iren_convoy_complete`을(를) 켜는 곳: 이렌 콜 대화 `iren_convoy/complete` 「일으켜요. 일흔 명이라고 했으면 일흔 명이에요.」 |
| 대화 선택지 | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) |
| 예상 결과 | 조건이 다 맞으면 이렌 콜이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`iren_withdrew`) 그리고 꺼짐(`iren_recruited`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`iren_let_one_go`) 그리고 꺼짐(`iren_convoy_complete`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/vartan_march.json:405` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |

## MX-124 바르탄 영지의 저녁의 집 수사(`tithe_monk_0`): 꺼짐 iren_withdrew + 꺼짐 act1_refugees_saved + 꺼짐 act1_refugees_given + 꺼짐 act1_odric_blackmailed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | MX-124 |
| 목적 | 바르탄 영지의 저녁의 집 수사(`tithe_monk_0`): 꺼짐 iren_withdrew + 꺼짐 act1_refugees_saved + 꺼짐 act1_refugees_given + 꺼짐 act1_odric_blackmailed |
| 시작 조건 | 바르탄 영지. 켤 깃발: 없음 · 끌 깃발: `iren_withdrew`, `act1_refugees_saved`, `act1_refugees_given`, `act1_odric_blackmailed` |
| 빠른 시작 | `godot --path . -- --map=vartan_march --level=4 --create=0 --debug=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.<br>`iren_withdrew`을(를) 켜는 곳: 이렌 콜 대화 `iren_shelter_guard/stood_aside` 「당신이 데려온 사람들, 지금 닳고 있어요. 같이 보러 가요.」 / 이렌 콜 대화 `iren_tithe/withdrew` 「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은 물어봤죠?」<br>`act1_refugees_saved`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/leonic_defy` 「레오닉, 당신이 막아요. 당신 땅이기도 하잖아요.」 / 오드릭 바르탄 대화 `tithe_night/stand_down` 「칸을 하나 더 만들어요. 피난민을 무장시켜서 경계를 같이 지…」<br>`act1_refugees_given`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/given` 「좋아요. 이백에 하죠.」<br>`act1_odric_blackmailed`을(를) 켜는 곳: 오드릭 바르탄 대화 `tithe_night/blackmail` 「그 장부, 지금 내 손에 있어. 올해 헌납은 없어.」 |
| 대화 선택지 | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#vartan_marchtithe_monk_0)(`tithe_monk_0`) |
| 예상 결과 | 조건이 다 맞으면 저녁의 집 수사이(가) 나온다<br>하나라도 어긋나면 그렇지 않다 |
| 확인할 월드 상태 | 조건: 꺼짐(`iren_withdrew`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `requires`/`when`을 본다 |
| 원본 | `data/maps/vartan_march.json:416` |
| 미리 돌려 본 결과 | 엔진 자동 확인 없음 |
| 관련 문서 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
