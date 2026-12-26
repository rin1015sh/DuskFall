# 2레벨 주문

59개. 「사용되지 않음」은 데이터에는 있지만 `game_status`가 included가 아니라 게임에서 고르거나 쓸 수 없는 주문이다(`scripts/rules/spellcasting.gd:452`).

| 주문 | 학파 | 배우는 곳 | 시전 | 사거리 | 범위 | 지속 | 효과 | 높은 슬롯 | 게임 메모 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| 산성 화살 (`acid_arrow`)<br>Acid Arrow | 방출 | 위저드 | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 4d4 산성 | `{"per_slot_level": {"dice_add": "1d4"}}` | — | 구현 완료 |
| 지원 (`aid`)<br>Aid | 방호 | 클레릭, 레인저, 팔라딘, 바드, 드루이드 | 행동 | 자신 | 둘레 6칸 | 긴 휴식까지 | apply: modify stat=hp_max, add=5; heal dice=5 | `{"per_slot_level": {"en": "Each target's Hit Points increase by 5 for each spell slot level above 2.", "effect_add": 5}}` | 최대 HP +5 | 구현 완료 |
| 자기 변형 (`alter_self`)<br>Alter Self | 변환 | 위저드, 소서러 | 행동 | 자신 | — | 긴 휴식까지 · 집중 | — | — | 1차 제외 후보 | 사용되지 않음 |
| 비전 자물쇠 (`arcane_lock`)<br>Arcane Lock | 방호 | 위저드 | 행동 | 접촉 | — | {"type": "permanent"} | 스크립트 `scripts/rules/effects/lock.gd` | — | 자물쇠 DC +10 | 구현 완료 |
| 비전술사의 마법 오라 (`arcanist_s_magic_aura`)<br>Arcanist's Magic Aura | 환영 | 위저드 | 행동 | 접촉 | — | 긴 휴식까지 | — | — | 1차 제외 | 사용되지 않음 |
| 점복 (`augury`)<br>Augury | 점술 | 클레릭, 위저드, 드루이드 | explore · 의식 · 탐험 전용 | 자신 | — | 즉시 | apply: dialogue_unlock tag=omen | — | 다음 선택의 길흉을 미리 보여 주는 대화 힌트 [자체] | 사용되지 않음 |
| 실명/난청 (`blindness_deafness`)<br>Blindness/Deafness | 변환 | 클레릭, 위저드, 바드, 소서러 | 행동 | 12칸 | — | 10턴 | 건강 내성 / 실패: apply_condition id=blinded | `{"per_slot_level": {"extra_targets": 1}}` | 귀먹음 삭제(4단계)로 실명만 | 구현 완료 |
| 잔상 (`blur`)<br>Blur | 환영 | 위저드, 소서러 | 행동 | 자신 | — | 10턴 · 집중 | apply: advantage roll=attack, side=against, value=disadvantage | — | — | 구현 완료 |
| 평정심 (`calm_emotions`)<br>Calm Emotions | 환혹 | 클레릭, 바드 | 행동 | 12칸 | 원 4칸 | 10턴 · 집중 | 매력 내성 / 스크립트 `scripts/rules/effects/calm.gd` | — | 공포·매혹 해제, 또는 적대를 무관심으로(대화 진입) | 구현 완료 |
| 영속의 불꽃 (`continual_flame`)<br>Continual Flame | 방출 | 클레릭, 위저드, 드루이드 | 행동 | 접촉 | — | {"type": "permanent"} | apply: light bright_tiles=4, dim_tiles=4, permanent=True | — | 영구 광원 아이템 | 사용되지 않음 |
| 어둠 (`darkness`)<br>Darkness | 방출 | 위저드, 소서러, 워락, `tiefling_infernal`, `drow`, `half_elf_drow` | 행동 | 12칸 | 원 3칸 | 10턴 · 집중 | apply: create_cloud id=magical_darkness | — | 어둠 구름 반경 3칸(4단계), 시야·투사체 차단 | 구현 완료 |
| 암시야 (`darkvision`)<br>Darkvision | 변환 | 위저드, 레인저, 소서러, 드루이드 | 행동 | 접촉 | — | 긴 휴식까지 | apply: modify stat=darkvision_tiles, set=30 | — | 암시야 부여 | 구현 완료 |
| 생각 탐지 (`detect_thoughts`)<br>Detect Thoughts | 점술 | 위저드, 바드, 소서러 | 행동 · 의식 | 자신 | — | 긴 휴식까지 · 집중 | 지혜 내성 / apply: dialogue_unlock tag=thoughts | — | 대화 분기(속마음 읽기) | 구현 완료 |
| 용의 숨결 (`dragon_s_breath`)<br>Dragon's Breath | 변환 | 위저드, 소서러 | 보너스 행동 | 접촉 | 원뿔 3칸 | 10턴 · 집중 | 민첩 내성 / 스크립트 `scripts/rules/effects/damage_type_choice.gd` | `{"per_slot_level": {"dice_add": "1d6"}}` | 피해 유형 선택 → 표면 반응 연동 | 사용되지 않음 |
| 능력 강화 (`enhance_ability`)<br>Enhance Ability | 변환 | 클레릭, 위저드, 레인저, 바드, 소서러, 드루이드 | 행동 | 접촉 | — | 긴 휴식까지 · 집중 | apply: advantage roll=ability_check, ability=chosen, value=advantage | `{"per_slot_level": {"extra_targets": 1}}` | 고른 능력 판정 유리 | 구현 완료 |
| 확대/축소 (`enlarge_reduce`)<br>Enlarge/Reduce | 변환 | 위저드, 바드, 소서러, 드루이드, `dwarf_gray` | 행동 | 6칸 | — | 10턴 · 집중 | 건강 내성 / 스크립트 `scripts/rules/effects/size_change.gd` | — | 밀치기·던지기 무게 한계 배수 변경(4단계) | 구현 완료 |
| 함정 찾기 (`find_traps`)<br>Find Traps | 점술 | 클레릭, 레인저, 드루이드 | 행동 | 12칸 | — | 즉시 | 스크립트 `scripts/rules/effects/reveal.gd` | — | 사거리 안 함정 위치 표시(해제 DC는 그대로) | 사용되지 않음 |
| 화염 구체 (`flaming_sphere`)<br>Flaming Sphere | 소환 | 위저드, 소서러, 드루이드 | 행동 | 12칸 | — | 10턴 · 집중 | 민첩 내성 / 실패: 피해 2d6 화염 / 성공: 피해 2d6 화염 ×0.5 / 스크립트 `scripts/rules/effects/summon.gd` | `{"per_slot_level": {"dice_add": "1d6"}}` | 소환체(불구체), 지나간 가연성 칸 점화 | 구현 완료 |
| 평온한 안식 (`gentle_repose`)<br>Gentle Repose | 사령 | 클레릭, 위저드, 팔라딘 | 행동 · 의식 | 접촉 | — | 긴 휴식까지 | — | — | 1차 제외 | 사용되지 않음 |
| 돌풍 (`gust_of_wind`)<br>Gust of Wind | 방출 | 위저드, 레인저, 소서러, 드루이드 | 행동 | 자신 | — | 즉시 | 근력 내성 / 실패: push tiles=3 / 스크립트 `scripts/rules/effects/gust.gd` | — | BG3: 선 8칸 밀어내기 3칸 + 균형 잃음, 구름 제거, 불 표면 끔 | 구현 완료 |
| 인간형 포박 (`hold_person`)<br>Hold Person | 환혹 | 클레릭, 위저드, 바드, 소서러, 워락, 드루이드 | 행동 | 12칸 | — | 10턴 · 집중 | 지혜 내성 / 실패: apply_condition id=paralyzed | `{"per_slot_level": {"extra_targets": 1}}` | 마비 | 구현 완료 |
| 투명화 (`invisibility`)<br>Invisibility | 환영 | 위저드, 바드, 소서러, 워락, `dwarf_gray` | 행동 | 접촉 | — | 10턴 · 집중 | apply: apply_condition id=invisible / 스크립트 `scripts/rules/effects/invisibility.gd` | `{"per_slot_level": {"extra_targets": 1}}` | 투명(5단계 은신 연동) | 구현 완료 |
| 노크 (`knock`)<br>Knock | 변환 | 위저드, 바드, 소서러 | 행동 | 12칸 | — | 즉시 | 스크립트 `scripts/rules/effects/unlock.gd` | — | 자물쇠 자동 해제, 큰 소리 → 주변 NPC 의심(5단계) | 구현 완료 |
| 하급 회복 (`lesser_restoration`)<br>Lesser Restoration | 방호 | 클레릭, 레인저, 팔라딘, 바드, 드루이드 | 행동 | 접촉 | — | 즉시 | 스크립트 `scripts/rules/effects/cleanse.gd` | — | — | 구현 완료 |
| 공중 부양 (`levitate`)<br>Levitate | 변환 | 위저드, 소서러 | 행동 | 12칸 | — | 100턴 · 집중 | 건강 내성 / 스크립트 `scripts/rules/effects/levitate.gd` | — | 공중 부양: 높이 단계 이동 | 사용되지 않음 |
| 물체 찾기 (`locate_object`)<br>Locate Object | 점술 | 클레릭, 위저드, 레인저, 팔라딘, 바드, 드루이드 | 행동 | 자신 | — | 100턴 · 집중 | 스크립트 `scripts/rules/effects/reveal.gd` | — | 퀘스트 물건 방향 표시 | 사용되지 않음 |
| 마법 입 (`magic_mouth`)<br>Magic Mouth | 환영 | 위저드, 바드 | explore · 의식 · 탐험 전용 | 6칸 | — | {"type": "permanent"} | — | — | 1차 제외 | 사용되지 않음 |
| 마법 무기 (`magic_weapon`)<br>Magic Weapon | 변환 | 위저드, 레인저, 팔라딘, 소서러 | 행동 | 접촉 | — | 긴 휴식까지 · 집중 | apply: modify stat=weapon_attack_and_damage, add=1 | `{"per_slot_level": {"en": "BG3: +2 with a level 4 slot, +3 with a level 6 slot.", "effect_add": 1, "effect_add_every": 2}}` | — | 구현 완료 |
| 정신 가시 (`mind_spike`)<br>Mind Spike | 점술 | 위저드, 워락 | 행동 | 12칸 | — | 긴 휴식까지 · 집중 | 지혜 내성 / 실패: 피해 2d8 정신 / 성공: 피해 2d8 정신 ×0.5 / 스크립트 `scripts/rules/effects/track.gd` | `{"per_slot_level": {"dice_add": "1d8"}}` | 대상 위치 추적(투명·은신 무효) | 사용되지 않음 |
| 거울 분신 (`mirror_image`)<br>Mirror Image | 환영 | 위저드, 바드, 소서러, 워락 | 행동 | 자신 | — | 10턴 | apply: apply_condition id=blinded / 스크립트 `scripts/rules/effects/mirror_image.gd` | — | — | 구현 완료 |
| 안개 걸음 (`misty_step`)<br>Misty Step | 소환 | 위저드, 소서러, 워락, `elf_high`, `astran` | 보너스 행동 | 자신 | — | 즉시 | apply: teleport tiles=6 | — | 순간이동 6칸, 기회 공격 없음 | 구현 완료 |
| 신출귀몰 (`pass_without_trace`)<br>Pass without Trace | 방호 | 레인저, 드루이드, `elf_wood` | 행동 | 자신 | 둘레 6칸 | 긴 휴식까지 · 집중 | apply: modify stat=stealth, add=10, scope=allies_in_area | — | 파티 은신 +10 | 구현 완료 |
| 치유의 기도 (`prayer_of_healing`)<br>Prayer of Healing | 방호 | 클레릭, 팔라딘 | 행동 | 자신 | 둘레 6칸 | 즉시 | apply: heal dice=2d8, add=spell_mod | `{"per_slot_level": {"dice_add": "1d8"}}` | BG3: 행동, 자신 주변 6칸(9m) 아군 모두 2d8 + 수정치 회복 | 구현 완료 |
| 독 보호 (`protection_from_poison`)<br>Protection from Poison | 방호 | 클레릭, 레인저, 팔라딘, 드루이드 | 행동 | 접촉 | — | 긴 휴식까지 | apply: remove_condition id=poisoned; modify stat=resistance, damage_type=poison | — | — | 구현 완료 |
| 약화 광선 (`ray_of_enfeeblement`)<br>Ray of Enfeeblement | 사령 | 위저드, 워락 | 행동 | 12칸 | — | 10턴 · 집중 | 건강 내성 / 스크립트 `scripts/rules/effects/enfeeble.gd` | — | — | 구현 완료 |
| 밧줄 속임수 (`rope_trick`)<br>Rope Trick | 변환 | 위저드 | 행동 | 접촉 | — | 긴 휴식까지 | — | — | 1차 제외 후보(은신처) | 사용되지 않음 |
| 작열 광선 (`scorching_ray`)<br>Scorching Ray | 방출 | 위저드, 소서러, `tiefling_arcane` | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 2d6 화염 / 스크립트 `scripts/rules/effects/split_rays.gd` | `{"per_slot_level": {"extra_targets": 1}}` | 광선 3개 분배 UI | 구현 완료 |
| 투명체 감지 (`see_invisibility`)<br>See Invisibility | 점술 | 위저드, 바드, 소서러 | 행동 | 자신 | — | 긴 휴식까지 | apply: modify stat=sees_invisible, set=True | — | 투명 무시 | 구현 완료 |
| 파쇄 (`shatter`)<br>Shatter | 방출 | 위저드, 바드, 소서러 | 행동 | 12칸 | 원 2칸 | 즉시 | 건강 내성 / 실패: 피해 3d8 천둥 / 성공: 피해 3d8 천둥 ×0.5 | `{"per_slot_level": {"dice_add": "1d8"}}` | 깨짐 재질 물체 파괴(4단계) | 구현 완료 |
| 침묵 (`silence`)<br>Silence | 환영 | 클레릭, 레인저, 바드 | 행동 · 의식 | 12칸 | 원 4칸 | 100턴 · 집중 | 스크립트 `scripts/rules/effects/zone_silence.gd` | — | '침묵' 구역 태그: 음성 구성요소 주문 시전 불가, 천둥 피해 면역 | 구현 완료 |
| 거미 등반 (`spider_climb`)<br>Spider Climb | 변환 | 위저드, 소서러, 워락 | 행동 | 접촉 | — | 긴 휴식까지 · 집중 | 스크립트 `scripts/rules/effects/climb_walls.gd` | `{"per_slot_level": {"extra_targets": 1}}` | 오르기 지점이 아닌 벽도 오르기 | 사용되지 않음 |
| 영적 무기 (`spiritual_weapon`)<br>Spiritual Weapon | 방출 | 클레릭 | 보너스 행동 | 12칸 | — | 10턴 | 명중 굴림 / 스크립트 `scripts/rules/effects/summon.gd` | `{"per_slot_level": {"en": "The damage increases by 1d8 for every slot level above 2.", "script": true}}` | 소환체(무기) | 구현 완료 |
| 암시 (`suggestion`)<br>Suggestion | 환혹 | 위저드, 바드, 소서러, 워락 | 행동 | 6칸 | — | 긴 휴식까지 · 집중 | 지혜 내성 / 실패: apply_condition id=charmed / 스크립트 `scripts/rules/effects/suggestion.gd` | — | 1차는 대화 분기 전용 | 사용되지 않음 |
| 수호의 결속 (`warding_bond`)<br>Warding Bond | 방호 | 클레릭, 팔라딘 | 행동 | 접촉 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/warding_bond.gd` | — | 재료 50gp | 구현 완료 |
| 거미줄 (`web`)<br>Web | 소환 | 위저드, 소서러 | 행동 | 12칸 | 원 2칸 | 10턴 · 집중 | 민첩 내성 / 실패: apply_condition id=restrained, escape=True / apply: create_surface id=web | — | 거미줄 표면(4단계), 가연성 | 구현 완료 |
| 진실의 지대 (`zone_of_truth`)<br>Zone of Truth | 환혹 | 클레릭, 팔라딘, 바드 | 행동 | 12칸 | 원 3칸 | 100턴 | 매력 내성 / apply: dialogue_unlock tag=truth | — | 대화 분기(거짓말 불가) | 사용되지 않음 |
| 나무껍질 피부 (`barkskin`)<br>Barkskin | 변환 | 레인저, 드루이드 | 행동 | 접촉 | — | 긴 휴식까지 · 집중 | apply: apply_condition id=barkskin | — | AC가 17보다 낮으면 17. 1시간 → 긴 휴식까지(집중 없음, 2024). | 구현 완료 |
| 가시밭 (`spike_growth`)<br>Spike Growth | 변환 | 레인저, 드루이드 | 행동 | 12칸 | 원 4칸 | 100턴 · 집중 | apply: create_surface id=thorns | — | 반지름 4칸 가시 표면(어려운 지형, 1칸 이동마다 2d4 관통). 위장(지각 판정) 규칙은 1차 생략. | 구현 완료 |
| 빛나는 강타 (`shining_smite`)<br>Shining Smite | 변환 | 팔라딘, `tiefling_warlord` | attack | 접촉 | — | 10턴 · 집중 | apply: apply_condition id=shining_smite_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | 근접 무기 공격 하나 + 명중 시 2d6 광휘(상위 슬롯마다 1d6), 대상 빛남(집중) — BG3식 공격 강타 | 사용되지 않음 |
| 탈것 찾기 (`find_steed`)<br>Find Steed | 소환 | 팔라딘 | 행동 | 6칸 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/summon.gd` | — | 이계의 탈것을 부른다(천상체, 긴 휴식까지, 다시 부르면 바뀜). 올라타기 없음 — BG3식 동료로 싸운다. 형태 고르기·생명의 유대·치유의 손길은 1차 생략. | 사용되지 않음 |
| 광휘 낙인 (`radiant_brand`)<br>Radiant Brand | 방출 | 팔라딘 | attack | 접촉 | — | 10턴 · 집중 | apply: apply_condition id=radiant_brand_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | BG3 수치: 근접 무기 공격 + 2d6 광휘(+1d6/슬롯), 대상은 투명해질 수 없다(집중 10턴) | 구현 완료 |
| 칼날 회오리 (`whirling_blades`)<br>Whirling Blades | 소환 | 바드, 소서러, 워락, 위저드 | 행동 | 12칸 | 원 1칸 | 10턴 · 집중 | apply: 피해 4d4 참격 / 스크립트 `scripts/rules/effects/aura_emanation.gd` | `{"per_slot_level": {"dice_add": "2d4"}}` | BG3 수치: 반경 1칸 칼날 구역(집중 10턴) — 시전 때와 적이 들어오거나 턴을 끝낼 때 4d4 참격, 내성 없음 | 구현 완료 |
| 광기의 관 (`maddening_crown`)<br>Maddening Crown | 환혹 | 바드, 소서러, 워락, 위저드 | 행동 | 12칸 | — | 3턴 · 집중 | 지혜 내성 / 실패: apply_condition id=maddened | — | BG3 수치: 인간형 지혜 내성 실패 → 집중 3턴 동안 자기 턴에 시전자 아닌 가장 가까운 생물을 공격 | 구현 완료 |
| 미혹 (`enthrall`)<br>Enthrall | 환혹 | 바드, 워락 | 행동 | 4칸 | — | 10턴 | 지혜 내성 / 실패: apply_condition id=enthralled | — | BG3 수치: 4칸(6m) 지혜 내성 실패 → 10턴 지혜 판정 불리(주변을 못 봄) | 구현 완료 |
| 화염 검 (`flame_blade`)<br>Flame Blade | 방출 | 드루이드 | 보너스 행동 | 자신 | — | 10턴 | 스크립트 `scripts/rules/effects/conjure_weapon.gd` | `{"per_slot_level": {"en": "Damage increases by 1d6 for every two slot levels above 2.", "script": true}}` | BG3 수치: 10턴 동안 손에 불꽃 시미터 3d6 화염(4레벨 4d6, 6레벨 5d6) | 구현 완료 |
| 금속 가열 (`heat_metal`)<br>Heat Metal | 변환 | 바드, 드루이드 | 행동 | 12칸 | — | 10턴 · 집중 | 건강 내성 / 스크립트 `scripts/rules/effects/heat_metal.gd` | `{"per_slot_level": {"dice_add": "1d8"}}` | BG3 수치: 2d8 화염, 건강 내성 실패 무기 놓침·성공 1턴 공격·판정 불리. 다시 쓰기 보너스 행동 | 구현 완료 |
| 달빛 광선 (`moonbeam`)<br>Moonbeam | 방출 | 드루이드 | 행동 | 12칸 | 원 1칸 | 10턴 · 집중 | 건강 내성 / 실패: 피해 2d10 광휘 / 성공: 피해 2d10 광휘 ×0.5 / 스크립트 `scripts/rules/effects/aura_emanation.gd` | `{"per_slot_level": {"dice_add": "1d10"}}` | BG3 수치: 반경 1칸 빛기둥(집중 10턴), 들어오거나 턴을 끝내는 적 건강 내성 2d10 광휘. 기둥 옮기기는 1차 생략 | 구현 완료 |
| 환영력 (`phantasmal_force`)<br>Phantasmal Force | 환영 | 바드, 소서러, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | 지능 내성 / 실패: apply_condition id=phantasm | — | BG3 수치: 지능 내성 실패 → 집중 10턴 동안 턴 시작마다 1d6 정신(피해 유형 바뀜은 생략) | 구현 완료 |
| 그늘 칼날 (`gloom_blade`)<br>Gloom Blade | 환영 | 소서러, 워락, 위저드 | 보너스 행동 | 자신 | — | 10턴 | 스크립트 `scripts/rules/effects/conjure_weapon.gd` | `{"per_slot_level": {"en": "3d8 with a 3rd or 4th level slot, 4d8 with 5th or 6th.", "script": true}}` | BG3 수치: 10턴 동안 손에 그늘 소검 2d8 정신(교묘·가벼움) | 구현 완료 |
