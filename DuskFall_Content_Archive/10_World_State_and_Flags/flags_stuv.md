# 깃발 — STUV

480개

## sandbox_plate

이야기 깃발 · **사용되지 않음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꾸는 것 없음

## saw_dusk_wolf

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 늑대 시체 `dusk_wolf_corpse` (살펴보기 성공) · `data/maps/ashbrook_vale.json:1370`
- 바꿈: 퀘스트 [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) — 퀘스트 단계 dusk_wolf

## saw_iren_pause

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [house_outpost/greet](../04_Dialogue_Database/house_outpost.md#node-greet) · `data/dialogues/house_outpost.json:30`
- 켬: 대화 [iren_tithe/greet](../04_Dialogue_Database/iren_tithe.md#node-greet) · `data/dialogues/iren_tithe.json:9`
- 바꿈: 대화 [house_outpost/greet](../04_Dialogue_Database/house_outpost.md#node-greet) 선택지 5 — 선택지 조건

## sayra_asked

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, king, min, seat, side, talk, x_rite, x_walk

- 켬: 대화 [recruit_sayra/refuse](../04_Dialogue_Database/recruit_sayra.md#node-refuse) 「같이 가자.」 (조건 `sayra_glove`) · `data/dialogues/recruit_sayra.json:30`
- 바꿈: 대화 [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) — 시작 노드 갈림(morning)

## sayra_cast_cloak

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_sayra_act3/cast](../04_Dialogue_Database/camp_sayra_act3.md#node-cast) 「태워 버려.」 (조건 꺼짐(`dead_marok`)) · `data/dialogues/camp_sayra_act3.json:16`
- 바꿈: 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 시작 노드 갈림(after_cast)
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 cloak (완료)

## sayra_confessed_player

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_walk

- 켬: 대화 [sayra_gate/comfort](../04_Dialogue_Database/sayra_gate.md#node-comfort) 「네 잘못 아니야.」 · `data/dialogues/sayra_gate.json:162`
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 told_me

## sayra_confessed_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sayra_gate/forgive](../04_Dialogue_Database/sayra_gate.md#node-forgive) 「토르방, 그 손을 놓게 만든 건 당신이 닫던 문이에요.」 (조건 [동행: torvan]; 설득(매력) DC 14 성공) · `data/dialogues/sayra_gate.json:126`
- 켬: 대화 [sayra_gate/cold](../04_Dialogue_Database/sayra_gate.md#node-cold) 「토르방, 그 손을 놓게 만든 건 당신이 닫던 문이에요.」 (조건 [동행: torvan]; 설득(매력) DC 14 실패) · `data/dialogues/sayra_gate.json:148`
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 바꿈: 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 told_torvan

## sayra_exiled

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [marok_camp/exiled](../04_Dialogue_Database/marok_camp.md#node-exiled) 「숨기려면 숨길 수 있었어요. 제 발로 와서 당신한테 제일 먼저 보인 거예요.」 (조건 [동행: sayra] 그리고 꺼짐(`sayra_marok_accepts`) 그리고 꺼짐(`sayra_exiled`) 그리고 `sayra_will_tell`; 설득(매력) DC 12 실패) · `data/dialogues/marok_camp.json:30`
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 바꿈: 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 exiled
- 바꿈: 에필로그 `sayra/sayra_6` — 에필로그 장면
- 바꿈: 사건 장부 `d_sayra_exiled` — 사건 장부

## sayra_forgiven

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sayra_gate/forgive](../04_Dialogue_Database/sayra_gate.md#node-forgive) 「토르방, 그 손을 놓게 만든 건 당신이 닫던 문이에요.」 (조건 [동행: torvan]; 설득(매력) DC 14 성공) · `data/dialogues/sayra_gate.json:130`
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 바꿈: 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 forgiven
- 바꿈: 에필로그 `sayra/sayra_3` — 에필로그 장면

## sayra_fought_last

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sayra_last/fight](../04_Dialogue_Database/sayra_last.md#node-fight) 「사이라. 나는 끝을 남길 거야. 믿어 줘.」 (설득(매력) DC 16 실패) · `data/dialogues/sayra_last.json:93`
- 바꿈: [해시계탑](../02_World_and_Maps/gnomon.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra_foe`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 fought (완료)
- 바꿈: 에필로그 `sayra/sayra_1` — 에필로그 장면
- 바꿈: 에필로그 `sayra/sayra_2` — 에필로그 장면
- 바꿈: 에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함)

## sayra_glove

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_sayra/greet](../04_Dialogue_Database/recruit_sayra.md#node-greet) · `data/dialogues/recruit_sayra.json:10`
- 바꿈: 대화 [recruit_sayra/greet](../04_Dialogue_Database/recruit_sayra.md#node-greet) 선택지 2 — 선택지 조건

## sayra_kept_rine_secret

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sayra_gate/kept](../04_Dialogue_Database/sayra_gate.md#node-kept) 「아무한테도 말 안 할게.」 · `data/dialogues/sayra_gate.json:176`
- 바꿈: 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 kept_rine

## sayra_left

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함)

## sayra_let_go_revealed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_walk

- 켬: 대화 [sayra_gate/know](../04_Dialogue_Database/sayra_gate.md#node-know) 「아는 애야?」 · `data/dialogues/sayra_gate.json:52`
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 바꿈: 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [sayra_last/greet](../04_Dialogue_Database/sayra_last.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 let_go

## sayra_lowered_bow

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sayra_last/lower](../04_Dialogue_Database/sayra_last.md#node-lower) 「사이라. 나는 끝을 남길 거야. 믿어 줘.」 (설득(매력) DC 16 성공) · `data/dialogues/sayra_last.json:79`
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 lowered (완료)

## sayra_marok_accepts

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [marok_camp/accepts](../04_Dialogue_Database/marok_camp.md#node-accepts) 「숨기려면 숨길 수 있었어요. 제 발로 와서 당신한테 제일 먼저 보인 거예요.」 (조건 [동행: sayra] 그리고 꺼짐(`sayra_marok_accepts`) 그리고 꺼짐(`sayra_exiled`) 그리고 `sayra_will_tell`; 설득(매력) DC 12 성공) · `data/dialogues/marok_camp.json:27`
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건
- 바꿈: 대화 [camp_sayra_act2/greet](../04_Dialogue_Database/camp_sayra_act2.md#node-greet) 선택지 6 — 선택지 조건
- 바꿈: 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 accepted
- 바꿈: 에필로그 `sayra/sayra_4` — 에필로그 장면

## sayra_met

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [ashcloak_ambush/greet](../04_Dialogue_Database/ashcloak_ambush.md#node-greet) · `data/dialogues/ashcloak_ambush.json:26`
- 켬: 대화 [recruit_sayra/greet](../04_Dialogue_Database/recruit_sayra.md#node-greet) · `data/dialogues/recruit_sayra.json:10`
- 바꾸는 것 없음

## sayra_recognized_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_sayra_act1/torvan](../04_Dialogue_Database/camp_sayra_act1.md#node-torvan) 「토르방이 일곱째 관문 경비병이었대.」 (조건 [동행: torvan] 그리고 `sayra_told_origin`) · `data/dialogues/camp_sayra_act1.json:16`
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 face

## sayra_recruited

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, king, min, seat, side, talk, x_rite, x_walk

- 켬: 대화 [recruit_sayra/join](../04_Dialogue_Database/recruit_sayra.md#node-join) 「이제 같이 갈래?」 (조건 꺼짐([마음이 상함(호감 0 미만): sayra])) · `data/dialogues/recruit_sayra.json:52`
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 시작
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 joined
- 바꿈: 에필로그 `sayra` — 에필로그 묶음 sayra

## sayra_secret_kept

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_sayra_act1/kept](../04_Dialogue_Database/camp_sayra_act1.md#node-kept) 「말하지 마. 네 일이잖아.」 · `data/dialogues/camp_sayra_act1.json:14`
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 secret

## sayra_told_origin

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_sayra_act1/origin](../04_Dialogue_Database/camp_sayra_act1.md#node-origin) 「어디 출신이야?」 · `data/dialogues/camp_sayra_act1.json:15`
- 바꿈: 대화 [camp_sayra_act1/greet](../04_Dialogue_Database/camp_sayra_act1.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 origin

## sayra_took_oath

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, king, min, seat, side, talk, x_rite, x_walk

- 켬: 대화 [camp_sayra_act3/oath](../04_Dialogue_Database/camp_sayra_act3.md#node-oath) 「명령이잖아. 지켜도 돼.」 (조건 꺼짐(`dead_marok`)) · `data/dialogues/camp_sayra_act3.json:15`
- 바꿈: 대화 [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) — 시작 노드 갈림(after_oath)
- 바꿈: 대화 [sayra_last](../04_Dialogue_Database/sayra_last.md) — 이어지는 장면 조건
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 oath
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 end_oath_set (완료)
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 end_oath_endless (완료)

## sayra_walked_out

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [clash_sayra_bruna/goes](../04_Dialogue_Database/clash_sayra_bruna.md#node-goes) 「돌아온 놈 때문에 이러는 거 알아. 안 돌아온 놈들도 보고 가.」 (조건 [동료 반감 −3 이하: sayra]; 설득(매력) DC 16 실패) · `data/dialogues/clash_sayra_bruna.json:297`
- 켬: 대화 [favor_sayra/last_0](../04_Dialogue_Database/favor_sayra.md#node-last_0) 「잘 봤어. 너는 맞게 본 거야.」 · `data/dialogues/favor_sayra.json:201`
- 켬: 대화 [favor_sayra/last_1](../04_Dialogue_Database/favor_sayra.md#node-last_1) 「다음에 만나면?」 · `data/dialogues/favor_sayra.json:219`
- 바꿈: 에필로그 `sayra/sayra_walked` — 에필로그 장면
- 바꿈: 에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함)

## sayra_will_tell

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_sayra_act1/will_tell](../04_Dialogue_Database/camp_sayra_act1.md#node-will_tell) 「네 입으로 말해. 숨기다 들키면 더 아파.」 (설득(매력) DC 13 성공) · `data/dialogues/camp_sayra_act1.json:12`
- 바꿈: 대화 [marok_camp/sayra](../04_Dialogue_Database/marok_camp.md#node-sayra) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 will_tell

## sd_bottle

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_wall/found](../04_Dialogue_Database/sd_wall.md#node-found) 선택지 1 「(병을 챙긴다)」 (조건 `sd_c_vello` 그리고 `sd_c_harl` 그리고 `sd_c_ama`) · `data/dialogues/sd_wall.json:108`
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(bottle)
- 바꿈: 대화 [sd_harl/after](../04_Dialogue_Database/sd_harl.md#node-after) 선택지 2 — 선택지 조건
- 바꿈: 대화 [sd_wall](../04_Dialogue_Database/sd_wall.md) — 자리 대화 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 bottle

## sd_c_ama

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_ama/tell](../04_Dialogue_Database/sd_ama.md#node-tell) 「(금화 한 닢을 준다)」 (금화 1 지불) · `data/dialogues/sd_ama.json:58`
- 바꿈: 대화 [sd_ama](../04_Dialogue_Database/sd_ama.md) — 시작 노드 갈림(after)
- 바꿈: 대화 [sd_wall/wall](../04_Dialogue_Database/sd_wall.md#node-wall) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 ama

## sd_c_bomi

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_bomi/sold](../04_Dialogue_Database/sd_bomi.md#node-sold) 「미안. 어제 일이 기억 안 나.」 · `data/dialogues/sd_bomi.json:62`
- 바꿈: 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(wait)
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 bomi

## sd_c_harl

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_harl/tell](../04_Dialogue_Database/sd_harl.md#node-tell) 「제가 뭘 했는지 말해 주세요.」 · `data/dialogues/sd_harl.json:50`
- 바꿈: 대화 [sd_harl](../04_Dialogue_Database/sd_harl.md) — 시작 노드 갈림(after)
- 바꿈: 대화 [sd_wall/wall](../04_Dialogue_Database/sd_wall.md#node-wall) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 harl

## sd_c_vello

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_vello/sd_ledger](../04_Dialogue_Database/lm_vello.md#node-sd_ledger) 「어제 제가 뭘 했어요?」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 `sd_sold`) · `data/dialogues/lm_vello.json:16`
- 바꿈: 대화 [sd_wall/wall](../04_Dialogue_Database/sd_wall.md#node-wall) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 vello

## sd_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_vello/sd_turnin](../04_Dialogue_Database/lm_vello.md#node-sd_turnin) 「(카야의 모래병을 올려놓는다)」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 `sd_bottle` 그리고 꺼짐(`sd_done`)) · `data/dialogues/lm_vello.json:17`
- 켬: 대화 [sd_bomi/give](../04_Dialogue_Database/sd_bomi.md#node-give) 「(병을 준다)」 · `data/dialogues/sd_bomi.json:115`
- 켬: 대화 [sd_harl/kaya](../04_Dialogue_Database/sd_harl.md#node-kaya) 「(카야의 모래병을 준다)」 (조건 `sd_bottle` 그리고 꺼짐(`sd_done`)) · `data/dialogues/sd_harl.json:166`
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sd_harl/after](../04_Dialogue_Database/sd_harl.md#node-after) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sd_wall](../04_Dialogue_Database/sd_wall.md) — 자리 대화 조건(꺼져 있어야 함)

## sd_given_guild

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_vello/sd_turnin](../04_Dialogue_Database/lm_vello.md#node-sd_turnin) 「(카야의 모래병을 올려놓는다)」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 `sd_bottle` 그리고 꺼짐(`sd_done`)) · `data/dialogues/lm_vello.json:17`
- 바꿈: 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(cold)
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 guild (완료)

## sd_given_harl

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_harl/kaya](../04_Dialogue_Database/sd_harl.md#node-kaya) 「(카야의 모래병을 준다)」 (조건 `sd_bottle` 그리고 꺼짐(`sd_done`)) · `data/dialogues/sd_harl.json:162`
- 바꿈: 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(cold)
- 바꿈: 대화 [sd_harl](../04_Dialogue_Database/sd_harl.md) — 시작 노드 갈림(done)
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 harl_end (완료)

## sd_given_kaya

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_bomi/give](../04_Dialogue_Database/sd_bomi.md#node-give) 「(병을 준다)」 · `data/dialogues/sd_bomi.json:111`
- 바꿈: 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(happy)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sd_kaya_still` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sd_kaya` — 굳은 사람·장면 인물 등장 조건
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 kaya (완료)

## sd_harl_paid

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_harl/after](../04_Dialogue_Database/sd_harl.md#node-after) 선택지 1 「(금화 마흔 닢을 준다)」 (금화 40 지불) · `data/dialogues/sd_harl.json:113`
- 바꿈: 대화 [sd_harl](../04_Dialogue_Database/sd_harl.md) — 시작 노드 갈림(done)

## sd_note

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_wake/note](../04_Dialogue_Database/sd_wake.md#node-note) 선택지 1 「(쪽지를 접어 넣는다)」 · `data/dialogues/sd_wake.json:72`
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 wake

## sd_sold

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_vello/sell_sure](../04_Dialogue_Database/lm_vello.md#node-sell_sure) 선택지 1 「(병을 본다)」 (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`sd_sold`)) · `data/dialogues/lm_vello.json:15`
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sd_wake](../04_Dialogue_Database/sd_wake.md) — 이어지는 장면 조건
- 바꿈: 대화 [sd_wall](../04_Dialogue_Database/sd_wall.md) — 자리 대화 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [하를](../03_NPC_Database/lent_market__sd_harl.md)(`sd_harl`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [밥집 주인](../03_NPC_Database/lent_market__sd_ama.md)(`sd_ama`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md)의 [보미](../03_NPC_Database/lent_market__sd_bomi.md)(`sd_bomi`) — 인물·적 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sd_kaya_still` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [하루장터](../02_World_and_Maps/lent_market.md) 살펴보기 벽의 분필 글씨 `sd_wall` — 살펴보기 조건
- 바꿈: 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 시작

## sd_sorry

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_harl/sorry](../04_Dialogue_Database/sd_harl.md#node-sorry) 「미안해요.」 · `data/dialogues/sd_harl.json:79`
- 바꾸는 것 없음

## seen_ashcloak_ambush

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) (대화가 한 번 열림) · `data/dialogues/ashcloak_ambush.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_ashcloak_hunt

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) (대화가 한 번 열림) · `data/dialogues/ashcloak_hunt.json:1`
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건

## seen_bruna_bell

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, min, min_fight, seat, side, side_fight, x_rite

- 켬: 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) (대화가 한 번 열림) · `data/dialogues/bruna_bell.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_bruna_high_priest

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: x_walk

- 켬: 대화 [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md) (대화가 한 번 열림) · `data/dialogues/bruna_high_priest.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_calledan_arrival

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [calledan_arrival](../04_Dialogue_Database/calledan_arrival.md) (대화가 한 번 열림) · `data/dialogues/calledan_arrival.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_calledan_factions

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [calledan_factions](../04_Dialogue_Database/calledan_factions.md) (대화가 한 번 열림) · `data/dialogues/calledan_factions.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_cloister_song

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, x_rite, x_walk

- 켬: 대화 [cloister_song](../04_Dialogue_Database/cloister_song.md) (대화가 한 번 열림) · `data/dialogues/cloister_song.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_db_arrive

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_arrive](../04_Dialogue_Database/db_arrive.md) (대화가 한 번 열림) · `data/dialogues/db_arrive.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_db_hagen

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) (대화가 한 번 열림) · `data/dialogues/db_hagen.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_debt_collector

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md) (대화가 한 번 열림) · `data/dialogues/debt_collector.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_gw_mother

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md) (대화가 한 번 열림) · `data/dialogues/gw_mother.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_iren_convoy

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: dead, leave

- 켬: 대화 [iren_convoy](../04_Dialogue_Database/iren_convoy.md) (대화가 한 번 열림) · `data/dialogues/iren_convoy.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_iren_hospice

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, king, seat, solo, talk, x_rite, x_walk

- 켬: 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) (대화가 한 번 열림) · `data/dialogues/iren_hospice.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_iren_last

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: dead

- 켬: 대화 [iren_last](../04_Dialogue_Database/iren_last.md) (대화가 한 번 열림) · `data/dialogues/iren_last.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_iren_shelter_guard

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md) (대화가 한 번 열림) · `data/dialogues/iren_shelter_guard.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_isern_letter

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [isern_letter](../04_Dialogue_Database/isern_letter.md) (대화가 한 번 열림) · `data/dialogues/isern_letter.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_isern_maren

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [isern_maren](../04_Dialogue_Database/isern_maren.md) (대화가 한 번 열림) · `data/dialogues/isern_maren.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_isern_observatory_door

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [isern_observatory_door](../04_Dialogue_Database/isern_observatory_door.md) (대화가 한 번 열림) · `data/dialogues/isern_observatory_door.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_lamplighter_bells

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md) (대화가 한 번 열림) · `data/dialogues/lamplighter_bells.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_last_bell

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite

- 켬: 대화 [last_bell](../04_Dialogue_Database/last_bell.md) (대화가 한 번 열림) · `data/dialogues/last_bell.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_lg_after

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_after](../04_Dialogue_Database/lg_after.md) (대화가 한 번 열림) · `data/dialogues/lg_after.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_lg_descend

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lg_descend](../04_Dialogue_Database/lg_descend.md) (대화가 한 번 열림) · `data/dialogues/lg_descend.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_lg_well

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [lg_well](../04_Dialogue_Database/lg_well.md) (대화가 한 번 열림) · `data/dialogues/lg_well.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_lm_after

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_after](../04_Dialogue_Database/lm_after.md) (대화가 한 번 열림) · `data/dialogues/lm_after.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_lm_arrive

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) (대화가 한 번 열림) · `data/dialogues/lm_arrive.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_lm_rally_talk

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md) (대화가 한 번 열림) · `data/dialogues/lm_rally_talk.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_lm_ring_talk

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [lm_ring_talk](../04_Dialogue_Database/lm_ring_talk.md) (대화가 한 번 열림) · `data/dialogues/lm_ring_talk.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_nh_gav

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_gav](../04_Dialogue_Database/nh_gav.md) (대화가 한 번 열림) · `data/dialogues/nh_gav.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_nh_harun

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md) (대화가 한 번 열림) · `data/dialogues/nh_harun.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_nh_wyvern

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) (대화가 한 번 열림) · `data/dialogues/nh_wyvern.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_orso_mother

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [orso_mother](../04_Dialogue_Database/orso_mother.md) (대화가 한 번 열림) · `data/dialogues/orso_mother.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_orso_relics

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [orso_relics](../04_Dialogue_Database/orso_relics.md) (대화가 한 번 열림) · `data/dialogues/orso_relics.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_orso_toll

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [orso_toll](../04_Dialogue_Database/orso_toll.md) (대화가 한 번 열림) · `data/dialogues/orso_toll.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_osrel

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [osrel](../04_Dialogue_Database/osrel.md) (대화가 한 번 열림) · `data/dialogues/osrel.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_sayra_gate

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: x_walk

- 켬: 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) (대화가 한 번 열림) · `data/dialogues/sayra_gate.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_sayra_last

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sayra_last](../04_Dialogue_Database/sayra_last.md) (대화가 한 번 열림) · `data/dialogues/sayra_last.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_sd_wake

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sd_wake](../04_Dialogue_Database/sd_wake.md) (대화가 한 번 열림) · `data/dialogues/sd_wake.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_shelter_threshold

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [shelter_threshold](../04_Dialogue_Database/shelter_threshold.md) (대화가 한 번 열림) · `data/dialogues/shelter_threshold.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_sky_sinks

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk

- 켬: 대화 [sky_sinks](../04_Dialogue_Database/sky_sinks.md) (대화가 한 번 열림) · `data/dialogues/sky_sinks.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_spare_anchor

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [spare_anchor](../04_Dialogue_Database/spare_anchor.md) (대화가 한 번 열림) · `data/dialogues/spare_anchor.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_sq_winny_home

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) (대화가 한 번 열림) · `data/dialogues/sq_winny_home.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_sw_captain

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) (대화가 한 번 열림) · `data/dialogues/sw_captain.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_sw_warden

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sw_warden](../04_Dialogue_Database/sw_warden.md) (대화가 한 번 열림) · `data/dialogues/sw_warden.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_tc_revolt

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_revolt](../04_Dialogue_Database/tc_revolt.md) (대화가 한 번 열림) · `data/dialogues/tc_revolt.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_tc_tis_exit

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md) (대화가 한 번 열림) · `data/dialogues/tc_tis_exit.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_tithe_night

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tithe_night](../04_Dialogue_Database/tithe_night.md) (대화가 한 번 열림) · `data/dialogues/tithe_night.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_torvan_faces

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, seat, talk, x_erase, x_rite

- 켬: 대화 [torvan_faces](../04_Dialogue_Database/torvan_faces.md) (대화가 한 번 열림) · `data/dialogues/torvan_faces.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## seen_trial_stair

한 번 열린 대화 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [trial_stair](../04_Dialogue_Database/trial_stair.md) (대화가 한 번 열림) · `data/dialogues/trial_stair.json:1`
- 바꾸는 것 없음(한 번만 열리게 하는 엔진 표시)

