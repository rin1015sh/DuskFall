# 소마법

33개. 「사용되지 않음」은 데이터에는 있지만 `game_status`가 included가 아니라 게임에서 고르거나 쓸 수 없는 주문이다(`scripts/rules/spellcasting.gd:452`).

| 주문 | 학파 | 배우는 곳 | 시전 | 사거리 | 범위 | 지속 | 효과 | 높은 슬롯 | 게임 메모 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| 산성 거품 (`acid_splash`)<br>Acid Splash | 방출 | 위저드, 소서러, `elf_high`, `half_elf_high` | 행동 | 12칸 | 원 1칸 | 즉시 | 민첩 내성 / 실패: 피해 1d6 산성 | `{"cantrip_scaling": {"5": "2d6", "10": "3d6"}}` | — | 구현 완료 |
| 냉기의 손길 (`chill_touch`)<br>Chill Touch | 사령 | 위저드, 소서러, 워락, `elf_high`, `half_elf_high` | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 1d8 사령; apply_condition id=bone_chilled, turns=1 | `{"cantrip_scaling": {"5": "2d8", "10": "3d8"}}` | BG3: 맞은 대상은 1턴 동안 회복 불가(뼈 시림), 언데드면 공격 불리. | 구현 완료 |
| 춤추는 빛 (`dancing_lights`)<br>Dancing Lights | 환영 | 위저드, 바드, 소서러, `drow`, `elf_high`, `half_elf_drow`, `half_elf_high` | 행동 | 12칸 | — | 10턴 · 집중 | apply: light count=4, dim_tiles=2 | — | 광원 4개, 각각 반경 2칸 어스름(4단계 빛) | 구현 완료 |
| 드루이드 기예 (`druidcraft`)<br>Druidcraft | 변환 | 드루이드, `elf_wood` | 행동 | 6칸 | 정사각 1칸 | 즉시 | 스크립트 `scripts/rules/effects/cosmetic.gd` | — | 연출 전용, 규칙 효과 없음 | 사용되지 않음 |
| 원소술 (`elementalism`)<br>Elementalism | 변환 | 위저드, 소서러 | 행동 | 6칸 | 정사각 1칸 | 즉시 | 스크립트 `scripts/rules/effects/elementalism.gd` | — | 횃불·촛불 켜기·끄기, 1칸 젖음, 1칸 먼지(가벼운 가림) 등 환경 조작용 [자체] | 사용되지 않음 |
| 화염살 (`fire_bolt`)<br>Fire Bolt | 방출 | 위저드, 소서러, `tiefling_infernal`, `elf_high`, `half_elf_high` | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 1d10 화염 | `{"cantrip_scaling": {"5": "2d10", "10": "3d10"}}` | — | 구현 완료 |
| 인도 (`guidance`)<br>Guidance | 점술 | 클레릭, 드루이드 | 행동 | 접촉 | — | 10턴 · 집중 | apply: modify stat=ability_check, add=1d4 | — | BG3: 모든 능력 판정 +1d4, 집중 10턴 | 구현 완료 |
| 빛 (`light`)<br>Light | 방출 | 클레릭, 위저드, 바드, 소서러, `elf_high`, `half_elf_high` | 행동 | 접촉 | — | 긴 휴식까지 | apply: light bright_tiles=4, dim_tiles=4 | — | 광원: 반경 4칸 밝음 + 4칸 어스름 | 구현 완료 |
| 마법사의 손 (`mage_hand`)<br>Mage Hand | 소환 | 위저드, 바드, 소서러, 워락, `astran`, `elf_high`, `half_elf_high`, `tiefling_arcane` | 행동 | 12칸 | — | 10턴 | 스크립트 `scripts/rules/effects/summon.gd` | — | 소환체(손): 물체 집기·레버·문 조작·가벼운 물체 던지기, 공격 불가 | 구현 완료 |
| 수선 (`mending`)<br>Mending | 변환 | 클레릭, 위저드, 바드, 소서러, 드루이드, `gnome_rock` | explore · 탐험 전용 | 접촉 | — | 즉시 | 스크립트 `scripts/rules/effects/repair.gd` | — | 부서진 장치·다리 같은 퍼즐 오브젝트 수리 | 사용되지 않음 |
| 전언 (`message`)<br>Message | 변환 | 위저드, 바드, 소서러, 드루이드 | 행동 | 12칸 | — | 1턴 | — | — | 1차 제외(파티 대화 기능 불필요) | 사용되지 않음 |
| 하급 환영 (`minor_illusion`)<br>Minor Illusion | 환영 | 위저드, 바드, 소서러, 워락, `gnome_forest`, `elf_high`, `half_elf_high` | 행동 | 12칸 | 정사각 1칸 | 10턴 | 스크립트 `scripts/rules/effects/lure.gd` | — | 미끼: 적의 시야 원뿔을 그 칸으로 끌어당김(5단계 감지 연동) | 구현 완료 |
| 독 분사 (`poison_spray`)<br>Poison Spray | 사령 | 위저드, 소서러, 워락, 드루이드, `elf_high`, `half_elf_high` | 행동 | 2칸 | — | 즉시 | 건강 내성 / 실패: 피해 1d12 독 | `{"cantrip_scaling": {"5": "2d12", "10": "3d12"}}` | BG3: 건강 내성, 실패하면 1d12 독(성공하면 피해 없음). 2칸(3m). | 구현 완료 |
| 요술 (`prestidigitation`)<br>Prestidigitation | 변환 | 위저드, 바드, 소서러, 워락, `elf_high`, `gnome_rock` | 행동 | 2칸 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/light_toggle.gd` | — | 연출 전용 + 촛불·횃불 켜기·끄기 | 사용되지 않음 |
| 서리 광선 (`ray_of_frost`)<br>Ray of Frost | 방출 | 위저드, 소서러, `elf_high`, `half_elf_high` | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 1d8 냉기; modify stat=speed_tiles, add=-2, until=start_of_caster_next_turn; apply_condition id=chilled | `{"cantrip_scaling": {"5": "2d8", "10": "3d8"}}` | — | 구현 완료 |
| 저항 (`resistance`)<br>Resistance | 방호 | 클레릭, 드루이드 | 행동 | 접촉 | — | 10턴 · 집중 | apply: modify stat=saving_throw, add=1d4 | — | BG3: 모든 내성 굴림 +1d4, 집중 10턴 | 구현 완료 |
| 신성한 불길 (`sacred_flame`)<br>Sacred Flame | 방출 | 클레릭 | 행동 | 12칸 | — | 즉시 | 민첩 내성 / 실패: 피해 1d8 광휘 | `{"cantrip_scaling": {"5": "2d8", "10": "3d8"}}` | — | 구현 완료 |
| 전격의 손아귀 (`shocking_grasp`)<br>Shocking Grasp | 방출 | 위저드, 소서러, `elf_high`, `half_elf_high` | 행동 | 접촉 | — | 즉시 | 명중 굴림 / 명중: 피해 1d8 번개; apply_condition id=reactionless, turns=1 | `{"cantrip_scaling": {"5": "2d8", "10": "3d8"}}` | BG3: 맞은 대상은 1턴 반응 불가 | 구현 완료 |
| 빈사 안정 (`spare_the_dying`)<br>Spare the Dying | 사령 | 클레릭, 드루이드 | 행동 | 3칸 | — | 즉시 | 스크립트 `scripts/rules/effects/revive_at_range.gd` | — | 3칸 밖에서 쓰는 돕기: 쓰러진 아군을 HP 1로 일으킴(7단계) | 사용되지 않음 |
| 기적술 (`thaumaturgy`)<br>Thaumaturgy | 변환 | 클레릭, `tiefling`, `tiefling_warlord` | 행동 | 6칸 | — | 10턴 | apply: advantage roll=ability_check, side=self, value=advantage, context=dialogue / 스크립트 `scripts/rules/effects/cosmetic_plus.gd` | — | 대화에서 위협 판정 유리(BG3식, 확신 낮음) | 구현 완료 |
| 진실의 일격 (`true_strike`)<br>True Strike | 점술 | 위저드, 바드, 소서러, 워락, `elf_high`, `half_elf_high` | 행동 | 12칸 | — | 2턴 · 집중 | 스크립트 `scripts/rules/effects/true_strike.gd` | — | BG3: 대상 하나에게 하는 다음 공격 굴림 1회 유리, 집중 2턴 | 구현 완료 |
| 신랄한 조롱 (`vicious_mockery`)<br>Vicious Mockery | 환혹 | 바드 | 행동 | 12칸 | — | 즉시 | 지혜 내성 / 실패: 피해 1d4 정신; apply_condition id=mocked, turns=1 | `{"cantrip_scaling": {"5": "2d4", "10": "3d4"}}` | 지혜 내성 실패: 1d4 정신 + 1턴 동안 다음 공격 하나 불리(BG3). | 구현 완료 |
| 별빛 반짝임 (`starry_wisp`)<br>Starry Wisp | 방출 | 바드, 드루이드 | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 1d8 광휘 | `{"cantrip_scaling": {"5": "2d8", "10": "3d8"}}` | 원거리 주문 공격 1d8 광휘. 빛·투명 불가는 1차 생략. | 사용되지 않음 |
| 섬뜩한 파동 (`eldritch_blast`)<br>Eldritch Blast | 방출 | 워락 | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 1d10 역장 / 스크립트 `scripts/rules/effects/eldritch_blast.gd` | — | 광선 1개(5레벨 2개, 한 대상). 고통의 화살(+매력)·밀어내는 화살(2칸) 영창. | 구현 완료 |
| 불꽃 생성 (`produce_flame`)<br>Produce Flame | 소환 | 드루이드, `tiefling_infernal` | 행동 | 12칸 | — | 즉시 | 명중 굴림 / 명중: 피해 1d8 화염 | `{"cantrip_scaling": {"5": "2d8", "10": "3d8"}}` | 원문: 보너스 행동으로 손에 불꽃(빛), 마법 행동으로 던지기. 게임: 던지기만(원거리 주문 공격 1d8 화염). 손의 빛은 1차 생략. | 구현 완료 |
| 칼날 장막 (`parry_veil`)<br>Parry Veil | 방호 | 바드, 클레릭, 소서러, 워락, 위저드 | 행동 | 자신 | — | 2턴 | apply: modify stat=damage_resistance | — | BG3 수치: 2턴 동안 타격·관통·참격 피해 저항 | 구현 완료 |
| 호감의 미소 (`winning_smile`)<br>Winning Smile | 환혹 | 바드, 소서러, 워락, 위저드 | 행동 | 자신 | — | 10턴 · 집중 | apply: advantage roll=ability_check, side=self, value=advantage | — | BG3 수치: 집중 10턴 매력 판정 유리(대상 지정은 생략 — 모든 매력 판정) | 구현 완료 |
| 마법 곤봉 (`shillelagh`)<br>Shillelagh | 변환 | 드루이드 | 보너스 행동 | 자신 | — | 10턴 | 스크립트 `scripts/rules/effects/shillelagh.gd` | — | BG3 수치: 쥔 곤봉·육척봉 10턴 — 1d8, 시전 능력으로 명중·피해, 마법 무기 | 구현 완료 |
| 가시덩굴 채찍 (`bramble_lash`)<br>Bramble Lash | 변환 | 드루이드 | 행동 | 6칸 | — | 즉시 | 스크립트 `scripts/rules/effects/bramble_lash.gd` | `{"cantrip_scaling": {"5": "2d6", "10": "3d6"}}` | BG3 수치: 6칸 근접 주문 공격 1d6 관통, 맞으면 2칸 끌어옴 | 구현 완료 |
| 조종 (`death_knell`)<br>Death Knell | 사령 | 클레릭, 워락, 위저드 | 행동 | 12칸 | — | 즉시 | 지혜 내성 / 스크립트 `scripts/rules/effects/death_knell.gd` | — | BG3 수치: 지혜 내성 실패 1d12 사령(HP 가득이면 1d8), 5·10레벨 강화 | 구현 완료 |
| 우레 칼날 (`thunder_edge`)<br>Thunder Edge | 방출 | 소서러, 워락, 위저드 | 행동 | 접촉 | — | 1턴 | 스크립트 `scripts/rules/effects/thunder_edge.gd` | — | BG3 수치: 근접 무기 공격, 맞으면 울림 — 대상이 움직이면 1d8 천둥(5레벨 명중 +1d8·이동 2d8, 10레벨 2d8·3d8) | 구현 완료 |
| 잉걸 칼날 (`ember_edge`)<br>Ember Edge | 방출 | 소서러, 워락, 위저드 | 행동 | 접촉 | — | 즉시 | 스크립트 `scripts/rules/effects/ember_edge.gd` | — | BG3 수치: 근접 무기 공격, 맞으면 2칸 안 다른 적에게 수정치 화염(5레벨 대상 +1d8·불꽃 1d8 + 수정치, 10레벨 2d8) | 구현 완료 |
| 번개 올가미 (`storm_tether`)<br>Storm Tether | 방출 | 소서러, 워락, 위저드 | 행동 | 3칸 | — | 즉시 | 근력 내성 / 스크립트 `scripts/rules/effects/storm_tether.gd` | — | BG3 수치: 3칸 근력 내성 실패 → 3칸 끌어옴, 옆이면 1d8 번개(5·10레벨 강화) | 구현 완료 |
