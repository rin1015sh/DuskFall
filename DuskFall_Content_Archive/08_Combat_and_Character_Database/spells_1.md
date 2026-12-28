# 1레벨 주문

64개. 「사용되지 않음」은 데이터에는 있지만 `game_status`가 included가 아니라 게임에서 고르거나 쓸 수 없는 주문이다(`scripts/rules/spellcasting.gd:452`).

| 주문 | 학파 | 배우는 곳 | 시전 | 사거리 | 범위 | 지속 | 효과 | 높은 슬롯 | 게임 메모 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| 경보 (`alarm`)<br>Alarm | 방호 | 위저드 | explore · 의식 · 탐험 전용 | 6칸 | 정사각 4칸 | 긴 휴식까지 | — | — | 1차 제외(캠프 기습 없음, 7단계) | 사용되지 않음 |
| 액운 (`bane`)<br>Bane | 환혹 | 클레릭, 바드, 워락 | 행동 | 6칸 | — | 10턴 · 집중 | 매력 내성 / 실패: modify stat=attack_roll, add=-1d4; modify stat=saving_throw, add=-1d4 | `{"per_slot_level": {"extra_targets": 1}}` | — | 구현 완료 |
| 축복 (`bless`)<br>Bless | 환혹 | 클레릭, 팔라딘 | 행동 | 6칸 | — | 10턴 · 집중 | apply: modify stat=attack_roll, add=1d4; modify stat=saving_throw, add=1d4 | `{"per_slot_level": {"extra_targets": 1}}` | 재료 5gp | 구현 완료 |
| 불타는 손길 (`burning_hands`)<br>Burning Hands | 방출 | 위저드, 소서러, `tiefling_arcane` | 행동 | 자신 | 원뿔 3칸 | 즉시 | 민첩 내성 / 실패: 피해 3d6 화염 / 성공: 피해 3d6 화염 ×0.5 | `{"per_slot_level": {"dice_add": "1d6"}}` | 표면 반응(4단계) | 구현 완료 |
| 인간형 매혹 (`charm_person`)<br>Charm Person | 환혹 | 위저드, 바드, 소서러, 워락, 드루이드 | 행동 | 12칸 | — | 10턴 | 지혜 내성 / 실패: apply_condition id=charmed / 스크립트 `scripts/rules/effects/charm.gd` | `{"per_slot_level": {"extra_targets": 1}}` | 매혹 + 대화 분기, 피해를 받으면 해제 | 구현 완료 |
| 동물 친화 (`animal_friendship`)<br>Animal Friendship | 환혹 | 바드, 드루이드, 레인저 | 행동 | 12칸 | — | 10턴 | 지혜 내성 / 실패: apply_condition id=charmed / 스크립트 `scripts/rules/effects/charm.gd` | `{"per_slot_level": {"extra_targets": 1}}` | BG3 수치: 야수(지능 3 이하) 지혜 내성 실패 → 10턴 매혹, 피해를 받으면 해제 | 구현 완료 |
| 오색 보주 (`chromatic_orb`)<br>Chromatic Orb | 방출 | 위저드, 소서러 | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 스크립트 `scripts/rules/effects/damage_type_choice.gd` | `{"per_slot_level": {"dice_add": "1d8"}}` | BG3: 피해 유형 선택 — 천둥 3d8, 산·냉기·화염·번개·독 2d8. 맞으면 대상 자리에 그 원소 표면. | 구현 완료 |
| 색채 분사 (`color_spray`)<br>Color Spray | 환영 | 위저드, 바드, 소서러 | 행동 | 자신 | 원뿔 3칸 | 1턴 | 스크립트 `scripts/rules/effects/hp_pool.gd` | `{"per_slot_level": {"en": "The hit point total increases by 11 for each spell slot level above 1.", "script": true}}` | BG3: 원뿔 3칸 안 현재 HP 합 33(상위 슬롯마다 +11)까지 낮은 순으로 실명 1턴, 내성 없음 | 구현 완료 |
| 명령 (`command`)<br>Command | 환혹 | 클레릭, 팔라딘, 바드 | 행동 | 12칸 | — | 즉시 | 지혜 내성 / 실패: apply_condition id=prone / 스크립트 `scripts/rules/effects/command_choice.gd` | `{"per_slot_level": {"extra_targets": 1}}` | 원문 명령 5종(다가와·떨궈·도망쳐·엎드려·멈춰)을 선택지로 | 구현 완료 |
| 언어 이해 (`comprehend_languages`)<br>Comprehend Languages | 점술 | 위저드, 바드, 소서러, 워락 | 행동 · 의식 | 자신 | — | 긴 휴식까지 | apply: dialogue_unlock tag=ancient_text | — | 언어 삭제에 따라 고대 문자·이국 문서 해독 대화 분기 해금 | 사용되지 않음 |
| 물 생성 또는 제거 (`create_or_destroy_water`)<br>Create or Destroy Water | 변환 | 클레릭, 드루이드 | 행동 | 6칸 | 원 2칸 | 즉시 | apply: create_surface id=water, alt=remove_water_or_fire | `{"per_slot_level": {"en": "You create or destroy 10 additional gallons of water, or the size of the Cube increases by 5 feet, for each spell slot level above 1."}}` | 물 표면 생성 또는 물·화염 표면 제거(4단계 반응표) | 구현 완료 |
| 상처 치료 (`cure_wounds`)<br>Cure Wounds | 방호 | 클레릭, 레인저, 팔라딘, 바드, 드루이드 | 행동 | 접촉 | — | 즉시 | apply: heal dice=1d8, add=spell_mod | `{"per_slot_level": {"dice_add": "1d8"}}` | — | 구현 완료 |
| 선악 감지 (`detect_evil_and_good`)<br>Detect Evil and Good | 점술 | 클레릭, 팔라딘 | 행동 | 접촉 | — | 100턴 | 스크립트 `scripts/rules/effects/reveal.gd` | — | 감지: 6칸 안 해당 생물 윤곽선 | 사용되지 않음 |
| 마법 감지 (`detect_magic`)<br>Detect Magic | 점술 | 클레릭, 위저드, 레인저, 팔라딘, 바드, 소서러, 워락, 드루이드, `elf_high` | 행동 · 의식 | 자신 | — | 100턴 · 집중 | 스크립트 `scripts/rules/effects/reveal.gd` | — | 감지: 6칸 안 마법 물체·마법 함정 윤곽선 | 사용되지 않음 |
| 독과 질병 감지 (`detect_poison_and_disease`)<br>Detect Poison and Disease | 점술 | 클레릭, 레인저, 팔라딘, 드루이드 | 행동 · 의식 | 자신 | — | 100턴 · 집중 | 스크립트 `scripts/rules/effects/reveal.gd` | — | 감지: 6칸 안 독·병 대상 윤곽선 | 사용되지 않음 |
| 변장 (`disguise_self`)<br>Disguise Self | 환영 | 위저드, 바드, 소서러 | 행동 · 의식 | 자신 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/disguise.gd` | — | 변장: 대화 분기·절도 목격 우회 | 구현 완료 |
| 신속 후퇴 (`expeditious_retreat`)<br>Expeditious Retreat | 변환 | 위저드, 소서러, 워락 | 보너스 행동 | 자신 | — | 긴 휴식까지 · 집중 | apply: grant_action action=dash, cost=bonus_action | — | 질주를 보너스 행동으로 | 구현 완료 |
| 요정불 (`faerie_fire`)<br>Faerie Fire | 방출 | 바드, 드루이드, `drow`, `half_elf_drow` | 행동 | 12칸 | 원 4칸 | 10턴 · 집중 | 민첩 내성 / 실패: apply_condition id=outlined | — | 윤곽: 투명·은신 무효, 공격 유리 | 구현 완료 |
| 거짓 목숨 (`false_life`)<br>False Life | 사령 | 위저드, 소서러 | 행동 | 자신 | — | 긴 휴식까지 | apply: temp_hp dice=7 | `{"per_slot_level": {"en": "You gain 5 additional Temporary Hit Points for each spell slot level above 1.", "effect_add": 5}}` | BG3: 임시 HP 7(상위 슬롯마다 +5), 긴 휴식까지 | 구현 완료 |
| 깃털 낙하 (`feather_fall`)<br>Feather Fall | 변환 | 위저드, 바드, 소서러 | 보너스 행동 · 의식 | 자신 | 둘레 6칸 | 10턴 | apply: modify stat=fall_damage, set=0 | — | 반응 설정 대상. 낙하 피해 무효(4단계) | 구현 완료 |
| 소환수 찾기 (`find_familiar`)<br>Find Familiar | 소환 | 위저드 | 행동 · 의식 | 12칸 | — | 즉시 | 스크립트 `scripts/rules/effects/summon.gd` | — | 소환체(사역마): 정찰·돕기 행동, 긴 휴식까지 유지 | 구현 완료 |
| 떠다니는 원반 (`floating_disk`)<br>Floating Disk | 소환 | 위저드 | 행동 · 의식 | 6칸 | — | 긴 휴식까지 | — | — | 1차 제외 | 사용되지 않음 |
| 안개 구름 (`fog_cloud`)<br>Fog Cloud | 소환 | 위저드, 레인저, 소서러, 드루이드 | 행동 | 12칸 | 원 3칸 | 10턴 · 집중 | apply: create_cloud id=fog | `{"per_slot_level": {"en": "The fog's radius increases by 20 feet for each spell slot level above 1."}}` | 안개 구름(4단계) | 구현 완료 |
| 기름칠 (`grease`)<br>Grease | 소환 | 위저드, 소서러 | 행동 | 12칸 | 원 2칸 | 10턴 | 민첩 내성 / 실패: apply_condition id=prone / apply: create_surface id=grease | — | 기름 표면 2×2칸(4단계), 가연성 | 구현 완료 |
| 유도 화살 (`guiding_bolt`)<br>Guiding Bolt | 방출 | 클레릭 | 행동 | 12칸 | — | 1턴 | 명중 굴림 / 명중: 피해 4d6 광휘; advantage roll=attack, side=against, value=advantage, consume=attacked, until=end_of_caster_next_turn | `{"per_slot_level": {"dice_add": "1d6"}}` | 맞은 대상에게 다음 공격 유리 | 구현 완료 |
| 치유의 단어 (`healing_word`)<br>Healing Word | 방호 | 클레릭, 바드, 드루이드 | 보너스 행동 | 12칸 | — | 즉시 | apply: heal dice=1d4, add=spell_mod | `{"per_slot_level": {"dice_add": "1d4"}}` | — | 구현 완료 |
| 지옥의 질책 (`hellish_rebuke`)<br>Hellish Rebuke | 방출 | 워락, `tiefling_infernal` | 반응 | 12칸 | — | 즉시 | 민첩 내성 / 실패: 피해 2d10 화염 / 성공: 피해 2d10 화염 ×0.5 | `{"per_slot_level": {"dice_add": "1d10"}}` | 반응 설정 대상 | 구현 완료 |
| 끔찍한 웃음 (`hideous_laughter`)<br>Hideous Laughter | 환혹 | 위저드, 바드, 워락 | 행동 | 12칸 | — | 10턴 · 집중 | 지혜 내성 / 실패: apply_condition id=prone; apply_condition id=incapacitated / 스크립트 `scripts/rules/effects/laughter.gd` | `{"per_slot_level": {"extra_targets": 1}}` | 넘어짐 + 무력화 | 구현 완료 |
| 얼음 칼 (`ice_knife`)<br>Ice Knife | 소환 | 위저드, 소서러, 드루이드 | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 1d10 관통 / 스크립트 `scripts/rules/effects/ice_knife.gd` | `{"per_slot_level": {"dice_add": "1d6"}}` | 폭발(반경 1칸 냉기)이 물을 얼림(4단계) | 구현 완료 |
| 감정 (`identify`)<br>Identify | 점술 | 위저드, 바드 | explore · 의식 · 탐험 전용 | 접촉 | — | 즉시 | — | — | 아이템 식별 제도가 없으면 1차 제외 | 사용되지 않음 |
| 환영 문자 (`illusory_script`)<br>Illusory Script | 환영 | 위저드, 바드, 워락 | explore · 의식 · 탐험 전용 | 접촉 | — | 긴 휴식까지 | — | — | 1차 제외 | 사용되지 않음 |
| 상처 유발 (`inflict_wounds`)<br>Inflict Wounds | 사령 | 클레릭 | 행동 | 접촉 | — | 즉시 | 명중 굴림 / 명중: 피해 3d10 사령 | `{"per_slot_level": {"dice_add": "1d10"}}` | — | 구현 완료 |
| 도약 (`jump`)<br>Jump | 변환 | 위저드, 레인저, 소서러, 드루이드, `astran` | 보너스 행동 · 의식 | 접촉 | — | 10턴 | apply: modify stat=jump_tiles, set=6 | `{"per_slot_level": {"extra_targets": 1}}` | 점프 거리 6칸(3단계 점프 규칙 대체) | 구현 완료 |
| 활보 (`longstrider`)<br>Longstrider | 변환 | 위저드, 레인저, 바드, 드루이드, `elf_wood` | 행동 · 의식 | 접촉 | — | 긴 휴식까지 | apply: modify stat=speed_tiles, add=2 | `{"per_slot_level": {"extra_targets": 1}}` | 속도 +2칸 | 구현 완료 |
| 마법사 갑옷 (`mage_armor`)<br>Mage Armor | 방호 | 위저드, 소서러 | 행동 | 접촉 | — | 긴 휴식까지 | apply: modify stat=ac_base, set=13+dex, requires=no_armor | — | AC 13 + 민첩 | 구현 완료 |
| 마력탄 (`magic_missile`)<br>Magic Missile | 방출 | 위저드, 소서러 | 행동 | 12칸 | — | 즉시 | apply: 피해 1d4+1 역장 / 스크립트 `scripts/rules/effects/split_darts.gd` | `{"per_slot_level": {"en": "The spell creates one more dart for each spell slot level above 1.", "script": true}}` | 자동 명중 화살 3개, 대상 분배 UI | 구현 완료 |
| 선악 보호 (`protection_from_evil_and_good`)<br>Protection from Evil and Good | 방호 | 클레릭, 위저드, 팔라딘, 워락, 드루이드 | 행동 | 접촉 | — | 긴 휴식까지 · 집중 | 스크립트 `scripts/rules/effects/protection_from_types.gd` | — | 재료 25gp 소모 | 구현 완료 |
| 음식 정화 (`purify_food_and_drink`)<br>Purify Food and Drink | 변환 | 클레릭, 팔라딘, 드루이드 | 행동 · 의식 | 2칸 | 원 1칸 | 즉시 | — | — | 1차 제외 | 사용되지 않음 |
| 독 광선 (`ray_of_sickness`)<br>Ray of Sickness | 사령 | 위저드, 소서러 | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 2d8 독; apply_condition id=poisoned | `{"per_slot_level": {"dice_add": "1d8"}}` | — | 구현 완료 |
| 성역 (`sanctuary`)<br>Sanctuary | 방호 | 클레릭 | 보너스 행동 | 12칸 | — | 10턴 | 지혜 내성 / 스크립트 `scripts/rules/effects/sanctuary.gd` | — | — | 구현 완료 |
| 방어막 (`shield`)<br>Shield | 방호 | 위저드, 소서러 | 반응 | 자신 | — | 1턴 | apply: modify stat=ac, add=5, until=start_of_next_turn | — | 반응 설정 대상. AC +5 | 구현 완료 |
| 신앙의 방패 (`shield_of_faith`)<br>Shield of Faith | 방호 | 클레릭, 팔라딘 | 보너스 행동 | 12칸 | — | 긴 휴식까지 · 집중 | apply: modify stat=ac, add=2 | — | — | 구현 완료 |
| 소리 없는 환영 (`silent_image`)<br>Silent Image | 환영 | 위저드, 바드, 소서러 | 행동 | 12칸 | 정사각 3칸 | 100턴 · 집중 | 스크립트 `scripts/rules/effects/lure.gd` | — | 미끼(원뿔 끌기) 또는 벽 환영으로 시야 차단 | 사용되지 않음 |
| 수면 (`sleep`)<br>Sleep | 환혹 | 위저드, 바드, 소서러 | 행동 | 12칸 | — | 2턴 | 스크립트 `scripts/rules/effects/hp_pool.gd` | `{"per_slot_level": {"en": "The hit point total increases by 8 for each spell slot level above 1.", "script": true}}` | BG3: 내성 없이 현재 HP 합 24(상위 슬롯마다 +8)까지 낮은 순으로 잠듦 2턴, 피해를 받으면 깬다. 대상 고르기 UI 전까지는 조준한 생물과 그 둘레 2칸 적 | 구현 완료 |
| 동물과 대화 (`speak_with_animals`)<br>Speak with Animals | 점술 | 레인저, 바드, 워락, 드루이드, `gnome_forest` | 행동 · 의식 | 자신 | — | 긴 휴식까지 | apply: dialogue_unlock tag=animals | — | 동물 대화 분기 해금 | 구현 완료 |
| 천둥파 (`thunderwave`)<br>Thunderwave | 방출 | 위저드, 바드, 소서러, 드루이드 | 행동 | 자신 | 정사각 3칸 | 즉시 | 건강 내성 / 실패: 피해 2d8 천둥; push tiles=5 / 성공: 피해 2d8 천둥 ×0.5 | `{"per_slot_level": {"dice_add": "1d8"}}` | BG3: 실패하면 5칸(8m) 밀어냄(낙하·표면 연계), 성공하면 절반·밀지 않음. | 구현 완료 |
| 보이지 않는 하인 (`unseen_servant`)<br>Unseen Servant | 소환 | 위저드, 바드, 워락 | 행동 · 의식 | 12칸 | — | 긴 휴식까지 | — | — | 1차 제외 | 사용되지 않음 |
| 사냥꾼의 표식 (`hunters_mark`)<br>Hunter's Mark | 점술 | 레인저 | 보너스 행동 | 12칸 | — | 긴 휴식까지 · 집중 | apply: apply_condition id=hunters_marked | — | 원문: 공격으로 맞힐 때마다 +1d6 역장, 찾기 판정 유리(생략), 대상이 쓰러지면 표식 옮기기 → 자동(사용자 결정 2026-11-23). 1시간 → 긴 휴식까지. | 구현 완료 |
| 속박의 일격 (`ensnaring_strike`)<br>Ensnaring Strike | 소환 | 레인저 | attack | 12칸 | — | 10턴 · 집중 | apply: apply_condition id=ensnaring_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | BG3: 근접 무기 공격 하나 + 명중 시 근력 내성 실패면 휘감김(집중 10턴) | 구현 완료 |
| 휘감기 (`entangle`)<br>Entangle | 소환 | 레인저, 드루이드 | 행동 | 12칸 | 원 2칸 | 10턴 · 집중 | 근력 내성 / 실패: apply_condition id=restrained, escape=True / apply: create_surface id=vines | — | 20피트 정사각형 = 4×4칸 어려운 지형(휘감는 덩굴), 시전할 때 안의 생물 근력 내성 실패 시 속박. 시전자 제외. | 구현 완료 |
| 맛있는 열매 (`goodberry`)<br>Goodberry | 소환 | 레인저, 드루이드 | 행동 | 자신 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/goodberry.gd` | — | 맛있는 열매 10개(소지품): 보너스 행동으로 먹으면 HP 1. 24시간 → 긴 휴식에 사라짐. 하루치 음식은 1차 생략. | 구현 완료 |
| 신성한 강타 (`divine_smite`)<br>Divine Smite | 방출 | 팔라딘 | attack | 접촉 | — | 10턴 | apply: apply_condition id=divine_smite_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | BG3: 근접 무기 공격 하나(공격 행동의 공격) + 명중 시 2d8 광휘(상위 슬롯마다 1d8, 악마·언데드 +1d8) | 구현 완료 |
| 작열의 강타 (`searing_smite`)<br>Searing Smite | 방출 | 팔라딘, `tiefling_warlord` | attack | 접촉 | — | 10턴 · 집중 | apply: apply_condition id=searing_smite_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | BG3: 근접 무기 공격 하나 + 명중 시 1d6 화염(상위 슬롯마다 1d6), 대상 타오름(집중 10턴) | 구현 완료 |
| 신의 은총 (`divine_favor`)<br>Divine Favor | 변환 | 팔라딘 | 보너스 행동 | 자신 | — | 3턴 · 집중 | apply: apply_condition id=divine_favor | — | 1분 동안 무기 명중마다 1d4 광휘(2024: 집중 없음). | 구현 완료 |
| 영웅심 (`heroism`)<br>Heroism | 환혹 | 팔라딘, 바드 | 행동 | 접촉 | — | 10턴 · 집중 | apply: apply_condition id=heroism | — | 만진 생물 공포 면역 + 턴 시작마다 임시 HP(주문 능력 수정치). 상위 슬롯 추가 대상은 1차 생략. | 구현 완료 |
| 불협화음의 속삭임 (`dissonant_whispers`)<br>Dissonant Whispers | 환혹 | 바드 | 행동 | 12칸 | — | 즉시 | 지혜 내성 / 실패: 피해 3d6 정신 / 성공: 피해 3d6 정신 ×0.5 | `{"per_slot_level": {"dice_add": "1d6"}}` | 지혜 내성: 실패 3d6 정신, 성공 절반. 실패 시 반응으로 도망치기는 1차 생략. | 구현 완료 |
| 주술 (`hex`)<br>Hex | 환혹 | 워락 | 보너스 행동 | 12칸 | — | 긴 휴식까지 · 집중 | apply: apply_condition id=hexed | — | 명중마다 +1d6 사령, 대상이 쓰러지면 자동으로 옮김(사냥꾼의 표식과 같은 방식). 능력 판정 불리 생략. 1시간 → 긴 휴식까지. | 구현 완료 |
| 서리 갑주 (`rime_mantle`)<br>Rime Mantle | 방호 | 워락 | 행동 | 자신 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/rime_mantle.gd` | `{"per_slot_level": {"en": "Temporary hit points and retaliation damage increase by 5 for each spell slot level above 1.", "script": true}}` | BG3 수치: 임시 HP 5 × 슬롯, 임시 HP가 남은 동안 근접 공격자에게 5 × 슬롯 냉기 | 구현 완료 |
| 그늘의 손아귀 (`umbral_grasp`)<br>Umbral Grasp | 소환 | 워락 | 행동 | 자신 | 둘레 2칸 | 즉시 | 근력 내성 / 실패: 피해 2d6 사령; apply_condition id=reactionless, turns=1 / 성공: 피해 2d6 사령 ×0.5 | `{"per_slot_level": {"dice_add": "1d6"}}` | BG3 수치: 자신 주변 2칸(3m) 근력 내성 2d6 사령, 실패면 1턴 반응 불가 | 구현 완료 |
| 결투 강요 (`binding_challenge`)<br>Binding Challenge | 환혹 | 팔라딘 | 보너스 행동 | 6칸 | — | 3턴 · 집중 | 지혜 내성 / 실패: apply_condition id=challenged_duel | — | BG3 수치: 지혜 내성 실패 → 집중 3턴 동안 시전자 아닌 생물을 노린 공격 불리 | 구현 완료 |
| 가시 세례 (`thorn_volley`)<br>Thorn Volley | 소환 | 레인저 | 행동 | 12칸 | — | 즉시 | 민첩 내성 / 스크립트 `scripts/rules/effects/thorn_volley.gd` | `{"per_slot_level": {"dice_add": "1d10"}}` | BG3 수치: 원거리 무기 공격 + 대상 칸 반경 1칸 민첩 내성 1d10 관통(빗나가도 터짐) | 구현 완료 |
| 천둥 일격 (`thunderclap_strike`)<br>Thunderclap Strike | 방출 | 팔라딘 | attack | 접촉 | — | 1턴 | apply: apply_condition id=thunderclap_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | BG3 수치: 근접 무기 공격 + 2d6 천둥, 근력 내성 실패면 2칸 밀림·넘어짐 | 구현 완료 |
| 번개 사슬 (`arc_tether`)<br>Arc Tether | 방출 | 소서러, 워락, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | 명중 굴림 / 스크립트 `scripts/rules/effects/arc_tether.gd` | `{"per_slot_level": {"dice_add": "1d12"}}` | BG3 수치: 원거리 주문 공격 1d12 번개, 맞으면 집중 10턴 — 다시 쓰기(행동, 슬롯 없음) 1d12 | 구현 완료 |
| 분노 일격 (`wrath_strike`)<br>Wrath Strike | 방출 | 팔라딘 | attack | 접촉 | — | 10턴 · 집중 | apply: apply_condition id=wrath_strike_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | BG3 수치: 근접 무기 공격 + 1d6 정신, 지혜 내성 실패면 공포 2턴(집중) | 구현 완료 |
