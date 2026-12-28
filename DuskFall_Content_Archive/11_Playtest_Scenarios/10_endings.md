# 결말

시험 32개.

## EN-001 에필로그 world/walked_freed

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-001 |
| 목적 | 에필로그 world/walked_freed |
| 시작 조건 | 조건: (깃발 `act3_walked_away` 그리고 깃발 `house_kept_freed`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「당신들이 등불을 꺼 쉼터 사람들을 깨웠어도, 칼레단의 정원에는 왕을 기다리는 손님이 이미 충분했습니다. 당신들은 일곱 번째 종이 울리고 해가 멈추고 저녁이 걸어 」 |
| 확인할 월드 상태 | `flag` 켜짐<br>`flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:7` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: 없음 |

## EN-002 에필로그 world/walked

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-002 |
| 목적 | 에필로그 world/walked |
| 시작 조건 | 조건: 깃발 `act3_walked_away` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「당신들은 경계 밖에서 모두 지켜보았습니다. 일곱 번째 종이 울렸고, 해가 멈췄고, 저녁이 걸어 나왔습니다. 저녁은 서두르지 않고 몇 해에 걸쳐 변경을 덮었습니다.」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:8` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: x_walk |

## EN-003 에필로그 world/player_night

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-003 |
| 목적 | 에필로그 world/player_night |
| 시작 조건 | 조건: 깃발 `player_kept_endings` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「새 신은 하루를 닫아 주었습니다. 예전 여신보다 늘 조금 늦었습니다. 그 뒤로 사람들에게는 [slow]해 질 녘이면 손등을 쓰다듬는 버릇[/slow]이 생겼습니다」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:9` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: black, seat |

## EN-004 에필로그 world/player_endless

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-004 |
| 목적 | 에필로그 world/player_endless |
| 시작 조건 | 조건: 깃발 `player_erased_endings` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「새 신은 해를 놓아주지 않았습니다. 세상은 저녁에 멈췄고, 이제는 죽는 사람이 없습니다. 정원의 꽃잎은 떨어지고도 [fade]끝나지 않습니다.[/fade]」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:10` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: x_erase |

## EN-005 에필로그 world/king_god

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-005 |
| 목적 | 에필로그 world/king_god |
| 시작 조건 | 조건: 깃발 `act3_vesperon_caught_sun` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「왕은 신이 되었습니다. 해는 지평선 바로 위에서 영원히 멈췄고, 저녁은 경계를 넘어 세상 끝까지 번졌습니다. 이제는 죽는 사람도 없고, 자라는 아이도 없습니다. 」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:11` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: king |

## EN-006 에필로그 world/gentle

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-006 |
| 목적 | 에필로그 world/gentle |
| 시작 조건 | 조건: 깃발 `act3_rite_rewritten` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「해는 아주 천천히 졌습니다. 멈춰 있던 모든 사람에게 [gold]저녁 하나[/gold]가 주어졌습니다. 작별하기에 넉넉한 시간이라, 사람들은 밥을 먹고 화해하고 」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:12` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: x_rite |

## EN-007 에필로그 world/shattered

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-007 |
| 목적 | 에필로그 world/shattered |
| 시작 조건 | 조건: 깃발 `act3_gnomon_shattered` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「해는 [drop]한순간에 떨어졌습니다.[/drop] 칼레단과 경계 안의 모든 것이 15년을 한꺼번에 받았습니다. 재가 된 수도 위로 처음 바람이 불었습니다. 변경」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:13` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: leave, min, side |

## EN-008 에필로그 world/names_read

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-008 |
| 목적 | 에필로그 world/names_read |
| 시작 조건 | 조건: (깃발 `act3_sun_set_free` 그리고 깃발 `act3_vesperon_yielded`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「해가 지기 전에, 늙은 왕은 해시계탑 발코니에 서서 140년 치의 이름을 마지막으로 읽었습니다. 그리고 맨 끝에 자기 이름을 붙였습니다. 그 목소리는 도시 전체에」 |
| 확인할 월드 상태 | `flag` 켜짐<br>`flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:14` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: alt, solo, talk |

## EN-009 에필로그 world/sunset

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-009 |
| 목적 | 에필로그 world/sunset |
| 시작 조건 | 조건: 깃발 `act3_sun_set_free` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「마침내 해가 졌습니다. 그 밤 에셀모어의 하늘에는 15년 만에 [gold]별[/gold]이 떴습니다. 깨어난 사람 중 많은 이가 그 별을 보며 숨을 거두었고, 남」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:15` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: dead, fight, min_fight, side_fight |

## EN-010 에필로그 묶음 regions(장면 10개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-010 |
| 목적 | 에필로그 묶음 regions(장면 10개) |
| 시작 조건 | 결말 직전. 묶음 조건: 없음 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `gate_village`: (깃발 `act3_sun_set_free` 그리고 깃발 `seventh_anchor_cut`)<br>`gate_evening`: (깃발 `act3_rite_rewritten` 그리고 깃발 `seventh_anchor_kept` 그리고 아님 깃발 `seventh_anchor_cut`)<br>`sanctuary`: (깃발 `house_kept_freed` 그리고 (깃발 `act3_sun_set_free` 또는 깃발 `act3_rite_rewritten`))<br>`house_grows`: (깃발 `house_protected` 그리고 깃발 `world_endless`)<br>`greyears`: 깃발 `goblins_resettled`<br>`greyears_wake`: (깃발 `goblins_sold` 그리고 깃발 `act3_sun_set_free`)<br>`den_pup`: (깃발 `den_pup_promise` 그리고 (깃발 `act3_sun_set_free` 또는 깃발 `act3_rite_rewritten`))<br>`seventh_post`: (깃발 `tower_stood_down` 그리고 아님 깃발 `world_endless`)<br>`ashcloaks`: (깃발 `ashcloak_allied` 그리고 (깃발 `act3_sun_set_free` 또는 깃발 `act3_rite_rewritten`))<br>`mill`: (깃발 `act1_refugees_saved` 그리고 깃발 `world_sun_set`) |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 맞는 것을 모두, 많아야 4장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:17` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: ashcloaks, gate_evening, gate_village, greyears, mill, sanctuary, seventh_post |

## EN-011 에필로그 묶음 byroads(장면 31개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-011 |
| 목적 | 에필로그 묶음 byroads(장면 31개) |
| 시작 조건 | 결말 직전. 묶음 조건: 없음 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `fenel_mother`: (깃발 `fenel_mother_woke` 그리고 깃발 `world_sun_set`)<br>`fenel_name`: (깃발 `fenel_named` 그리고 깃발 `world_sun_set`)<br>`grushak_home`: (깃발 `gw_grushak_home` 그리고 아님 깃발 `dead_grushak` 그리고 (깃발 `act3_sun_set_free` 또는 깃발 `act3_rite_rewritten`))<br>`mio_bell`: (깃발 `mio_mother_keeps_bell` 그리고 (깃발 `act3_sun_set_free` 또는 깃발 `act3_rite_rewritten`))<br>`renna_voice`: (깃발 `renna_told` 그리고 아님 깃발 `dead_renna`)<br>`orel_beds`: (깃발 `orel_turned` 그리고 깃발 `world_sun_set`)<br>`db_bell`: (깃발 `db_bell_right` 그리고 깃발 `act3_sun_set_free`)<br>`nh_dark`: (깃발 `nh_mirrors_dark` 그리고 깃발 `act3_sun_set_free`)<br>`nh_bright`: (깃발 `nh_harun_kept` 그리고 아님 깃발 `nh_mirrors_dark` 그리고 아님 깃발 `nh_mirror_broken` 그리고 깃발 `act3_sun_set_free`)<br>`lm_free`: (깃발 `lm_market_freed`)<br>`lg_home`: (깃발 `lg_home` 그리고 깃발 `lg_saved_3`)<br>`gw_kids_wake`: (깃발 `gw_kids_moved` 그리고 깃발 `act3_sun_set_free`)<br>`gw_kids_worn`: (깃발 `gw_mother_burned` 그리고 아님 깃발 `gw_kids_moved` 그리고 깃발 `act3_sun_set_free`)<br>`sw_line`: (깃발 `sw_line_lit` 그리고 깃발 `act3_sun_set_free`)<br>`sw_ashore`: (깃발 `sw_ain_ashore` 그리고 깃발 `act3_sun_set_free`)<br>`cw_receipt`: (깃발 `cw_deal` 그리고 깃발 `act3_sun_set_free`)<br>`cw_cold`: (깃발 `dead_cw_captain` 그리고 깃발 `act3_sun_set_free`)<br>`ff_ferry`: (깃발 `ff_thaw` 그리고 깃발 `act3_sun_set_free` 그리고 아님 깃발 `dead_ff_hruna`)<br>`ff_name`: (깃발 `ff_thaw` 그리고 깃발 `dead_ff_hruna` 그리고 깃발 `act3_sun_set_free`)<br>`ff_still`: (깃발 `ff_left` 그리고 깃발 `act3_sun_set_free` 그리고 아님 깃발 `ff_thaw`)<br>`ff_wings`: (깃발 `ff_iskil_yes` 그리고 깃발 `act3_sun_set_free` 그리고 아님 깃발 `dead_iskil`)<br>`gs_sunrise`: (깃발 `gs_met` 그리고 깃발 `act3_sun_set_free` 그리고 아님 깃발 `dead_gs_vesna` 그리고 아님 깃발 `dead_gs_borun`)<br>`gs_empty_seat`: (깃발 `dead_gs_vesna` 그리고 깃발 `gs_met` 그리고 깃발 `act3_sun_set_free` 그리고 아님 깃발 `dead_gs_borun`)<br>`gs_rested`: (깃발 `gs_stopped` 그리고 깃발 `act3_sun_set_free` 그리고 아님 깃발 `gs_met` 그리고 아님 깃발 `dead_gs_borun`)<br>`gs_vote`: (깃발 `gs_nest_ok` 그리고 깃발 `act3_sun_set_free` 그리고 아님 깃발 `dead_gs_three`)<br>`nl_supper`: (깃발 `nl_names_free` 그리고 깃발 `nl_marthe_named` 그리고 깃발 `act3_sun_set_free` 그리고 아님 깃발 `dead_nl_marthe`)<br>`nl_foreclosed`: (깃발 `nl_belic_met` 그리고 깃발 `act3_sun_set_free` 그리고 아님 깃발 `nl_names_free` 그리고 아님 깃발 `nl_void` 그리고 아님 깃발 `nl_evicted` 그리고 아님 깃발 `dead_nl_belic`)<br>`nl_verdict`: (깃발 `nl_cornel_named` 그리고 아님 깃발 `dead_nl_cornel`)<br>`nl_patron`: (깃발 `nl_bookmark` 그리고 아님 깃발 `dead_nl_golem`)<br>`ma_book_closed`: (깃발 `ma_wrote`)<br>`ma_book_open`: (깃발 `ma_left_blank` 그리고 아님 깃발 `ma_wrote`) |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 맞는 것을 모두, 많아야 8장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:29` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: cw_cold, db_bell, fenel_mother, fenel_name, ff_wings, gs_sunrise, lg_home, lm_free, nh_dark, nl_patron, nl_verdict, sw_line |

## EN-012 에필로그 묶음 torvan(장면 10개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-012 |
| 목적 | 에필로그 묶음 torvan(장면 10개) |
| 시작 조건 | 결말 직전. 묶음 조건: 깃발 `torvan_recruited` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `torvan_walked`: 깃발 `torvan_walked_out`<br>`torvan_1`: (깃발 `torvan_left` 그리고 깃발 `world_sun_set`)<br>`torvan_2`: 깃발 `torvan_left`<br>`torvan_3`: (깃발 `torvan_held_gate` 그리고 깃발 `act3_rite_rewritten`)<br>`torvan_4`: (깃발 `torvan_held_gate` 그리고 깃발 `world_sun_set`)<br>`torvan_5`: (깃발 `torvan_held_gate` 그리고 깃발 `world_endless`)<br>`torvan_6`: (깃발 `torvan_stayed_with_rine` 그리고 깃발 `torvan_daughter_left` 그리고 깃발 `act3_gnomon_shattered`)<br>`torvan_7`: (깃발 `torvan_stayed_with_rine` 그리고 깃발 `world_sun_set`)<br>`torvan_8`: 깃발 `world_endless`<br>`torvan_9`: 앞의 것이 모두 맞지 않을 때 |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:62` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: torvan_1, torvan_7, torvan_8, torvan_9 |

## EN-013 에필로그 묶음 tis(장면 8개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-013 |
| 목적 | 에필로그 묶음 tis(장면 8개) |
| 시작 조건 | 결말 직전. 묶음 조건: 깃발 `tis_recruited` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `tis_walked`: 깃발 `tis_walked_out`<br>`tis_1`: 깃발 `tis_left`<br>`tis_2`: (깃발 `tis_last_lie` 그리고 깃발 `mark_spread_3` 그리고 깃발 `world_endless`)<br>`tis_3`: (깃발 `tis_mother_let_go` 그리고 깃발 `world_endless`)<br>`tis_4`: (깃발 `tis_curtain_opened` 그리고 깃발 `tis_family_together` 그리고 깃발 `world_sun_set`)<br>`tis_5`: (깃발 `tis_curtain_opened` 그리고 깃발 `world_sun_set`)<br>`tis_6`: (깃발 `tis_curtain_opened` 그리고 깃발 `world_endless`)<br>`tis_7`: 앞의 것이 모두 맞지 않을 때 |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:76` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: tis_1, tis_2, tis_4, tis_6, tis_7 |

## EN-014 에필로그 묶음 isern(장면 10개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-014 |
| 목적 | 에필로그 묶음 isern(장면 10개) |
| 시작 조건 | 결말 직전. 묶음 조건: 깃발 `isern_recruited` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `isern_walked`: 깃발 `isern_walked_out`<br>`isern_1`: (깃발 `isern_made_anchor` 그리고 깃발 `world_sun_set`)<br>`isern_2`: 깃발 `isern_made_anchor`<br>`isern_3`: (깃발 `isern_holds_angle` 그리고 깃발 `act3_rite_rewritten`)<br>`isern_4`: (깃발 `isern_holds_angle` 그리고 깃발 `world_sun_set`)<br>`isern_5`: (깃발 `isern_holds_angle` 그리고 깃발 `world_endless`)<br>`isern_6`: (깃발 `isern_took_heir` 그리고 깃발 `world_endless`)<br>`isern_7`: 깃발 `isern_took_heir`<br>`isern_8`: 깃발 `isern_fled_with_maren`<br>`isern_9`: 앞의 것이 모두 맞지 않을 때 |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:88` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: isern_1, isern_2, isern_6, isern_7, isern_8, isern_9 |

## EN-015 에필로그 묶음 bruna(장면 8개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-015 |
| 목적 | 에필로그 묶음 bruna(장면 8개) |
| 시작 조건 | 결말 직전. 묶음 조건: 깃발 `bruna_recruited` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `bruna_walked`: 깃발 `bruna_walked_out`<br>`bruna_1`: (깃발 `bruna_mantle_taken` 그리고 깃발 `act3_rite_rewritten`)<br>`bruna_2`: (깃발 `bruna_voice_embraced` 그리고 깃발 `bruna_put_down_bell` 그리고 깃발 `world_sun_set`)<br>`bruna_3`: (깃발 `bruna_voice_embraced` 그리고 깃발 `world_endless`)<br>`bruna_4`: (깃발 `bruna_rang_bell` 그리고 깃발 `world_sun_set`)<br>`bruna_5`: 깃발 `world_endless`<br>`bruna_mio`: 깃발 `mio_keeps_bell`<br>`bruna_6`: 앞의 것이 모두 맞지 않을 때 |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:102` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: bruna_1, bruna_3, bruna_4, bruna_5, bruna_6 |

## EN-016 에필로그 묶음 leonic(장면 8개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-016 |
| 목적 | 에필로그 묶음 leonic(장면 8개) |
| 시작 조건 | 결말 직전. 묶음 조건: 깃발 `leonic_recruited` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `leonic_walked`: 깃발 `leonic_walked_out`<br>`leonic_1`: (깃발 `leonic_lamp_out` 그리고 깃발 `world_sun_set`)<br>`leonic_2`: 깃발 `leonic_lamp_out`<br>`leonic_3`: (깃발 `leonic_opened_land` 그리고 깃발 `world_sun_set`)<br>`leonic_4`: 깃발 `leonic_opened_land`<br>`leonic_5`: (깃발 `leonic_kept_tithe` 그리고 깃발 `world_endless`)<br>`leonic_6`: 깃발 `leonic_kept_tithe`<br>`leonic_7`: 앞의 것이 모두 맞지 않을 때 |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:114` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: leonic_1, leonic_7 |

## EN-017 에필로그 묶음 sayra(장면 8개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-017 |
| 목적 | 에필로그 묶음 sayra(장면 8개) |
| 시작 조건 | 결말 직전. 묶음 조건: 깃발 `sayra_recruited` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `sayra_walked`: 깃발 `sayra_walked_out`<br>`sayra_1`: (깃발 `sayra_fought_last` 그리고 깃발 `world_sun_set`)<br>`sayra_2`: 깃발 `sayra_fought_last`<br>`sayra_3`: (깃발 `sayra_forgiven` 그리고 깃발 `world_sun_set`)<br>`sayra_4`: (깃발 `sayra_marok_accepts` 그리고 깃발 `world_sun_set`)<br>`sayra_5`: 깃발 `world_sun_set`<br>`sayra_6`: 깃발 `sayra_exiled`<br>`sayra_7`: 앞의 것이 모두 맞지 않을 때 |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:126` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: sayra_5, sayra_7 |

## EN-018 에필로그 묶음 orso(장면 8개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-018 |
| 목적 | 에필로그 묶음 orso(장면 8개) |
| 시작 조건 | 결말 직전. 묶음 조건: 깃발 `orso_recruited` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `orso_walked`: 깃발 `orso_walked_out`<br>`orso_1`: (깃발 `orso_given_to_house` 그리고 깃발 `world_sun_set`)<br>`orso_2`: 깃발 `orso_given_to_house`<br>`orso_3`: (깃발 `orso_sang_for_mother` 그리고 깃발 `world_sun_set`)<br>`orso_4`: (깃발 `orso_took_ring` 그리고 깃발 `world_sun_set`)<br>`orso_5`: (깃발 `orso_confessed` 그리고 깃발 `world_sun_set`)<br>`orso_6`: 깃발 `world_endless`<br>`orso_7`: 앞의 것이 모두 맞지 않을 때 |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:138` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: orso_3 |

## EN-019 에필로그 묶음 iren(장면 13개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-019 |
| 목적 | 에필로그 묶음 iren(장면 13개) |
| 시작 조건 | 결말 직전. 묶음 조건: (깃발 `iren_recruited` 또는 깃발 `iren_turned` 또는 깃발 `iren_freed_kept`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `iren_walked`: 깃발 `iren_walked_out`<br>`iren_1`: (깃발 `iren_made_anchor` 그리고 깃발 `world_sun_set`)<br>`iren_2`: 깃발 `iren_made_anchor`<br>`iren_3`: 깃발 `iren_kept_by_king`<br>`iren_4`: (깃발 `iren_begged_player` 그리고 깃발 `player_erased_endings`)<br>`iren_5`: 깃발 `iren_begged_player`<br>`iren_6_haskin`: (깃발 `iren_chose_end` 그리고 깃발 `world_sun_set` 그리고 깃발 `iren_let_one_go`)<br>`iren_6`: (깃발 `iren_chose_end` 그리고 깃발 `world_sun_set`)<br>`iren_7`: 깃발 `iren_chose_end`<br>`iren_8`: (깃발 `iren_fought_last` 그리고 깃발 `world_sun_set`)<br>`iren_9`: (깃발 `iren_turned` 그리고 깃발 `world_sun_set`)<br>`iren_10`: (깃발 `iren_freed_kept` 그리고 깃발 `world_sun_set`)<br>`iren_11`: 깃발 `iren_recruited` |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:150` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: iren_11, iren_8, iren_9 |

## EN-020 에필로그 묶음 love_torvan(장면 2개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-020 |
| 목적 | 에필로그 묶음 love_torvan(장면 2개) |
| 시작 조건 | 결말 직전. 묶음 조건: (깃발 `love_torvan` 그리고 깃발 `true_torvan` 그리고 아님 깃발 `ended_torvan` 그리고 아님 깃발 `torvan_left` 그리고 아님 깃발 `torvan_walked_out` 그리고 아님 깃발 `torvan_held_gate`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `love_torvan_sun`: 깃발 `world_sun_set`<br>`love_torvan_endless`: 깃발 `world_endless` |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:167` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: 없음 |

## EN-021 에필로그 묶음 love_tis(장면 2개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-021 |
| 목적 | 에필로그 묶음 love_tis(장면 2개) |
| 시작 조건 | 결말 직전. 묶음 조건: (깃발 `love_tis` 그리고 깃발 `true_tis` 그리고 아님 깃발 `ended_tis` 그리고 아님 깃발 `tis_left` 그리고 아님 깃발 `tis_walked_out` 그리고 아님 깃발 `tis_last_lie`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `love_tis_sun`: 깃발 `world_sun_set`<br>`love_tis_endless`: 깃발 `world_endless` |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:168` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: 없음 |

## EN-022 에필로그 묶음 love_isern(장면 2개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-022 |
| 목적 | 에필로그 묶음 love_isern(장면 2개) |
| 시작 조건 | 결말 직전. 묶음 조건: (깃발 `love_isern` 그리고 깃발 `true_isern` 그리고 아님 깃발 `ended_isern` 그리고 아님 깃발 `isern_left` 그리고 아님 깃발 `isern_walked_out` 그리고 아님 깃발 `isern_made_anchor` 그리고 아님 깃발 `isern_holds_angle` 그리고 아님 깃발 `isern_took_heir` 그리고 아님 깃발 `isern_fled_with_maren`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `love_isern_sun`: 깃발 `world_sun_set`<br>`love_isern_endless`: 깃발 `world_endless` |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:169` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: 없음 |

## EN-023 에필로그 묶음 love_bruna(장면 2개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-023 |
| 목적 | 에필로그 묶음 love_bruna(장면 2개) |
| 시작 조건 | 결말 직전. 묶음 조건: (깃발 `love_bruna` 그리고 깃발 `true_bruna` 그리고 아님 깃발 `ended_bruna` 그리고 아님 깃발 `bruna_left` 그리고 아님 깃발 `bruna_walked_out` 그리고 아님 깃발 `bruna_mantle_taken`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `love_bruna_sun`: 깃발 `world_sun_set`<br>`love_bruna_endless`: 깃발 `world_endless` |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:170` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: 없음 |

## EN-024 에필로그 묶음 love_leonic(장면 2개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-024 |
| 목적 | 에필로그 묶음 love_leonic(장면 2개) |
| 시작 조건 | 결말 직전. 묶음 조건: (깃발 `love_leonic` 그리고 깃발 `true_leonic` 그리고 아님 깃발 `ended_leonic` 그리고 아님 깃발 `leonic_left` 그리고 아님 깃발 `leonic_walked_out` 그리고 아님 깃발 `leonic_lamp_out`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `love_leonic_sun`: 깃발 `world_sun_set`<br>`love_leonic_endless`: 깃발 `world_endless` |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:171` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: 없음 |

## EN-025 에필로그 묶음 love_iren(장면 2개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-025 |
| 목적 | 에필로그 묶음 love_iren(장면 2개) |
| 시작 조건 | 결말 직전. 묶음 조건: (깃발 `love_iren` 그리고 깃발 `true_iren` 그리고 아님 깃발 `ended_iren` 그리고 아님 깃발 `iren_left` 그리고 아님 깃발 `iren_walked_out` 그리고 아님 깃발 `iren_kept_by_king` 그리고 아님 깃발 `iren_made_anchor`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `love_iren_sun`: (깃발 `iren_chose_end` 그리고 깃발 `world_sun_set`)<br>`love_iren_endless`: 깃발 `world_endless` |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:172` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: 없음 |

## EN-026 에필로그 묶음 love_sayra(장면 2개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-026 |
| 목적 | 에필로그 묶음 love_sayra(장면 2개) |
| 시작 조건 | 결말 직전. 묶음 조건: (깃발 `love_sayra` 그리고 깃발 `true_sayra` 그리고 아님 깃발 `ended_sayra` 그리고 아님 깃발 `sayra_left` 그리고 아님 깃발 `sayra_walked_out` 그리고 아님 깃발 `sayra_fought_last`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `love_sayra_sun`: 깃발 `world_sun_set`<br>`love_sayra_endless`: 깃발 `world_endless` |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:173` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: 없음 |

## EN-027 에필로그 묶음 love_orso(장면 2개)

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-027 |
| 목적 | 에필로그 묶음 love_orso(장면 2개) |
| 시작 조건 | 결말 직전. 묶음 조건: (깃발 `love_orso` 그리고 깃발 `true_orso` 그리고 아님 깃발 `ended_orso` 그리고 아님 깃발 `orso_left` 그리고 아님 깃발 `orso_walked_out` 그리고 아님 깃발 `orso_given_to_house`) |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 없음 |
| 행동 | 장면마다 `--flags=`에 그 조건의 깃발을 더해 연다. |
| 대화 선택지 | 없음 |
| 예상 결과 | `love_orso_sun`: 깃발 `world_sun_set`<br>`love_orso_endless`: 깃발 `world_endless` |
| 확인할 월드 상태 | 조건 표와 같은 장면이 나온다. 위에서부터 처음 맞는 한 장 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | `scripts/rules/epilogue.gd`의 고르는 차례를 본다 |
| 원본 | `data/content/epilogue.json:174` |
| 미리 돌려 본 결과 | 시뮬레이션 16개에서 나온 장면: 없음 |

## EN-028 에필로그 last/full

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-028 |
| 목적 | 에필로그 last/full |
| 시작 조건 | 조건: 깃발 `act3_player_caught_sun` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「당신의 손등에는 이제 반원이 아니라 [gold]온전한 원[/gold]이 있습니다. 해 질 녘이면 그 자리가 따뜻해집니다. 세상의 모든 저녁이 그 손안에 있습니다.」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:176` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: black, seat, x_erase |

## EN-029 에필로그 last/ash

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-029 |
| 목적 | 에필로그 last/ash |
| 시작 조건 | 조건: 깃발 `mark_ash_fallen` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「당신이 손을 폈을 때 낙인은 이미 재가 되어 떨어진 뒤였습니다. 손등에는 흉터조차 남지 않았습니다. 그래도 가끔 해 질 녘이면, 당신은 [slow]그 자리를 쓰다」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:177` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: 없음 |

## EN-030 에필로그 last/walked

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-030 |
| 목적 | 에필로그 last/walked |
| 시작 조건 | 조건: 깃발 `act3_walked_away` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「당신의 손등에 있는 반원은 사라지지 않았습니다. 해가 멈춘 쪽을 볼 때마다 조금 따뜻해집니다. 당신은 [slow]그쪽을 잘 보지 않습니다.[/slow]」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:178` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: x_walk |

## EN-031 에필로그 last/endless

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-031 |
| 목적 | 에필로그 last/endless |
| 시작 조건 | 조건: 깃발 `world_endless` |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=flag,world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「세상의 저녁은 끝나지 않고, 당신 손등의 반원은 늘 조금 따뜻합니다. [gold]해[/gold]가 거기 걸려 있는 한, [slow]앞으로도 그럴 겁니다.[/slo」 |
| 확인할 월드 상태 | `flag` 켜짐 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:179` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: king |

## EN-032 에필로그 last/scar

| 항목 | 내용 |
| --- | --- |
| 테스트 ID | EN-032 |
| 목적 | 에필로그 last/scar |
| 시작 조건 | 조건: 앞의 것이 모두 맞지 않을 때 |
| 빠른 시작 | `godot --path . -- --map=gnomon --level=11 --create=0 --flags=world_sun_set --epilogue=1` |
| 필요한 캐릭터·아이템 | 마지막 종 앞의 저장 하나로 여러 결말을 본다 |
| 행동 | 위 명령으로 글만 먼저 본다.<br>다른 조건이 없을 때 나오는 장면이다. |
| 대화 선택지 | [결말 흐름도](../09_Story_Flowcharts/endings.md)의 화살표를 따른다 |
| 예상 결과 | 첫 문장: 「해가 지던 그 밤, 당신의 손등에서 반원이 재가 되어 떨어졌습니다. 그 자리에는 작은 흉터 하나만 남았습니다. 가늘게 그어진 것이 [slow]꼭 지평선처럼 생겼습」 |
| 확인할 월드 상태 | 없음 |
| 후속 콘텐츠 | 없음 |
| 실패 시 확인할 사항 | 묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다 |
| 원본 | `data/content/epilogue.json:180` |
| 미리 돌려 본 결과 | 나온 시뮬레이션: alt, dead, fight, leave, min, min_fight, side, side_fight, solo, talk, x_rite |
