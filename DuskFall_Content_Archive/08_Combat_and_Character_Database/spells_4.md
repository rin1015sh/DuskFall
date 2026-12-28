# 4레벨 주문

37개. 「사용되지 않음」은 데이터에는 있지만 `game_status`가 included가 아니라 게임에서 고르거나 쓸 수 없는 주문이다(`scripts/rules/spellcasting.gd:452`).

| 주문 | 학파 | 배우는 곳 | 시전 | 사거리 | 범위 | 지속 | 효과 | 높은 슬롯 | 게임 메모 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| 생명의 오라 (`aura_of_life`)<br>Aura of Life | 방호 | 클레릭, 팔라딘 | 행동 | 자신 | 둘레 6칸 | 100턴 · 집중 | apply: modify stat=resistance, damage_type=necrotic | — | 시전할 때 6칸 안 아군(자신 포함)에게 사령 저항. 따라다니는 오라·최대 HP 감소 방지·0 HP 아군 1 회복은 생략 | 사용되지 않음 |
| 추방 (`banishment`)<br>Banishment | 방호 | 클레릭, 팔라딘, 소서러, 워락, 위저드 | 행동 | 12칸 | — | 2턴 · 집중 | 매력 내성 / 실패: apply_condition id=banished | `{"per_slot_level": {"extra_targets": 1}}` | 실패 시 추방(무력화·다른 차원 — 공격·범위에 안 잡힘) 10턴. 이계 생물이 돌아오지 않는 규칙은 생략 | 구현 완료 |
| 검은 촉수 (`black_tentacles`)<br>Black Tentacles | 소환 | 위저드 | 행동 | 12칸 | 원 4칸 | 10턴 · 집중 | 근력 내성 / 실패: 피해 3d6 타격; apply_condition id=restrained, escape=True / apply: create_surface id=vines | — | 4×4칸, 근력 내성 실패 3d6 타격 + 속박(행동으로 판정해 풀기). 땅은 덩굴 표면(어려운 지형). 들어오는 생물 재굴림은 표면 규칙으로 | 구현 완료 |
| 역병 (`blight`)<br>Blight | 사령 | 드루이드, 소서러, 워락, 위저드 | 행동 | 6칸 | — | 즉시 | 건강 내성 / 실패: 피해 8d8 사령 / 성공: 피해 8d8 사령 ×0.5 | `{"per_slot_level": {"dice_add": "1d8"}}` | 식물 자동 실패는 생략 | 구현 완료 |
| 괴물 매혹 (`charm_monster`)<br>Charm Monster | 환혹 | 바드, 드루이드, 소서러, 워락, 위저드 | 행동 | 6칸 | — | 긴 휴식까지 | 지혜 내성 / 실패: apply_condition id=charmed / 스크립트 `scripts/rules/effects/charm.gd` | `{"per_slot_level": {"extra_targets": 1}}` | 인간형 매혹과 같은 처리, 모든 생물 | 사용되지 않음 |
| 죽음 방비 (`death_ward`)<br>Death Ward | 방호 | 클레릭, 팔라딘 | 행동 | 접촉 | — | 긴 휴식까지 | apply: apply_condition id=death_warded | — | 처음 0 HP가 될 때 1 HP로 남고 끝난다(긴 휴식까지) | 구현 완료 |
| 차원문 (`dimension_door`)<br>Dimension Door | 소환 | 바드, 소서러, 워락, 위저드 | 행동 | 12칸 | — | 즉시 | apply: teleport tiles=100, no_los=True | — | 100칸 안 빈 칸으로 순간 이동(보이지 않아도 됨). 함께 가는 생물·막힌 칸 피해는 생략 | 구현 완료 |
| 화염 방패 (`fire_shield`)<br>Fire Shield | 방출 | 드루이드, 소서러, 위저드 | 행동 | 자신 | — | 100턴 | 스크립트 `scripts/rules/effects/fire_shield.gd` | — | 선택: 따뜻한 방패(냉기 저항, 근접 명중한 1칸 안 공격자 2d8 화염)·차가운 방패(화염 저항, 2d8 냉기). 빛은 생략 | 구현 완료 |
| 자유 이동 (`freedom_of_movement`)<br>Freedom of Movement | 방호 | 바드, 클레릭, 드루이드, 레인저 | 행동 | 접촉 | — | 긴 휴식까지 | apply: apply_condition id=free_movement | `{"per_slot_level": {"extra_targets": 1}}` | 마비·속박 면역(긴 휴식까지). 어려운 지형 무시·수영은 생략 | 구현 완료 |
| 상급 투명 (`greater_invisibility`)<br>Greater Invisibility | 환영 | 바드, 소서러, 위저드 | 행동 | 접촉 | — | 10턴 · 집중 | apply: apply_condition id=invisible | — | 공격·시전해도 풀리지 않는 투명 10턴 | 구현 완료 |
| 얼음 폭풍 (`ice_storm`)<br>Ice Storm | 방출 | 드루이드, 소서러, 위저드 | 행동 | 12칸 | 원기둥 4칸 | 즉시 | 민첩 내성 / 실패: 피해 2d8 타격; 피해 4d6 냉기; apply_condition id=chilled / 성공: 피해 2d8 타격 ×0.5; 피해 4d6 냉기 ×0.5 | `{"per_slot_level": {"dice_add": "1d8"}}` | 반지름 4칸. 우박의 어려운 지형은 칸 반응(냉기)으로 | 구현 완료 |
| 환영 살해자 (`phantasmal_killer`)<br>Phantasmal Killer | 환영 | 바드, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | 지혜 내성 / 실패: 피해 4d10 정신; apply_condition id=nightmare / 성공: 피해 4d10 정신 ×0.5 | `{"per_slot_level": {"dice_add": "1d10"}}` | 실패: 4d10 정신 + 악몽(공격·능력 판정 불리, 턴 시작마다 4d10 정신 — 원문은 턴 끝 내성 실패 시), 턴 끝 지혜 내성으로 끝 | 구현 완료 |
| 바위 피부 (`stoneskin`)<br>Stoneskin | 변환 | 드루이드, 레인저, 소서러, 위저드 | 행동 | 접촉 | — | 긴 휴식까지 · 집중 | apply: modify stat=damage_resistance | — | 타격·관통·참격 저항(집중, 긴 휴식까지). 100gp 다이아몬드 가루 소모 | 구현 완료 |
| 산성 구체 (`vitriolic_sphere`)<br>Vitriolic Sphere | 방출 | 소서러, 위저드 | 행동 | 12칸 | 원 4칸 | 즉시 | 민첩 내성 / 실패: 피해 10d4 산성; apply_condition id=acid_burn, turns=1 / 성공: 피해 10d4 산성 ×0.5 | `{"per_slot_level": {"dice_add": "2d4"}}` | 실패 시 다음 턴 시작에 5d4 산(원문은 다음 턴 끝) | 사용되지 않음 |
| 화염 벽 (`wall_of_fire`)<br>Wall of Fire | 방출 | 드루이드, 소서러, 위저드 | 행동 | 12칸 | 원기둥 2칸 | 10턴 · 집중 | 민첩 내성 / 실패: 피해 5d8 화염 / 성공: 피해 5d8 화염 ×0.5 / apply: create_surface id=fire | `{"per_slot_level": {"dice_add": "1d8"}}` | 고리형 벽(반지름 2칸)을 불 표면으로 — 들어가거나 턴을 끝내면 불 표면 피해(원문 5d8은 처음만). 직선 벽·한쪽만 뜨거움은 생략 | 구현 완료 |
| 숲 정령 소환 (`conjure_woodland_beings`)<br>Conjure Woodland Beings | 소환 | 드루이드, 레인저 | 행동 | 자신 | 둘레 2칸 | 100턴 · 집중 | 지혜 내성 / 실패: 피해 5d8 역장 / 성공: 피해 5d8 역장 ×0.5 / 스크립트 `scripts/rules/effects/aura_emanation.gd` | `{"per_slot_level": {"dice_add": "1d8"}}` | 따라다니는 2칸 발산: 적이 들어오거나 턴을 끝내면 지혜 내성 5d8 역장(턴당 1회). 보너스 행동 이탈은 생략 | 구현 완료 |
| 비전의 눈 (`arcane_eye`)<br>Arcane Eye | 점술 | 위저드 | 행동 | 6칸 | — | 긴 휴식까지 · 집중 | — | — | 정찰 장치가 필요해 1차 제외 | 사용되지 않음 |
| 강압 (`compulsion`)<br>Compulsion | 환혹 | 바드 | 행동 | 6칸 | — | 10턴 · 집중 | — | — | 강제 이동 장치가 필요해 1차 제외 | 사용되지 않음 |
| 혼란 (`confusion`)<br>Confusion | 환혹 | 바드, 드루이드, 소서러, 위저드 | 행동 | 12칸 | 원 4칸 | 3턴 · 집중 | 지혜 내성 / 실패: apply_condition id=confused | — | BG3 수치: 반경 4칸(6m) 적 지혜 내성 실패 → 집중 3턴, 턴마다 d20 10 이하면 턴을 잃고 아니면 아무나 공격. 다시 내성은 턴 끝(원작은 턴 시작) | 구현 완료 |
| 하급 정령 소환 (`conjure_minor_elementals`)<br>Conjure Minor Elementals | 소환 | 드루이드, 위저드 | 행동 | 12칸 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/summon.gd` | — | BG3 구조: 메핏 둘 또는 아제르 하나, 긴 휴식까지. 진흙 메핏 대신 용암 메핏 | 구현 완료 |
| 물 조종 (`control_water`)<br>Control Water | 변환 | 클레릭, 드루이드, 위저드 | 행동 | 12칸 | — | 100턴 · 집중 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 예언 (`divination`)<br>Divination | 점술 | 클레릭, 드루이드, 위저드 | 행동 · 의식 | 자신 | — | 즉시 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 야수 지배 (`dominate_beast`)<br>Dominate Beast | 환혹 | 드루이드, 레인저, 소서러 | 행동 | 12칸 | — | 10턴 · 집중 | 지혜 내성 / 스크립트 `scripts/rules/effects/dominate.gd` | — | BG3 수치: 야수 지혜 내성 실패 → 집중 10턴 내 편, 피해를 받을 때마다 다시 내성 | 구현 완료 |
| 제작 (`fabricate`)<br>Fabricate | 변환 | 위저드 | explore · 탐험 전용 | 12칸 | — | 즉시 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 충직한 사냥개 (`faithful_hound`)<br>Faithful Hound | 소환 | 위저드 | 행동 | 6칸 | — | 긴 휴식까지 | — | — | 경비 개체가 필요해 1차 제외 | 사용되지 않음 |
| 거대 곤충 (`giant_insect`)<br>Giant Insect | 소환 | 드루이드 | 행동 | 12칸 | — | 100턴 · 집중 | — | — | 소환 능력치 블록이 필요해 1차 제외 — 몬스터 단계에서 | 사용되지 않음 |
| 믿음의 수호자 (`guardian_of_faith`)<br>Guardian of Faith | 소환 | 클레릭 | 행동 | 6칸 | — | 10턴 | 민첩 내성 / 스크립트 `scripts/rules/effects/faith_guardian.gd` | — | BG3 수치: 6칸(9m) 안에 세움, 10턴, 둘레 2칸 적 민첩 내성 광휘 20(성공 절반), 합 60이면 사라짐 | 구현 완료 |
| 환각 지형 (`hallucinatory_terrain`)<br>Hallucinatory Terrain | 환영 | 바드, 드루이드, 워락, 위저드 | explore · 탐험 전용 | 12칸 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 생물 위치 파악 (`locate_creature`)<br>Locate Creature | 점술 | 바드, 클레릭, 드루이드, 팔라딘, 레인저, 위저드 | 행동 | 자신 | — | 긴 휴식까지 · 집중 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 변신 (`polymorph`)<br>Polymorph | 변환 | 바드, 드루이드, 소서러, 위저드 | 행동 | 12칸 | — | 5턴 · 집중 | 지혜 내성 / 스크립트 `scripts/rules/effects/polymorph.gd` | — | BG3 수치: 지혜 내성 실패 → 집중 5턴 해롭지 않은 짐승. 짐승 HP 0이면 원래 모습·원래 HP. 큰 생물(2×2 이상)은 생략 | 구현 완료 |
| 개인 성소 (`private_sanctum`)<br>Private Sanctum | 방호 | 위저드 | explore · 탐험 전용 | 12칸 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 탄력 구체 (`resilient_sphere`)<br>Resilient Sphere | 방호 | 위저드 | 행동 | 6칸 | — | 3턴 · 집중 | 민첩 내성 / 스크립트 `scripts/rules/effects/force_sphere.gd` | — | BG3 수치: 6칸(9m), 집중 3턴, 적은 민첩 내성. 안팎으로 아무것도 통하지 않는다. 구체 안에서 걷기는 생략 | 구현 완료 |
| 비밀 상자 (`secret_chest`)<br>Secret Chest | 소환 | 위저드 | 행동 | 접촉 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 돌 빚기 (`stone_shape`)<br>Stone Shape | 변환 | 클레릭, 드루이드, 위저드 | 행동 | 접촉 | — | 즉시 | — | — | 지형 편집 — 1차 제외 | 사용되지 않음 |
| 휘감는 덩굴 (`strangling_vine`)<br>Strangling Vine | 소환 | 드루이드 | 보너스 행동 | 6칸 | — | 10턴 · 집중 | 민첩 내성 / 스크립트 `scripts/rules/effects/strangling_vine.gd` | — | BG3 수치: 덩굴(집중 10턴) — 6칸 안 적 민첩 내성 실패면 4칸 끌어옴, 다시 쓰기 보너스 행동 | 구현 완료 |
| 정신 충격 일격 (`mind_jolt_strike`)<br>Mind-Jolt Strike | 환혹 | 팔라딘 | attack | 접촉 | — | 1턴 · 집중 | apply: apply_condition id=mind_jolt_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | BG3 수치: 근접 무기 공격 + 4d6 정신, 지혜 내성 실패면 1턴 공격·판정 불리·반응 불가 | 구현 완료 |
| 새 모습 (`bird_form`)<br>Bird Form | 변환 | — | 행동 | 자신 | — | 5턴 · 집중 | 스크립트 `scripts/rules/effects/bird_form.gd` | — | 변환술 10레벨 기능이 슬롯 없이 쓴다(BG3): 어치로 변신, 집중 5턴, 비행. 주문 목록에는 없다. | 구현 완료 |
