# 6레벨 주문

32개. 「사용되지 않음」은 데이터에는 있지만 `game_status`가 included가 아니라 게임에서 고르거나 쓸 수 없는 주문이다(`scripts/rules/spellcasting.gd:452`).

| 주문 | 학파 | 배우는 곳 | 시전 | 사거리 | 범위 | 지속 | 효과 | 높은 슬롯 | 게임 메모 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| 연쇄 번개 (`chain_lightning`)<br>Chain Lightning | 방출 | 소서러, 위저드 | 행동 | 12칸 | — | 즉시 | 민첩 내성 / 실패: 피해 10d8 번개 / 성공: 피해 10d8 번개 ×0.5 / 스크립트 `scripts/rules/effects/chain.gd` | — | 첫 대상 + 6칸 안 다른 적 최대 3(올린 슬롯마다 +1) 자동 | 구현 완료 |
| 죽음의 원 (`circle_of_death`)<br>Circle of Death | 사령 | 소서러, 워락, 위저드 | 행동 | 12칸 | 원 6칸 | 즉시 | 건강 내성 / 실패: 피해 8d6 사령 / 성공: 피해 8d6 사령 ×0.5 | `{"per_slot_level": {"dice_add": "2d6"}}` | — | 구현 완료 |
| 분해 (`disintegrate`)<br>Disintegrate | 변환 | 소서러, 위저드 | 행동 | 6칸 | — | 즉시 | 민첩 내성 / 실패: 피해 10d6+40 역장 | `{"per_slot_level": {"dice_add": "3d6"}}` | 0 HP가 되면 먼지(몬스터는 원래 즉사) — 물체 분해는 생략 | 구현 완료 |
| 육신 석화 (`flesh_to_stone`)<br>Flesh to Stone | 변환 | 드루이드, 소서러, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | 건강 내성 / 실패: apply_condition id=restrained | — | 실패 시 속박(턴 끝 건강 내성). 세 번 실패 석화·성공 시 속도 0은 생략 | 구현 완료 |
| 얼어붙는 구체 (`freezing_sphere`)<br>Freezing Sphere | 방출 | 소서러, 위저드 | 행동 | 12칸 | 원 12칸 | 즉시 | 건강 내성 / 실패: 피해 10d6 냉기 / 성공: 피해 10d6 냉기 ×0.5 | `{"per_slot_level": {"dice_add": "1d6"}}` | 물을 얼리는 것은 칸 반응(냉기)으로, 던지는 구슬은 생략 | 구현 완료 |
| 해악 (`harm`)<br>Harm | 사령 | 클레릭 | 행동 | 12칸 | — | 즉시 | 건강 내성 / 실패: 피해 14d6 사령 / 성공: 피해 14d6 사령 ×0.5 | — | 최대 HP 감소는 생략 | 구현 완료 |
| 치유 (`heal`)<br>Heal | 방호 | 클레릭, 드루이드 | 행동 | 12칸 | — | 즉시 | apply: heal dice=70; remove_condition id=blinded; remove_condition id=poisoned | — | 70 회복 + 실명·중독 해제(상위 슬롯 +10은 생략) | 구현 완료 |
| 영웅의 연회 (`heroes_feast`)<br>Heroes' Feast | 소환 | 바드, 클레릭, 드루이드 | 행동 | 자신 | 둘레 12칸 | 즉시 | apply: modify stat=hp_max, add=11; heal dice=11; apply_condition id=feasted | — | 탐험 전용. 6칸 안 아군 최대 12명: 긴 휴식까지 최대 HP +11(원문 2d10 — 평균), 독·공포 면역, 독 저항 | 구현 완료 |
| 참을 수 없는 춤 (`irresistible_dance`)<br>Irresistible Dance | 환혹 | 바드, 위저드 | 행동 | 6칸 | — | 10턴 · 집중 | 지혜 내성 / 실패: apply_condition id=dancing | — | 실패: 춤(매혹 + 속도 0, 민첩 내성·공격 불리, 받는 공격 유리), 턴 끝 지혜 내성. 성공 시 한 턴 춤은 생략 | 구현 완료 |
| 햇살 (`sunbeam`)<br>Sunbeam | 방출 | 클레릭, 드루이드, 소서러, 위저드 | 행동 | 자신 | 선 12칸 | 즉시 | 건강 내성 / 실패: 피해 6d8 광휘; apply_condition id=blinded, turns=1 / 성공: 피해 6d8 광휘 ×0.5 | — | 12칸 선, 실패 시 실명 1턴. 매 턴 다시 쏘기는 생략(집중 없이 한 번) | 구현 완료 |
| 검 방벽 (`blade_barrier`)<br>Blade Barrier | 방출 | 클레릭 | 행동 | 12칸 | 원기둥 2칸 | 10턴 · 집중 | 민첩 내성 / 실패: 피해 6d10 참격 / 성공: 피해 6d10 참격 ×0.5 / 스크립트 `scripts/rules/effects/aura_emanation.gd` | — | BG3 구조: 민첩 내성 6d10 참격(성공 절반). 줄 대신 반지름 2칸(화염 벽과 같은 방식) | 구현 완료 |
| 요정 소환 (`conjure_fey`)<br>Conjure Fey | 소환 | 드루이드 | 행동 | 12칸 | — | 100턴 · 집중 | — | — | 소환 장치가 필요해 1차 제외 | 사용되지 않음 |
| 비상 대책 (`contingency`)<br>Contingency | 방호 | 위저드 | explore · 탐험 전용 | 자신 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 언데드 생성 (`create_undead`)<br>Create Undead | 사령 | 클레릭, 워락, 위저드 | explore · 탐험 전용 | 2칸 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/summon.gd` | — | BG3 구조: 인간형 시체 하나 → 미라, 긴 휴식까지. 시체가 있어야 한다 | 구현 완료 |
| 깨무는 눈길 (`eyebite`)<br>Eyebite | 사령 | 바드, 소서러, 워락, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | 지혜 내성 / 스크립트 `scripts/rules/effects/eyebite.gd` | — | BG3 수치: 지혜 내성 실패 → 잠듦·공포·중독 가운데 고른 것, 집중 10턴 동안 다시 쓰기(행동, 슬롯 없음) | 구현 완료 |
| 길 찾기 (`find_the_path`)<br>Find the Path | 점술 | 바드, 클레릭, 드루이드 | explore · 탐험 전용 | 자신 | — | 긴 휴식까지 · 집중 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 금지 (`forbiddance`)<br>Forbiddance | 방호 | 클레릭 | explore · 의식 · 탐험 전용 | 접촉 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 무적의 구체 (`globe_of_invulnerability`)<br>Globe of Invulnerability | 방호 | 소서러, 위저드 | 행동 | 2칸 | 원 2칸 | 3턴 · 집중 | 스크립트 `scripts/rules/effects/globe.gd` | — | BG3 수치: 반경 2칸(3m), 집중 3턴, 안의 생물은 모든 피해 면역 | 구현 완료 |
| 경비와 결계 (`guards_and_wards`)<br>Guards and Wards | 방호 | 바드, 위저드 | explore · 탐험 전용 | 접촉 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 즉시 소환 (`instant_summons`)<br>Instant Summons | 소환 | 위저드 | explore · 의식 · 탐험 전용 | 접촉 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 영혼 단지 (`magic_jar`)<br>Magic Jar | 사령 | 위저드 | explore · 탐험 전용 | 자신 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 집단 암시 (`mass_suggestion`)<br>Mass Suggestion | 환혹 | 바드, 소서러, 위저드 | 행동 | 12칸 | — | 긴 휴식까지 | — | — | 대화 분기와 함께 다음에 | 사용되지 않음 |
| 땅 옮기기 (`move_earth`)<br>Move Earth | 변환 | 드루이드, 소서러, 위저드 | 행동 | 12칸 | — | 긴 휴식까지 · 집중 | — | — | 지형 편집 — 1차 제외 | 사용되지 않음 |
| 이차원인 아군 (`planar_ally`)<br>Planar Ally | 소환 | 클레릭 | explore · 탐험 전용 | 12칸 | — | 즉시 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 예약된 환영 (`programmed_illusion`)<br>Programmed Illusion | 환영 | 바드, 위저드 | 행동 | 12칸 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 식물 통로 (`transport_via_plants`)<br>Transport via Plants | 소환 | 드루이드 | 행동 | 2칸 | — | 10턴 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 진시야 (`true_seeing`)<br>True Seeing | 점술 | 바드, 클레릭, 소서러, 워락, 위저드 | 행동 | 접촉 | — | 긴 휴식까지 | — | — | 진시야 감각 장치가 필요해 1차 제외 | 사용되지 않음 |
| 얼음의 벽 (`wall_of_ice`)<br>Wall of Ice | 방출 | 위저드 | 행동 | 12칸 | 원기둥 2칸 | 10턴 · 집중 | 민첩 내성 / 실패: 피해 10d6 냉기 / 성공: 피해 10d6 냉기 ×0.5 / apply: create_surface id=ice / 스크립트 `scripts/rules/effects/aura_emanation.gd` | — | BG3 수치: 민첩 내성 10d6 냉기(성공 절반) + 얼음 표면. 줄 대신 반지름 2칸, 길을 막지는 않는다 | 구현 완료 |
| 가시의 벽 (`wall_of_thorns`)<br>Wall of Thorns | 소환 | 드루이드 | 행동 | 12칸 | 원기둥 2칸 | 100턴 · 집중 | 민첩 내성 / 실패: 피해 7d8 관통 / 성공: 피해 7d8 관통 ×0.5 / apply: create_surface id=vines / 스크립트 `scripts/rules/effects/aura_emanation.gd` | — | BG3 수치: 민첩 내성 7d8 관통(성공 절반) + 덩굴 표면(어려운 지형). 줄 대신 반지름 2칸 | 구현 완료 |
| 바람 걸음 (`wind_walk`)<br>Wind Walk | 변환 | 드루이드 | explore · 탐험 전용 | 6칸 | — | 긴 휴식까지 | — | — | 비행 장치가 필요해 1차 제외 | 사용되지 않음 |
| 귀환의 말 (`word_of_recall`)<br>Word of Recall | 소환 | 클레릭 | 행동 | 1칸 | — | 즉시 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 쌍둥이 관문 (`twin_gate`)<br>Twin Gate | 소환 | 소서러, 워락, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | 스크립트 `scripts/rules/effects/twin_gate.gd` | — | BG3 수치: 이어진 관문 둘(집중 10턴) — 어느 생물이든 들어서면 다른 관문으로. 둘째 관문은 opts.second_cell(없으면 시전자 칸) | 구현 완료 |