## serei_believes

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [abbess_serei/greet](../04_Dialogue_Database/abbess_serei.md#node-greet) · `data/dialogues/abbess_serei.json:10`
- 바꿈: 대화 [abbess_serei/greet](../04_Dialogue_Database/abbess_serei.md#node-greet) 선택지 6 — 선택지 조건

## serei_forgot_prayer

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [abbess_serei/tl_prayer](../04_Dialogue_Database/abbess_serei.md#node-tl_prayer) 「종을 닦던 손이라면 저녁 기도의 마지막 구절도 아시겠네요.」 (조건 ([직업: cleric] 또는 [배경: acolyte] 또는 [숙련: religion]) 그리고 꺼짐(`tl_prayer_said`)) · `data/dialogues/abbess_serei.json:62`
- 바꿈: 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 11 — 선택지 조건

## serei_met_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [abbess_serei/bruna](../04_Dialogue_Database/abbess_serei.md#node-bruna) 「[브루나] 그 목소리, 저도 들었어요.」 (조건 [동행: bruna]) · `data/dialogues/abbess_serei.json:37`
- 바꿈: 대화 [camp_bruna_act2/greet](../04_Dialogue_Database/camp_bruna_act2.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건

## serei_second_plate

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [house_cook/abbess](../04_Dialogue_Database/house_cook.md#node-abbess) 「원장님은 잘 드세요?」 · `data/dialogues/house_cook.json:90`
- 바꾸는 것 없음

## serei_went_down

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [abbess_serei/go_down](../04_Dialogue_Database/abbess_serei.md#node-go_down) 「쉼터를 보고 싶어요.」 · `data/dialogues/abbess_serei.json:59`
- 켬: 대화 [shelter_threshold/steps](../04_Dialogue_Database/shelter_threshold.md#node-steps) 「(가까운 얼굴 앞에 손을 대 본다)」 · `data/dialogues/shelter_threshold.json:44`
- 바꿈: 대화 [abbess_serei](../04_Dialogue_Database/abbess_serei.md) — 시작 노드 갈림(shelter)
- 바꿈: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [shelter_threshold](../04_Dialogue_Database/shelter_threshold.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_below`) — 인물·적 등장 조건
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `cloister` — 출입 허락 조건
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `chapel` — 출입 허락 조건
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `abbess_hall` — 출입 허락 조건
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `dormitory` — 출입 허락 조건

## settler_a_cellar

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [st_settler_a/cellar](../04_Dialogue_Database/st_settler_a.md#node-cellar) 선택지 1 「농부 하나는 누군데?」 · `data/dialogues/st_settler_a.json:72`
- 켬: 대화 [st_settler_a/cellar](../04_Dialogue_Database/st_settler_a.md#node-cellar) 선택지 2 「(버섯 냄새를 털어 낸다)」 · `data/dialogues/st_settler_a.json:87`
- 바꿈: 대화 [st_settler_a](../04_Dialogue_Database/st_settler_a.md) — 시작 노드 갈림(cellar)(꺼져 있어야 함)

## seventh_anchor_cut

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_walk

- 켬: 대화 [seventh_anchor/cut](../04_Dialogue_Database/seventh_anchor.md#node-cut) 「끊을게요. 전할 말 있어요?」 · `data/dialogues/seventh_anchor.json:96`
- 켬: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) (조건 꺼짐(`seventh_anchor_cut`); `kas` 죽음(death_flags)) · `data/maps/seventh_gate.json:429`
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [gd_ruo](../04_Dialogue_Database/gd_ruo.md) — 시작 노드 갈림(open)
- 바꿈: 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) — 시작 노드 갈림(awake)
- 바꿈: 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 8 — 선택지 조건
- 바꿈: 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)
- 바꿈: 대화 [sky_sinks](../04_Dialogue_Database/sky_sinks.md) — 구역 진입 대화 조건
- 바꿈: 대화 [torvan_faces](../04_Dialogue_Database/torvan_faces.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건
- 바꿈: 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 시작 노드 갈림(greet_cut)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 장면 인물 `teven_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 무너진 망루 `tower_shut` — 살펴보기 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 호박 망령(`square_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [성문 밑에서 굶던 이](../03_NPC_Database/_groups.md#seventh_gatesquare_wraith_4)(`square_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_0`) — 인물·적 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_1`) — 인물·적 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_2`) — 인물·적 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md)(`awake_3`) — 인물·적 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `runner_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `mother` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `carter` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `baker` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `clothseller` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_w` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `guard_e` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_0` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_1` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `sleeper_2` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_mira` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_osk` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_ruo` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_jon` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_nella` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_dell` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `gd_still_teo` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `kas_beam` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `kas_rest` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 손을 뻗은 아이 `rine_frozen` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 미라 `gd_look_mira` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 오스크 영감 `gd_look_osk` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 루오 `gd_look_ruo` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 대장간 욘 `gd_look_jon` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 산파 넬라 `gd_look_nella` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 우편꾼 델 `gd_look_dell` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 병사 테오 `gd_look_teo` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 해까지 이어진 빛 `anchor_sun` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mood0` — 빛과 색이 바뀜
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mood1` — 빛과 색이 바뀜(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover2_weight_w` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover3_weight_chain_w` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover4_weight_down_w` — 움직이는 배경이 나타남
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover7_weight_e` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover8_weight_chain_e` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover9_weight_down_e` — 움직이는 배경이 나타남
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover12_chain_square` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover13_heap_a` — 움직이는 배경이 나타남
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 화면 `mover14_heap_b` — 움직이는 배경이 나타남
- 바꿈: 컷신 `seventh_falls`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건
- 바꿈: 컷신 `seventh_rine`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 cut
- 바꿈: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 kept(꺼져 있어야 함)
- 바꿈: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 end_cut (완료)
- 바꿈: 에필로그 `regions/gate_village` — 에필로그 장면
- 바꿈: 에필로그 `regions/gate_evening` — 에필로그 장면(꺼져 있어야 함)
- 바꿈: 종 `bell_4` — 종이 울리는 조건
- 바꿈: 종 `bell_4` — 종소식 조건
- 바꿈: 종 `bell_4` — 종소식 조건(꺼져 있어야 함)
- 바꿈: 사건 장부 `d_seventh_anchor_cut` — 사건 장부

## seventh_anchor_kept

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_rite

- 켬: 대화 [seventh_anchor/kept](../04_Dialogue_Database/seventh_anchor.md#node-kept) 「아직은 못 끊어요. 더 버텨 줘요.」 · `data/dialogues/seventh_anchor.json:118`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `seventh_anchor_kept` — 맵 변화: break
- 바꿈: 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) — 퀘스트 단계 kept
- 바꿈: 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) — 퀘스트 시작
- 바꿈: 에필로그 `regions/gate_evening` — 에필로그 장면
- 바꿈: 종 `bell_4` — 종이 울리는 조건
- 바꿈: 종 `bell_4` — 종소식 조건
- 바꿈: 사건 장부 `d_seventh_anchor_kept` — 사건 장부

## sewer_grate_forced

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 하수로 쇠창살 `sewer_grate_force` (살펴보기 성공) · `data/maps/house_of_evening.json:479`
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `sewer_grate_forced` — 맵 변화: unlock

## sewer_way_found

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 살펴보기 하수로 도면 `water_plan` (살펴보기 성공) · `data/maps/calledan.json:11`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 이동 → 해시계탑 — 맵 이동 칸 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 변화 `sewer_way_found` — 맵 변화: mark

## sg_chain_down

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 물체·장치 `chain_brake` (장치 작동) · `data/maps/seventh_gate.json:682`
- 켬: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 지름길 `60.0,37.0-125.0,31.0` (빗장·밧줄을 풂(a쪽 끝에서)) · `data/maps/seventh_gate.json:689`
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 지름길 `60.0,37.0-125.0,31.0` — 지름길 열림

## shelter_fading

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) · `data/dialogues/abbess_serei.json:40`
- 켬: 대화 [abbess_serei/tl_monk](../04_Dialogue_Database/abbess_serei.md#node-tl_monk) 「숨이 들어가기만 하고 안 나오네요. 이건 쉬는 게 아니에요. 참는 거예요.」 (조건 [직업: monk] 그리고 꺼짐(`tl_monk_said`)) · `data/dialogues/abbess_serei.json:68`
- 바꿈: 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 1 — 선택지 조건
- 바꿈: 대화 [house_waiting/greet](../04_Dialogue_Database/house_waiting.md#node-greet) 선택지 3 — 선택지 조건

## shelter_ledger_taken

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 쉼터 명부 `shelter_ledger` (살펴보기 성공) · `data/maps/house_of_evening.json:458`
- 바꿈: 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 9 — 선택지 조건
- 바꿈: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `shelter_ledger_taken` — 맵 변화: mark

## spared_ain

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) (조건 `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`); `ain` 비살상으로 쓰러뜨림) · `data/maps/starwreck.json:83`
- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) (조건 `sw_ain_ashore` 그리고 꺼짐(`dead_ain`); `ain_camp` 비살상으로 쓰러뜨림) · `data/maps/starwreck.json:107`
- 바꿈: 이름의 책 `ain` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_berge

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [투기장 주인 베르게](../03_NPC_Database/berge.md)(`berge`) (`berge` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:338`
- 바꿈: 이름의 책 `berge` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_bern_sifter

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [체질꾼 베른](../03_NPC_Database/bern_sifter.md)(`bern`) (조건 꺼짐(`dead_bern_sifter`); `bern` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:325`
- 바꿈: 이름의 책 `bern_sifter` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_bors

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) (조건 `act1_refugees_saved` 그리고 `torvan_captain_spared`; `bors` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:874`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) (조건 꺼짐(`torvan_captain_killed`); `bors` 비살상으로 쓰러뜨림) · `data/maps/vartan_march.json:136`
- 바꿈: 이름의 책 `bors` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_bruna

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`) (조건 꺼짐(`bruna_at_march`); `bruna` 비살상으로 쓰러뜨림) · `data/maps/ashbrook_vale.json:762`
- 바꾸는 것 없음

## spared_bruna_foe

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`high_priest_bruna`) (조건 `bruna_voice_embraced`; `high_priest_bruna` 비살상으로 쓰러뜨림) · `data/maps/gnomon.json:639`
- 바꿈: 이름의 책 `bruna_foe` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_cw_captain

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) (조건 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `cw_captain` 비살상으로 쓰러뜨림) · `data/maps/charcoal_wood.json:123`
- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) (조건 (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`); `karak_ford` 비살상으로 쓰러뜨림) · `data/maps/frozen_ford.json:190`
- 바꾸는 것 없음

## spared_cw_mago

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯막 주인 마고](../03_NPC_Database/cw_mago.md)(`mago`) (조건 꺼짐(`dead_cw_mago`); `mago` 비살상으로 쓰러뜨림) · `data/maps/charcoal_wood.json:30`
- 바꾸는 것 없음

## spared_dariya

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`); `dariya_square` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:434`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`); `dariya_gate` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:458`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya`) (조건 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`); `dariya` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:251`
- 바꿈: 이름의 책 `dariya` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_denna

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [간장독 할머니](../03_NPC_Database/denna.md)(`denna_mill`) (조건 `act1_refugees_saved` 그리고 `cr_done`; `denna_mill` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:818`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [간장독 할머니](../03_NPC_Database/denna.md)(`denna`) (`denna` 비살상으로 쓰러뜨림) · `data/maps/vartan_march.json:49`
- 바꾸는 것 없음

## spared_duncan

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [느린 일꾼](../03_NPC_Database/duncan.md)(`duncan`) (`duncan` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:198`
- 바꾸는 것 없음

## spared_edwin_sorel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`) (조건 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`); `edwin` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:44`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) (조건 `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`); `edwin_noon` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:45`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`) (조건 `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`); `edwin_court` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:46`
- 바꿈: 이름의 책 `edwin_sorel` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_felik

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [맨발의 농부](../03_NPC_Database/felik.md)(`felik`) (조건 꺼짐(`bt_done`); `felik` 비살상으로 쓰러뜨림) · `data/maps/ashbrook_vale.json:586`
- 바꾸는 것 없음

## spared_fence_ruka

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [루카](../03_NPC_Database/fence_ruka.md)(`fence_ruka`) (`fence_ruka` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:575`
- 바꿈: 이름의 책 `fence_ruka` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_fenel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel`) (조건 `act1_odric_blackmailed`; `fenel` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1193`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) (조건 (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)); `fenel_last` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:600`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) (조건 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)); `fenel_vault` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:406`
- 바꿈: 대화 [fenel_last/greet](../04_Dialogue_Database/fenel_last.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md) — 자리 대화 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`) — 인물·적 등장 조건
- 바꿈: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) — 인물·적 등장 조건
- 바꿈: 이름의 책 `fenel` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_feran

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [페란](../03_NPC_Database/feran.md)(`feran`) (`feran` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1261`
- 바꿈: 이름의 책 `feran` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_ff_elke

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [나루터의 엘케](../03_NPC_Database/ff_elke.md)(`elke`) (조건 꺼짐(`dead_ff_elke`); `elke` 비살상으로 쓰러뜨림) · `data/maps/frozen_ford.json:37`
- 바꾸는 것 없음

## spared_ff_hruna

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md)(`ff_hruna`) (조건 꺼짐(`dead_ff_hruna`); `ff_hruna` 비살상으로 쓰러뜨림) · `data/maps/frozen_ford.json:85`
- 바꾸는 것 없음

## spared_ff_jost

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [뱃사공 요스트](../03_NPC_Database/ff_jost.md)(`jost`) (조건 `ff_thaw` 그리고 꺼짐(`dead_ff_jost`); `jost` 비살상으로 쓰러뜨림) · `data/maps/frozen_ford.json:62`
- 바꾸는 것 없음

## spared_ff_mup

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [보모 할멈 뭅](../03_NPC_Database/ff_mup.md)(`mup`) (조건 꺼짐(`dead_ff_mup`); `mup` 비살상으로 쓰러뜨림) · `data/maps/frozen_ford.json:166`
- 바꾸는 것 없음

## spared_ff_worm

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [레모라즈](../03_NPC_Database/ff_worm.md)(`ff_worm`) (조건 꺼짐(`ff_thaw`); `ff_worm` 비살상으로 쓰러뜨림) · `data/maps/frozen_ford.json:204`
- 바꾸는 것 없음

## spared_gav

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [문지기 수사 가브](../03_NPC_Database/gav.md)(`gav`) (조건 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); `gav` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:47`
- 바꿈: 이름의 책 `gav` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_gren

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [종지기 그렌](../03_NPC_Database/gren.md)(`gren`) (`gren` 비살상으로 쓰러뜨림) · `data/maps/drowned_bells.json:30`
- 바꾸는 것 없음

## spared_grushak

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) (`grushak` 비살상으로 쓰러뜨림) · `data/maps/ashbrook_vale.json:723`
- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) (조건 `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`); `grushak` 비살상으로 쓰러뜨림) · `data/maps/greyear_warren.json:29`
- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) (조건 `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`); `grushak_well` 비살상으로 쓰러뜨림) · `data/maps/greyear_warren.json:42`
- 바꿈: 이름의 책 `grushak` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_gs_borun

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`) (조건 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`); `borun` 비살상으로 쓰러뜨림) · `data/maps/giant_stair.json:51`
- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`) (조건 `gs_met` 그리고 꺼짐(`dead_gs_borun`); `borun_top` 비살상으로 쓰러뜨림) · `data/maps/giant_stair.json:63`
- 바꾸는 것 없음

## spared_gs_golem

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more`) (조건 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`); `one_more` 비살상으로 쓰러뜨림) · `data/maps/giant_stair.json:98`
- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more_top`) (조건 `gs_laid` 그리고 꺼짐(`dead_gs_golem`); `one_more_top` 비살상으로 쓰러뜨림) · `data/maps/giant_stair.json:110`
- 바꾸는 것 없음

## spared_gs_three

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [세 입](../03_NPC_Database/gs_three.md)(`three_mouths`) (조건 꺼짐(`dead_gs_three`); `three_mouths` 비살상으로 쓰러뜨림) · `data/maps/giant_stair.json:122`
- 바꾸는 것 없음

## spared_gs_vesna

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [베스나](../03_NPC_Database/gs_vesna.md)(`vesna`) (조건 꺼짐(`dead_gs_vesna`); `vesna` 비살상으로 쓰러뜨림) · `data/maps/giant_stair.json:75`
- 바꾸는 것 없음

## spared_gs_wida

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [측량사 위다](../03_NPC_Database/gs_wida.md)(`wida`) (조건 꺼짐(`dead_gs_wida`); `wida` 비살상으로 쓰러뜨림) · `data/maps/giant_stair.json:28`
- 바꾸는 것 없음

## spared_hagen_rote

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) (조건 꺼짐(`db_hagen_done`); `hagen_rote` 비살상으로 쓰러뜨림) · `data/maps/drowned_bells.json:162`
- 바꿈: 이름의 책 `hagen_rote` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_halda

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) (조건 `act1_refugees_saved` 그리고 꺼짐(`bell_5`); `halda` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:838`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`) (조건 `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`); `halda` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:588`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`inn_halda`) (조건 `act1_refugees_saved`; `inn_halda` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:11`
- 바꿈: 이름의 책 `halda` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_hamon

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [쓰러진 상인 하몬](../03_NPC_Database/hamon.md)(`hamon`) (`hamon` 비살상으로 쓰러뜨림) · `data/maps/ashbrook_vale.json:735`
- 바꿈: 이름의 책 `hamon` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_harun_vell

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [원장 하룬 벨](../03_NPC_Database/harun_vell.md)(`abbot_harun`) (조건 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); `abbot_harun` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:55`
- 바꿈: 이름의 책 `harun_vell` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_heart_warden

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [별심장 파수](../03_NPC_Database/heart_warden.md)(`heart_warden`) (`heart_warden` 비살상으로 쓰러뜨림) · `data/maps/starwreck.json:142`
- 바꾸는 것 없음

## spared_hesta_harn

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [헤스타 하른](../03_NPC_Database/hesta_harn.md)(`hesta`) (조건 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`); `hesta` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:35`
- 바꿈: 이름의 책 `hesta_harn` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_hollow_boss

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이야기꾼 니브](../03_NPC_Database/hollow_boss.md)(`hollow_boss`) (`hollow_boss` 비살상으로 쓰러뜨림) · `data/maps/ashbrook_vale.json:742`
- 바꿈: 이름의 책 `hollow_boss` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_hp_dorrin

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [고갯길](../02_World_and_Maps/high_pass.md)의 [우편지기 도린](../03_NPC_Database/hp_dorrin.md)(`dorrin`) (조건 꺼짐(`dead_hp_dorrin`); `dorrin` 비살상으로 쓰러뜨림) · `data/maps/high_pass.json:31`
- 바꾸는 것 없음

## spared_ida

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [과부 이다](../03_NPC_Database/ida.md)(`ida`) (조건 `act1_refugees_saved`; `ida` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:862`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [과부 이다](../03_NPC_Database/ida.md)(`ida`) (`ida` 비살상으로 쓰러뜨림) · `data/maps/vartan_march.json:116`
- 바꿈: 이름의 책 `ida` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_iren

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_foe`) (조건 `iren_fought_last`; `iren_foe` 비살상으로 쓰러뜨림) · `data/maps/gnomon.json:1256`
- 바꾸는 것 없음

## spared_isern

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) (조건 꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`); `isern` 비살상으로 쓰러뜨림) · `data/maps/ashbrook_vale.json:713`
- 바꾸는 것 없음

## spared_iskil

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흰 이빨 이스킬](../03_NPC_Database/iskil.md)(`iskil`) (조건 꺼짐(`dead_iskil`); `iskil` 비살상으로 쓰러뜨림) · `data/maps/frozen_ford.json:108`
- 바꾸는 것 없음

## spared_kas

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [카스 엘스](../03_NPC_Database/kas.md)(`kas`) (조건 꺼짐(`seventh_anchor_cut`); `kas` 비살상으로 쓰러뜨림) · `data/maps/seventh_gate.json:429`
- 바꿈: 이름의 책 `kas` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_keeper_first

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [첫째의 석상](../03_NPC_Database/keeper_first.md)(`keeper_first`) (조건 (`garden_awake` 또는 `dead_keeper_first`); `keeper_first` 비살상으로 쓰러뜨림) · `data/maps/amber_garden.json:229`
- 바꾸는 것 없음

## spared_keeper_grandson

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [손자의 석상](../03_NPC_Database/keeper_grandson.md)(`keeper_grandson`) (조건 (`garden_awake` 또는 `dead_keeper_grandson`); `keeper_grandson` 비살상으로 쓰러뜨림) · `data/maps/amber_garden.json:307`
- 바꾸는 것 없음

## spared_keeper_lisea

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [왕비의 석상](../03_NPC_Database/keeper_lisea.md)(`keeper_lisea`) (조건 (`garden_awake` 또는 `dead_keeper_lisea`); `keeper_lisea` 비살상으로 쓰러뜨림) · `data/maps/amber_garden.json:203`
- 바꾸는 것 없음

## spared_keeper_second

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [둘째의 석상](../03_NPC_Database/keeper_second.md)(`keeper_second`) (조건 (`garden_awake` 또는 `dead_keeper_second`); `keeper_second` 비살상으로 쓰러뜨림) · `data/maps/amber_garden.json:255`
- 바꾸는 것 없음

## spared_keeper_teacher

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [스승의 석상](../03_NPC_Database/keeper_teacher.md)(`keeper_teacher`) (조건 (`garden_awake` 또는 `dead_keeper_teacher`); `keeper_teacher` 비살상으로 쓰러뜨림) · `data/maps/amber_garden.json:333`
- 바꾸는 것 없음

## spared_keeper_third

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 정원](../02_World_and_Maps/amber_garden.md)의 [셋째의 석상](../03_NPC_Database/keeper_third.md)(`keeper_third`) (조건 (`garden_awake` 또는 `dead_keeper_third`); `keeper_third` 비살상으로 쓰러뜨림) · `data/maps/amber_garden.json:281`
- 바꾸는 것 없음

## spared_lamplighter

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md)(`lamplighter`) (`lamplighter` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:305`
- 바꿈: 이름의 책 `lamplighter` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lasko_dunn

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md)(`lasko`) (조건 꺼짐(`dead_lasko_dunn`); `lasko` 비살상으로 쓰러뜨림) · `data/maps/drowned_bells.json:139`
- 바꿈: 이름의 책 `lasko_dunn` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lg_bask

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask`) (조건 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`); `bask` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:346`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`) (조건 `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`); `bask_chase` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:367`
- 바꿈: 이름의 책 `lg_bask` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lg_dorna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`lg_face_dorna`) (조건 `lg_home` 그리고 `lg_free_dorna`; `lg_face_dorna` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:523`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`) (조건 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`); `dorna` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:117`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) (조건 `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`); `dorna_wait` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:130`
- 바꿈: 이름의 책 `lg_dorna` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lg_havel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) (조건 `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`); `lg_face_havel` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:484`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`) (조건 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`); `havel` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:26`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) (조건 `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`); `havel_wait` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:169`
- 바꿈: 이름의 책 `lg_havel` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lg_miro

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`lg_face_miro`) (조건 `lg_home` 그리고 `lg_free_miro`; `lg_face_miro` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:510`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`) (조건 꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`); `miro` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:91`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) (조건 `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`); `miro_wait` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:104`
- 바꿈: 이름의 책 `lg_miro` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lg_pavel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`lg_face_pavel`) (조건 `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned`; `lg_face_pavel` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:549`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`) (조건 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`); `pavel` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:65`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) (조건 `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`); `pavel_wait` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:78`
- 바꿈: 이름의 책 `lg_pavel` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lg_roen

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) (조건 `lg_home` 그리고 `lg_judge_free`; `lg_face_roen` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:562`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) (조건 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`); `roen` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:182`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) (조건 `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`); `roen_wait` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:195`
- 바꿈: 이름의 책 `lg_roen` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lg_siena

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`lg_face_siena`) (조건 `lg_home` 그리고 `lg_free_siena`; `lg_face_siena` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:497`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`) (조건 꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`); `siena` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:39`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`) (조건 `lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`); `siena_wait` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:52`
- 바꿈: 이름의 책 `lg_siena` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lg_taul

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`) (조건 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`); `taul` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:208`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`) (조건 `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); `taul_ally` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:220`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`) (조건 `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); `taul_wild` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:232`
- 바꿈: 이름의 책 `lg_taul` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_lg_vera

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`) (조건 `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`); `lg_face_vera` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:536`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`) (조건 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`); `vera` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:143`
- 켬: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) (조건 `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`); `vera_wait` 비살상으로 쓰러뜨림) · `data/maps/lightless_gaol.json:156`
- 바꿈: 이름의 책 `lg_vera` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_ma_balor

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [재의 왕자](../03_NPC_Database/ma_balor.md)(`ma_balor`) (조건 `ma_call_balor` 그리고 꺼짐(`dead_ma_balor`); `ma_balor` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:28`
- 바꾸는 것 없음

