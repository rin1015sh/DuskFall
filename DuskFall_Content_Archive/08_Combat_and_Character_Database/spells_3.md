# 3레벨 주문

46개. 「사용되지 않음」은 데이터에는 있지만 `game_status`가 included가 아니라 게임에서 고르거나 쓸 수 없는 주문이다(`scripts/rules/spellcasting.gd:452`).

| 주문 | 학파 | 배우는 곳 | 시전 | 사거리 | 범위 | 지속 | 효과 | 높은 슬롯 | 게임 메모 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| 망자 조종 (`animate_dead`)<br>Animate Dead | 사령 | 클레릭, 위저드 | 행동 | 2칸 | — | 즉시 | 스크립트 `scripts/rules/effects/summon.gd` | `{"per_slot_level": {"en": "You animate or reassert control over two additional Undead creatures for each spell slot level above 3. Each of the creatures must come from a different corpse ", "script": true}}` | 소환체(언데드), 긴 휴식까지 유지 | 구현 완료 |
| 희망의 등불 (`beacon_of_hope`)<br>Beacon of Hope | 방호 | 클레릭 | 행동 | 자신 | — | 10턴 · 집중 | 스크립트 `scripts/rules/effects/beacon.gd` | — | — | 구현 완료 |
| 저주 부여 (`bestow_curse`)<br>Bestow Curse | 사령 | 클레릭, 위저드, 바드 | 행동 | 접촉 | — | 10턴 · 집중 | 지혜 내성 / 실패: 피해 1d8 사령 / 스크립트 `scripts/rules/effects/curse_choice.gd` | `{"per_slot_level": {"en": "If you cast this spell using a level 4 spell slot, you can maintain Concentration on it for up to 10 minutes. If you use a level 5+ spell slot, the spell doesn'", "script": true}}` | 저주 옵션 선택 UI | 구현 완료 |
| 점멸 (`blink`)<br>Blink | 변환 | 위저드, 소서러 | 행동 | 자신 | — | 10턴 | 스크립트 `scripts/rules/effects/blink.gd` | — | 턴 종료마다 숨은 굴림으로 사라짐 | 구현 완료 |
| 천리안 (`clairvoyance`)<br>Clairvoyance | 점술 | 클레릭, 위저드, 바드, 소서러 | explore · 탐험 전용 | map | — | 100턴 · 집중 | — | — | 1차 제외 후보 | 사용되지 않음 |
| 주문 방해 (`counterspell`)<br>Counterspell | 방호 | 위저드, 소서러, 워락 | 반응 | 12칸 | — | 즉시 | 스크립트 `scripts/rules/effects/counterspell.gd` | — | BG3: 주문 레벨이 슬롯 이하면 자동으로 끊고, 높으면 시전 능력 판정 DC 10 + 주문 레벨. 반응 설정 대상. | 구현 완료 |
| 음식과 물 창조 (`create_food_and_water`)<br>Create Food and Water | 소환 | 클레릭 | 행동 | 6칸 | — | 즉시 | apply: resource id=camp_supplies, add=40 | — | 보급품 40 생성, 긴 휴식 1회분(7단계) | 사용되지 않음 |
| 햇빛 (`daylight`)<br>Daylight | 방출 | 클레릭, 레인저, 소서러, 드루이드 | 행동 | 12칸 | 원 12칸 | 긴 휴식까지 | apply: light bright_tiles=12, dim_tiles=12, dispels=magical_darkness | — | 광원: 반경 12칸 밝음 + 12칸 어스름, 마법 어둠 해제 | 구현 완료 |
| 마법 해제 (`dispel_magic`)<br>Dispel Magic | 방호 | 클레릭, 위저드, 레인저, 바드, 소서러, 워락, 드루이드 | 행동 | 12칸 | — | 즉시 | 스크립트 `scripts/rules/effects/dispel.gd` | `{"per_slot_level": {"en": "You automatically end a spell on the target if the spell's level is equal to or less than the level of the spell slot you use.", "script": true}}` | — | 사용되지 않음 |
| 공포 (`fear`)<br>Fear | 환영 | 위저드, 바드, 소서러, 워락 | 행동 | 자신 | 원뿔 6칸 | 10턴 · 집중 | 지혜 내성 / 실패: apply_condition id=frightened / 스크립트 `scripts/rules/effects/fear_drop.gd` | — | 공포 + 들고 있던 무기 떨어뜨림 | 구현 완료 |
| 화염구 (`fireball`)<br>Fireball | 방출 | 위저드, 소서러 | 행동 | 12칸 | 원 2칸 | 즉시 | 민첩 내성 / 실패: 피해 8d6 화염 / 성공: 피해 8d6 화염 ×0.5 | `{"per_slot_level": {"dice_add": "1d6"}}` | 가연성 물체 점화 | 구현 완료 |
| 비행 (`fly`)<br>Fly | 변환 | 위저드, 소서러, 워락 | 행동 | 접촉 | — | 10턴 · 집중 | 스크립트 `scripts/rules/effects/fly.gd` | `{"per_slot_level": {"extra_targets": 1}}` | BG3: 10턴, 비행 — 높이·지형 무시 이동(그림자로 높이 표시). | 구현 완료 |
| 기체 형태 (`gaseous_form`)<br>Gaseous Form | 변환 | 위저드, 소서러, 워락 | 행동 | 접촉 | — | 긴 휴식까지 · 집중 | 건강 내성 | `{"per_slot_level": {"extra_targets": 1}}` | 1차 제외 후보 | 사용되지 않음 |
| 결계 문양 (`glyph_of_warding`)<br>Glyph of Warding | 방호 | 클레릭, 위저드, 바드 | 행동 | 6칸 | 원 2칸 | {"type": "permanent"} | 민첩 내성 / 스크립트 `scripts/rules/effects/place_trap.gd` | `{"per_slot_level": {"dice_add": "1d8"}}` | 플레이어가 설치하는 함정(5단계 함정 시스템 재사용) | 구현 완료 |
| 가속 (`haste`)<br>Haste | 변환 | 위저드, 소서러 | 행동 | 6칸 | — | 10턴 · 집중 | 민첩 내성 / 스크립트 `scripts/rules/effects/haste.gd` | — | 종료 시 1턴 무력화 | 구현 완료 |
| 최면 문양 (`hypnotic_pattern`)<br>Hypnotic Pattern | 환영 | 위저드, 바드, 소서러, 워락 | 행동 | 12칸 | 원 6칸 | 2턴 · 집중 | 지혜 내성 / 실패: apply_condition id=charmed; apply_condition id=incapacitated / 스크립트 `scripts/rules/effects/hypnotic.gd` | — | 밀치기·피해로 깨움 | 구현 완료 |
| 번개 줄기 (`lightning_bolt`)<br>Lightning Bolt | 방출 | 위저드, 소서러 | 행동 | 자신 | 선 20칸 | 즉시 | 민첩 내성 / 실패: 피해 8d6 번개 / 성공: 피해 8d6 번개 ×0.5 | `{"per_slot_level": {"dice_add": "1d6"}}` | 물 표면 전기화(4단계) | 구현 완료 |
| 마법진 (`magic_circle`)<br>Magic Circle | 방호 | 클레릭, 위저드, 워락 | explore · 탐험 전용 | 2칸 | — | 긴 휴식까지 | 매력 내성 | `{"per_slot_level": {"en": "The duration increases by 1 hour for each spell slot level above 3."}}` | 1차 제외 후보 | 사용되지 않음 |
| 상급 환영 (`major_image`)<br>Major Image | 환영 | 위저드, 바드, 소서러, 워락 | 행동 | 12칸 | 정사각 4칸 | 100턴 · 집중 | 스크립트 `scripts/rules/effects/lure.gd` | `{"per_slot_level": {"en": "The spell lasts until dispelled, without requiring Concentration, if cast with a level 4+ spell slot.", "script": true}}` | 미끼·시야 차단 환영 | 사용되지 않음 |
| 다중 치유의 단어 (`mass_healing_word`)<br>Mass Healing Word | 방호 | 클레릭, 바드 | 보너스 행동 | 자신 | 둘레 12칸 | 즉시 | apply: heal dice=1d4, add=spell_mod | `{"per_slot_level": {"dice_add": "1d4"}}` | — | 구현 완료 |
| 바위 융합 (`meld_into_stone`)<br>Meld into Stone | 변환 | 클레릭, 레인저, 드루이드 | 행동 · 의식 | 접촉 | — | 긴 휴식까지 | apply: 피해 6d6 역장; apply_condition id=prone | — | 1차 제외 | 사용되지 않음 |
| 탐지 방지 (`nondetection`)<br>Nondetection | 방호 | 위저드, 레인저, 바드 | 행동 | 접촉 | — | 긴 휴식까지 | — | — | 1차 제외 | 사용되지 않음 |
| 환영 군마 (`phantom_steed`)<br>Phantom Steed | 환영 | 위저드 | explore · 의식 · 탐험 전용 | 6칸 | — | 긴 휴식까지 | — | — | 1차 제외 | 사용되지 않음 |
| 에너지 보호 (`protection_from_energy`)<br>Protection from Energy | 방호 | 클레릭, 위저드, 레인저, 소서러, 드루이드 | 행동 | 접촉 | — | 긴 휴식까지 · 집중 | apply: modify stat=resistance, damage_type=chosen | — | — | 구현 완료 |
| 저주 해제 (`remove_curse`)<br>Remove Curse | 방호 | 클레릭, 위저드, 워락 | 행동 | 접촉 | — | 즉시 | 스크립트 `scripts/rules/effects/cleanse.gd` | — | — | 구현 완료 |
| 생환 (`revivify`)<br>Revivify | 사령 | 클레릭, 레인저, 드루이드 | 행동 | 6칸 | — | 즉시 | 스크립트 `scripts/rules/effects/revive.gd` | — | 죽은 지 10턴 안, 7단계 사망·부활 규칙 | 구현 완료 |
| 전송 (`sending`)<br>Sending | 점술 | 클레릭, 위저드, 바드 | 행동 | unlimited | — | 즉시 | — | — | 1차 제외 | 사용되지 않음 |
| 진눈깨비 폭풍 (`sleet_storm`)<br>Sleet Storm | 소환 | 위저드, 소서러, 드루이드 | 행동 | 12칸 | 원기둥 6칸 | 10턴 · 집중 | 민첩 내성 / 실패: apply_condition id=prone / apply: create_surface id=ice; create_cloud id=sleet | — | 얼음 표면 + 화염 소멸 + 가벼운 가림(4단계) | 구현 완료 |
| 둔화 (`slow`)<br>Slow | 변환 | 위저드, 바드, 소서러 | 행동 | 12칸 | — | 10턴 · 집중 | 지혜 내성 / 스크립트 `scripts/rules/effects/slow.gd` | — | BG3: 범위 없이 12칸 안 최대 6체를 고른다. | 구현 완료 |
| 망자와 대화 (`speak_with_dead`)<br>Speak with Dead | 사령 | 클레릭, 위저드, 바드 | 행동 · 의식 | 6칸 | — | 긴 휴식까지 | apply: dialogue_unlock tag=corpse | — | 시체와 대화 분기 | 구현 완료 |
| 영혼 수호자 (`spirit_guardians`)<br>Spirit Guardians | 소환 | 클레릭 | 행동 | 자신 | 둘레 2칸 | 10턴 · 집중 | 지혜 내성 / 실패: 피해 3d8 광휘 / 성공: 피해 3d8 광휘 ×0.5 / 스크립트 `scripts/rules/effects/aura_emanation.gd` | `{"per_slot_level": {"dice_add": "1d8"}}` | 시전자를 따라 움직이는 발산 | 구현 완료 |
| 악취 구름 (`stinking_cloud`)<br>Stinking Cloud | 소환 | 위저드, 바드, 소서러 | 행동 | 12칸 | 원 4칸 | 10턴 · 집중 | 건강 내성 / 실패: apply_condition id=poisoned / apply: create_cloud id=stinking_cloud | — | 악취 구름(구름 층, 심하게 가려짐) | 구현 완료 |
| 작은 오두막 (`tiny_hut`)<br>Tiny Hut | 방출 | 위저드, 바드 | explore · 의식 · 탐험 전용 | 자신 | 둘레 2칸 | 긴 휴식까지 | 스크립트 `scripts/rules/effects/camp_anywhere.gd` | — | 캠프 불가 구역에서도 긴 휴식 가능(7단계) | 사용되지 않음 |
| 방언 (`tongues`)<br>Tongues | 점술 | 클레릭, 위저드, 바드, 소서러, 워락 | 행동 | 접촉 | — | 긴 휴식까지 | apply: dialogue_unlock tag=any_creature | — | 언어 삭제에 따라 이종족 대화 분기 해금 | 사용되지 않음 |
| 흡혈의 손길 (`vampiric_touch`)<br>Vampiric Touch | 사령 | 위저드, 소서러, 워락 | 행동 | 자신 | — | 10턴 · 집중 | 명중 굴림 / 명중: 피해 3d6 사령 / 스크립트 `scripts/rules/effects/drain.gd` | `{"per_slot_level": {"dice_add": "1d6"}}` | — | 구현 완료 |
| 수중 호흡 (`water_breathing`)<br>Water Breathing | 변환 | 위저드, 레인저, 소서러, 드루이드 | 행동 · 의식 | 6칸 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/water_breathing.gd` | — | 깊은 물 지형 페널티 제거 | 사용되지 않음 |
| 수면 보행 (`water_walk`)<br>Water Walk | 변환 | 클레릭, 레인저, 소서러, 드루이드 | 행동 · 의식 | 6칸 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/water_walk.gd` | — | 물·깊은 물 위를 걸음 | 사용되지 않음 |
| 섬광 일격 (`glare_strike`)<br>Glare Strike | 방출 | 팔라딘 | attack | 접촉 | — | 10턴 | apply: apply_condition id=glare_strike_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | BG3 수치: 근접 무기 공격 + 3d8 광휘, 건강 내성 실패면 실명 10턴(턴 끝 내성) | 구현 완료 |
| 낙뢰 소환 (`call_lightning`)<br>Call Lightning | 소환 | 드루이드 | 행동 | 12칸 | 원 1칸 | 10턴 · 집중 | 민첩 내성 / 실패: 피해 3d10 번개 / 성공: 피해 3d10 번개 ×0.5 / 스크립트 `scripts/rules/effects/call_lightning.gd` | `{"per_slot_level": {"dice_add": "1d10"}}` | BG3 수치: 반경 1칸 민첩 내성 3d10 번개, 집중 10턴 동안 다시 쓰기(행동, 슬롯 없음) | 구현 완료 |
| 강철 세례 (`steel_barrage`)<br>Steel Barrage | 소환 | 레인저 | 행동 | 자신 | 원뿔 6칸 | 즉시 | 민첩 내성 / 스크립트 `scripts/rules/effects/steel_barrage.gd` | — | BG3 수치: 원뿔 6칸 민첩 내성 — 주무기 주사위 + 2d8(무기 피해 유형), 성공 절반 | 구현 완료 |
| 열성의 망토 (`zealots_mantle`)<br>Zealot's Mantle | 방출 | 팔라딘 | 행동 | 자신 | 둘레 6칸 | 10턴 · 집중 | apply: apply_condition id=zealous | — | BG3 수치: 자신 주변 6칸 아군(시전 때) 집중 10턴 무기 명중마다 +1d4 광휘 | 구현 완료 |
| 원소 무기화 (`elemental_edge`)<br>Elemental Edge | 변환 | 팔라딘 | 행동 | 12칸 | — | 10턴 · 집중 | 스크립트 `scripts/rules/effects/elemental_edge.gd` | `{"per_slot_level": {"en": "With a 5th or 6th level slot the extra damage is 2d4.", "script": true}}` | BG3 수치: 아군 무기 집중 10턴 명중 +1, 명중마다 1d4 원소(고르기, 5·6레벨 2d4) | 구현 완료 |
| 죽은 듯한 잠 (`deathly_repose`)<br>Deathly Repose | 사령 | 바드, 클레릭, 드루이드, 위저드 | 행동 | 접촉 | — | 10턴 | apply: apply_condition id=feigning_death | — | BG3 수치: 아군 10턴 정신 외 모든 피해 저항, 중독 면역 | 구현 완료 |
| 허공의 굶주림 (`void_hunger`)<br>Void Hunger | 소환 | 워락 | 행동 | 12칸 | 원 4칸 | 10턴 · 집중 | 민첩 내성 / 실패: 피해 2d6 산성 / apply: create_cloud id=magical_darkness; 피해 2d6 냉기 / 스크립트 `scripts/rules/effects/aura_emanation.gd` | — | BG3 수치: 반경 4칸 어둠(집중 10턴) — 적이 들어오거나 턴을 끝내면 2d6 냉기, 민첩 내성 실패면 2d6 산 | 구현 완료 |
| 폭풍 화살 (`storm_arrow`)<br>Storm Arrow | 변환 | 레인저 | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 스크립트 `scripts/rules/effects/storm_arrow.gd` | `{"per_slot_level": {"en": "Both the arrow and the burst deal 1d8 more for each slot level above 3.", "script": true}}` | BG3 수치: 원거리 주문 공격 4d8 번개(빗나가면 절반) + 반경 2칸 민첩 내성 2d8, 슬롯마다 둘 다 +1d8 | 구현 완료 |
| 식물 성장 (`plant_growth`)<br>Plant Growth | 변환 | 바드, 드루이드, 레인저 | 행동 | 12칸 | 원 4칸 | 10턴 | apply: create_surface id=overgrowth | — | BG3 수치: 반경 4칸 무성한 풀 10턴 — 1칸에 이동 4(속도 1/4) | 구현 완료 |
