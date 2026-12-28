# 5레벨 주문

40개. 「사용되지 않음」은 데이터에는 있지만 `game_status`가 included가 아니라 게임에서 고르거나 쓸 수 없는 주문이다(`scripts/rules/spellcasting.gd:452`).

| 주문 | 학파 | 배우는 곳 | 시전 | 사거리 | 범위 | 지속 | 효과 | 높은 슬롯 | 게임 메모 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| 죽음 구름 (`cloudkill`)<br>Cloudkill | 소환 | 소서러, 위저드 | 행동 | 12칸 | 원 4칸 | 10턴 · 집중 | 건강 내성 / 실패: 피해 5d8 독 / 성공: 피해 5d8 독 ×0.5 / apply: create_cloud id=fog / 스크립트 `scripts/rules/effects/aura_emanation.gd` | `{"per_slot_level": {"dice_add": "1d8"}}` | 반지름 4칸 독 안개(심하게 가려짐 — 안개 구름), 적이 들어오거나 턴을 끝내면 건강 내성 5d8 독. 구름이 떠밀려 가는 규칙은 생략 | 구현 완료 |
| 냉기 분사 (`cone_of_cold`)<br>Cone of Cold | 방출 | 드루이드, 소서러, 위저드 | 행동 | 자신 | 원뿔 6칸 | 즉시 | 건강 내성 / 실패: 피해 8d8 냉기; apply_condition id=chilled / 성공: 피해 8d8 냉기 ×0.5 | `{"per_slot_level": {"dice_add": "1d8"}}` | — | 구현 완료 |
| 감염 (`contagion`)<br>Contagion | 사령 | 클레릭, 드루이드 | 행동 | 접촉 | — | 즉시 | 스크립트 `scripts/rules/effects/contagion.gd` | — | BG3: 근접 주문 공격 → 전염 중독(공격·판정 불리), 턴 끝 건강 내성 3번 성공이면 낫고 3번 실패면 고른 질병(오물 열병·살 썩음·점액 파멸·발작·정신의 불·실명병 — 기본 실명병). 질병은 하급 회복으로 푼다. | 구현 완료 |
| 선악 해제 (`dispel_evil_and_good`)<br>Dispel Evil and Good | 방호 | 클레릭, 팔라딘 | 행동 | 자신 | — | 10턴 · 집중 | apply: advantage roll=attack, side=against, value=disadvantage | — | 천상체·정령·요정·악마·언데드의 공격 불리. 매혹 해제·되돌려 보내기는 생략 | 구현 완료 |
| 화염 일격 (`flame_strike`)<br>Flame Strike | 방출 | 클레릭 | 행동 | 12칸 | 원기둥 2칸 | 즉시 | 민첩 내성 / 실패: 피해 5d6 화염; 피해 5d6 광휘 / 성공: 피해 5d6 화염 ×0.5; 피해 5d6 광휘 ×0.5 | `{"per_slot_level": {"dice_add": "1d6"}}` | — | 구현 완료 |
| 상급 회복 (`greater_restoration`)<br>Greater Restoration | 방호 | 바드, 클레릭, 드루이드, 팔라딘, 레인저 | 행동 | 접촉 | — | 즉시 | 스크립트 `scripts/rules/effects/cleanse.gd` | — | 매혹·석화·저주 중 하나를 끝낸다. 탈진·능력치·최대 HP 감소는 규칙이 없어 생략. 100gp 다이아몬드 가루 소모 | 구현 완료 |
| 괴물 포박 (`hold_monster`)<br>Hold Monster | 환혹 | 바드, 소서러, 워락, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | 지혜 내성 / 실패: apply_condition id=paralyzed | `{"per_slot_level": {"extra_targets": 1}}` | 모든 생물 마비, 턴 끝 내성 | 구현 완료 |
| 곤충 떼 (`insect_plague`)<br>Insect Plague | 소환 | 클레릭, 드루이드, 소서러 | 행동 | 12칸 | 원 4칸 | 10턴 · 집중 | 건강 내성 / 실패: 피해 4d10 관통 / 성공: 피해 4d10 관통 ×0.5 / 스크립트 `scripts/rules/effects/aura_emanation.gd` | `{"per_slot_level": {"dice_add": "1d10"}}` | 반지름 4칸 고정 범위, 적이 들어오거나 턴을 끝내면 건강 내성 4d10 관통(턴당 1회). 가려짐·어려운 지형은 생략 | 구현 완료 |
| 다중 상처 치료 (`mass_cure_wounds`)<br>Mass Cure Wounds | 방호 | 바드, 클레릭, 드루이드 | 행동 | 12칸 | 원 6칸 | 즉시 | apply: heal dice=3d8, add=spell_mod | `{"per_slot_level": {"dice_add": "1d8"}}` | 반지름 6칸 안 아군 최대 6명 | 구현 완료 |
| 죽은 자 되살리기 (`raise_dead`)<br>Raise Dead | 사령 | 바드, 클레릭, 팔라딘 | explore · 탐험 전용 | 접촉 | — | 즉시 | 스크립트 `scripts/rules/effects/revive.gd` | — | 탐험 전용, 죽은 동료를 HP 1로(죽은 지 오래돼도 — 10일 제한은 게임 안 시간이 없어 생략). 500gp 다이아몬드 소모. 되살아난 뒤 불리 벌칙은 생략 | 사용되지 않음 |
| 물체 생명 부여 (`animate_objects`)<br>Animate Objects | 변환 | 바드, 소서러, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | — | — | 소환 능력치 블록이 필요해 1차 제외 | 사용되지 않음 |
| 반생명 보호막 (`antilife_shell`)<br>Antilife Shell | 방호 | 드루이드 | 행동 | 자신 | — | 긴 휴식까지 · 집중 | — | — | 통과 막기 장치가 필요해 1차 제외 | 사용되지 않음 |
| 비전의 손 (`arcane_hand`)<br>Arcane Hand | 방출 | 소서러, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | — | — | 조종 개체가 필요해 1차 제외 | 사용되지 않음 |
| 각성 (`awaken`)<br>Awaken | 변환 | 바드, 드루이드 | explore · 탐험 전용 | 접촉 | — | 즉시 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 교감 (`commune`)<br>Commune | 점술 | 클레릭 | explore · 의식 · 탐험 전용 | 자신 | — | 10턴 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 자연과의 교감 (`commune_with_nature`)<br>Commune with Nature | 점술 | 드루이드, 레인저 | explore · 의식 · 탐험 전용 | 자신 | — | 즉시 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 정령 소환 (`conjure_elemental`)<br>Conjure Elemental | 소환 | 드루이드, 위저드 | 행동 | 12칸 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/summon.gd` | — | BG3 구조: 정령 하나, 긴 휴식까지. 6레벨 슬롯의 상급 정령은 생략 | 구현 완료 |
| 다른 세계와 접촉 (`contact_other_plane`)<br>Contact Other Plane | 점술 | 워락, 위저드 | explore · 의식 · 탐험 전용 | 자신 | — | 10턴 | — | — | 서술형 — 대화 분기와 함께 다음에 | 사용되지 않음 |
| 창조 (`creation`)<br>Creation | 환영 | 소서러, 위저드 | explore · 탐험 전용 | 6칸 | — | 즉시 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 인간형 지배 (`dominate_person`)<br>Dominate Person | 환혹 | 바드, 소서러, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | 지혜 내성 / 스크립트 `scripts/rules/effects/dominate.gd` | — | BG3 수치: 인간형 지혜 내성 실패 → 집중 10턴 내 편, 피해를 받을 때마다 다시 내성 | 구현 완료 |
| 꿈 (`dream`)<br>Dream | 환영 | 바드, 워락, 위저드 | explore · 탐험 전용 | 자신 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 속박의 명령 (`geas`)<br>Geas | 환혹 | 바드, 클레릭, 드루이드, 팔라딘, 위저드 | explore · 탐험 전용 | 12칸 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 축성 (`hallow`)<br>Hallow | 방호 | 클레릭 | explore · 탐험 전용 | 접촉 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 전설 지식 (`legend_lore`)<br>Legend Lore | 점술 | 바드, 클레릭, 위저드 | explore · 탐험 전용 | 자신 | — | 즉시 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 속임수 분신 (`mislead`)<br>Mislead | 환영 | 바드, 워락, 위저드 | 행동 | 자신 | — | 긴 휴식까지 · 집중 | — | — | 분신 장치가 필요해 1차 제외 | 사용되지 않음 |
| 기억 조작 (`modify_memory`)<br>Modify Memory | 환혹 | 바드, 위저드 | 행동 | 6칸 | — | 10턴 · 집중 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 벽 통과 (`passwall`)<br>Passwall | 변환 | 위저드 | 행동 | 6칸 | — | 긴 휴식까지 | — | — | 지형 편집 — 1차 제외 | 사용되지 않음 |
| 이차원인 속박 (`planar_binding`)<br>Planar Binding | 방호 | 바드, 클레릭, 드루이드, 워락, 위저드 | explore · 탐험 전용 | 12칸 | — | 10턴 · 집중 | 지혜 내성 / 스크립트 `scripts/rules/effects/dominate.gd` | — | BG3 수치: 천상체·정령·요정·악마 지혜 내성 실패 → 집중 10턴 내 편 | 구현 완료 |
| 환생 (`reincarnate`)<br>Reincarnate | 사령 | 드루이드 | explore · 탐험 전용 | 접촉 | — | 즉시 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 원격 투시 (`scrying`)<br>Scrying | 점술 | 바드, 클레릭, 드루이드, 워락, 위저드 | explore · 탐험 전용 | 자신 | — | 100턴 · 집중 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 외견 (`seeming`)<br>Seeming | 환영 | 바드, 소서러, 위저드 | 행동 | 자신 | — | 긴 휴식까지 | 스크립트 `scripts/rules/effects/disguise.gd` | — | BG3 구조: 일행 변장, 긴 휴식까지 | 구현 완료 |
| 용 소환 (`summon_dragon`)<br>Summon Dragon | 소환 | 위저드 | 행동 | 12칸 | — | 긴 휴식까지 · 집중 | — | — | 소환 능력치 블록이 필요해 1차 제외 — 몬스터 단계에서 | 사용되지 않음 |
| 염력 (`telekinesis`)<br>Telekinesis | 변환 | 소서러, 위저드 | 행동 | 12칸 | — | 10턴 · 집중 | 스크립트 `scripts/rules/effects/telekinesis.gd` | — | BG3 수치: 물체나 생물을 집어 12칸 안 다른 칸으로 던진다(집을 것 → 던질 자리). 적은 근력 내성에 성공하면 버틴다. 집중하는 10턴 동안 행동으로 다시 쓴다(슬롯 없음). | 구현 완료 |
| 정신 유대 (`telepathic_bond`)<br>Telepathic Bond | 점술 | 바드, 위저드 | 행동 · 의식 | 6칸 | — | 긴 휴식까지 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 순간 이동진 (`teleportation_circle`)<br>Teleportation Circle | 소환 | 바드, 소서러, 워락, 위저드 | explore · 탐험 전용 | 2칸 | — | 1턴 | — | — | 서술형 — 1차 제외 | 사용되지 않음 |
| 나무 건너기 (`tree_stride`)<br>Tree Stride | 소환 | 드루이드, 레인저 | 행동 | 자신 | — | 10턴 · 집중 | — | — | 나무 이동 장치가 필요해 1차 제외 | 사용되지 않음 |
| 역장 벽 (`wall_of_force`)<br>Wall of Force | 방출 | 위저드 | 행동 | 12칸 | — | 100턴 · 집중 | — | — | 벽 생성 장치가 필요해 1차 제외 — 다음 단계 | 사용되지 않음 |
| 바위의 벽 (`wall_of_stone`)<br>Wall of Stone | 방출 | 드루이드, 소서러, 위저드 | 행동 | 12칸 | — | 100턴 · 집중 | — | — | 벽 생성 장치가 필요해 1차 제외 — 다음 단계 | 사용되지 않음 |
| 추방 일격 (`exile_strike`)<br>Exile Strike | 방호 | 팔라딘 | attack | 접촉 | — | 2턴 · 집중 | apply: apply_condition id=exile_strike_ready / 스크립트 `scripts/rules/effects/smite_attack.gd` | — | BG3 수치: 근접 무기 공격 + 5d10 역장, 맞은 뒤 HP 50 이하면 추방(집중 2턴) | 구현 완료 |
| 분쇄의 파동 (`sundering_wave`)<br>Sundering Wave | 방출 | 팔라딘 | 행동 | 자신 | 둘레 6칸 | 즉시 | 건강 내성 / 실패: 피해 5d6 천둥; 피해 5d6 광휘; apply_condition id=prone / 성공: 피해 5d6 천둥 ×0.5; 피해 5d6 광휘 ×0.5 | — | BG3 수치: 자신 주변 6칸 적만 건강 내성 5d6 천둥 + 5d6 광휘, 실패면 넘어짐 | 구현 완료 |