## spared_ma_black

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [늪의 어머니](../03_NPC_Database/ma_black.md)(`ma_black`) (조건 `ma_call_black` 그리고 꺼짐(`dead_ma_black`); `ma_black` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:24`
- 바꾸는 것 없음

## spared_ma_blue

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [모래 위의 천둥](../03_NPC_Database/ma_blue.md)(`ma_blue`) (조건 `ma_call_blue` 그리고 꺼짐(`dead_ma_blue`); `ma_blue` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:26`
- 바꾸는 것 없음

## spared_ma_eben

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) (조건 (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`); `ma_eben` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:30`
- 바꾸는 것 없음

## spared_ma_fire_a

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [형 카드룬](../03_NPC_Database/ma_fire_a.md)(`ma_fire_a`) (조건 `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_a`); `ma_fire_a` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:21`
- 바꾸는 것 없음

## spared_ma_fire_b

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [아우 카드렉](../03_NPC_Database/ma_fire_b.md)(`ma_fire_b`) (조건 `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_b`); `ma_fire_b` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:22`
- 바꾸는 것 없음

## spared_ma_green

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [거짓말하는 숲](../03_NPC_Database/ma_green.md)(`ma_green`) (조건 `ma_call_green` 그리고 꺼짐(`dead_ma_green`); `ma_green` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:25`
- 바꾸는 것 없음

## spared_ma_pit

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [계약을 쓴 자](../03_NPC_Database/ma_pit.md)(`ma_pit`) (조건 `ma_call_pit` 그리고 꺼짐(`dead_ma_pit`); `ma_pit` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:29`
- 바꾸는 것 없음

## spared_ma_red

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [성을 먹은 불](../03_NPC_Database/ma_red.md)(`ma_red`) (조건 `ma_call_red` 그리고 꺼짐(`dead_ma_red`); `ma_red` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:27`
- 바꾸는 것 없음

## spared_ma_white

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [긴 겨울](../03_NPC_Database/ma_white.md)(`ma_white`) (조건 `ma_call_white` 그리고 꺼짐(`dead_ma_white`); `ma_white` 비살상으로 쓰러뜨림) · `data/maps/memory_arena.json:23`
- 바꾸는 것 없음

## spared_madi

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [유리 줍는 마디](../03_NPC_Database/madi.md)(`madi`) (조건 꺼짐(`dead_madi`); `madi` 비살상으로 쓰러뜨림) · `data/maps/starwreck.json:60`
- 바꿈: 이름의 책 `madi` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_maren

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [마렌](../03_NPC_Database/maren.md)(`maren`) (조건 꺼짐(`maren_freed`); `maren` 비살상으로 쓰러뜨림) · `data/maps/gnomon.json:861`
- 바꿈: 이름의 책 `maren` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_marok

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok`) (`marok` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:948`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) (조건 `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`); `marok_square` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:67`
- 바꿈: 이름의 책 `marok` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_mila

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [그릇 장수 밀라](../03_NPC_Database/mila.md)(`mila`) (`mila` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:33`
- 바꾸는 것 없음

## spared_mio

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`) (조건 `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`); `mio` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1463`
- 바꿈: 이름의 책 `mio` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_mio_mother

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) (조건 `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`); `mio_mother` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1451`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`) (`mio_mother` 비살상으로 쓰러뜨림) · `data/maps/vartan_march.json:148`
- 바꿈: 이름의 책 `mio_mother` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_mother_cap

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [어미버섯](../03_NPC_Database/mother_cap.md)(`mother_cap`) (조건 꺼짐(`gw_mother_asleep`); `mother_cap` 비살상으로 쓰러뜨림) · `data/maps/greyear_warren.json:16`
- 바꿈: 이름의 책 `mother_cap` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_nh_gert

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert`) (조건 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`); `gert` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:36`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`) (조건 `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`); `gert_back` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:37`
- 바꿈: 이름의 책 `nh_gert` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_nh_nona

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona`) (조건 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`); `nona` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:38`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`) (조건 `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`); `nona_back` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:39`
- 바꿈: 이름의 책 `nh_nona` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_nh_yuni

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`) (조건 `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); `yuni_mill` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1438`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`) (조건 `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); `yuni_eaves` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:41`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`) (조건 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`); `yuni_cell` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:42`
- 바꿈: 이름의 책 `nh_yuni` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_nl_belic

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) (조건 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`); `nl_belic` 비살상으로 쓰러뜨림) · `data/maps/name_library.json:17`
- 바꾸는 것 없음

## spared_nl_cornel

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 남자](../03_NPC_Database/nl_cornel.md)(`nl_cornel`) (조건 꺼짐(`dead_nl_cornel`); `nl_cornel` 비살상으로 쓰러뜨림) · `data/maps/name_library.json:21`
- 바꾸는 것 없음

## spared_nl_golem

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [사서](../03_NPC_Database/nl_golem.md)(`nl_golem`) (조건 꺼짐(`dead_nl_golem`); `nl_golem` 비살상으로 쓰러뜨림) · `data/maps/name_library.json:16`
- 바꾸는 것 없음

## spared_nl_marthe

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) (조건 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`); `nl_marthe` 비살상으로 쓰러뜨림) · `data/maps/name_library.json:19`
- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) (조건 `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`); `nl_marthe_named` 비살상으로 쓰러뜨림) · `data/maps/name_library.json:20`
- 바꾸는 것 없음

## spared_nl_sissera

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [이름의 서고](../02_World_and_Maps/name_library.md)의 [감사관 시세라](../03_NPC_Database/nl_sissera.md)(`nl_sissera`) (조건 꺼짐(`dead_nl_sissera`); `nl_sissera` 비살상으로 쓰러뜨림) · `data/maps/name_library.json:18`
- 바꾸는 것 없음

## spared_oda_belm

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [촌장 오다 벨름](../03_NPC_Database/oda_belm.md)(`oda`) (조건 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`); `oda` 비살상으로 쓰러뜨림) · `data/maps/drowned_bells.json:49`
- 바꿈: 이름의 책 `oda_belm` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_odric

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`dead_odric`); `odric` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:321`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`) (조건 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); `odric` 비살상으로 쓰러뜨림) · `data/maps/vartan_march.json:254`
- 바꿈: 이름의 책 `odric` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_orel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) (조건 `act1_refugees_given` 그리고 꺼짐(`dead_orel`); `orel` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:917`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`) (조건 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`); `inn_orel` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:11`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`) (`orel` 비살상으로 쓰러뜨림) · `data/maps/vartan_march.json:185`
- 바꿈: 이름의 책 `orel` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_orven

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [여인숙 주인 오르벤](../03_NPC_Database/orven.md)(`orven`) (`orven` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:277`
- 바꿈: 이름의 책 `orven` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_ose

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 오세](../03_NPC_Database/ose.md)(`ose`) (조건 `act1_refugees_saved`; `ose` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:850`
- 바꿈: 이름의 책 `ose` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_osk

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [별 줍는 노인](../03_NPC_Database/osk.md)(`osk`) (`osk` 비살상으로 쓰러뜨림) · `data/maps/starwreck.json:29`
- 바꾸는 것 없음

## spared_osrel

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`) (조건 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`); `osrel_square` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:144`
- 켬: [옛 천문관](../02_World_and_Maps/old_observatory.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel`) (`osrel` 비살상으로 쓰러뜨림) · `data/maps/old_observatory.json:11`
- 바꿈: 이름의 책 `osrel` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_per_neighbor

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [이웃 마타](../03_NPC_Database/per_neighbor.md)(`per_neighbor`) (조건 `met_rowena` 그리고 꺼짐(`per_in_camp`); `per_neighbor` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:906`
- 바꿈: 이름의 책 `per_neighbor` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_pib

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) (조건 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`); `pib` 비살상으로 쓰러뜨림) · `data/maps/greyear_warren.json:55`
- 켬: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) (조건 `gw_kids_moved` 그리고 꺼짐(`dead_pib`); `pib_well` 비살상으로 쓰러뜨림) · `data/maps/greyear_warren.json:68`
- 바꿈: 이름의 책 `pib` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_pim

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) (조건 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`); `pim` 비살상으로 쓰러뜨림) · `data/maps/drowned_bells.json:76`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) (조건 `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`); `pim_pit` 비살상으로 쓰러뜨림) · `data/maps/drowned_bells.json:89`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) (조건 (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`); `pim_after` 비살상으로 쓰러뜨림) · `data/maps/drowned_bells.json:102`
- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`) (조건 `db_pim_leaves` 그리고 꺼짐(`dead_pim`); `pim_runner` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:350`
- 바꿈: 이름의 책 `pim` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_renna

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) (조건 `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`); `renna_asks` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:612`
- 켬: [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) (조건 꺼짐(`db_bell_sold`); `renna` 비살상으로 쓰러뜨림) · `data/maps/drowned_bells.json:62`
- 바꿈: 이름의 책 `renna` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_rine_child

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 비살상으로 쓰러뜨림) · `data/maps/camp.json:314`
- 켬: [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 비살상으로 쓰러뜨림) · `data/maps/camp_amber.json:319`
- 켬: [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 비살상으로 쓰러뜨림) · `data/maps/camp_ash.json:313`
- 켬: [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 비살상으로 쓰러뜨림) · `data/maps/camp_cave.json:305`
- 켬: [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 비살상으로 쓰러뜨림) · `data/maps/camp_city.json:280`
- 켬: [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 비살상으로 쓰러뜨림) · `data/maps/camp_crag.json:333`
- 켬: [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 비살상으로 쓰러뜨림) · `data/maps/camp_march.json:333`
- 켬: [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 비살상으로 쓰러뜨림) · `data/maps/camp_marsh.json:308`
- 켬: [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) (조건 `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); `rine` 비살상으로 쓰러뜨림) · `data/maps/camp_snow.json:314`
- 바꾸는 것 없음

## spared_rowena

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [로웨나 마르로우](../03_NPC_Database/rowena.md)(`rowena`) (`rowena` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1122`
- 바꿈: 이름의 책 `rowena` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_rr_ashcloak_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) (조건 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); `rr_ashcloak_0` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1313`
- 바꾸는 것 없음

## spared_rr_hound_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) (조건 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`); `rr_hound_0` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1375`
- 바꾸는 것 없음

## spared_rr_hound_late_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) (조건 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`); `rr_hound_late_0` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1404`
- 바꾸는 것 없음

## spared_rr_house_0

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`) (조건 `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); `rr_house_0` 비살상으로 쓰러뜨림) · `data/maps/amber_fields.json:1272`
- 바꾸는 것 없음

## spared_rud

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) (조건 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`); `rud` 비살상으로 쓰러뜨림) · `data/maps/charcoal_wood.json:73`
- 켬: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) (조건 (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`); `rud_yard` 비살상으로 쓰러뜨림) · `data/maps/charcoal_wood.json:86`
- 바꾸는 것 없음

## spared_salome

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [조합장 살로메 바인](../03_NPC_Database/salome.md)(`salome`) (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`); `salome` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:238`
- 바꿈: 이름의 책 `salome` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_sayra

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [사이라 벨](../03_NPC_Database/sayra.md)(`sayra_foe`) (조건 `sayra_fought_last`; `sayra_foe` 비살상으로 쓰러뜨림) · `data/maps/gnomon.json:1257`
- 바꾸는 것 없음

## spared_selma

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [눈먼 셀마](../03_NPC_Database/selma.md)(`lc_selma`) (`lc_selma` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:11`
- 바꾸는 것 없음

## spared_serei

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) (조건 (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`); `serei_square` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:111`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) (조건 `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`); `block_serei` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:213`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) (조건 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`); `serei` 비살상으로 쓰러뜨림) · `data/maps/house_of_evening.json:23`
- 켬: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_below`) (조건 `serei_went_down` 그리고 꺼짐(`dead_serei`); `serei_below` 비살상으로 쓰러뜨림) · `data/maps/house_of_evening.json:34`
- 켬: [올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) (조건 `serei_met_bruna` 그리고 꺼짐(`dead_serei`); `serei` 비살상으로 쓰러뜨림) · `data/maps/olune_sanctum.json:69`
- 바꿈: 이름의 책 `serei` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_tc_corin

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)(`corin`) (조건 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`); `corin` 비살상으로 쓰러뜨림) · `data/maps/tithe_cells.json:156`
- 바꾸는 것 없음

## spared_teven

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [테반 루크](../03_NPC_Database/teven.md)(`teven`) (조건 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`); `teven` 비살상으로 쓰러뜨림) · `data/maps/calledan.json:11`
- 바꿈: 이름의 책 `teven` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_tis

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) (조건 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`); `tis` 비살상으로 쓰러뜨림) · `data/maps/ashbrook_vale.json:751`
- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) (`tis` 비살상으로 쓰러뜨림) · `data/maps/tithe_cells.json:14`
- 바꾸는 것 없음

## spared_torvan

인물의 생사 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) (조건 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`); `torvan` 비살상으로 쓰러뜨림) · `data/maps/ashbrook_vale.json:701`
- 바꾸는 것 없음

