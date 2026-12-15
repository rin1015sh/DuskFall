# 룰북 결정 기록 — 8단계 구현 사양

> 첫 관련 단계가 8단계인 결정. 쓰는 법은 [../changes.md](../changes.md). 오래된 것부터 아래로 쌓는다.

### 2026-11-22 · 관련 단계 8

훅 on_fall 추가(낙하 시작, 피해 굴림 전). 리스너가 낙하 피해를 막거나 줄일 수 있다(Feather Fall)

- 이유: 룰북 8단계 훅 표에 낙하 훅이 없음. 사용자 확인

### 2026-11-22 · 관련 단계 8

주문 효과는 시전 하나 = 인스턴스 하나로 기록하고, 집중이 깨지거나 끝나면 그 인스턴스의 상태·수정치·표면·구름·광원·바꾼 값을 함께 걷어낸다

- 이유: 룰북 8단계 효과 모델에 지속·집중 종료를 붙이는 구현 방식

### 2026-11-23 · 관련 단계 8

새 일반 장치: 상태 melee_only, on_weapon_hit damage(per_slot·bonus_vs·apply{repeat_save, dot_dice}), 턴 시작 temp_hp(source_spell_mod), 수정치 weapon_attack(명중만), 기능 target ally. 생성기가 단 수정치는 builder 표시로 구분(장비·레벨 업 다시 적용 때 이것만 걷어 낸다)

- 이유: 클래스 확장 원칙

### 2026-11-23 · 관련 단계 8

새 일반 장치: 능력 태그 unarmored_defense_con·unarmored_defense_wis·fast_movement·frenzy·reckless, 수정치 rage_damage, 기능 choice_kind skill, 공격·능력 판정 유리의 능력 한정(ability)

- 이유: 클래스 확장 원칙

### 2026-11-23 · 관련 단계 8

새 일반 장치: 자원 max "ability_mod:<능력>"(최소 1), 자원 recharge 레벨표, choice_kind skill 여러 개(count), 제3자 반응 기능(kind reaction + trigger enemy_attack_hit), 능력 태그 jack_of_all_trades, 상태 ends_on_attack, 상태 bardic_inspiration(resolver.inspire)

- 이유: 클래스 확장 원칙

### 2026-11-23 · 관련 단계 8

새 일반 장치: 능력 태그 martial_arts·unarmored_movement·uncanny_metabolism·slow_fall·stunning_strike·open_hand_technique, 공격 결과 damage_reduction, 공격 정의 martial 표시

- 이유: 클래스 확장 원칙

### 2026-11-23 · 관련 단계 8

새 일반 장치: 수정치 spell_dc, 유리 spell_attack 한정, 부여 hp_per_level, choice_kind option 여러 개(count), 능력 태그 metamagic_*·unarmored_defense_cha·sorcerous_restoration, 주문 변형(spellcasting.metamagic_for)

- 이유: 클래스 확장 원칙

### 2026-11-23 · 관련 단계 8

새 일반 장치: 부여 at_will(슬롯 없이 시전)·darkvision_tiles, 선택지 choice_min_level, 능력 태그 agonizing_blast·repelling_blast·pact_blade·dark_ones_blessing

- 이유: 클래스 확장 원칙

### 2026-11-23 · 관련 단계 8

새 일반 장치: 부여 always_prepared(선택에 따른 항상 준비)·skill_bonus_ability, 기능 forms·cr_by_level, 칸 대상 기능은 고른 칸을 받는다. 주문 불가 사유 문구를 일반화(숙련 없는 갑옷·분노·야생 변신)

- 이유: 클래스 확장 원칙

### 2026-11-23 · 관련 단계 8

AI 주문 사용 개선: 단일 대상 슬롯 주문 역할(single — 범위 없는 1레벨 이상 공격·내성 주문)을 더해 HP 40 이상인 적에게 가장 높은 레벨부터 쓴다(같은 상태가 이미 걸린 대상 제외). 피해 범위 주문은 적이 하나여도 HP 40 이상이면 쓴다. 집중 중에는 다른 집중 주문을 쓰지 않는다. 시뮬레이션: 7레벨 전투당 슬롯 1.6 → 8.4개(8.2 → 6.4라운드), 10레벨 승률 75 → 88%·쓰러짐 13 → 6.4회

- 이유: 1구간 검증에서 발견(큰 적 하나·둘 조우에서 소마법만 씀)
- 반영·남은 것: 강화 주문(가속·상급 투명화) AI

### 2026-11-24 · 관련 단계 8

[AI] **무기 액션·토글 재주 사용(BG3식)**: 파티 AI가 턴의 첫 공격에서 쓸 수 있는 공격형 무기 액션·특수 공격(자원이 남은 것, 대상이 이미 그 상태면 건너뜀)을 하나 쓰고, 명중 −5 / 피해 +10 재주(재주 데이터 ai.toggle accuracy_trade — 대형 무기 달인·저격수)는 대상마다 켠 쪽 기대 피해가 크면 켠다. 전사 9레벨은 이미 BG3와 같은 불굴

- 이유: 사용자 결정("전부 BG3식")
- 반영·남은 것: scripts/ai/simple_ai.gd

### 2026-11-24 · 관련 단계 8

[엔진 장치] grants innate_spells(항상 준비 + 긴 휴식마다 슬롯 없이 1회), 생명을 마시는 자(계약 무기 명중 + 매력 사령)