## spared_tower_captain

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [두목 하르트 벤](../03_NPC_Database/tower_captain.md)(`tower_captain`) (`tower_captain` 비살상으로 쓰러뜨림) · `data/maps/ashbrook_vale.json:745`
- 바꿈: 이름의 책 `tower_captain` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_trick

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`) (조건 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`); `trick` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:289`
- 바꿈: 이름의 책 `trick` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_vello

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [저울지기 벨로](../03_NPC_Database/vello.md)(`vello`) (조건 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`); `vello` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:225`
- 바꿈: 이름의 책 `vello` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_vesperon

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md)의 [베스페론](../03_NPC_Database/vesperon.md)(`vesperon`) (`vesperon` 비살상으로 쓰러뜨림) · `data/maps/gnomon.json:1245`
- 바꿈: 이름의 책 `vesperon` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_yol_harn

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`) (조건 `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`); `yol_eaves` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:40`
- 켬: [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`) (조건 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`); `yol_cell` 비살상으로 쓰러뜨림) · `data/maps/noonhold.json:43`
- 바꿈: 이름의 책 `yol_harn` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_yug

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [시계지기 유그](../03_NPC_Database/yug.md)(`yug`) (조건 꺼짐(`dead_yug`); `yug` 비살상으로 쓰러뜨림) · `data/maps/starwreck.json:36`
- 바꿈: 이름의 책 `yug` — 이름의 책에 적힘(꺼져 있어야 함)

## spared_yus

인물의 생사 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) (조건 `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`); `yus_well` 비살상으로 쓰러뜨림) · `data/maps/lent_market.json:264`
- 바꿈: 이름의 책 `yus` — 이름의 책에 적힘(꺼져 있어야 함)

## spark_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bond_bruna_1/spark](../04_Dialogue_Database/bond_bruna_1.md#node-spark) 「돌아볼 때마다 당신이 있어서 그래요.」 · `data/dialogues/bond_bruna_1.json:13`
- 바꿈: 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) — 시작 노드 갈림(heart)

## spark_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, leave

- 켬: 대화 [bond_iren_1/spark](../04_Dialogue_Database/bond_iren_1.md#node-spark) 「일부러 있는 거예요. 첫 숨을 놓치기 싫어서.」 · `data/dialogues/bond_iren_1.json:13`
- 바꿈: 대화 [bond_iren_2](../04_Dialogue_Database/bond_iren_2.md) — 시작 노드 갈림(heart)

## spark_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bond_isern_1/spark](../04_Dialogue_Database/bond_isern_1.md#node-spark) 「세 번은 당신 때문이에요. 자꾸 쳐다보게 돼서.」 · `data/dialogues/bond_isern_1.json:13`
- 바꿈: 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 시작 노드 갈림(heart)

## spark_leonic

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, x_rite

- 켬: 대화 [bond_leonic_1/spark](../04_Dialogue_Database/bond_leonic_1.md#node-spark) 「(앉아서 왼쪽 신발 끈을 묶어 달라는 듯 발을 내민다)」 · `data/dialogues/bond_leonic_1.json:13`
- 바꿈: 대화 [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) — 시작 노드 갈림(heart)

## spark_orso

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [bond_orso_1/spark](../04_Dialogue_Database/bond_orso_1.md#node-spark) 「끊긴 데서부터 들려줘요. 나머지는 같이 써요.」 · `data/dialogues/bond_orso_1.json:13`
- 바꿈: 대화 [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) — 시작 노드 갈림(heart)

## spark_sayra

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, king, min, seat, side, talk, x_rite, x_walk

- 켬: 대화 [bond_sayra_1/spark](../04_Dialogue_Database/bond_sayra_1.md#node-spark) 「오늘은 여기서 같이 지켜요. 가까운 데서 봐도 돼요.」 · `data/dialogues/bond_sayra_1.json:13`
- 바꿈: 대화 [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) — 시작 노드 갈림(heart)

## spark_tis

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, king, leave, min, seat, side, side_fight, talk, x_erase, x_walk

- 켬: 대화 [bond_tis_1/spark](../04_Dialogue_Database/bond_tis_1.md#node-spark) 「내 비밀은 이거예요. 컵 말고 당신만 보고 있었어요.」 · `data/dialogues/bond_tis_1.json:13`
- 바꿈: 대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 시작 노드 갈림(heart)

## spark_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bond_torvan_1/spark](../04_Dialogue_Database/bond_torvan_1.md#node-spark) 「나도 봤어요. 당신은 늘 나보다도 늦게 먹죠.」 · `data/dialogues/bond_torvan_1.json:13`
- 바꿈: 대화 [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) — 시작 노드 갈림(heart)

## square_blocked

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, leave, solo, talk

- 켬: 대화 [calledan_factions/blocked](../04_Dialogue_Database/calledan_factions.md#node-blocked) 「(세 무리가 서로 노려보는 틈으로 빠져나간다)」 (은신(민첩) DC 15 실패) · `data/dialogues/calledan_factions.json:262`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)(`marok_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_0.md)(`square_knight_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_1.md)(`square_knight_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md)(`square_knight_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_0.md)(`square_brother_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md)(`square_brother_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_0.md)(`square_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_1.md)(`square_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_0`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_1`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_2`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_3`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_0`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_1`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_0`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_1`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_2`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [젊은 수사](../03_NPC_Database/calledan__house_asks.md)(`house_asks`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빈집 도는 셉](../03_NPC_Database/calledan__ch_looter.md)(`ch_looter`) — 인물·적 등장 조건(꺼져 있어야 함)

## square_passed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: king, min, min_fight, seat, side, side_fight

- 켬: 대화 [calledan_factions/slipped](../04_Dialogue_Database/calledan_factions.md#node-slipped) 「(세 무리가 서로 노려보는 틈으로 빠져나간다)」 (은신(민첩) DC 15 성공) · `data/dialogues/calledan_factions.json:234`
- 켬: 대화 [calledan_factions/climbed](../04_Dialogue_Database/calledan_factions.md#node-climbed) 「(이름의 발코니로 기어올라 지붕 쪽으로 넘어간다)」 (운동(근력) DC 14 성공) · `data/dialogues/calledan_factions.json:248`
- 켬: [왕도 칼레단](../02_World_and_Maps/calledan.md) 빠져나가기 `square` (전투 구역을 빠져나감) · `data/maps/calledan.json:796`
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건
- 바꿈: [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건

## st_asked

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sq_osk/ask](../04_Dialogue_Database/sq_osk.md#node-ask) 「찾으면 가져올게요.」 · `data/dialogues/sq_osk.json:14`
- 바꿈: 대화 [sq_osk](../04_Dialogue_Database/sq_osk.md) — 시작 노드 갈림(wait)
- 바꿈: 퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) — 퀘스트 시작
- 바꿈: 퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) — 퀘스트 단계 ask

## st_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sq_osk/truth](../04_Dialogue_Database/sq_osk.md#node-truth) 「넷은 부러졌어요. 하나는… 빠졌고요.」 (조건 [소지품: star_rivet*5]) · `data/dialogues/sq_osk.json:19`
- 켬: 대화 [sq_osk/proof](../04_Dialogue_Database/sq_osk.md#node-proof) 「하나가 빠졌어요. 하지만 넷이 먼저 부러졌어요. 하나로는 못 버텨요.」 (조건 [소지품: star_rivet*5]; 조사(지능) DC 13 성공) · `data/dialogues/sq_osk.json:20`
- 켬: 대화 [sq_osk/lie](../04_Dialogue_Database/sq_osk.md#node-lie) 「다섯 다 부러졌어요. 하늘이 그런 거예요.」 (조건 [소지품: star_rivet*5]; 기만(매력) DC 12 성공) · `data/dialogues/sq_osk.json:21`
- 켬: 대화 [sq_osk/keep](../04_Dialogue_Database/sq_osk.md#node-keep) 「(못을 도로 쥔다) 이건 내가 가질게요.」 (조건 [소지품: star_rivet*5]) · `data/dialogues/sq_osk.json:23`
- 바꿈: 대화 [sq_osk](../04_Dialogue_Database/sq_osk.md) — 시작 노드 갈림(after_kept)
- 바꿈: 대화 [sq_osk](../04_Dialogue_Database/sq_osk.md) — 시작 노드 갈림(after)
- 바꿈: 퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) — 퀘스트 단계 done (완료)

## st_kept

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_osk/keep](../04_Dialogue_Database/sq_osk.md#node-keep) 「(못을 도로 쥔다) 이건 내가 가질게요.」 (조건 [소지품: star_rivet*5]) · `data/dialogues/sq_osk.json:23`
- 바꿈: 대화 [sq_osk](../04_Dialogue_Database/sq_osk.md) — 시작 노드 갈림(after_kept)

## st_lie

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_osk/lie](../04_Dialogue_Database/sq_osk.md#node-lie) 「다섯 다 부러졌어요. 하늘이 그런 거예요.」 (조건 [소지품: star_rivet*5]; 기만(매력) DC 12 성공) · `data/dialogues/sq_osk.json:21`
- 바꾸는 것 없음

## st_proof

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sq_osk/proof](../04_Dialogue_Database/sq_osk.md#node-proof) 「하나가 빠졌어요. 하지만 넷이 먼저 부러졌어요. 하나로는 못 버텨요.」 (조건 [소지품: star_rivet*5]; 조사(지능) DC 13 성공) · `data/dialogues/sq_osk.json:20`
- 바꾸는 것 없음

## st_truth

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sq_osk/truth](../04_Dialogue_Database/sq_osk.md#node-truth) 「넷은 부러졌어요. 하나는… 빠졌고요.」 (조건 [소지품: star_rivet*5]) · `data/dialogues/sq_osk.json:19`
- 바꾸는 것 없음

## suggested

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 코드 `suggested` (주문 효과) · `scripts/rules/effects/suggestion.gd:28`
- 바꿈: 대화 [ashcloak_ambush/decide](../04_Dialogue_Database/ashcloak_ambush.md#node-decide) 선택지 6 — 선택지 조건
- 바꿈: 대화 [cw_captain/threat](../04_Dialogue_Database/cw_captain.md#node-threat) 선택지 4 — 선택지 조건
- 바꿈: 대화 [debt_collector/greet](../04_Dialogue_Database/debt_collector.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [fenel_vault/race](../04_Dialogue_Database/fenel_vault.md#node-race) 선택지 4 — 선택지 조건
- 바꿈: 대화 [lm_salome/debt](../04_Dialogue_Database/lm_salome.md#node-debt) 선택지 7 — 선택지 조건
- 바꿈: 대화 [lm_trick/keep](../04_Dialogue_Database/lm_trick.md#node-keep) 선택지 4 — 선택지 조건
- 바꿈: 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 6 — 선택지 조건
- 바꿈: 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 9 — 선택지 조건

## sw_aboard

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_captain/watch](../04_Dialogue_Database/sw_captain.md#node-watch) 선택지 1 「고맙습니다, 선장님. 지금 가요.」 (조건 `sw_order_known`) · `data/dialogues/sw_captain.json:13`
- 켬: 대화 [sw_captain/orders](../04_Dialogue_Database/sw_captain.md#node-orders) 선택지 1 「알아 올게요.」 (설득(매력) DC 15 성공) · `data/dialogues/sw_captain.json:14`
- 켬: 대화 [sw_captain/again](../04_Dialogue_Database/sw_captain.md#node-again) 선택지 1 「이번에는 다를 거예요.」 (통찰(지혜) DC 15 성공) · `data/dialogues/sw_captain.json:15`
- 바꿈: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 시작 노드 갈림(wait)
- 바꿈: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(isern)
- 바꿈: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(sayra)
- 바꿈: 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 단계 aboard

## sw_ain_ashore

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_ain/ashore](../04_Dialogue_Database/sw_ain.md#node-ashore) 선택지 1 「(같이 사다리를 내려간다)」 · `data/dialogues/sw_ain.json:43`
- 켬: 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 「(이세른이 두 손으로 받는다)」 (조건 [동행: isern] 그리고 꺼짐(`sw_heart_broken`)) · `data/dialogues/sw_ain.json:46`
- 바꿈: 대화 [sw_ain](../04_Dialogue_Database/sw_ain.md) — 대화 뒤 한마디 조건(leonic)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 ashore (완료)
- 바꿈: 에필로그 `byroads/sw_ashore` — 에필로그 장면
- 바꿈: 사건 장부 `d_sw_ain_ashore` — 사건 장부

## sw_ain_turned

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 그을린 골 `crash_scar` (살펴보기 성공) · `data/maps/starwreck.json:260`
- 바꾸는 것 없음

## sw_asked_by_yug

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sw_yug/stop](../04_Dialogue_Database/sw_yug.md#node-stop) 선택지 1 「해 볼게요.」 · `data/dialogues/sw_yug.json:12`
- 바꿈: 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 단계 yug

## sw_fall_seen

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 북쪽의 불빛 `far_fall` (살펴보기 성공) · `data/maps/amber_fields.json:2936`
- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 떨어지는 불빛 `falling_light` (살펴보기 성공) · `data/maps/starwreck.json:223`
- 바꿈: 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 시작

## sw_heard_ship

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sw_yug/ship](../04_Dialogue_Database/sw_yug.md#node-ship) 선택지 1 「살아남은 사람은요?」 · `data/dialogues/sw_yug.json:13`
- 켬: 대화 [sw_yug/ship](../04_Dialogue_Database/sw_yug.md#node-ship) 선택지 2 「내려가는 길이 있어요?」 · `data/dialogues/sw_yug.json:13`
- 켬: 대화 [sw_yug/way](../04_Dialogue_Database/sw_yug.md#node-way) 선택지 1 「고마워요. 뛰는 건… 봐서요.」 · `data/dialogues/sw_yug.json:15`
- 바꿈: 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 3 — 선택지 조건

## sw_heart_broken

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `starheart` (물체 부숨) · `data/maps/starwreck.json:359`
- 바꿈: 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [sw_madi/waiting](../04_Dialogue_Database/sw_madi.md#node-waiting) 선택지 1 — 선택지 조건
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 화면 `mover8_heart_beam` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 단계 landed (완료)(꺼져 있어야 함)
- 바꿈: 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 단계 shattered (완료)

## sw_heart_seen

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 별심장 `heart_look` (살펴보기 성공) · `data/maps/starwreck.json:359`
- 바꿈: 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 3 — 선택지 조건

## sw_iren_met_ain

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_ain/iren](../04_Dialogue_Database/sw_ain.md#node-iren) 선택지 1 「(기다린다)」 (조건 [동행: iren]) · `data/dialogues/sw_ain.json:28`
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 iren

## sw_know_lightning

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sw_madi/down](../04_Dialogue_Database/sw_madi.md#node-down) 선택지 1 「(한 걸음 다가선다) 다른 것도 물어볼게요.」 · `data/dialogues/sw_madi.json:110`
- 바꾸는 것 없음

## sw_line_lit

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sw_ain/signal](../04_Dialogue_Database/sw_ain.md#node-signal) 선택지 1 「(외투를 받아 든다)」 (조건 꺼짐(`sw_heart_broken`)) · `data/dialogues/sw_ain.json:40`
- 바꿈: 대화 [sw_ain](../04_Dialogue_Database/sw_ain.md) — 시작 노드 갈림(hold)
- 바꿈: 대화 [sw_ain](../04_Dialogue_Database/sw_ain.md) — 대화 뒤 한마디 조건(leonic)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 화면 `mover2_star_line` — 움직이는 배경이 나타남
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 line (완료)
- 바꿈: 에필로그 `byroads/sw_line` — 에필로그 장면
- 바꿈: 조우 `gn_top_echoes` — 증원·도움 조건

## sw_log_read

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 항해 일지 `ship_log` (살펴보기 성공) · `data/maps/starwreck.json:359`
- 바꿈: 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 단계 log

## sw_loop_broken

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `starheart` (물체 부숨) · `data/maps/starwreck.json:359`
- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_table` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 1.0/4.0번째)) · `data/maps/starwreck.json:359`
- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_heart` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 4.0/4.0번째)) · `data/maps/starwreck.json:359`
- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `loop_cut` (조건 `sw_loop_math` 그리고 꺼짐(`sw_loop_broken`); 장치 작동) · `data/maps/starwreck.json:359`
- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_bell` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 2.0/4.0번째)) · `data/maps/starwreck.json:359`
- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_sail` (조건 꺼짐(`sw_loop_broken`); 장치 작동(순서 3.0/4.0번째)) · `data/maps/starwreck.json:359`
- 바꿈: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [sw_yug](../04_Dialogue_Database/sw_yug.md) — 시작 노드 갈림(quiet)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`) — 인물·적 등장 조건
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [선장 오르마](../03_NPC_Database/starwreck__echo_0.md)(`echo_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 되풀이하는 선원(`echo_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 되풀이하는 선원(`echo_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 되풀이하는 포수(`echo_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md)의 되풀이하는 포수(`echo_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 장면 인물 `ain_frozen` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 장면 인물 `pio` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_table` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_heart` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `loop_cut` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_bell` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `hour_sail` — 장치 사용 조건(꺼져 있어야 함)
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 맵 변화 `sw_loop_broken` — 맵 변화: mark
- 바꿈: 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 단계 landed (완료)
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 시작

## sw_loop_math

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 별판의 셈 `star_math` (살펴보기 성공) · `data/maps/starwreck.json:359`
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 물체·장치 `loop_cut` — 장치 사용 조건
- 바꿈: 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 단계 math

## sw_madi_offer

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sw_madi/heart](../04_Dialogue_Database/sw_madi.md#node-heart) 선택지 1 「생각해 볼게요.」 (조건 (`sw_heart_seen` 또는 `sw_heard_ship`)) · `data/dialogues/sw_madi.json:131`
- 켬: 대화 [sw_madi/heart](../04_Dialogue_Database/sw_madi.md#node-heart) 선택지 2 「그 조각 하나에 사람 목숨이 들 텐데요.」 (조건 (`sw_heart_seen` 또는 `sw_heard_ship`)) · `data/dialogues/sw_madi.json:150`
- 바꿈: 대화 [sw_madi](../04_Dialogue_Database/sw_madi.md) — 시작 노드 갈림(waiting)

## sw_note_given

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_ain_camp/greet](../04_Dialogue_Database/sw_ain_camp.md#node-greet) 선택지 2 「(이렌의 쪽지를 건넨다)」 (조건 `sw_survivors` 그리고 꺼짐(`sw_note_given`)) · `data/dialogues/sw_ain_camp.json:9`
- 바꿈: 대화 [sw_ain_camp/greet](../04_Dialogue_Database/sw_ain_camp.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## sw_order_known

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 복도의 당직 수칙 `crew_rules` (살펴보기 성공) · `data/maps/starwreck.json:359`
- 바꿈: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md) — 대화 뒤 한마디 조건(sayra)
- 바꿈: 대화 [sw_captain/greet](../04_Dialogue_Database/sw_captain.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) — 퀘스트 단계 order

## sw_shard_sold

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 4 「(별심장 조각을 내민다) 이거, 살래요? (금화 400)」 (조건 `sw_heart_broken` 그리고 꺼짐(`sw_shard_sold`)) · `data/dialogues/sw_madi.json:73`
- 켬: 대화 [sw_madi/waiting](../04_Dialogue_Database/sw_madi.md#node-waiting) 선택지 1 「(별심장 조각을 내민다) 이거, 살래요? (금화 400)」 (조건 `sw_heart_broken` 그리고 꺼짐(`sw_shard_sold`)) · `data/dialogues/sw_madi.json:227`
- 바꿈: 대화 [sw_madi](../04_Dialogue_Database/sw_madi.md) — 시작 노드 갈림(waiting)(꺼져 있어야 함)
- 바꿈: 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sw_madi/waiting](../04_Dialogue_Database/sw_madi.md#node-waiting) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 사건 장부 `d_sw_shard_sold` — 사건 장부

## sw_signal_off

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_ain/ashore](../04_Dialogue_Database/sw_ain.md#node-ashore) 선택지 1 「(같이 사다리를 내려간다)」 · `data/dialogues/sw_ain.json:43`
- 켬: 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 「(이세른이 두 손으로 받는다)」 (조건 [동행: isern] 그리고 꺼짐(`sw_heart_broken`)) · `data/dialogues/sw_ain.json:46`
- 바꿈: [별배 무덤](../02_World_and_Maps/starwreck.md) 화면 `mover8_heart_beam` — 움직이는 배경이 나타남(꺼져 있어야 함)

## sw_survivors

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md) 살펴보기 돌무더기 여덟 `eleven_stones` (살펴보기 성공) · `data/maps/starwreck.json:244`
- 바꿈: 대화 [sw_ain/years](../04_Dialogue_Database/sw_ain.md#node-years) 선택지 1 — 선택지 조건
- 바꿈: 대화 [sw_ain_camp/greet](../04_Dialogue_Database/sw_ain_camp.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 survivors

## sw_to_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 「(이세른이 두 손으로 받는다)」 (조건 [동행: isern] 그리고 꺼짐(`sw_heart_broken`)) · `data/dialogues/sw_ain.json:46`
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 isern (완료)
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 ashore (완료)(꺼져 있어야 함)

## sw_warden_down

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side_fight

- 켬: [별배 무덤](../02_World_and_Maps/starwreck.md)의 [별심장 파수](../03_NPC_Database/heart_warden.md)(`heart_warden`) (`heart_warden` 죽음(death_flags)) · `data/maps/starwreck.json:142`
- 바꿈: 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sw_warden](../04_Dialogue_Database/sw_warden.md) — 구역 진입 대화 조건(꺼져 있어야 함)

## sw_warden_stood

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side

- 켬: 대화 [sw_warden/stand](../04_Dialogue_Database/sw_warden.md#node-stand) 선택지 1 「(별쇠를 뽑아 든다)」 (조건 `sw_watchword`) · `data/dialogues/sw_warden.json:12`
- 바꿈: 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sw_warden](../04_Dialogue_Database/sw_warden.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [sw_warden](../04_Dialogue_Database/sw_warden.md) — 시작 노드 갈림(idle)

## sw_watchword

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_ain/word](../04_Dialogue_Database/sw_ain.md#node-word) 선택지 1 「상냥하게요. 그럴게요.」 (조건 꺼짐(`sw_warden_down`) 그리고 꺼짐(`sw_warden_stood`) 그리고 꺼짐(`sw_watchword`)) · `data/dialogues/sw_ain.json:37`
- 바꿈: 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sw_warden/greet](../04_Dialogue_Database/sw_warden.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md) — 퀘스트 단계 word

## sw_yug_thanked

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sw_yug/quiet](../04_Dialogue_Database/sw_yug.md#node-quiet) 선택지 1 「이제 시간은 어떻게 재요?」 · `data/dialogues/sw_yug.json:16`
- 켬: 대화 [sw_yug/quiet](../04_Dialogue_Database/sw_yug.md#node-quiet) 선택지 2 「(같이 듣는다)」 · `data/dialogues/sw_yug.json:16`
- 바꿈: 대화 [sw_yug](../04_Dialogue_Database/sw_yug.md) — 시작 노드 갈림(later)

## tc_asked_quake

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_tis/quake](../04_Dialogue_Database/tc_tis.md#node-quake) 「방금 하늘이 꿀렁한 거, 너도 느꼈어?」 (조건 꺼짐(`tc_asked_quake`)) · `data/dialogues/tc_tis.json:13`
- 바꿈: 대화 [tc_tis/greet](../04_Dialogue_Database/tc_tis.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/greet](../04_Dialogue_Database/tc_tis.md#node-greet) 선택지 6 — 선택지 조건
- 바꿈: 대화 [tc_tis/again](../04_Dialogue_Database/tc_tis.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/again](../04_Dialogue_Database/tc_tis.md#node-again) 선택지 6 — 선택지 조건
- 바꿈: 대화 [tc_tis/where](../04_Dialogue_Database/tc_tis.md#node-where) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/where](../04_Dialogue_Database/tc_tis.md#node-where) 선택지 6 — 선택지 조건
- 바꿈: 대화 [tc_tis/quake](../04_Dialogue_Database/tc_tis.md#node-quake) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/quake](../04_Dialogue_Database/tc_tis.md#node-quake) 선택지 6 — 선택지 조건
- 바꿈: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 선택지 6 — 선택지 조건
- 바꿈: 대화 [tc_tis/no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) 선택지 6 — 선택지 조건
- 바꿈: 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) 선택지 6 — 선택지 조건
- 바꿈: 대화 [tc_tis/hint](../04_Dialogue_Database/tc_tis.md#node-hint) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/hint](../04_Dialogue_Database/tc_tis.md#node-hint) 선택지 6 — 선택지 조건

## tc_asked_where

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_tis/where](../04_Dialogue_Database/tc_tis.md#node-where) 「여기가 어디야? 저 사람들은 누구고?」 (조건 꺼짐(`tc_asked_where`)) · `data/dialogues/tc_tis.json:12`
- 바꿈: 대화 [tc_tis/greet](../04_Dialogue_Database/tc_tis.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/again](../04_Dialogue_Database/tc_tis.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/where](../04_Dialogue_Database/tc_tis.md#node-where) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/quake](../04_Dialogue_Database/tc_tis.md#node-quake) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/hint](../04_Dialogue_Database/tc_tis.md#node-hint) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## tc_bait_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」 (조건 `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`); 통찰(지혜) DC 12 성공) · `data/dialogues/tc_tis.json:14`
- 켬: 대화 [tc_tis/no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」 (조건 `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`); 통찰(지혜) DC 12 실패) · `data/dialogues/tc_tis.json:15`
- 바꿈: 대화 [tc_tis/greet](../04_Dialogue_Database/tc_tis.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/again](../04_Dialogue_Database/tc_tis.md#node-again) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/where](../04_Dialogue_Database/tc_tis.md#node-where) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/quake](../04_Dialogue_Database/tc_tis.md#node-quake) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/hint](../04_Dialogue_Database/tc_tis.md#node-hint) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## tc_braced

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_trapped/braced](../04_Dialogue_Database/tc_trapped.md#node-braced) 「(등으로 들보를 받친다. 다치겠지만 틀림없이 된다)」 · `data/dialogues/tc_trapped.json:13`
- 바꿈: 사건 장부 `d_tc_braced` — 사건 장부

## tc_cell_open

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_tis/join](../04_Dialogue_Database/tc_tis.md#node-join) 「같이 나가자. 내 문 좀 열어 줘.」 · `data/dialogues/tc_tis.json:18`
- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 물체·장치 `loose_bar` (장치 작동) · `data/maps/tithe_cells.json:496`
- 바꿈: 대화 [tc_tis/greet](../04_Dialogue_Database/tc_tis.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/greet](../04_Dialogue_Database/tc_tis.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/again](../04_Dialogue_Database/tc_tis.md#node-again) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/again](../04_Dialogue_Database/tc_tis.md#node-again) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/where](../04_Dialogue_Database/tc_tis.md#node-where) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/where](../04_Dialogue_Database/tc_tis.md#node-where) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/quake](../04_Dialogue_Database/tc_tis.md#node-quake) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/quake](../04_Dialogue_Database/tc_tis.md#node-quake) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/hint](../04_Dialogue_Database/tc_tis.md#node-hint) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/hint](../04_Dialogue_Database/tc_tis.md#node-hint) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 맵 변화 `tc_cell_open` — 맵 변화: mark, unlock

## tc_freed_corin

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_trapped/lifted](../04_Dialogue_Database/tc_trapped.md#node-lifted) 「(들보를 어깨로 밀어 올린다)」 (운동(근력) DC 12 성공) · `data/dialogues/tc_trapped.json:11`
- 켬: 대화 [tc_trapped/together](../04_Dialogue_Database/tc_trapped.md#node-together) 「티스, 반대쪽 좀 잡아.」 (조건 [동행: tis]) · `data/dialogues/tc_trapped.json:12`
- 켬: 대화 [tc_trapped/braced](../04_Dialogue_Database/tc_trapped.md#node-braced) 「(등으로 들보를 받친다. 다치겠지만 틀림없이 된다)」 · `data/dialogues/tc_trapped.json:13`
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 — 선택지 조건
- 바꿈: 대화 [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md) — 시작 노드 갈림(saved)
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 — 선택지 조건
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [들보에 깔린 남자](../03_NPC_Database/tc_corin.md)(`corin`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md)(`bessa`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 corin
- 바꿈: 사건 장부 `d_tc_freed` — 사건 장부

## tc_gaoler_fooled

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

- 켬: 대화 [tc_gaoler/fooled](../04_Dialogue_Database/tc_gaoler.md#node-fooled) 「그래, 교대다. 열쇠 주고 올라가서 자.」 (기만(매력) DC 12 성공) · `data/dialogues/tc_gaoler.json:14`
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [졸린 간수](../03_NPC_Database/tithe_cells__gaoler.md)(`gaoler`) — 인물·적 등장 조건(꺼져 있어야 함)

## tc_gaoler_met

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_gaoler/greet](../04_Dialogue_Database/tc_gaoler.md#node-greet) · `data/dialogues/tc_gaoler.json:10`
- 바꾸는 것 없음

## tc_gaoler_ok

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

- 켬: 대화 [tc_gaoler/dice](../04_Dialogue_Database/tc_gaoler.md#node-dice) 「(의자 밑의 주사위를 집는다) 한 판 할까? 열쇠 걸고.」 (조건 꺼짐(`tc_gaoler_ring`)) · `data/dialogues/tc_gaoler.json:12`
- 켬: 대화 [tc_gaoler/sky](../04_Dialogue_Database/tc_gaoler.md#node-sky) 「모자는 위에서 누가 밟았어. 하늘 흔들릴 때.」 (기만(매력) DC 12 실패) · `data/dialogues/tc_gaoler.json:13`
- 켬: 대화 [tc_gaoler/fooled](../04_Dialogue_Database/tc_gaoler.md#node-fooled) 「그래, 교대다. 열쇠 주고 올라가서 자.」 (기만(매력) DC 12 성공) · `data/dialogues/tc_gaoler.json:14`
- 켬: 대화 [tc_gaoler/asleep](../04_Dialogue_Database/tc_gaoler.md#node-asleep) · `data/dialogues/tc_gaoler.json:15`
- 바꿈: 대화 [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md) — 시작 노드 갈림(greet)
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 출입 제한 구역 `cell_row` — 출입 허락 조건

## tc_gaoler_ring

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: 대화 [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md) — 시작 노드 갈림(asleep)
- 바꿈: 대화 [tc_gaoler/greet](../04_Dialogue_Database/tc_gaoler.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_gaoler/unsure](../04_Dialogue_Database/tc_gaoler.md#node-unsure) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## tc_gold_back

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_tis/tc_gold](../04_Dialogue_Database/recruit_tis.md#node-tc_gold) 「내 금화부터 내놔.」 (조건 `tc_tis_gold` 그리고 꺼짐(`tc_gold_back`)) · `data/dialogues/recruit_tis.json:81`
- 켬: 대화 [tis_road/gold](../04_Dialogue_Database/tis_road.md#node-gold) 「내 금화는 아직 안 돌려줬는데.」 (조건 `tc_tis_gold` 그리고 꺼짐(`tc_gold_back`)) · `data/dialogues/tis_road.json:19`
- 바꿈: 대화 [recruit_tis/tc_again](../04_Dialogue_Database/recruit_tis.md#node-tc_again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tis_road/greet](../04_Dialogue_Database/tis_road.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## tc_hall_out

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 빠져나가기 `long_hall` (전투 구역을 빠져나감) · `data/maps/tithe_cells.json:196`
- 바꾸는 것 없음

## tc_hint

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_tis/hint](../04_Dialogue_Database/tc_tis.md#node-hint) 「창살을 힘으로 휘어 볼 건데, 어디가 약해?」 (조건 꺼짐(`tc_hint`) 그리고 꺼짐(`tc_cell_open`)) · `data/dialogues/tc_tis.json:17`
- 바꿈: 대화 [tc_tis/greet](../04_Dialogue_Database/tc_tis.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/again](../04_Dialogue_Database/tc_tis.md#node-again) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/where](../04_Dialogue_Database/tc_tis.md#node-where) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/quake](../04_Dialogue_Database/tc_tis.md#node-quake) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/hint](../04_Dialogue_Database/tc_tis.md#node-hint) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## tc_jent

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_revolt/jent_ok](../04_Dialogue_Database/tc_revolt.md#node-jent_ok) 「(젠트의 어깨를 잡는다) 뒤에만 붙어 있어. 그걸로 충분해.」 (조건 꺼짐(`tc_jent`); 설득(매력) DC 10 성공) · `data/dialogues/tc_revolt.json:14`
- 켬: 대화 [tc_revolt/jent_no](../04_Dialogue_Database/tc_revolt.md#node-jent_no) 「(젠트의 어깨를 잡는다) 뒤에만 붙어 있어. 그걸로 충분해.」 (조건 꺼짐(`tc_jent`); 설득(매력) DC 10 실패) · `data/dialogues/tc_revolt.json:15`
- 바꿈: 대화 [tc_revolt/greet](../04_Dialogue_Database/tc_revolt.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_revolt/again](../04_Dialogue_Database/tc_revolt.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_revolt/oil](../04_Dialogue_Database/tc_revolt.md#node-oil) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_revolt/jent_ok](../04_Dialogue_Database/tc_revolt.md#node-jent_ok) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_revolt/jent_no](../04_Dialogue_Database/tc_revolt.md#node-jent_no) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## tc_jent_ok

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_revolt/jent_ok](../04_Dialogue_Database/tc_revolt.md#node-jent_ok) 「(젠트의 어깨를 잡는다) 뒤에만 붙어 있어. 그걸로 충분해.」 (조건 꺼짐(`tc_jent`); 설득(매력) DC 10 성공) · `data/dialogues/tc_revolt.json:14`
- 바꾸는 것 없음

## tc_ledger

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 살펴보기 펼쳐진 장부 `sack_ledger` (살펴보기 성공) · `data/maps/tithe_cells.json:545`
- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 살펴보기 펼쳐진 장부 `sack_ledger` (살펴보기 실패) · `data/maps/tithe_cells.json:545`
- 바꿈: 대화 [tc_revolt/won](../04_Dialogue_Database/tc_revolt.md#node-won) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 ledger

## tc_left_corin

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_trapped/left](../04_Dialogue_Database/tc_trapped.md#node-left) 「미안해요. 여기 있다간 다 죽어요.」 · `data/dialogues/tc_trapped.json:14`
- 바꿈: 대화 [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md) — 시작 노드 갈림(left)

## tc_names

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 살펴보기 옆 감방의 벽 `cell_tally` (살펴보기 성공) · `data/maps/tithe_cells.json:526`
- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 살펴보기 옆 감방의 벽 `cell_tally` (살펴보기 실패) · `data/maps/tithe_cells.json:526`
- 바꾸는 것 없음

## tc_od_come

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_odile/come](../04_Dialogue_Database/tc_odile.md#node-come) 「같이 나가요. 지금이면 나갈 수 있어요.」 (조건 꺼짐(`tc_od_come`) 그리고 `tc_od_gone`) · `data/dialogues/tc_odile.json:15`
- 바꿈: 대화 [tc_odile/greet](../04_Dialogue_Database/tc_odile.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/again](../04_Dialogue_Database/tc_odile.md#node-again) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/who](../04_Dialogue_Database/tc_odile.md#node-who) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/rest](../04_Dialogue_Database/tc_odile.md#node-rest) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/gone](../04_Dialogue_Database/tc_odile.md#node-gone) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/come](../04_Dialogue_Database/tc_odile.md#node-come) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## tc_od_free

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_odile/after](../04_Dialogue_Database/tc_odile.md#node-after) · `data/dialogues/tc_odile.json:17`
- 바꾸는 것 없음

## tc_od_gone

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_odile/gone](../04_Dialogue_Database/tc_odile.md#node-gone) 「다친 사람들은 다 어디 갔어요?」 (조건 꺼짐(`tc_od_gone`)) · `data/dialogues/tc_odile.json:14`
- 바꿈: 대화 [tc_odile/greet](../04_Dialogue_Database/tc_odile.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/greet](../04_Dialogue_Database/tc_odile.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [tc_odile/again](../04_Dialogue_Database/tc_odile.md#node-again) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/again](../04_Dialogue_Database/tc_odile.md#node-again) 선택지 4 — 선택지 조건
- 바꿈: 대화 [tc_odile/who](../04_Dialogue_Database/tc_odile.md#node-who) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/who](../04_Dialogue_Database/tc_odile.md#node-who) 선택지 4 — 선택지 조건
- 바꿈: 대화 [tc_odile/rest](../04_Dialogue_Database/tc_odile.md#node-rest) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/rest](../04_Dialogue_Database/tc_odile.md#node-rest) 선택지 4 — 선택지 조건
- 바꿈: 대화 [tc_odile/gone](../04_Dialogue_Database/tc_odile.md#node-gone) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/gone](../04_Dialogue_Database/tc_odile.md#node-gone) 선택지 4 — 선택지 조건
- 바꿈: 대화 [tc_odile/come](../04_Dialogue_Database/tc_odile.md#node-come) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/come](../04_Dialogue_Database/tc_odile.md#node-come) 선택지 4 — 선택지 조건

## tc_od_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_odile/greet](../04_Dialogue_Database/tc_odile.md#node-greet) · `data/dialogues/tc_odile.json:10`
- 바꿈: 대화 [tc_odile](../04_Dialogue_Database/tc_odile.md) — 시작 노드 갈림(again)

## tc_od_rest

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_odile/rest](../04_Dialogue_Database/tc_odile.md#node-rest) 「여기서 좀 누워도 될까요?」 (조건 꺼짐(`tc_od_rest`)) · `data/dialogues/tc_odile.json:13`
- 바꿈: 대화 [tc_odile/greet](../04_Dialogue_Database/tc_odile.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/again](../04_Dialogue_Database/tc_odile.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/who](../04_Dialogue_Database/tc_odile.md#node-who) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/rest](../04_Dialogue_Database/tc_odile.md#node-rest) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/gone](../04_Dialogue_Database/tc_odile.md#node-gone) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/come](../04_Dialogue_Database/tc_odile.md#node-come) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## tc_od_who

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_odile/who](../04_Dialogue_Database/tc_odile.md#node-who) 「당신도 갇힌 사람이에요?」 (조건 꺼짐(`tc_od_who`)) · `data/dialogues/tc_odile.json:12`
- 바꿈: 대화 [tc_odile/greet](../04_Dialogue_Database/tc_odile.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/again](../04_Dialogue_Database/tc_odile.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/who](../04_Dialogue_Database/tc_odile.md#node-who) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/rest](../04_Dialogue_Database/tc_odile.md#node-rest) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/gone](../04_Dialogue_Database/tc_odile.md#node-gone) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_odile/come](../04_Dialogue_Database/tc_odile.md#node-come) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## tc_oil

대화 태그(살펴보기·자동 판정·주문) · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 살펴보기 기름 냄새 `oil_look` (살펴보기 성공) · `data/maps/tithe_cells.json:582`
- 바꾸는 것 없음

## tc_oil_won

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 구역 기름 창고 (구역의 적을 모두 처리) · `data/maps/tithe_cells.json:195`
- 바꿈: 대화 [tc_odile](../04_Dialogue_Database/tc_odile.md) — 시작 노드 갈림(after)
- 바꿈: 대화 [tc_revolt](../04_Dialogue_Database/tc_revolt.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_revolt](../04_Dialogue_Database/tc_revolt.md) — 시작 노드 갈림(won)

## tc_plan_oil

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_revolt/oil](../04_Dialogue_Database/tc_revolt.md#node-oil) 「통이 새고 있어요. 등잔부터 깨면 어때요?」 (조건 꺼짐(`tc_plan_oil`)) · `data/dialogues/tc_revolt.json:13`
- 바꿈: 대화 [tc_revolt/greet](../04_Dialogue_Database/tc_revolt.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_revolt/again](../04_Dialogue_Database/tc_revolt.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_revolt/oil](../04_Dialogue_Database/tc_revolt.md#node-oil) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_revolt/jent_ok](../04_Dialogue_Database/tc_revolt.md#node-jent_ok) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_revolt/jent_no](../04_Dialogue_Database/tc_revolt.md#node-jent_no) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## tc_prisoner

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 컷신 `cells_wake`([초소 지하 감방](../02_World_and_Maps/tithe_cells.md)) (컷신이 끝남) · `data/cutscenes/cells_wake.json:1`
- 바꿈: 대화 [dying_merchant/greet](../04_Dialogue_Database/dying_merchant.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 2 — 선택지 조건
- 바꿈: 대화 [recruit_torvan_march/stranger](../04_Dialogue_Database/recruit_torvan_march.md#node-stranger) 선택지 1 — 선택지 조건
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 컷신 `vale_arrive`([잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)) — 컷신 조건(꺼져 있어야 함)
- 바꿈: 컷신 `vale_from_below`([잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)) — 컷신 조건

## tc_rebels_free

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_revolt/won](../04_Dialogue_Database/tc_revolt.md#node-won) · `data/dialogues/tc_revolt.json:18`
- 바꿈: 대화 [tc_revolt](../04_Dialogue_Database/tc_revolt.md) — 시작 노드 갈림(bye)
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [하다](../03_NPC_Database/vartan_march__hada.md)(`hada`) — 인물·적 등장 조건
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오빈](../03_NPC_Database/vartan_march__obin.md)(`obin`) — 인물·적 등장 조건
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [젠트](../03_NPC_Database/vartan_march__jent.md)(`jent`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 free

## tc_rebels_ledger

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_revolt/names](../04_Dialogue_Database/tc_revolt.md#node-names) 「장부는 저 위 방에 있어요. 이름이 다 적혀 있을 거예요.」 (조건 `tc_ledger`) · `data/dialogues/tc_revolt.json:19`
- 바꿈: 대화 [hada_march](../04_Dialogue_Database/hada_march.md) — 시작 노드 갈림(ledger)

## tc_rebels_west

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_revolt/west](../04_Dialogue_Database/tc_revolt.md#node-west) 「계단은 서쪽이에요. 같이 가요.」 · `data/dialogues/tc_revolt.json:20`
- 바꾸는 것 없음

## tc_revolt

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_revolt/together](../04_Dialogue_Database/tc_revolt.md#node-together) 「좋아요. 셋을 세면 같이 들어가요.」 · `data/dialogues/tc_revolt.json:16`
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 아군 참전 `oil_store` — 아군 참전 조건

## tc_revolt_alone

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_revolt/alone](../04_Dialogue_Database/tc_revolt.md#node-alone) 「여러분은 여기 있어요. 우리끼리 할게요.」 · `data/dialogues/tc_revolt.json:17`
- 바꾸는 것 없음

## tc_revolt_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_revolt/greet](../04_Dialogue_Database/tc_revolt.md#node-greet) · `data/dialogues/tc_revolt.json:11`
- 바꿈: 대화 [tc_revolt](../04_Dialogue_Database/tc_revolt.md) — 시작 노드 갈림(again)
- 바꿈: 퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 revolt

## tc_tis_again

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_tis/tc_again](../04_Dialogue_Database/recruit_tis.md#node-tc_again) · `data/dialogues/recruit_tis.json:34`
- 바꿈: 대화 [recruit_tis](../04_Dialogue_Database/recruit_tis.md) — 시작 노드 갈림(tc_again)(꺼져 있어야 함)

## tc_tis_asked

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_tis_exit/stay](../04_Dialogue_Database/tc_tis_exit.md#node-stay) 「갈 데 없으면 같이 가지 그래?」 · `data/dialogues/tc_tis_exit.json:14`
- 바꾸는 것 없음

## tc_tis_caught

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_tis_exit/caught](../04_Dialogue_Database/tc_tis_exit.md#node-caught) 「(허리춤으로 다가오는 손을 본다)」 (감지(지혜) DC 13 성공) · `data/dialogues/tc_tis_exit.json:16`
- 바꾸는 것 없음

## tc_tis_caught_bait

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 「간수가 하나라며. 나를 미끼로 쓸 생각이지?」 (조건 `tc_asked_quake` 그리고 꺼짐(`tc_bait_said`); 통찰(지혜) DC 12 성공) · `data/dialogues/tc_tis.json:14`
- 바꾸는 것 없음

## tc_tis_gold

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_tis_exit/stay](../04_Dialogue_Database/tc_tis_exit.md#node-stay) 「갈 데 없으면 같이 가지 그래?」 · `data/dialogues/tc_tis_exit.json:14`
- 켬: 대화 [tc_tis_exit/thanks](../04_Dialogue_Database/tc_tis_exit.md#node-thanks) 「고마웠어. 덕분에 나왔다.」 · `data/dialogues/tc_tis_exit.json:15`
- 바꿈: 대화 [recruit_tis/tc_again](../04_Dialogue_Database/recruit_tis.md#node-tc_again) 선택지 1 — 선택지 조건
- 바꿈: 대화 [tis_road/greet](../04_Dialogue_Database/tis_road.md#node-greet) 선택지 2 — 선택지 조건

## tc_tis_helped

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_trapped/together](../04_Dialogue_Database/tc_trapped.md#node-together) 「티스, 반대쪽 좀 잡아.」 (조건 [동행: tis]) · `data/dialogues/tc_trapped.json:12`
- 바꾸는 것 없음

## tc_tis_joined

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_tis/join](../04_Dialogue_Database/tc_tis.md#node-join) 「같이 나가자. 내 문 좀 열어 줘.」 · `data/dialogues/tc_tis.json:18`
- 바꿈: 대화 [tc_revolt/greet](../04_Dialogue_Database/tc_revolt.md#node-greet) — 조건부 대사
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [달려온 수금꾼](../03_NPC_Database/_groups.md#tithe_cellschaser_a)(`chaser_c`) — 인물·적 등장 조건
- 바꿈: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md)의 [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_b)(`collector_b`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) — 퀘스트 단계 tis

## tc_tis_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tc_tis/greet](../04_Dialogue_Database/tc_tis.md#node-greet) · `data/dialogues/tc_tis.json:10`
- 바꿈: 대화 [recruit_tis](../04_Dialogue_Database/recruit_tis.md) — 시작 노드 갈림(tc_again)
- 바꿈: 대화 [tc_tis](../04_Dialogue_Database/tc_tis.md) — 시작 노드 갈림(again)

## tc_tools

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) 「공구만 빌려줘. 문은 내가 열게.」 (조건 꺼짐(`tc_tools`) 그리고 꺼짐(`tc_cell_open`)) · `data/dialogues/tc_tis.json:16`
- 바꿈: 대화 [tc_tis/greet](../04_Dialogue_Database/tc_tis.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/again](../04_Dialogue_Database/tc_tis.md#node-again) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/where](../04_Dialogue_Database/tc_tis.md#node-where) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/quake](../04_Dialogue_Database/tc_tis.md#node-quake) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/bait](../04_Dialogue_Database/tc_tis.md#node-bait) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [tc_tis/hint](../04_Dialogue_Database/tc_tis.md#node-hint) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## tc_torvan_unaware

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [dying_merchant/tc_guard](../04_Dialogue_Database/dying_merchant.md#node-tc_guard) 「저기 서 있는 용병은요? 저 사람도 알았어요?」 (조건 `tc_prisoner` 그리고 꺼짐(`tc_wagon_said`)) · `data/dialogues/dying_merchant.json:103`
- 바꾸는 것 없음

## tc_wagon_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [dying_merchant/tc_wagon](../04_Dialogue_Database/dying_merchant.md#node-tc_wagon) 「당신 마차에 창살이 달려 있네요. 나도 저기 실려 왔어요.」 (조건 `tc_prisoner` 그리고 꺼짐(`tc_wagon_said`)) · `data/dialogues/dying_merchant.json:73`
- 바꿈: 대화 [dying_merchant/greet](../04_Dialogue_Database/dying_merchant.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## thoughts

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 주문 `detect_thoughts` (주문 `detect_thoughts`(생각 탐지)) · `data/content/spells.json:2128`
- 바꿈: 대화 [goblin_toll/greet](../04_Dialogue_Database/goblin_toll.md#node-greet) 선택지 4 — 선택지 조건

## tis_at_march

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tis_road/ahead](../04_Dialogue_Database/tis_road.md#node-ahead) 「안전하진 않아. 그래도 등 뒤는 봐 줄게.」 (조건 꺼짐([마음이 기욺(호감 +2 이상): tis]); 설득(매력) DC 12 실패) · `data/dialogues/tis_road.json:37`
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)

## tis_coerced

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_tis/coerced](../04_Dialogue_Database/recruit_tis.md#node-coerced) 「우리랑 가. 싫으면 지금 여기서 크게 말할게.」 (위협(매력) DC 12 성공) · `data/dialogues/recruit_tis.json:359`
- 바꿈: 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(threat)

## tis_covered

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: talk

- 켬: 대화 [recruit_tis/covered](../04_Dialogue_Database/recruit_tis.md#node-covered) 「입 다물게. 여기서 언제까지 버틸 거야? 우리랑 가자.」 · `data/dialogues/recruit_tis.json:384`
- 바꿈: 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 6 — 선택지 조건
- 바꿈: 대화 [tis_road/debt_cool](../04_Dialogue_Database/tis_road.md#node-debt_cool) 선택지 1 — 선택지 조건

## tis_curtain_opened

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, talk, x_erase

- 켬: 대화 [tis_last_night/curtain](../04_Dialogue_Database/tis_last_night.md#node-curtain) 「엄마 말고 네가 대답해, 티스. 네 목소리로.」 (설득(매력) DC 16 성공) · `data/dialogues/tis_last_night.json:108`
- 켬: 대화 [tis_last_night/mother](../04_Dialogue_Database/tis_last_night.md#node-mother) 「(밖에서 서성이는 로웨나를 들여보낸다)」 (조건 `tis_mother_tricked`) · `data/dialogues/tis_last_night.json:122`
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 curtain (완료)
- 바꿈: 에필로그 `tis/tis_4` — 에필로그 장면
- 바꿈: 에필로그 `tis/tis_5` — 에필로그 장면
- 바꿈: 에필로그 `tis/tis_6` — 에필로그 장면

## tis_family_together

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, talk, x_erase

- 켬: 대화 [tis_last_night/mother](../04_Dialogue_Database/tis_last_night.md#node-mother) 「(밖에서 서성이는 로웨나를 들여보낸다)」 (조건 `tis_mother_tricked`) · `data/dialogues/tis_last_night.json:126`
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 family
- 바꿈: 에필로그 `tis/tis_4` — 에필로그 장면

## tis_fled_toll

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_tis/coerced](../04_Dialogue_Database/recruit_tis.md#node-coerced) 「우리랑 가. 싫으면 지금 여기서 크게 말할게.」 (위협(매력) DC 12 성공) · `data/dialogues/recruit_tis.json:363`
- 켬: 대화 [recruit_tis/exposed](../04_Dialogue_Database/recruit_tis.md#node-exposed) 「(산적들에게) 어이, 너희 점쟁이가 자루에 손을 대는데.」 · `data/dialogues/recruit_tis.json:451`
- 바꿈: 대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(ahead)(꺼져 있어야 함)
- 바꿈: 대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(stranger)(꺼져 있어야 함)
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tis_fled

## tis_glove_mark

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) · `data/dialogues/recruit_tis.json:126`
- 바꿈: 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) 선택지 3 — 선택지 조건

## tis_last_lie

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, king, seat, side, side_fight, x_rite, x_walk

- 켬: 대화 [tis_last_night/lie](../04_Dialogue_Database/tis_last_night.md#node-lie) 「(말없이 곁에 선다)」 · `data/dialogues/tis_last_night.json:94`
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 last_lie (완료)
- 바꿈: 에필로그 `tis/tis_2` — 에필로그 장면
- 바꿈: 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함)

## tis_last_night_seen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [tis_last_night/greet](../04_Dialogue_Database/tis_last_night.md#node-greet) · `data/dialogues/tis_last_night.json:28`
- 바꿈: 대화 [tis_last_night](../04_Dialogue_Database/tis_last_night.md) — 캠프 대화 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 night

## tis_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: leave

- 켬: 대화 [camp_tis_act2/expose](../04_Dialogue_Database/camp_tis_act2.md#node-expose) 「다들 모아 놓고 말할 거야. 네가 그동안 뭘 팔고 다녔는지.」 · `data/dialogues/camp_tis_act2.json:16`
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 tis_left
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 end_tis_left (완료)
- 바꿈: 에필로그 `tis/tis_1` — 에필로그 장면
- 바꿈: 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함)

## tis_lip_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: talk

- 켬: 대화 [tis_road/lip](../04_Dialogue_Database/tis_road.md#node-lip) 「입술부터 봐요. 가만있어요.」 (조건 꺼짐(`tis_lip_done`)) · `data/dialogues/tis_road.json:16`
- 바꿈: 대화 [tis_road/greet](../04_Dialogue_Database/tis_road.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)

## tis_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_tis/tc_again](../04_Dialogue_Database/recruit_tis.md#node-tc_again) · `data/dialogues/recruit_tis.json:38`
- 켬: 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) · `data/dialogues/recruit_tis.json:201`
- 켬: 대화 [recruit_tis/caught](../04_Dialogue_Database/recruit_tis.md#node-caught) 「그 자루에 들어간 손, 여전하네.」 · `data/dialogues/recruit_tis.json:346`
- 켬: 대화 [recruit_tis_camp/stranger](../04_Dialogue_Database/recruit_tis_camp.md#node-stranger) · `data/dialogues/recruit_tis_camp.json:194`
- 바꿈: 대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(ahead)

## tis_mother_exposed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tis_rowena/exposed](../04_Dialogue_Database/tis_rowena.md#node-exposed) 「그럼 재망토에 이 마을을 알릴게요. 그 사람들이 다 끝내 주겠죠.」 (조건 [동행: tis]) · `data/dialogues/tis_rowena.json:215`
- 바꿈: 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건
- 바꿈: 대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [tis_rowena](../04_Dialogue_Database/tis_rowena.md) — 시작 노드 갈림(after_exposed)
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 exposed
- 바꿈: 사건 장부 `d_tis_mother_exposed` — 사건 장부
- 바꿈: 동료끼리의 말 `banter_same_illness` — 동료끼리의 말
- 바꿈: 동료끼리의 말 `banter_your_mother` — 동료끼리의 말

## tis_mother_let_go

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tis_rowena/let_go](../04_Dialogue_Database/tis_rowena.md#node-let_go) 「티스, 네 엄마야. 네가 정해.」 (조건 [동행: tis]) · `data/dialogues/tis_rowena.json:201`
- 바꿈: 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건
- 바꿈: 대화 [tis_rowena](../04_Dialogue_Database/tis_rowena.md) — 시작 노드 갈림(after_let_go)
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 let_go
- 바꿈: 에필로그 `tis/tis_3` — 에필로그 장면
- 바꿈: 동료끼리의 말 `banter_same_illness` — 동료끼리의 말
- 바꿈: 동료끼리의 말 `banter_your_mother` — 동료끼리의 말

## tis_mother_tricked

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, talk, x_erase

- 켬: 대화 [tis_rowena/tricked](../04_Dialogue_Database/tis_rowena.md#node-tricked) 「티스, 거짓말로라도 데리고 나가자. 아빠가 죽어 간다고 해.」 (조건 [동행: tis]; 기만(매력) DC 17 성공) · `data/dialogues/tis_rowena.json:171`
- 바꿈: 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건
- 바꿈: 대화 [camp_tis_act2/greet](../04_Dialogue_Database/camp_tis_act2.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [tis_last_night/greet](../04_Dialogue_Database/tis_last_night.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [tis_rowena](../04_Dialogue_Database/tis_rowena.md) — 시작 노드 갈림(after_tricked)
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 tricked
- 바꿈: 동료끼리의 말 `banter_same_illness` — 동료끼리의 말
- 바꿈: 동료끼리의 말 `banter_your_mother` — 동료끼리의 말

## tis_not_bandit

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) · `data/dialogues/recruit_tis.json:116`
- 바꿈: 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 seer

## tis_outconned

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_tis/outconned](../04_Dialogue_Database/recruit_tis.md#node-outconned) 「사실 나도 저 자루 보고 왔어. 같이 털까?」 (기만(매력) DC 14 성공) · `data/dialogues/recruit_tis.json:409`
- 바꿈: 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 7 — 선택지 조건

## tis_owes

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: min, min_fight, side, side_fight, talk

- 켬: 대화 [recruit_tis/covered](../04_Dialogue_Database/recruit_tis.md#node-covered) 「입 다물게. 여기서 언제까지 버틸 거야? 우리랑 가자.」 · `data/dialogues/recruit_tis.json:388`
- 켬: 대화 [recruit_tis/outconned](../04_Dialogue_Database/recruit_tis.md#node-outconned) 「사실 나도 저 자루 보고 왔어. 같이 털까?」 (기만(매력) DC 14 성공) · `data/dialogues/recruit_tis.json:413`
- 켬: 대화 [recruit_tis/mark](../04_Dialogue_Database/recruit_tis.md#node-mark) 「네 장갑 밑에도 있네. 이 표식.」 (조건 `tis_glove_mark` 그리고 꺼짐(`tis_owes`)) · `data/dialogues/recruit_tis.json:469`
- 바꿈: 대화 [recruit_tis](../04_Dialogue_Database/recruit_tis.md) — 시작 노드 갈림(owes)
- 바꿈: 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [recruit_tis/tl_trade](../04_Dialogue_Database/recruit_tis.md#node-tl_trade) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [recruit_tis/tl_stash](../04_Dialogue_Database/recruit_tis.md#node-tl_stash) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 이야기에 따라 옮겨 서는 조건(posts)

## tis_own_voice

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, talk, x_erase

- 켬: 대화 [camp_tis_act2/own](../04_Dialogue_Database/camp_tis_act2.md#node-own) 「엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐.」 (조건 `met_rowena`; 설득(매력) DC 13 성공) · `data/dialogues/camp_tis_act2.json:12`
- 바꿈: 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건
- 바꿈: 대화 [tis_last_night/greet](../04_Dialogue_Database/tis_last_night.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 own

## tis_recruited

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_tis_camp/join](../04_Dialogue_Database/recruit_tis_camp.md#node-join) 「그 솥, 다 저으면 같이 가자.」 · `data/dialogues/recruit_tis_camp.json:71`
- 켬: 대화 [tis_road/join](../04_Dialogue_Database/tis_road.md#node-join) 「그냥 '같이 가자' 하면 돼.」 (조건 [마음이 기욺(호감 +2 이상): tis]) · `data/dialogues/tis_road.json:35`
- 켬: 대화 [tis_road/join_price](../04_Dialogue_Database/tis_road.md#node-join_price) 「값은 나중에 정하자. 가자.」 (조건 [마음이 기욺(호감 +2 이상): tis]) · `data/dialogues/tis_road.json:36`
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tis
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 시작
- 바꿈: 에필로그 `tis` — 에필로그 묶음 tis

## tis_road_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: min, min_fight, side, side_fight, talk

- 켬: 대화 [tis_road/greet](../04_Dialogue_Database/tis_road.md#node-greet) · `data/dialogues/tis_road.json:9`
- 바꿈: 대화 [tis_road/greet](../04_Dialogue_Database/tis_road.md#node-greet) — 조건부 대사

## tis_shared_mark

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: min, min_fight, side, side_fight

- 켬: 대화 [recruit_tis/mark](../04_Dialogue_Database/recruit_tis.md#node-mark) 「네 장갑 밑에도 있네. 이 표식.」 (조건 `tis_glove_mark` 그리고 꺼짐(`tis_owes`)) · `data/dialogues/recruit_tis.json:465`
- 바꾸는 것 없음

## tis_told_father

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [camp_tis_act1/father](../04_Dialogue_Database/camp_tis_act1.md#node-father) 「목소리 흉내, 언제부터 했어?」 · `data/dialogues/camp_tis_act1.json:11`
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 father

## tis_voice_scared

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_tis_act1/voiced](../04_Dialogue_Database/camp_tis_act1.md#node-voiced) 「이다 씨 남편 목소리… 그거 뭐였어?」 (조건 `tis_widow_voiced`) · `data/dialogues/camp_tis_act1.json:12`
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 scared

## tis_walked_out

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [favor_tis/last_0](../04_Dialogue_Database/favor_tis.md#node-last_0) 「그 목소리, 네 목소리네.」 · `data/dialogues/favor_tis.json:201`
- 켬: 대화 [favor_tis/last_1](../04_Dialogue_Database/favor_tis.md#node-last_1) 「금화는 두고 가.」 · `data/dialogues/favor_tis.json:219`
- 바꿈: 에필로그 `tis/tis_walked` — 에필로그 장면
- 바꿈: 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함)

## tis_widow_told

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: talk

- 켬: 대화 [tis_ida/told](../04_Dialogue_Database/tis_ida.md#node-told) 「티스, 이분한테는 사실대로 말해.」 (조건 [동행: tis]) · `data/dialogues/tis_ida.json:111`
- 켬: 대화 [tis_ida/knew](../04_Dialogue_Database/tis_ida.md#node-knew) 「이다 씨. 그 목소리가 누구 건지, 이미 알고 계셨죠?」 (조건 [동행: tis] 그리고 `ida_knows`) · `data/dialogues/tis_ida.json:122`
- 바꿈: 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [tis_ida](../04_Dialogue_Database/tis_ida.md) — 시작 노드 갈림(after_told)
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 told

## tis_widow_voiced

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tis_ida/voiced](../04_Dialogue_Database/tis_ida.md#node-voiced) 「티스, 해 드려. 한 번만 더.」 (조건 [동행: tis]) · `data/dialogues/tis_ida.json:130`
- 바꿈: 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [tis_ida](../04_Dialogue_Database/tis_ida.md) — 시작 노드 갈림(after_voiced)
- 바꿈: 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 voiced

## tithe_ledger_found

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 영주의 장부 `tithe_ledger` (살펴보기 성공) · `data/maps/vartan_march.json:562`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 맨 아래 서랍 `tithe_ledger_leonic` (조건 [동행: leonic] 그리고 꺼짐(`tithe_ledger_found`); 살펴보기 성공) · `data/maps/vartan_march.json:562`
- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 맨 아래 서랍 `tithe_ledger_leonic` (조건 [동행: leonic] 그리고 꺼짐(`tithe_ledger_found`); 살펴보기 실패) · `data/maps/vartan_march.json:562`
- 바꿈: 대화 [camp_leonic_act1/greet](../04_Dialogue_Database/camp_leonic_act1.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [recruit_leonic/greet](../04_Dialogue_Database/recruit_leonic.md#node-greet) 선택지 6 — 선택지 조건
- 바꿈: 대화 [recruit_leonic/after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) 선택지 2 — 선택지 조건
- 바꿈: 대화 [recruit_leonic/after_given](../04_Dialogue_Database/recruit_leonic.md#node-after_given) 선택지 1 — 선택지 조건
- 바꿈: 대화 [tithe_night/greet](../04_Dialogue_Database/tithe_night.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 2 — 선택지 조건
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 맨 아래 서랍 `tithe_ledger_leonic` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) — 퀘스트 단계 ledger

## tl_ash_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black, dead, leave

- 켬: 대화 [calledan_inn_orel/tl_ash](../04_Dialogue_Database/calledan_inn_orel.md#node-tl_ash) 「문지방에 재를 뿌려 뒀네요. 누가 밤에 나가는지 보려고.」 (조건 ([직업: rogue] 또는 [배경: criminal] 또는 [숙련: perception]) 그리고 꺼짐(`tl_ash_said`)) · `data/dialogues/calledan_inn_orel.json:22`
- 바꿈: 대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## tl_breath_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [abbess_serei/tl_breath](../04_Dialogue_Database/abbess_serei.md#node-tl_breath) 「'닫아 주소서.' 마지막 말은 그거예요. 문을 연 채로 두면 아무도 못 쉬어요.」 (조건 `serei_forgot_prayer` 그리고 꺼짐(`tl_breath_said`); 종교(지능) DC 13 성공) · `data/dialogues/abbess_serei.json:65`
- 바꿈: 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 11 — 선택지 조건(꺼져 있어야 함)

## tl_chains_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vartan_recruiter/tl_chains](../04_Dialogue_Database/vartan_recruiter.md#node-tl_chains) 「'상관없다'는 말, 저도 여러 번 들어 봤어요. 그다음엔 늘 사슬이 나오던데요.」 (조건 ([종족: half_orc] 또는 [종족: tiefling] 또는 [종족: drow] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_chains_said`)) · `data/dialogues/vartan_recruiter.json:22`
- 바꿈: 대화 [vartan_recruiter/greet](../04_Dialogue_Database/vartan_recruiter.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## tl_chart_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [sw_ain/tl_chart](../04_Dialogue_Database/sw_ain.md#node-tl_chart) 「별판이 열다섯 해 치 어긋나 있어요. 당신 계산은 맞았어요. 하늘이 틀렸죠.」 (조건 ([직업: wizard] 또는 [배경: sage] 또는 [종족: astran]) 그리고 꺼짐(`tl_chart_said`)) · `data/dialogues/sw_ain.json:51`
- 바꿈: 대화 [sw_ain/years](../04_Dialogue_Database/sw_ain.md#node-years) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## tl_counting_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_harun/tl_counting](../04_Dialogue_Database/nh_harun.md#node-tl_counting) 「세면 더 못 자요. 저도 해 봤어요. 이름으로 불러 봐요.」 (조건 ([직업: monk] 또는 [배경: haunted]) 그리고 꺼짐(`tl_counting_said`)) · `data/dialogues/nh_harun.json:50`
- 바꿈: 대화 [nh_harun/count](../04_Dialogue_Database/nh_harun.md#node-count) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## tl_deed_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [greyear_hollow/tl_deed](../04_Dialogue_Database/greyear_hollow.md#node-tl_deed) 「문서로 써 줄게요. 빈 농가를 서른 해 빌린다고. 그런 법이 옛 골짜기에 있어요.」 (조건 ([배경: noble] 또는 [배경: sage] 또는 [배경: acolyte]) 그리고 꺼짐(`tl_deed_said`); 설득(매력) DC 15 실패; 역사(지능) DC 12 성공) · `data/dialogues/greyear_hollow.json:55`
- 바꿈: 대화 [greyear_hollow/refuse](../04_Dialogue_Database/greyear_hollow.md#node-refuse) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [greyear_hollow/refuse](../04_Dialogue_Database/greyear_hollow.md#node-refuse) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## tl_grave_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [goblin_toll/tl_grave](../04_Dialogue_Database/goblin_toll.md#node-tl_grave) 「저 돌무더기, 새로 쌓은 거네. 이름을 알려 주면 내가 불러 줄게.」 (조건 ([직업: cleric] 또는 [직업: paladin] 또는 [배경: acolyte]) 그리고 꺼짐(`tl_grave_said`)) · `data/dialogues/goblin_toll.json:463`
- 바꿈: 대화 [goblin_toll/greet](../04_Dialogue_Database/goblin_toll.md#node-greet) 선택지 9 — 선택지 조건(꺼져 있어야 함)

## tl_heavy

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_weight` (장치 작동) · `data/maps/sunless_trial.json:74`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover24_halo` — 움직이는 배경이 나타남
- 바꿈: 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 단계 heavy

## tl_hero_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_oda/tl_hero](../04_Dialogue_Database/db_oda.md#node-tl_hero) 「저도 마을에서 고맙다는 말깨나 들어 봤어요. 듣기 싫은 것도 있었고요.」 (조건 ([배경: village_champion] 또는 [배경: haunted] 또는 [직업: bard]) 그리고 꺼짐(`tl_hero_said`)) · `data/dialogues/db_oda.json:57`
- 바꿈: 대화 [db_oda/greet](../04_Dialogue_Database/db_oda.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## tl_hold_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_hagen/tl_hold](../04_Dialogue_Database/db_hagen.md#node-tl_hold) 「(추를 두 팔로 안아 버틴다)」 (조건 ([직업: barbarian] 또는 [직업: monk] 또는 [종족: half_orc] 또는 [종족: dragonborn]) 그리고 꺼짐(`tl_hold_said`); 운동(근력) DC 15 성공) · `data/dialogues/db_hagen.json:32`
- 바꿈: 대화 [db_hagen/pull](../04_Dialogue_Database/db_hagen.md#node-pull) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## tl_ink_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_roen/tl_ink](../04_Dialogue_Database/lg_roen.md#node-tl_ink) 「서른 줄이면 종이 석 장에 잉크 반 병이에요. 나머지 반 병은 어디에 쓰셨어요?」 (조건 ([직업: wizard] 또는 [직업: bard] 또는 [배경: sage]) 그리고 꺼짐(`tl_ink_said`)) · `data/dialogues/lg_roen.json:64`
- 바꿈: 대화 [lg_roen/greet](../04_Dialogue_Database/lg_roen.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## tl_lamp_a

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_winch_a` (물체 부숨) · `data/maps/sunless_trial.json:53`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover0_tl_lamp_a_pool` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover1_tl_lamp_a` — 움직이는 배경이 나타남(꺼져 있어야 함)

## tl_lamp_b

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_winch_b` (물체 부숨) · `data/maps/sunless_trial.json:54`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover2_tl_lamp_b_pool` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover3_tl_lamp_b` — 움직이는 배경이 나타남(꺼져 있어야 함)

## tl_lamp_c

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_winch_c` (물체 부숨) · `data/maps/sunless_trial.json:55`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover4_tl_lamp_c_pool` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover5_tl_lamp_c` — 움직이는 배경이 나타남(꺼져 있어야 함)

## tl_last_note_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [db_hagen/tl_last_note](../04_Dialogue_Database/db_hagen.md#node-tl_last_note) 「(종소리를 입으로 받는다. 한 음 낮게, 길게. 끝나는 소리로)」 (조건 ([직업: bard] 또는 [배경: entertainer] 또는 [숙련: performance]) 그리고 꺼짐(`tl_last_note_said`); 공연(매력) DC 13 성공) · `data/dialogues/db_hagen.json:29`
- 바꿈: 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## tl_lift_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [goblin_toll/tl_lift](../04_Dialogue_Database/goblin_toll.md#node-tl_lift) 「(통행세 상자를 한 팔로 들어 올린다) 이거 몇이서 날랐어?」 (조건 ([직업: barbarian] 또는 [종족: half_orc] 또는 [종족: dragonborn]) 그리고 꺼짐(`tl_lift_said`); 운동(근력) DC 12 성공) · `data/dialogues/goblin_toll.json:441`
- 바꿈: 대화 [goblin_toll/greet](../04_Dialogue_Database/goblin_toll.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## tl_mirror_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [trial_mirror/lay](../04_Dialogue_Database/trial_mirror.md#node-lay) 「(무기를 바닥에 내려놓는다)」 (조건 (`tl_verse_four` 또는 `tl_mirror_fought` 또는 `tl_mirror_read`)) · `data/dialogues/trial_mirror.json:17`
- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md)의 [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md)(`tl_reflection`) (조건 `tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`); `tl_reflection` 죽음(death_flags)) · `data/maps/sunless_trial.json:17`
- 바꿈: 대화 [trial_mirror](../04_Dialogue_Database/trial_mirror.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md)의 [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md)(`tl_reflection`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_mirror` — 장치 사용 조건

## tl_mirror_fought

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [trial_mirror/fight](../04_Dialogue_Database/trial_mirror.md#node-fight) 「(무기를 뽑는다)」 · `data/dialogues/trial_mirror.json:18`
- 바꿈: 대화 [trial_mirror/greet](../04_Dialogue_Database/trial_mirror.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [trial_mirror/again](../04_Dialogue_Database/trial_mirror.md#node-again) 선택지 1 — 선택지 조건

## tl_mirror_read

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [trial_mirror/me](../04_Dialogue_Database/trial_mirror.md#node-me) 「너는 나야.」 · `data/dialogues/trial_mirror.json:13`
- 켬: 대화 [trial_mirror/copy](../04_Dialogue_Database/trial_mirror.md#node-copy) 「(어디까지 따라 하는지 지켜본다)」 (통찰(지혜) DC 13 성공) · `data/dialogues/trial_mirror.json:14`
- 바꿈: 대화 [trial_mirror/greet](../04_Dialogue_Database/trial_mirror.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [trial_mirror/again](../04_Dialogue_Database/trial_mirror.md#node-again) 선택지 1 — 선택지 조건

## tl_mirror_seen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [trial_mirror/fight](../04_Dialogue_Database/trial_mirror.md#node-fight) 「(무기를 뽑는다)」 · `data/dialogues/trial_mirror.json:18`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md)의 [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md)(`tl_reflection`) — 인물·적 등장 조건

## tl_monk_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [abbess_serei/tl_monk](../04_Dialogue_Database/abbess_serei.md#node-tl_monk) 「숨이 들어가기만 하고 안 나오네요. 이건 쉬는 게 아니에요. 참는 거예요.」 (조건 [직업: monk] 그리고 꺼짐(`tl_monk_said`)) · `data/dialogues/abbess_serei.json:68`
- 바꿈: 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 12 — 선택지 조건(꺼져 있어야 함)

## tl_muster_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite

- 켬: 대화 [marok_camp/tl_muster](../04_Dialogue_Database/marok_camp.md#node-tl_muster) 「단장. 신고합니다.」 (조건 ([직업: fighter] 또는 [직업: paladin] 또는 [배경: soldier]) 그리고 꺼짐(`tl_muster_said`)) · `data/dialogues/marok_camp.json:69`
- 바꿈: 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 11 — 선택지 조건(꺼져 있어야 함)

## tl_names_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tithe_night/tl_names](../04_Dialogue_Database/tithe_night.md#node-tl_names) 「셈을 하셨다니 하나만 물을게요. 저 줄에 선 사람, 이름 하나만 대 보세요.」 (조건 ([직업: paladin] 또는 [직업: cleric] 또는 [배경: noble]) 그리고 꺼짐(`tl_names_said`); 종교(지능) DC 14 성공) · `data/dialogues/tithe_night.json:64`
- 바꿈: 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## tl_open

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_shadow` (장치 작동(tl_shards 4개 모두)) · `data/maps/sunless_trial.json:37`
- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_star` (장치 작동(tl_shards 4개 모두)) · `data/maps/sunless_trial.json:57`
- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_weight` (장치 작동(tl_shards 4개 모두)) · `data/maps/sunless_trial.json:74`
- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_mirror` (조건 `tl_mirror_done`; 장치 작동(tl_shards 4개 모두)) · `data/maps/sunless_trial.json:105`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 맵 변화 `tl_open` — 맵 변화: link, mark
- 바꿈: 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 단계 open

## tl_own_light_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_harun/tl_own_light](../04_Dialogue_Database/nh_harun.md#node-tl_own_light) 「(손바닥에 작은 빛을 켠다. 뜨겁지 않은 빛이다) 빛이 꼭 태우지는 않아요. 봐요. 여기에 손을 올려 봐요.」 (조건 ([직업: sorcerer] 또는 [종족: astran] 또는 [직업: paladin]) 그리고 꺼짐(`tl_own_light_said`); 비전학(지능) DC 14 성공) · `data/dialogues/nh_harun.json:47`
- 바꿈: 대화 [nh_harun/greet](../04_Dialogue_Database/nh_harun.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## tl_patron_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/tl_patron](../04_Dialogue_Database/lm_salome.md#node-tl_patron) 「숨으로 셈하시는 분은 처음이 아니에요. 제 쪽은 이자를 꿈으로 받거든요.」 (조건 [직업: warlock] 그리고 꺼짐(`tl_patron_said`)) · `data/dialogues/lm_salome.json:82`
- 바꿈: 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## tl_prayer_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [abbess_serei/tl_prayer](../04_Dialogue_Database/abbess_serei.md#node-tl_prayer) 「종을 닦던 손이라면 저녁 기도의 마지막 구절도 아시겠네요.」 (조건 ([직업: cleric] 또는 [배경: acolyte] 또는 [숙련: religion]) 그리고 꺼짐(`tl_prayer_said`)) · `data/dialogues/abbess_serei.json:62`
- 바꿈: 대화 [abbess_serei/greet](../04_Dialogue_Database/abbess_serei.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## tl_pressed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 압력판 `tl_plate_0` (압력판(tl_plates 4개 모두)) · `data/maps/sunless_trial.json:261`
- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 압력판 `tl_plate_1` (압력판(tl_plates 4개 모두)) · `data/maps/sunless_trial.json:262`
- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 압력판 `tl_plate_2` (압력판(tl_plates 4개 모두)) · `data/maps/sunless_trial.json:263`
- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 압력판 `tl_plate_3` (압력판(tl_plates 4개 모두)) · `data/maps/sunless_trial.json:264`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 맵 변화 `tl_pressed` — 맵 변화: link

## tl_prize

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [trial_end/got_starsilver_greatsword](../04_Dialogue_Database/trial_end.md#node-got_starsilver_greatsword) 「(대검을 든다)」 · `data/dialogues/trial_end.json:13`
- 켬: 대화 [trial_end/got_devout_censer_mace](../04_Dialogue_Database/trial_end.md#node-got_devout_censer_mace) 「(철퇴를 든다)」 · `data/dialogues/trial_end.json:14`
- 켬: 대화 [trial_end/got_gloves_of_the_spirit_fist](../04_Dialogue_Database/trial_end.md#node-got_gloves_of_the_spirit_fist) 「(장갑을 든다)」 · `data/dialogues/trial_end.json:15`
- 켬: 대화 [trial_end/got_staff_of_arcane_might](../04_Dialogue_Database/trial_end.md#node-got_staff_of_arcane_might) 「(지팡이를 든다)」 · `data/dialogues/trial_end.json:16`
- 바꿈: 대화 [trial_end](../04_Dialogue_Database/trial_end.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 단계 prize (완료)

## tl_relief_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_bask/tl_relief](../04_Dialogue_Database/lg_bask.md#node-tl_relief) 「교대 신고. 인원 여섯, 이상 없음. 밤번 인수합니다.」 (조건 ([직업: fighter] 또는 [직업: paladin] 또는 [배경: soldier]) 그리고 꺼짐(`tl_relief_said`); 공연(매력) DC 15 성공) · `data/dialogues/lg_bask.json:46`
- 바꿈: 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## tl_rite_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [marok_camp/tl_rite](../04_Dialogue_Database/marok_camp.md#node-tl_rite) 「여기서 그 이름을 부르게 해 주세요. 그다음엔 베셔도 돼요.」 (조건 `ashcloak_slain` 그리고 ([직업: cleric] 또는 [직업: paladin] 또는 [직업: druid] 또는 [배경: acolyte]) 그리고 꺼짐(`tl_rite_said`); 종교(지능) DC 14 성공) · `data/dialogues/marok_camp.json:72`
- 바꿈: 대화 [marok_camp/vengeance](../04_Dialogue_Database/marok_camp.md#node-vengeance) 선택지 3 — 선택지 조건(꺼져 있어야 함)

## tl_roen_letters

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lg_roen/tl_ink](../04_Dialogue_Database/lg_roen.md#node-tl_ink) 「서른 줄이면 종이 석 장에 잉크 반 병이에요. 나머지 반 병은 어디에 쓰셨어요?」 (조건 ([직업: wizard] 또는 [직업: bard] 또는 [배경: sage]) 그리고 꺼짐(`tl_ink_said`)) · `data/dialogues/lg_roen.json:64`
- 바꿈: 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 3 — 선택지 조건

## tl_sack_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [bandit_toll/tl_sack](../04_Dialogue_Database/bandit_toll.md#node-tl_sack) 「자루 셋 중에 하나가 가볍네. 두목이 세 보면 누가 맞을까?」 (조건 ([직업: rogue] 또는 [배경: criminal] 또는 [배경: urchin]) 그리고 꺼짐(`tl_sack_said`); 조사(지능) DC 12 성공) · `data/dialogues/bandit_toll.json:31`
- 바꿈: 대화 [bandit_toll/greet](../04_Dialogue_Database/bandit_toll.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## tl_seal_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [lm_salome/tl_seal](../04_Dialogue_Database/lm_salome.md#node-tl_seal) 「그 저울, 검인이 열다섯 해째 없네요. 검인 없는 저울로 단 빚은 반이 원칙이에요.」 (조건 `lm_dariya_met` 그리고 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 ([직업: rogue] 또는 [배경: guild_crafter] 또는 [배경: criminal]) 그리고 꺼짐(`tl_seal_said`); 조사(지능) DC 13 성공) · `data/dialogues/lm_salome.json:79`
- 바꿈: 대화 [lm_salome/debt](../04_Dialogue_Database/lm_salome.md#node-debt) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## tl_seed_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [olune_last/tl_seed](../04_Dialogue_Database/olune_last.md#node-tl_seed) 「씨앗도 저물어야 싹이 나요. 문을 닫는 건 끝내는 게 아니에요.」 (조건 ([직업: druid] 또는 [직업: ranger] 또는 [직업: monk]) 그리고 꺼짐(`tl_seed_said`)) · `data/dialogues/olune_last.json:40`
- 바꿈: 대화 [olune_last/why](../04_Dialogue_Database/olune_last.md#node-why) 선택지 2 — 선택지 조건(꺼져 있어야 함)

## tl_self

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_mirror` (조건 `tl_mirror_done`; 장치 작동) · `data/maps/sunless_trial.json:105`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover25_halo` — 움직이는 배경이 나타남
- 바꿈: 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 단계 self

## tl_shade

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_shadow` (장치 작동) · `data/maps/sunless_trial.json:37`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover0_tl_lamp_a_pool` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover1_tl_lamp_a` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover2_tl_lamp_b_pool` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover3_tl_lamp_b` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover4_tl_lamp_c_pool` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover5_tl_lamp_c` — 움직이는 배경이 나타남(꺼져 있어야 함)
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover22_halo` — 움직이는 배경이 나타남
- 바꿈: 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 단계 shade

## tl_short_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [goblin_toll/tl_short](../04_Dialogue_Database/goblin_toll.md#node-tl_short) 「나도 키 큰 것들 사이에서 살아. 하루 종일 무릎만 보면서.」 (조건 ([종족: gnome] 또는 [종족: halfling] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_short_said`)) · `data/dialogues/goblin_toll.json:485`
- 바꿈: 대화 [goblin_toll/greet](../04_Dialogue_Database/goblin_toll.md#node-greet) 선택지 10 — 선택지 조건(꺼져 있어야 함)

## tl_signed_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tithe_night/tl_signed](../04_Dialogue_Database/tithe_night.md#node-tl_signed) 「저도 서명한 적 있어요. 적힌 값이 다인 계약은 없더라고요. 뒷면은 읽어 봤어요?」 (조건 [직업: warlock] 그리고 꺼짐(`tl_signed_said`)) · `data/dialogues/tithe_night.json:67`
- 바꿈: 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## tl_spear_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [bandit_toll/tl_spear](../04_Dialogue_Database/bandit_toll.md#node-tl_spear) 「창을 거꾸로 쥐었네. 수비대에서 며칠 있었어?」 (조건 ([직업: fighter] 또는 [배경: soldier]) 그리고 꺼짐(`tl_spear_said`)) · `data/dialogues/bandit_toll.json:28`
- 바꿈: 대화 [bandit_toll/greet](../04_Dialogue_Database/bandit_toll.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## tl_spores_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [greyear_hollow/tl_spores](../04_Dialogue_Database/greyear_hollow.md#node-tl_spores) 「그 항아리, 종균이죠? 흙을 말리면 안 돼요. 그늘에 두고 물을 하루 두 번.」 (조건 ([직업: druid] 또는 [직업: ranger] 또는 [숙련: nature]) 그리고 꺼짐(`tl_spores_said`)) · `data/dialogues/greyear_hollow.json:52`
- 바꿈: 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 10 — 선택지 조건(꺼져 있어야 함)

## tl_star

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_star` (장치 작동) · `data/maps/sunless_trial.json:57`
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover8_tl_step_33_22` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover9_tl_step_33_21` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover10_tl_step_34_20` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover11_tl_step_35_20` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover12_tl_step_36_19` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover13_tl_step_37_19` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover14_tl_step_38_20` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover15_tl_step_39_20` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover16_tl_step_40_19` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover17_tl_step_40_18` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover18_tl_step_39_17` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover19_tl_step_38_17` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover20_tl_step_37_16` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover21_tl_step_37_15` — 움직이는 배경이 나타남
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover23_halo` — 움직이는 배경이 나타남
- 바꿈: 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 단계 star

## tl_stash_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_tis/tl_stash](../04_Dialogue_Database/recruit_tis.md#node-tl_stash) 「점괘 판 밑에 동전 숨겼지? 나도 거기 숨겼어.」 (조건 ([배경: urchin] 또는 [직업: rogue]) 그리고 꺼짐(`tl_stash_said`)) · `data/dialogues/recruit_tis.json:523`
- 바꿈: 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## tl_stay_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [dying_merchant/tl_stay](../04_Dialogue_Database/dying_merchant.md#node-tl_stay) 「끝까지 여기 있을게요. 이름이 뭐예요?」 (조건 ([직업: cleric] 또는 [직업: paladin] 또는 [숙련: medicine]) 그리고 꺼짐(`tl_stay_said`)) · `data/dialogues/dying_merchant.json:188`
- 바꿈: 대화 [dying_merchant/greet](../04_Dialogue_Database/dying_merchant.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## tl_strap_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [nh_hesta/tl_strap](../04_Dialogue_Database/nh_hesta.md#node-tl_strap) 「끈이 모자라면 두 가닥을 엇갈려 꿰 봐요. 하나로도 버텨요.」 (조건 ([배경: guild_crafter] 또는 [배경: village_champion] 또는 [종족: gnome]) 그리고 꺼짐(`tl_strap_said`)) · `data/dialogues/nh_hesta.json:53`
- 바꿈: 대화 [nh_hesta/greet](../04_Dialogue_Database/nh_hesta.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)

## tl_sum_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tithe_night/tl_sum](../04_Dialogue_Database/tithe_night.md#node-tl_sum) 「그럼 셈이 틀렸어요. 마흔 해 뒤엔 이 땅에 보낼 사람이 없어요.」 (조건 `odric_doubts` 그리고 꺼짐(`tl_sum_said`); 역사(지능) DC 12 성공) · `data/dialogues/tithe_night.json:70`
- 바꿈: 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## tl_taste_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [gw_mother/tl_taste](../04_Dialogue_Database/gw_mother.md#node-tl_taste) 「뿌리 끝이 하얗게 말랐네. 배부른 게 아니라 굶고 있잖아.」 (조건 ([직업: druid] 또는 [직업: ranger] 또는 [직업: warlock]) 그리고 꺼짐(`tl_taste_said`)) · `data/dialogues/gw_mother.json:45`
- 바꿈: 대화 [gw_mother/why](../04_Dialogue_Database/gw_mother.md#node-why) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## tl_told

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [trial_stair/read](../04_Dialogue_Database/trial_stair.md#node-read) 「(글자를 손으로 짚어 본다)」 (조건 꺼짐(`tl_told`)) · `data/dialogues/trial_stair.json:11`
- 바꿈: 대화 [trial_stair](../04_Dialogue_Database/trial_stair.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [trial_stair/greet](../04_Dialogue_Database/trial_stair.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 시작
- 바꿈: 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 단계 stair

## tl_trade_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_tis/tl_trade](../04_Dialogue_Database/recruit_tis.md#node-tl_trade) 「마지막 음을 반 박자 끌었네. 좋은 손님은 거기서 지갑을 열지.」 (조건 ([직업: bard] 또는 [배경: entertainer] 또는 [배경: charlatan]) 그리고 꺼짐(`tl_trade_said`)) · `data/dialogues/recruit_tis.json:491`
- 바꿈: 대화 [recruit_tis/greet](../04_Dialogue_Database/recruit_tis.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)

## tl_verse_four

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 살펴보기 남동쪽 문의 글 `tl_verse_4` (살펴보기 성공) · `data/maps/sunless_trial.json:194`
- 바꿈: 대화 [trial_mirror/greet](../04_Dialogue_Database/trial_mirror.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [trial_mirror/again](../04_Dialogue_Database/trial_mirror.md#node-again) 선택지 1 — 선택지 조건

## tl_wind_said

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite

- 켬: 대화 [marok_camp/tl_wind](../04_Dialogue_Database/marok_camp.md#node-tl_wind) 「천막 입구를 다 동쪽으로 냈네요. 잠깐 자다가도 보이게.」 (조건 ([직업: ranger] 또는 [배경: outlander] 또는 [숙련: survival]) 그리고 꺼짐(`tl_wind_said`)) · `data/dialogues/marok_camp.json:66`
- 바꿈: 대화 [marok_camp/greet](../04_Dialogue_Database/marok_camp.md#node-greet) 선택지 10 — 선택지 조건(꺼져 있어야 함)

## top_shaking

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [해시계탑](../02_World_and_Maps/gnomon.md) 싸움터 `gnomon_top` (싸움터가 무너지기 시작) · `data/maps/gnomon.json:908`
- 바꿈: 컷신 `gnomon_ring`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건

## torvan_accepts_rine

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, seat, talk, x_erase, x_rite

- 켬: 대화 [camp_torvan_act2/woken2](../04_Dialogue_Database/camp_torvan_act2.md#node-woken2) 「괜찮은 사람은 칼을 멈추지 않아요.」 (조건 `torvan_daughter_woken`; 통찰(지혜) DC 12 성공) · `data/dialogues/camp_torvan_act2.json:12`
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 accepts

## torvan_asked

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_torvan/refuse](../04_Dialogue_Database/recruit_torvan.md#node-refuse) 「같이 가요. 혼자서는 무리예요.」 · `data/dialogues/recruit_torvan.json:65`
- 바꿈: 퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 asked

## torvan_at_march

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: solo

- 켬: 대화 [recruit_torvan_march/greet](../04_Dialogue_Database/recruit_torvan_march.md#node-greet) · `data/dialogues/recruit_torvan_march.json:10`
- 켬: 대화 [recruit_torvan_march/stranger](../04_Dialogue_Database/recruit_torvan_march.md#node-stranger) · `data/dialogues/recruit_torvan_march.json:16`
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)

## torvan_captain_given

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [torvan_bors/given](../04_Dialogue_Database/torvan_bors.md#node-given) 「저녁의 집에 가겠다는 사람이에요. 그냥 보내 줘요.」 (조건 [동행: torvan]) · `data/dialogues/torvan_bors.json:239`
- 바꿈: 대화 [torvan_bors](../04_Dialogue_Database/torvan_bors.md) — 시작 노드 갈림(settled)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `bors` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 굳은 보르스 `bors_frozen` — 살펴보기 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 빈 술병 `empty_bottles` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 given

## torvan_captain_killed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [torvan_bors/killed](../04_Dialogue_Database/torvan_bors.md#node-killed) 「저 입으로 문을 닫으라고 했어요. 갚아 줘요, 토르방.」 (조건 [동행: torvan]) · `data/dialogues/torvan_bors.json:193`
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 killed
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 bors_dead(꺼져 있어야 함)

## torvan_captain_spared

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [torvan_bors/spared](../04_Dialogue_Database/torvan_bors.md#node-spared) 「명령은 위에서 왔어요. 이 사람도 도구였을 뿐이에요.」 (조건 [동행: torvan]; 설득(매력) DC 12 성공) · `data/dialogues/torvan_bors.json:207`
- 켬: 대화 [torvan_bors/spared_cold](../04_Dialogue_Database/torvan_bors.md#node-spared_cold) 「명령은 위에서 왔어요. 이 사람도 도구였을 뿐이에요.」 (조건 [동행: torvan]; 설득(매력) DC 12 실패) · `data/dialogues/torvan_bors.json:225`
- 바꿈: 대화 [torvan_bors](../04_Dialogue_Database/torvan_bors.md) — 시작 노드 갈림(settled)
- 바꿈: [호박 평원](../02_World_and_Maps/amber_fields.md)의 [보르스 데일](../03_NPC_Database/bors.md)(`bors`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 spared

## torvan_coerced

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: min, min_fight, side, side_fight

- 켬: 대화 [torvan_graves/forced](../04_Dialogue_Database/torvan_graves.md#node-forced) 「일어나. 죽은 놈들은 어디 안 가. 네 칼이 필요해.」 (조건 꺼짐(`torvan_pushed`); 위협(매력) DC 14 성공) · `data/dialogues/torvan_graves.json:48`
- 바꿈: 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 4 — 선택지 조건

## torvan_daughter_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [torvan_rine/left](../04_Dialogue_Database/torvan_rine.md#node-left) 「지금은 두고, 해가 질 때까지 기다려요.」 · `data/dialogues/torvan_rine.json:204`
- 바꿈: 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 캠프 대화 조건
- 바꿈: 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사
- 바꿈: 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사
- 바꿈: 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 waiting
- 바꿈: 에필로그 `torvan/torvan_6` — 에필로그 장면
- 바꿈: 동료끼리의 말 `banter_still_reaching` — 동료끼리의 말

## torvan_daughter_woken

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, leave, seat, talk, x_erase, x_rite

- 켬: 대화 [torvan_rine/woken](../04_Dialogue_Database/torvan_rine.md#node-woken) 「(뒤따라 뛴다)」 · `data/dialogues/torvan_rine.json:137`
- 켬: 대화 [torvan_rine_alone/woken](../04_Dialogue_Database/torvan_rine_alone.md#node-woken) 「(숨을 죽인다)」 (조건 `has_dawn_shard`) · `data/dialogues/torvan_rine_alone.json:95`
- 바꿈: 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 캠프 대화 조건
- 바꿈: 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 2 — 선택지 조건
- 바꿈: 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 5 — 선택지 조건
- 바꿈: 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 7 — 선택지 조건
- 바꿈: 대화 [garden_vesperon/greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [garden_vesperon/ask](../04_Dialogue_Database/garden_vesperon.md#node-ask) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md) — 시작 노드 갈림(greet_empty)
- 바꿈: 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사(꺼져 있어야 함)
- 바꿈: 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) — 조건부 대사
- 바꿈: 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사(꺼져 있어야 함)
- 바꿈: 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) — 조건부 대사
- 바꿈: 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 1 — 선택지 조건
- 바꿈: [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- 바꿈: [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- 바꿈: [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- 바꿈: [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- 바꿈: [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- 바꿈: [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- 바꿈: [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- 바꿈: [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- 바꿈: [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 장면 인물 `rine_awake` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md) 살펴보기 손을 뻗은 아이 `rine_frozen` — 살펴보기 조건(꺼져 있어야 함)
- 바꿈: 컷신 `seventh_rine`([일곱째 관문](../02_World_and_Maps/seventh_gate.md)) — 컷신 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) — 퀘스트 단계 used (완료)
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 woken
- 바꿈: 사건 장부 `d_torvan_daughter_woken` — 사건 장부
- 바꿈: 동료끼리의 말 `banter_mister` — 동료끼리의 말

## torvan_graves_done

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [torvan_graves/dig](../04_Dialogue_Database/torvan_graves.md#node-dig) 「(말없이 삽을 하나 더 집는다)」 (조건 꺼짐(`torvan_graves_done`)) · `data/dialogues/torvan_graves.json:21`
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) — 조건부 대사
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story3` — 바닥 이야기 장면이 나타남
- 바꿈: 퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 graves

## torvan_held_gate

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [torvan_gate/held](../04_Dialogue_Database/torvan_gate.md#node-held) 「문은 맡길게요. 가요, 토르방.」 · `data/dialogues/torvan_gate.json:121`
- 켬: 대화 [torvan_gate/held_sorry](../04_Dialogue_Database/torvan_gate.md#node-held_sorry) 「문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이에요.」 (조건 꺼짐(`torvan_trusts_party`); 설득(매력) DC 18 실패) · `data/dialogues/torvan_gate.json:139`
- 바꿈: 대화 [torvan_gate](../04_Dialogue_Database/torvan_gate.md) — 캠프 대화 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 horse
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 held (완료)
- 바꿈: 에필로그 `torvan/torvan_3` — 에필로그 장면
- 바꿈: 에필로그 `torvan/torvan_4` — 에필로그 장면
- 바꿈: 에필로그 `torvan/torvan_5` — 에필로그 장면
- 바꿈: 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함)

## torvan_horse_returned

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_torvan/horse](../04_Dialogue_Database/recruit_torvan.md#node-horse) 「이거, 행렬 짐에서 나왔어요. (나무 말 인형)」 (조건 `found_wooden_horse` 그리고 꺼짐(`torvan_horse_returned`)) · `data/dialogues/recruit_torvan.json:62`
- 켬: 대화 [torvan_graves/horse](../04_Dialogue_Database/torvan_graves.md#node-horse) 「이거, 행렬 짐에서 나왔어요. (나무 말 인형)」 (조건 `found_wooden_horse` 그리고 꺼짐(`torvan_horse_returned`)) · `data/dialogues/torvan_graves.json:42`
- 바꿈: 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 6 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## torvan_knew_ashcloak

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [ashcloak_ambush/torvan](../04_Dialogue_Database/ashcloak_ambush.md#node-torvan) 「[토르방] 그 망토. 일곱째 관문에서 봤다.」 (조건 [동행: torvan]) · `data/dialogues/ashcloak_ambush.json:50`
- 바꿈: 대화 [torvan_bors/order](../04_Dialogue_Database/torvan_bors.md#node-order) 선택지 1 — 선택지 조건

## torvan_knows_cargo

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_torvan/cargo](../04_Dialogue_Database/recruit_torvan.md#node-cargo) 「창살 달린 마차요. 저, 거기 실려 왔어요.」 (조건 `tc_prisoner` 그리고 꺼짐(`torvan_knows_cargo`)) · `data/dialogues/recruit_torvan.json:36`
- 켬: 대화 [recruit_torvan_march/one_of](../04_Dialogue_Database/recruit_torvan_march.md#node-one_of) 「그중 하나가 나예요.」 (조건 `tc_prisoner`) · `data/dialogues/recruit_torvan_march.json:21`
- 켬: 대화 [torvan_graves/cargo](../04_Dialogue_Database/torvan_graves.md#node-cargo) 「창살 달린 마차요. 저, 거기 실려 왔어요.」 (조건 `tc_prisoner` 그리고 꺼짐(`torvan_knows_cargo`)) · `data/dialogues/torvan_graves.json:36`
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 — 선택지 조건
- 바꿈: 대화 [recruit_torvan/refuse](../04_Dialogue_Database/recruit_torvan.md#node-refuse) — 조건부 대사
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 — 선택지 조건
- 바꿈: 퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 cargo

## torvan_left

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: leave

- 켬: 대화 [camp_torvan_act1/gone](../04_Dialogue_Database/camp_torvan_act1.md#node-gone) 「경계 안에 당신 딸이 있어요. 혼자 가서 어떻게 찾을 건데요?」 (조건 `act1_refugees_given`; 설득(매력) DC 20 실패) · `data/dialogues/camp_torvan_act1.json:19`
- 켬: 대화 [camp_torvan_act2/leave_seized](../04_Dialogue_Database/camp_torvan_act2.md#node-leave_seized) 「짐을 쌌네요. 저녁의 집 때문이에요?」 (조건 `house_seized` 그리고 `torvan_daughter_woken`) · `data/dialogues/camp_torvan_act2.json:16`
- 바꿈: [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 left
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 end_torvan_left (완료)
- 바꿈: 에필로그 `torvan/torvan_1` — 에필로그 장면
- 바꿈: 에필로그 `torvan/torvan_2` — 에필로그 장면
- 바꿈: 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함)

## torvan_leg_hurt

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_torvan/greet](../04_Dialogue_Database/recruit_torvan.md#node-greet) · `data/dialogues/recruit_torvan.json:18`
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 4 — 선택지 조건

## torvan_leg_tended

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_torvan/leg](../04_Dialogue_Database/recruit_torvan.md#node-leg) 「그 다리로는 얼마 못 가요. 천부터 다시 감죠.」 (조건 `torvan_leg_hurt` 그리고 꺼짐(`torvan_leg_tended`); 의학(지혜) DC 10 성공) · `data/dialogues/recruit_torvan.json:49`
- 켬: 대화 [torvan_graves/leg](../04_Dialogue_Database/torvan_graves.md#node-leg) 「다리 좀 봐요. 삽질하느라 또 벌어졌잖아요.」 (조건 꺼짐(`torvan_leg_tended`)) · `data/dialogues/torvan_graves.json:45`
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 4 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 8 — 선택지 조건(꺼져 있어야 함)

## torvan_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_torvan/greet](../04_Dialogue_Database/recruit_torvan.md#node-greet) · `data/dialogues/recruit_torvan.json:18`
- 켬: 대화 [recruit_torvan_march/stranger](../04_Dialogue_Database/recruit_torvan_march.md#node-stranger) · `data/dialogues/recruit_torvan_march.json:16`
- 바꿈: 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(talk)
- 바꿈: 대화 [recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md) — 시작 노드 갈림(stranger)(꺼져 있어야 함)
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 이야기에 따라 옮겨 서는 조건(posts)
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story2` — 바닥 이야기 장면이 나타남
- 바꿈: 퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 시작

## torvan_met_marok

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black, fight, king, seat, talk, x_erase, x_rite

- 켬: 대화 [marok_camp/torvan](../04_Dialogue_Database/marok_camp.md#node-torvan) 「(토르방이 앞으로 나선다)」 (조건 [동행: torvan] 그리고 `knows_marok_order`) · `data/dialogues/marok_camp.json:49`
- 바꿈: 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 4 — 선택지 조건

## torvan_pushed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [torvan_graves/forced_no](../04_Dialogue_Database/torvan_graves.md#node-forced_no) 「일어나. 죽은 놈들은 어디 안 가. 네 칼이 필요해.」 (조건 꺼짐(`torvan_pushed`); 위협(매력) DC 14 실패) · `data/dialogues/torvan_graves.json:49`
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 9 — 선택지 조건(꺼져 있어야 함)

## torvan_recruited

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_torvan_march/join](../04_Dialogue_Database/recruit_torvan_march.md#node-join) 「밀가루가 아니라는 거, 우리 둘은 알죠. 같이 알아봐요.」 (조건 꺼짐([마음이 상함(호감 0 미만): torvan])) · `data/dialogues/recruit_torvan_march.json:37`
- 켬: 대화 [recruit_torvan_march/join_cold](../04_Dialogue_Database/recruit_torvan_march.md#node-join_cold) 「그거면 돼요.」 (조건 [마음이 상함(호감 0 미만): torvan]) · `data/dialogues/recruit_torvan_march.json:38`
- 켬: 대화 [torvan_graves/join](../04_Dialogue_Database/torvan_graves.md#node-join) 「그럴게요. 몇 번을 물어도요.」 (조건 `torvan_graves_done` 그리고 [마음이 기욺(호감 +2 이상): torvan]) · `data/dialogues/torvan_graves.json:34`
- 켬: 대화 [torvan_graves/join_honest](../04_Dialogue_Database/torvan_graves.md#node-join_honest) 「대답 못 할 때도 있을 거예요. 그때는 그렇다고 말할게요.」 (조건 `torvan_graves_done` 그리고 [마음이 기욺(호감 +2 이상): torvan]) · `data/dialogues/torvan_graves.json:35`
- 켬: 대화 [torvan_graves/forced](../04_Dialogue_Database/torvan_graves.md#node-forced) 「일어나. 죽은 놈들은 어디 안 가. 네 칼이 필요해.」 (조건 꺼짐(`torvan_pushed`); 위협(매력) DC 14 성공) · `data/dialogues/torvan_graves.json:48`
- 바꿈: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 joined (완료)
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 시작
- 바꿈: 에필로그 `torvan` — 에필로그 묶음 torvan

## torvan_sees_mark

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [recruit_torvan/greet](../04_Dialogue_Database/recruit_torvan.md#node-greet) · `data/dialogues/recruit_torvan.json:18`
- 켬: 대화 [recruit_torvan_march/greet](../04_Dialogue_Database/recruit_torvan_march.md#node-greet) · `data/dialogues/recruit_torvan_march.json:10`
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 5 — 선택지 조건

## torvan_stayed_with_rine

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, fight, king, seat, side, side_fight, talk, x_erase, x_rite, x_walk

- 켬: 대화 [torvan_gate/stayed](../04_Dialogue_Database/torvan_gate.md#node-stayed) 「문 앞에는 다른 사람도 설 수 있어요. 아이 곁에는 당신뿐이에요.」 (조건 꺼짐(`torvan_trusts_party`); 설득(매력) DC 18 성공) · `data/dialogues/torvan_gate.json:157`
- 켬: 대화 [torvan_gate/stayed_party](../04_Dialogue_Database/torvan_gate.md#node-stayed_party) 「리네 곁에 있으려면 해를 잡는 손부터 막아야죠. 같이 올라가요.」 (조건 `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`); 설득(매력) DC 16 성공) · `data/dialogues/torvan_gate.json:171`
- 바꿈: 대화 [torvan_gate](../04_Dialogue_Database/torvan_gate.md) — 캠프 대화 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 stayed (완료)
- 바꿈: 에필로그 `torvan/torvan_6` — 에필로그 장면
- 바꿈: 에필로그 `torvan/torvan_7` — 에필로그 장면

## torvan_stays_bitter

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [camp_torvan_act1/stays_bitter](../04_Dialogue_Database/camp_torvan_act1.md#node-stays_bitter) 「경계 안에 당신 딸이 있어요. 혼자 가서 어떻게 찾을 건데요?」 (조건 `act1_refugees_given`; 설득(매력) DC 20 성공) · `data/dialogues/camp_torvan_act1.json:18`
- 바꿈: 대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 6 — 선택지 조건

## torvan_told_freed

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [recruit_torvan/freed](../04_Dialogue_Database/recruit_torvan.md#node-freed) 「지하에 있던 사람을 둘 꺼냈어요. 살아 있어요.」 (조건 `tc_freed_corin` 그리고 `torvan_knows_cargo` 그리고 꺼짐(`torvan_told_freed`)) · `data/dialogues/recruit_torvan.json:46`
- 켬: 대화 [torvan_graves/freed](../04_Dialogue_Database/torvan_graves.md#node-freed) 「지하에 있던 사람을 둘 꺼냈어요. 살아 있어요.」 (조건 `tc_freed_corin` 그리고 `torvan_knows_cargo` 그리고 꺼짐(`torvan_told_freed`)) · `data/dialogues/torvan_graves.json:39`
- 바꿈: 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 6 — 선택지 조건(꺼져 있어야 함)

## torvan_told_rine

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [camp_torvan_act1/rine](../04_Dialogue_Database/camp_torvan_act1.md#node-rine) 「그 나무 말, 누구 거예요?」 (조건 `torvan_horse_returned`) · `data/dialogues/camp_torvan_act1.json:11`
- 바꿈: 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 rine

## torvan_trusts_party

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, fight, king, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [camp_torvan_act1/saved](../04_Dialogue_Database/camp_torvan_act1.md#node-saved) 「오늘 그 줄에 묶인 사람들. 괜찮아요, 당신은?」 (조건 `act1_refugees_saved`) · `data/dialogues/camp_torvan_act1.json:15`
- 바꿈: 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 바꿈: 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 4 — 선택지 조건

## torvan_unsure

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: solo

- 켬: 대화 [torvan_graves/ask_cold](../04_Dialogue_Database/torvan_graves.md#node-ask_cold) 「같이 가자는 말, 아직 유효해요.」 (조건 `torvan_graves_done` 그리고 꺼짐([마음이 기욺(호감 +2 이상): torvan])) · `data/dialogues/torvan_graves.json:28`
- 바꿈: 퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 unsure

## torvan_walked_out

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [clash_torvan_tis/goes](../04_Dialogue_Database/clash_torvan_tis.md#node-goes) 「가지 말아요. 당신이 부르는 소리가 있어야 우리가 멈춰요.」 (조건 [동료 반감 −3 이하: torvan]; 설득(매력) DC 16 실패) · `data/dialogues/clash_torvan_tis.json:298`
- 켬: 대화 [favor_torvan/last_0](../04_Dialogue_Database/favor_torvan.md#node-last_0) 「리네를 꼭 찾아요.」 · `data/dialogues/favor_torvan.json:201`
- 켬: 대화 [favor_torvan/last_1](../04_Dialogue_Database/favor_torvan.md#node-last_1) 「가요. 안 잡아요.」 · `data/dialogues/favor_torvan.json:219`
- 바꿈: 에필로그 `torvan/torvan_walked` — 에필로그 장면
- 바꿈: 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함)

## tower_bluff

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: min, side

- 켬: 대화 [bandit_toll/scared_pass](../04_Dialogue_Database/bandit_toll.md#node-scared_pass) 「탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고 전할게.」 (조건 `fears_captain`; 기만(매력) DC 12 성공) · `data/dialogues/bandit_toll.json:22`
- 바꿈: 대화 [tower_captain/greet](../04_Dialogue_Database/tower_captain.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 bluff

## tower_driven_off

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tower_captain/leave_cold](../04_Dialogue_Database/tower_captain.md#node-leave_cold) 「부하가 둘 남았네. 셈해 봐.」 (위협(매력) DC 15 성공) · `data/dialogues/tower_captain.json:41`
- 바꿈: 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tower_ran
- 바꿈: 사건 장부 `d_tower_driven_off` — 사건 장부

## tower_paid_off

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [tower_captain/paid](../04_Dialogue_Database/tower_captain.md#node-paid) 「(금화 60닢을 내려놓는다) 이걸로 끝내요.」 (금화 60 지불) · `data/dialogues/tower_captain.json:40`
- 바꿈: 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tower_paid
- 바꿈: 사건 장부 `d_tower_paid_off` — 사건 장부

## tower_stood_down

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

- 켬: 대화 [tower_captain/stand_down](../04_Dialogue_Database/tower_captain.md#node-stand_down) 「종이 울리면 문을 열어라.」 (조건 (`captain_was_guard` 또는 [직업: bard] 또는 [배경: soldier])) · `data/dialogues/tower_captain.json:39`
- 바꿈: 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tower_dismissed
- 바꿈: 에필로그 `regions/seventh_post` — 에필로그 장면
- 바꿈: 사건 장부 `d_tower_stood_down` — 사건 장부

## true_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [bond_bruna_3/good](../04_Dialogue_Database/bond_bruna_3.md#node-good) 「끝은 당신이 잘하니까 맡길게요. 그 전까지는 나한테 맡겨요.」 · `data/dialogues/bond_bruna_3.json:16`
- 바꿈: 에필로그 `love_bruna` — 에필로그 묶음 love_bruna

## true_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead

- 켬: 대화 [bond_iren_3/good](../04_Dialogue_Database/bond_iren_3.md#node-good) 「망설일 거예요. 많이. 그러고 나서 당신 손을 잡고 고를게요.」 · `data/dialogues/bond_iren_3.json:16`
- 바꿈: 에필로그 `love_iren` — 에필로그 묶음 love_iren

## true_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_erase

- 켬: 대화 [bond_isern_3/good](../04_Dialogue_Database/bond_isern_3.md#node-good) 「그때는 답을 내기 전에 나한테 보여 줘요. 같이 틀리게.」 · `data/dialogues/bond_isern_3.json:16`
- 바꿈: 에필로그 `love_isern` — 에필로그 묶음 love_isern

## true_leonic

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt

- 켬: 대화 [bond_leonic_3/good](../04_Dialogue_Database/bond_leonic_3.md#node-good) 「(백지를 접어 종이배로 만들어 돌려준다)」 · `data/dialogues/bond_leonic_3.json:16`
- 바꿈: 에필로그 `love_leonic` — 에필로그 묶음 love_leonic

## true_orso

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [bond_orso_3/good](../04_Dialogue_Database/bond_orso_3.md#node-good) 「(가방에서 하나를 꺼내) 이건 누구 거예요? 같이 돌려주러 가요.」 · `data/dialogues/bond_orso_3.json:16`
- 바꿈: 에필로그 `love_orso` — 에필로그 묶음 love_orso

## true_sayra

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [bond_sayra_3/good](../04_Dialogue_Database/bond_sayra_3.md#node-good) 「그럼 내가 안 놓을게요. 둘 중 하나만 안 놓으면 돼요.」 · `data/dialogues/bond_sayra_3.json:16`
- 바꿈: 에필로그 `love_sayra` — 에필로그 묶음 love_sayra

## true_tis

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black

- 켬: 대화 [bond_tis_3/good](../04_Dialogue_Database/bond_tis_3.md#node-good) 「당신은 화나면 코를 훌쩍여요. 그건 아무도 안 시켰잖아요.」 · `data/dialogues/bond_tis_3.json:16`
- 바꿈: 에필로그 `love_tis` — 에필로그 묶음 love_tis

## true_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [bond_torvan_3/good](../04_Dialogue_Database/bond_torvan_3.md#node-good) 「그럼 내가 당신 있는 데로 갈게요. 문은 열어 두세요.」 · `data/dialogues/bond_torvan_3.json:16`
- 바꿈: 에필로그 `love_torvan` — 에필로그 묶음 love_torvan

## truth

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 주문 `zone_of_truth` (주문 `zone_of_truth`(진실의 지대)) · `data/content/spells.json:8399`
- 바꿈: 대화 [db_oda/truth](../04_Dialogue_Database/db_oda.md#node-truth) 선택지 5 — 선택지 조건

## vale_wolves_spared

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [beast_farm_wolves/trust](../04_Dialogue_Database/beast_farm_wolves.md#node-trust) 「(몸을 낮추고 옆으로 돌아앉는다. 눈은 마주치지 않는다)」 (동물 조련(지혜) DC 12 성공) · `data/dialogues/beast_farm_wolves.json:21`
- 켬: 대화 [beast_farm_wolves/leave](../04_Dialogue_Database/beast_farm_wolves.md#node-leave) 「아니. 북쪽 강가에 빈 굴이 있어. 거긴 사람이 안 가.」 (조건 `animals`) · `data/dialogues/beast_farm_wolves.json:22`
- 켬: 대화 [beast_farm_wolves/fed](../04_Dialogue_Database/beast_farm_wolves.md#node-fed) 「(햄을 꺼내 던져 준다)」 (조건 [소지품: honeyed_ham]) · `data/dialogues/beast_farm_wolves.json:23`
- 바꿈: 퀘스트 [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) — 퀘스트 단계 farm_spared
- 바꿈: 사건 장부 `d_vale_wolves_spared` — 사건 장부

## vartan_last_page

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_given` (조건 `act1_refugees_given`; 살펴보기 성공) · `data/maps/vartan_swallowed.json:816`
- 켬: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_given` (조건 `act1_refugees_given`; 살펴보기 실패) · `data/maps/vartan_swallowed.json:816`
- 켬: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_home` (조건 `act1_odric_blackmailed` 그리고 꺼짐(`act1_refugees_given`); 살펴보기 성공) · `data/maps/vartan_swallowed.json:816`
- 켬: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_home` (조건 `act1_odric_blackmailed` 그리고 꺼짐(`act1_refugees_given`); 살펴보기 실패) · `data/maps/vartan_swallowed.json:816`
- 켬: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_saved` (조건 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`act1_refugees_given`); 살펴보기 성공) · `data/maps/vartan_swallowed.json:816`
- 켬: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 마지막 장 `vs_page_saved` (조건 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`act1_refugees_given`); 살펴보기 실패) · `data/maps/vartan_swallowed.json:816`
- 바꿈: 대화 [calledan_odric/greet](../04_Dialogue_Database/calledan_odric.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) — 퀘스트 단계 page

## vartan_mother_letter

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 부치지 않은 편지 `vs_mother_letter` (살펴보기 성공) · `data/maps/vartan_swallowed.json:553`
- 켬: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 부치지 않은 편지 `vs_mother_letter` (살펴보기 실패) · `data/maps/vartan_swallowed.json:553`
- 바꿈: 대화 [calledan_odric/page_rest](../04_Dialogue_Database/calledan_odric.md#node-page_rest) 선택지 1 — 선택지 조건
- 바꿈: 대화 [calledan_odric/page_lit](../04_Dialogue_Database/calledan_odric.md#node-page_lit) 선택지 1 — 선택지 조건
- 바꿈: 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) — 퀘스트 단계 letter

## vartan_recruiter_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [vartan_recruiter/gob](../04_Dialogue_Database/vartan_recruiter.md#node-gob) 「사람이 아니어도 된다고요?」 · `data/dialogues/vartan_recruiter.json:15`
- 켬: 대화 [vartan_recruiter/tl_chains](../04_Dialogue_Database/vartan_recruiter.md#node-tl_chains) 「'상관없다'는 말, 저도 여러 번 들어 봤어요. 그다음엔 늘 사슬이 나오던데요.」 (조건 ([종족: half_orc] 또는 [종족: tiefling] 또는 [종족: drow] 또는 [종족: dwarf]) 그리고 꺼짐(`tl_chains_said`)) · `data/dialogues/vartan_recruiter.json:22`
- 바꿈: 대화 [greyear_hollow/greet](../04_Dialogue_Database/greyear_hollow.md#node-greet) 선택지 7 — 선택지 조건
- 바꿈: 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 단계 buyer

## veil_tl_34_22

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover9_tl_step_33_21` — 움직이는 배경이 나타남

## veil_tl_34_23

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover8_tl_step_33_22` — 움직이는 배경이 나타남

## veil_tl_35_21

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover10_tl_step_34_20` — 움직이는 배경이 나타남

## veil_tl_36_21

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover11_tl_step_35_20` — 움직이는 배경이 나타남

## veil_tl_37_20

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover12_tl_step_36_19` — 움직이는 배경이 나타남

## veil_tl_38_16

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover21_tl_step_37_15` — 움직이는 배경이 나타남

## veil_tl_38_17

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover20_tl_step_37_16` — 움직이는 배경이 나타남

## veil_tl_38_20

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover13_tl_step_37_19` — 움직이는 배경이 나타남

## veil_tl_39_18

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover19_tl_step_38_17` — 움직이는 배경이 나타남

## veil_tl_39_21

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover14_tl_step_38_20` — 움직이는 배경이 나타남

## veil_tl_40_18

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover18_tl_step_39_17` — 움직이는 배경이 나타남

## veil_tl_40_21

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover15_tl_step_39_20` — 움직이는 배경이 나타남

## veil_tl_41_19

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover17_tl_step_40_18` — 움직이는 배경이 나타남

## veil_tl_41_20

이야기 깃발 · **읽지만 켜는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켜는 곳 없음
- 바꿈: [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 화면 `mover16_tl_step_40_19` — 움직이는 배경이 나타남

## vesperon_bargained

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [garden_vesperon/b_torvan](../04_Dialogue_Database/garden_vesperon.md#node-b_torvan) 「리네를 토르방한테 돌려줄 수 있어요?」 (조건 [동행: torvan] 그리고 꺼짐(`bargain_for_torvan`) 그리고 꺼짐(`torvan_daughter_woken`)) · `data/dialogues/garden_vesperon.json:395`
- 켬: 대화 [garden_vesperon/b_isern](../04_Dialogue_Database/garden_vesperon.md#node-b_isern) 「마렌을 놓아줄 수 있어요? 이세른이 듣고 있어요.」 (조건 [동행: isern] 그리고 꺼짐(`bargain_for_isern`)) · `data/dialogues/garden_vesperon.json:428`
- 켬: 대화 [garden_vesperon/b_iren](../04_Dialogue_Database/garden_vesperon.md#node-b_iren) 「이렌의 병, 당신은 고칠 수 있어요?」 (조건 [동행: iren] 그리고 꺼짐(`bargain_for_iren`)) · `data/dialogues/garden_vesperon.json:461`
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 bargained

## vesperon_defied

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, x_erase

- 켬: 대화 [garden_vesperon/defied](../04_Dialogue_Database/garden_vesperon.md#node-defied) 「더 들을 것 없어요. 여기서 당신을 막을 거예요.」 · `data/dialogues/garden_vesperon.json:494`
- 바꿈: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 3 — 선택지 조건
- 바꿈: [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `vesperon` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 defied

## vesperon_fight

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead, fight, leave, min_fight, side_fight

- 켬: 대화 [vesperon_last/fight](../04_Dialogue_Database/vesperon_last.md#node-fight) 「더 들을 말 없어. (칼을 뽑는다)」 · `data/dialogues/vesperon_last.json:149`
- 켬: 대화 [vesperon_last/shaken](../04_Dialogue_Database/vesperon_last.md#node-shaken) 「(왜 끝나야 하는지, 그 답만 닿았다. 칼을 뽑는다)」 (조건 `vesperon_heard_out` 그리고 `torvan_daughter_woken` 그리고 `king_q1` 그리고 꺼짐(`king_q2`) 그리고 꺼짐(`king_q3`); 설득(매력) DC 20 실패; 설득(매력) DC 20 실패) · `data/dialogues/vesperon_last.json:177`
- 바꿈: 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_a` — 장치 사용 조건
- 바꿈: [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_b` — 장치 사용 조건
- 바꿈: [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_c` — 장치 사용 조건
- 바꿈: [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_d` — 장치 사용 조건
- 바꿈: 컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)

## vesperon_heard_out

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, king, leave, seat, solo, talk, x_rite, x_walk

- 켬: 대화 [garden_vesperon/heard](../04_Dialogue_Database/garden_vesperon.md#node-heard) 「기억은 해 둘게요. 약속은 아니에요.」 · `data/dialogues/garden_vesperon.json:361`
- 바꿈: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 구역 진입 대화 조건(꺼져 있어야 함)
- 바꿈: 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 1 — 선택지 조건
- 바꿈: 대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 3 — 선택지 조건
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 heard

## vesperon_met

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

- 켬: 대화 [garden_vesperon/greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) · `data/dialogues/garden_vesperon.json:51`
- 바꿈: 대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 4 — 선택지 조건
- 바꿈: 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건
- 바꿈: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 시작 노드 갈림(ask)
- 바꿈: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(tis)
- 바꿈: 대화 [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) — 대화 뒤 한마디 조건(leonic)
- 바꿈: 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 met

## vesperon_sincere

대화 태그(살펴보기·자동 판정·주문) · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [garden_vesperon/greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) · `data/dialogues/garden_vesperon.json:39`
- 바꿈: 대화 [garden_vesperon/greet](../04_Dialogue_Database/garden_vesperon.md#node-greet) 선택지 6 — 선택지 조건
- 바꿈: 대화 [garden_vesperon/ask](../04_Dialogue_Database/garden_vesperon.md#node-ask) 선택지 6 — 선택지 조건

## vm_apron

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [manor_servant/carried](../04_Dialogue_Database/manor_servant.md#node-carried) 「혼자 셋을 나르라고 했어? 우리가 들어 줄게.」 (운동(근력) DC 10 성공) · `data/dialogues/manor_servant.json:172`
- 바꿈: 대화 [manor_servant](../04_Dialogue_Database/manor_servant.md) — 시작 노드 갈림(apron_again)
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 출입 제한 구역 `manor` — 출입 허락 조건

## vm_night_ignored

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vm_camp_night/stay](../04_Dialogue_Database/vm_camp_night.md#node-stay) 「(불에 장작을 더 넣고 돌아눕는다)」 · `data/dialogues/vm_camp_night.json:200`
- 바꿈: 대화 [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md) — 시작 노드 갈림(ignored)

## vm_night_raid

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vm_camp_night/broken](../04_Dialogue_Database/vm_camp_night.md#node-broken) 선택지 1 「(무기를 뽑는다)」 (조건 [동행: bruna]; 종교(지능) DC 13 실패) · `data/dialogues/vm_camp_night.json:148`
- 켬: 대화 [vm_camp_night/run](../04_Dialogue_Database/vm_camp_night.md#node-run) 선택지 1 「(불 꺼진 천막 쪽으로 달린다)」 · `data/dialogues/vm_camp_night.json:177`
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 늘어진 그림자(`vm_night_0`) — 인물·적 등장 조건
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 늘어진 그림자(`vm_night_1`) — 인물·적 등장 조건
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 늘어진 그림자(`vm_night_2`) — 인물·적 등장 조건
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 호박 망령(`vm_night_3`) — 인물·적 등장 조건
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 화면 `mood0` — 빛과 색이 바뀜
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 camp_night — 구역 정리로 세는 조건

## vm_night_saved

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 camp_night (조건 `vm_night_raid`; 구역의 적을 모두 처리) · `data/maps/vartan_march.json:591`
- 바꿈: 대화 [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md) — 시작 노드 갈림(saved)
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 화면 `mood0` — 빛과 색이 바뀜(꺼져 있어야 함)

## vm_night_seen

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vm_camp_night/greet](../04_Dialogue_Database/vm_camp_night.md#node-greet) · `data/dialogues/vm_camp_night.json:30`
- 바꿈: 대화 [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md) — 긴 휴식 장면 조건(꺼져 있어야 함)

## vm_night_sung

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vm_camp_night/sung](../04_Dialogue_Database/vm_camp_night.md#node-sung) 「(브루나를 따라 부른다)」 (조건 [동행: bruna]; 종교(지능) DC 13 성공) · `data/dialogues/vm_camp_night.json:98`
- 바꿈: 대화 [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md) — 시작 노드 갈림(sung)

## vm_servant_let_in

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [manor_servant/let_in](../04_Dialogue_Database/manor_servant.md#node-let_in) 「영주님이 부르셨어. 정문으로 오지 말라던데.」 (기만(매력) DC 15 성공) · `data/dialogues/manor_servant.json:138`
- 켬: 대화 [manor_servant/carried](../04_Dialogue_Database/manor_servant.md#node-carried) 「혼자 셋을 나르라고 했어? 우리가 들어 줄게.」 (운동(근력) DC 10 성공) · `data/dialogues/manor_servant.json:168`
- 바꿈: 대화 [manor_servant](../04_Dialogue_Database/manor_servant.md) — 시작 노드 갈림(open_again)
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 맵 변화 `vm_servant_let_in` — 맵 변화: mark, unlock

## vm_servant_shut

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [manor_servant/spilled](../04_Dialogue_Database/manor_servant.md#node-spilled) 「혼자 셋을 나르라고 했어? 우리가 들어 줄게.」 (운동(근력) DC 10 실패) · `data/dialogues/manor_servant.json:202`
- 켬: 대화 [manor_servant/no](../04_Dialogue_Database/manor_servant.md#node-no) 「영주님이 부르셨어. 정문으로 오지 말라던데.」 (기만(매력) DC 15 실패) · `data/dialogues/manor_servant.json:228`
- 바꿈: 대화 [manor_servant](../04_Dialogue_Database/manor_servant.md) — 시작 노드 갈림(shut)

## vm_vault_hatch

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 지름길 `266,37-58,22` (빗장·밧줄을 풂(a쪽 끝에서)) · `data/maps/vartan_march.json:1140`
- 켬: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 지름길 `266,37-58,22` (빗장·밧줄을 풂(a쪽 끝에서)) · `data/maps/vartan_swallowed.json:663`
- 바꿈: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 지름길 `266,37-58,22` — 지름길 열림
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 지름길 `266,37-58,22` — 지름길 열림

## vow_bruna

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, dead, fight, king, seat, x_rite

- 켬: 대화 [camp_last_night/bruna_1](../04_Dialogue_Database/camp_last_night.md#node-bruna_1) 「내일은 우리 장례 치르지 말아요.」 (조건 [동행: bruna] 그리고 꺼짐(`night_bruna`)) · `data/dialogues/camp_last_night.json:29`
- 켬: 대화 [camp_last_night/bruna_love](../04_Dialogue_Database/camp_last_night.md#node-bruna_love) 「내일모레 아침은 뭐예요?」 (조건 [동행: bruna] 그리고 꺼짐(`night_bruna`) 그리고 [love: bruna]) · `data/dialogues/camp_last_night.json:47`
- 바꿈: 약속 `bruna` — 약속이 전투에서 돌아옴

## vow_iren

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: dead

- 켬: 대화 [camp_last_night/iren_1](../04_Dialogue_Database/camp_last_night.md#node-iren_1) 「끝이 와도 내가 손을 잡고 있을게요.」 (조건 [동행: iren] 그리고 꺼짐(`night_iren`)) · `data/dialogues/camp_last_night.json:35`
- 켬: 대화 [camp_last_night/iren_love](../04_Dialogue_Database/camp_last_night.md#node-iren_love) 「(손목의 흰 천을 보여 준다)」 (조건 [동행: iren] 그리고 꺼짐(`night_iren`) 그리고 [love: iren]) · `data/dialogues/camp_last_night.json:49`
- 바꿈: 약속 `iren` — 약속이 전투에서 돌아옴

## vow_isern

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, seat, talk, x_erase, x_rite, x_walk

- 켬: 대화 [camp_last_night/isern_1](../04_Dialogue_Database/camp_last_night.md#node-isern_1) 「쓰러지면 내가 깨울게요.」 (조건 [동행: isern] 그리고 꺼짐(`night_isern`)) · `data/dialogues/camp_last_night.json:26`
- 켬: 대화 [camp_last_night/isern_love](../04_Dialogue_Database/camp_last_night.md#node-isern_love) 「오늘 편지는 썼어요?」 (조건 [동행: isern] 그리고 꺼짐(`night_isern`) 그리고 [love: isern]) · `data/dialogues/camp_last_night.json:46`
- 바꿈: 약속 `isern` — 약속이 전투에서 돌아옴

## vow_kept_bruna

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: dead, fight

- 켬: 약속 `bruna` (조건 `vow_bruna`; 약속 발동) · `data/content/vows.json:47`
- 바꾸는 것 없음

## vow_kept_iren

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: dead

- 켬: 약속 `iren` (조건 `vow_iren`; 약속 발동) · `data/content/vows.json:75`
- 바꾸는 것 없음

## vow_kept_isern

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: fight

- 켬: 약속 `isern` (조건 `vow_isern`; 약속 발동) · `data/content/vows.json:33`
- 바꾸는 것 없음

## vow_kept_leonic

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 약속 `leonic` (조건 `vow_leonic`; 약속 발동) · `data/content/vows.json:61`
- 바꾸는 것 없음

## vow_kept_orso

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 약속 `orso` (조건 `vow_orso`; 약속 발동) · `data/content/vows.json:103`
- 바꾸는 것 없음

## vow_kept_sayra

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 약속 `sayra` (조건 `vow_sayra`; 약속 발동) · `data/content/vows.json:89`
- 바꾸는 것 없음

## vow_kept_tis

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 약속 `tis` (조건 `vow_tis`; 약속 발동) · `data/content/vows.json:19`
- 바꾸는 것 없음

## vow_kept_torvan

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: fight

- 켬: 약속 `torvan` (조건 `vow_torvan`; 약속 발동) · `data/content/vows.json:5`
- 바꾸는 것 없음

## vow_leonic

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt

- 켬: 대화 [camp_last_night/leonic_1](../04_Dialogue_Database/camp_last_night.md#node-leonic_1) 「내일은 내가 옆에 설게요.」 (조건 [동행: leonic] 그리고 꺼짐(`night_leonic`)) · `data/dialogues/camp_last_night.json:32`
- 켬: 대화 [camp_last_night/leonic_love](../04_Dialogue_Database/camp_last_night.md#node-leonic_love) 「오늘도 함께 있겠습니다.」 (조건 [동행: leonic] 그리고 꺼짐(`night_leonic`) 그리고 [love: leonic]) · `data/dialogues/camp_last_night.json:48`
- 바꿈: 약속 `leonic` — 약속이 전투에서 돌아옴

## vow_orso

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: black

- 켬: 대화 [camp_last_night/orso_1](../04_Dialogue_Database/camp_last_night.md#node-orso_1) 「거래하자. 내가 치면 너도 치는 걸로.」 (조건 [동행: orso] 그리고 꺼짐(`night_orso`)) · `data/dialogues/camp_last_night.json:41`
- 켬: 대화 [camp_last_night/orso_love](../04_Dialogue_Database/camp_last_night.md#node-orso_love) 「그 노래, 다 썼어요?」 (조건 [동행: orso] 그리고 꺼짐(`night_orso`) 그리고 [love: orso]) · `data/dialogues/camp_last_night.json:51`
- 바꿈: 약속 `orso` — 약속이 전투에서 돌아옴

## vow_sayra

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: x_walk

- 켬: 대화 [camp_last_night/sayra_1](../04_Dialogue_Database/camp_last_night.md#node-sayra_1) 「활 말고, 손을 빌려줘.」 (조건 [동행: sayra] 그리고 꺼짐(`night_sayra`)) · `data/dialogues/camp_last_night.json:38`
- 켬: 대화 [camp_last_night/sayra_love](../04_Dialogue_Database/camp_last_night.md#node-sayra_love) 「(왼쪽 장갑을 끼고 손을 내민다)」 (조건 [동행: sayra] 그리고 꺼짐(`night_sayra`) 그리고 [love: sayra]) · `data/dialogues/camp_last_night.json:50`
- 바꿈: 약속 `sayra` — 약속이 전투에서 돌아옴

## vow_tis

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: alt, black, talk, x_erase

- 켬: 대화 [camp_last_night/tis_1](../04_Dialogue_Database/camp_last_night.md#node-tis_1) 「그 왕, 우리 둘이 속이자.」 (조건 [동행: tis] 그리고 꺼짐(`night_tis`)) · `data/dialogues/camp_last_night.json:23`
- 켬: 대화 [camp_last_night/tis_love](../04_Dialogue_Database/camp_last_night.md#node-tis_love) 「(동전 두 개를 꺼내 보인다)」 (조건 [동행: tis] 그리고 꺼짐(`night_tis`) 그리고 [love: tis]) · `data/dialogues/camp_last_night.json:45`
- 바꿈: 약속 `tis` — 약속이 전투에서 돌아옴

## vow_torvan

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜짐: fight, king, seat, talk, x_erase, x_rite

- 켬: 대화 [camp_last_night/torvan_1](../04_Dialogue_Database/camp_last_night.md#node-torvan_1) 「내일 문이 닫히면, 이번엔 같이 잡아요.」 (조건 [동행: torvan] 그리고 꺼짐(`night_torvan`)) · `data/dialogues/camp_last_night.json:20`
- 켬: 대화 [camp_last_night/torvan_love](../04_Dialogue_Database/camp_last_night.md#node-torvan_love) 「(말없이 그의 손을 잡는다)」 (조건 [동행: torvan] 그리고 꺼짐(`night_torvan`) 그리고 [love: torvan]) · `data/dialogues/camp_last_night.json:44`
- 바꿈: 약속 `torvan` — 약속이 전투에서 돌아옴

## vs_lamp_carried

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vartan_steward/lamp](../04_Dialogue_Database/vartan_steward.md#node-lamp) 「(등을 받아 든다)」 (조건 [동행: leonic]) · `data/dialogues/vartan_steward.json:341`
- 바꿈: 대화 [calledan_odric/page](../04_Dialogue_Database/calledan_odric.md#node-page) 선택지 1 — 선택지 조건
- 바꿈: 대화 [calledan_odric/page](../04_Dialogue_Database/calledan_odric.md#node-page) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_3`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 호박 망령(`vs_wraith_4`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_0f` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_1f` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_2f` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_3f` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_wraith_4f` — 굳은 사람·장면 인물 등장 조건
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 맵 변화 `vs_lamp_carried` — 맵 변화: link
- 바꿈: 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) — 퀘스트 단계 lamp
- 바꿈: 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) — 퀘스트 단계 hall(꺼져 있어야 함)
- 바꿈: 사건 장부 `d_vs_lamp_carried` — 사건 장부

## vs_lied_to_steward

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vartan_steward/lied](../04_Dialogue_Database/vartan_steward.md#node-lied) 「다 나갔어요. 마지막 한 사람까지요.」 (조건 `act1_refugees_given` 그리고 꺼짐(`vs_steward_knows`); 기만(매력) DC 17 성공) · `data/dialogues/vartan_steward.json:281`
- 바꿈: 사건 장부 `d_vs_lied_to_steward` — 사건 장부

## vs_met

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜짐: side, side_fight

- 켬: 대화 [sq_vasco/greet](../04_Dialogue_Database/sq_vasco.md#node-greet) · `data/dialogues/sq_vasco.json:10`
- 바꾸는 것 없음

## vs_steward_knows

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vartan_steward/given](../04_Dialogue_Database/vartan_steward.md#node-given) 「일흔은 문으로 갔어요. 내가 거들었어요.」 (조건 `act1_refugees_given`) · `data/dialogues/vartan_steward.json:237`
- 켬: 대화 [vartan_steward/caught](../04_Dialogue_Database/vartan_steward.md#node-caught) 「다 나갔어요. 마지막 한 사람까지요.」 (조건 `act1_refugees_given` 그리고 꺼짐(`vs_steward_knows`); 기만(매력) DC 17 실패) · `data/dialogues/vartan_steward.json:303`
- 바꿈: 대화 [vartan_steward/greet](../04_Dialogue_Database/vartan_steward.md#node-greet) 선택지 7 — 선택지 조건(꺼져 있어야 함)

## vs_steward_rested

이야기 깃발 · **구현 완료** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vartan_steward/lamp](../04_Dialogue_Database/vartan_steward.md#node-lamp) 「(등을 받아 든다)」 (조건 [동행: leonic]) · `data/dialogues/vartan_steward.json:345`
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md)의 [집사 엠릭](../03_NPC_Database/vartan_swallowed__emric.md)(`emric`) — 인물·적 등장 조건(꺼져 있어야 함)
- 바꿈: [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 장면 인물 `vs_steward` — 굳은 사람·장면 인물 등장 조건

## vs_told_lamp

이야기 깃발 · **켜지지만 읽는 곳 없음** · 시뮬레이션에서 켜지지 않음

- 켬: 대화 [vartan_steward/inside](../04_Dialogue_Database/vartan_steward.md#node-inside) 「안에서 뭐가 움직이는데요. 뭐예요?」 · `data/dialogues/vartan_steward.json:129`
- 켬: 대화 [vartan_steward/keep](../04_Dialogue_Database/vartan_steward.md#node-keep) 「그럼 켜 두세요.」 (조건 `act1_refugees_given`) · `data/dialogues/vartan_steward.json:267`
- 바꾸는 것 없음