- 이유: 워락 영창용

### 2026-11-24 · 관련 단계 8

[룰북 8단계 추가] **여러 대상 고르기(BG3식)**: 대상을 하나씩 클릭해 모으고, 정해진 수가 차면 바로 시전, 그 전에는 Enter·[시전] 버튼으로 시전(같은 칸을 다시 누르면 빼기, Esc 취소). 수·종류는 Spellcasting.target_plan — 마법 화살 다트·작열 광선·섬뜩한 화살 광선(같은 생물 여러 번), 축복·약화 등 targets_max(+상위 슬롯), 쌍둥이 주문 +1, 수면(총량 — 확정할 때까지), 쌍둥이 관문(칸 둘). 고른 생물은 opts.targets, 둘째 칸은 opts.second_cell. 고르지 않고 엔진을 부를 때의 자동 선택(쌍둥이 주문·수면 둘레 적·관문 시전자 칸)은 AI·테스트용으로 남김

- 이유: 사용자 결정 2026-11-24("전부 BG3에 맞게")

### 2026-11-24 · 관련 단계 8

[화면 — BG3 전투 UI] 대상 정보 막대(위 가운데: 이름·레벨·HP 막대와 숫자·임시 HP·상태 칩, 노리는 중이면 ▲유리·▼불리 이유 칩·명중 보정 칩·아군/중립 경고 칩), 노리는 대상 위 큰 확률(명중·내성 실패), 적·중립 HP는 머리 위·이니셔티브 초상에 숨기고 마우스를 올렸을 때만(Shift를 누르는 동안 모두). 엔진은 Actions.target_info·roll_chips로 데이터만 준다. 원거리 무기 칸의 던지는 무기(투창)가 근접 도달로 판정되던 버그 수정

- 이유: 사용자 요청(BG3 화면 참고)

### 2026-11-24 · 관련 단계 8

[화면 — BG3 조작 키] 1~0 = 단축 막대 칸(칸 왼쪽 아래 숫자), Space = 턴 끝, Z = 점프, V = 밀치기, 우클릭(끌지 않고 뗌)·Esc = 고르던 행동 취소(끌면 화면 이동), Shift 누르는 동안 모든 HP, Alt 누르는 동안 전리품·자물쇠·문·살펴볼 것 강조

- 이유: 사용자 요청(BG3 조작)

### 2026-11-24 · 관련 단계 8

[화면 — 조작 키 iPad] Shift·Alt를 누르고 있는 방식 대신 켜고 끄기: H = 모든 HP 보기, G = 상호작용 물체 강조, 미니맵 아래 같은 버튼(터치)

- 이유: 사용자 요청: iPad 키보드에서 수정 키를 누르고 있기 어려움

### 2026-11-24 · 관련 단계 8

[화면 — BG3 소지품] 캐릭터·소지품 창: 위 탭(소지품 = 파티원 넷 나란히 · 캐릭터 · 주문서), 레벨·경험치·골드, 왼쪽 종족과 "N레벨 클래스 / N레벨 클래스", 상태 칩, 저항·면역, 가운데 무기마다 명중 보너스·피해 범위, 오른쪽 검색창·정렬(최신·가치·무게·유형)·무게 막대 숫자. 파티 보기에서 다른 파티원 칸으로 끌어 넘기기(누르면 메뉴로도)

- 이유: 사용자 요청(BG3 화면 참고, iPad)

### 2026-12-05 · 관련 단계 8·9

[AI] 몬스터 역할: 데이터 ai.role(melee 기본·brute 돌격·skirmisher 견제·assassin 암살·caster 시전·support 지원·defender 방어)이 목표 점수 가중치만 바꾼다(규칙·수치 그대로). 지능 4 이하는 집중을 알아보지 못하고 HP 비율 가중치 절반. 옛 style(고블린 skirmisher)은 역할로 읽지 않는다

- 이유: BG3식 행동 차이(사용자 요청). 고블린을 견제형으로 읽으면 1레벨 예시 전투 1이 승률 98 → 90%, 쓰러짐 4.1 → 7회로 어려워져 보류(결정 기다림)

### 2026-12-05 · 관련 단계 8·9

[AI] 난이도 옵션(world.options.difficulty — normal 기본·hard): 어려움이면 옛 ai.style(skirmisher)도 몬스터 역할로 읽는다(고블린이 HP 낮은 시전자를 노림). 규칙 수치는 그대로

- 이유: 사용자 결정(추천대로 — 보통 밸런스 유지, 어려움에서만 BG3식 견제형)

### 2026-12-15 · 관련 단계 8

[이야기] 대화·퀘스트 조건 확장: requires `!x`·`a|b`·`<이름>_in_party`, 퀘스트 조건 `not`, `flag` 조건이 대화 태그도 읽음. 긴 휴식 뒤 장면은 대화 데이터 `on_long_rest`(priority 큰 것 하나). 이야기 인물(스폰 `story_id`)이 죽으면 `dead_<id>`·`death_flags`를 켠다 — 동료는 캠프에서 되살아나므로 켜지 않는다

- 이유: 황혼낙하 스토리보드(docs/story/)의 분기·사망 갈래·꿈 장면을 데이터로 쓰기 위해. 효과 종류는 늘리지 않음(조건 문법만)

