# 캐릭터 그림 — 인형·컷아웃·무기 동작·몬스터 그림·외형

> 구현 메모(코드 위치·셰이더·캡처 옵션). 2026-12-07 CLAUDE.md에서 옮김 — 이 갈래를 고칠 때 읽고, 바꾸면 여기를 고친다.
> 결정 이유는 결정 기록(규칙 docs/rules/changes.md · 아트 docs/art/ART_DIRECTION.md 4절 · 맵 docs/maps/MAP_PIPELINE.md 5절)에.

- 캐릭터 그림: 종족이 있는 사람(파티·동료·NPC)은 2D 일러스트 컷아웃 — Skeleton2D 뼈대(scenes/battle/cutout_rig.gd)를 SubViewport로 그려 세운 판에 입힘(actor_view.gd),
  체형 틀·뼈·애니메이션 data/rules/body_templates.json, 종족 모습·재질 색·무기/갑옷 모양 data/rules/cutout_looks.json, 모습 계산 scripts/rules/cutout.gd,
  부위 그림 assets/cutout/<체형>/<부위>.png(없으면 코드로 그린 임시 그림, 규격 docs/art/cutout_spec.md), 초상·소지품 전신은 cutout_portraits.gd(앞모습). 몬스터는 그림(art.image), art.cutout = false면 걷기 시트. 모든 몬스터는 데이터 art.doll로 인형(Cutout.monster_look — 원거리 공격 때 ranged 무기로, 2026-12-05, 초상은 원화): 사람형은 doll_rig(hunch·arms_forward·wings·horns_big·beak·ears_big·snout_len·skin_kind), body가 quad·spider·bird·vortex·worm이면 scenes/battle/beast_rig.gd(동작은 코드). 시트 `doll_sheet --monsters=a,b [--anim=walk,attack]`.
  도트 그림 모드(도트 화면 기본, `--pixel_chars=0`이면 매끈한 그림): 뼈대를 도트 배율(맵 = 그림 1화소가 화면 1도트, 초상 = PORTRAIT_DOT 0.5)로 줄여 그리고(CutoutRig.dot·canvas_px),
  부위마다 3단 음영(왼쪽 위 밝은 테·본색·오른쪽 아래 그늘, 시선과 직각인 가장자리 짙게 하기는 2026-12-14 뺌(외곽선 규칙 — 바깥 선과 겹쳐 두 줄), 밝은 쪽 따뜻하게·그늘 차갑게, 부위 테두리 없음 — 몸 윤곽은 화면 외곽선), 갑옷 무늬·눈은 도트 점. 장비 구조(부위 갈아 끼우기·재질 색·모양·등급 빛)는 그대로.
  간이 3D 인형(2026-11-28, 도트 캐릭터 기본 — `--doll=0`이면 옛 컷아웃): scenes/battle/doll_rig.gd — 단순 도형(머리 공·납작 원기둥 몸통·캡슐 팔다리·손발) + 관절(hips·chest·neck·head·shoulder/elbow/hand·hip/knee/foot _r·_l)을
  캐릭터 전용 창(SubViewport, 자기 세계)에서 위에서 내려다보는 직교 카메라(PITCH 40°)로 창 1화소 = 그림 1도트로 찍어 세운 판에 입힘 — 정수리·어깨 윗면이 보이는 입체, 8방향은 인형을 45°씩 돌려(반전 없음, 그림 추가 없음 — scenes/battle/facing8.gd: facing 0 아래·1 왼·2 오른·3 위·4 왼아래·5 오른아래·6 왼위·7 오른위, YAW·FALL_YAW·from_dir·from_vec(자유 걷기 30° 머묾)·to4(옛 걷기 시트·컷아웃은 4방향)·ORDER(생성 창 돌려 보기), 2026-12-13).
  음영 doll.gdshader(왼쪽 위·살짝 앞 빛 — 맵 키트 그림처럼 단 경계를 부위 자기 좌표의 뭉친 얼룩으로 흔든 붓 자국 덩어리, 채도·밝기를 눌러 맵 색에 맞춤, 재질 kind별 색 계단:
  피부 부드럽게·천 대비 낮게·가죽 결·쇠 대비 크게(어두운 반사 띠·작은 빛점·흠집)·머리카락/나무 결 줄 — 아이템 material로 고름), 겹친 부위 안쪽 선 doll_line.gdshader(깊이 차 sel-out, 바깥 윤곽은 화면 외곽선), 팔·몸 사이 1도트 틈 메우기 doll_fill.gdshader, 인형 창 128×130·발 40(전설 크기 무기가 동작 중 잘리지 않게 — 점검 tools/doll_check.py). 치수는 체형 틀 doll(body_templates.json, 단위 = 보통 크기 화면 도트, 약 4.5등신, 팔은 샅 높이까지 — arm 보통 17·작음 13·드워프 15, 2026-12-13 줄임). 몸은 피부·종족 부위, 그 위에 착용 아이템만 관절에 붙인다(_build_gear — 안 입은 곳은 맨몸):
  갑옷이 없으면 기본 옷(클래스 색 윗옷 — 몸통·반소매·짧은 자락 + 바지, 장화가 없으면 가죽 신). 갑옷 = cutout_looks 아이템 cover 부위(torso·upper_arm·forearm·thigh·shin·pauldron·skirt) 껍데기 + pattern 무늬(chain·scale·studs·quilt·bands, 부위 자기 좌표라 움직여도 붙어 있음) + 허리띠, 갑옷을 입으면 다리는 바지;
  머리 head_look(helmet = 이마까지 반구 + 테 — 머리카락 숨김, headband = 이마 고리), 망토 cloak_look(어깨 깃 + 등 뒤로 퍼짐), 손 hands_look(gloves·gauntlets — 팔뚝 끝까지 쇠·bracers 팔뚝 띠), 발 feet_look(boots — 정강이 아래 + 발),
  아이템 color가 있으면 재질 색 대신(엘프 망토 초록 등). 무기는 오른손(활은 왼손 — 활 동작이 왼팔로 겨눔)에 쥔 각 GRIP(칼끝이 앞으로 살짝 아래 120°, 활·지팡이·창은 팔 따라 곧추섬)으로 쥐고, 휘두를 땐 동작 키 weapon_r·weapon_l이 손목을 꺾어 칼이 팔을 곧게 잇는다(칼·도끼(날은 몸 바깥)·둔기·창·지팡이·활·석궁·총·투석구), 보조 손·방패는 왼손(팔뚝 바깥 둥근 방패).
  무기는 종류 동작 + 아이템 외형(2026-11-28 결정): 무기 종류(cutout_looks items의 look_<바탕 무기>)가 부품 틀 shape·공격 동작 motion(slash·thrust·blunt — actor_view가 이것으로 동작을 고름, 없으면 피해 종류)·기본 외형을 정하고,
  아이템마다 외형(item_looks의 look_<아이템 id> — blade 날·머리 색, trim 코등이·쇠붙이, grip 손잡이·자루, rune 날 빛줄, glow, width, guard cross·wide·bar·cup·none, curve, head)을 바탕 위에 덮어쓴다(Cutout.item_look — shape·motion·material은 잠김).
  장검 → 장검 +1(푸른 날 빛) → 장검 +2(금 코등이)처럼 같은 동작에 아이템만 다른 모습, 새 아이템(미스릴 장검 등)은 item_looks 한 줄로. 크기 WEAPON_K 0.42, 날 너비 3·두께 1.3으로 굵게, 마법 등급 보석(RARITY_GEM). 갑옷·방패 +1·+2도 item_looks color·trim으로.
  두손 쥐기(무기 데이터 two_handed, 또는 versatile인데 보조 손이 빔 — Cutout.item_look two_handed·versatile; 활·석궁·총은 제외): 왼손이 무기 자루 grip2를 쥐게 왼팔을 두 마디 IK(_ik_arm — 팔꿈치는 바깥·아래·뒤로)로 맞추고,
  서 있기·걷기는 idle_2h·walk_2h(팔꿈치를 굽혀 두 손을 배 앞에, 무기 방향 doll_rig._hold_2h — 거의 곧추, 기울기는 화면 평면 안으로만(앞·뒤 모습 = 바깥, 옆모습 = 앞), 도끼 머리는 앞 — 앞·옆·뒤 모두 무기가 보이게; 장대(지팡이·창·미늘창)는 서 있기·걷기에서 오른손 하나로 몸 옆에 곧게 짚고 왼팔은 보통 자세 — doll_rig._pole_carry, 공격은 두 손), 두손 칼은 손잡이가 길다.
  두손 공격은 동작 이름 + _2h(attack_slash_2h = 두 손으로 오른 어깨 위 → 대각선 내려벰, attack_blunt_2h = 머리 위에서 내려찍기, attack_thrust_2h = 장대를 허리 높이로 겨눠 당겼다가 크게 내딛으며 찌름 — 창끝이 늘 앞). 둔기 머리: mace = 쇠뭉치 + 날개 네 장(크게), hammer = 가로 쇠 머리 + 뾰족한 뒤(전쟁망치·대형망치·가벼운 망치), club = 끝이 굵은 나무(곤봉·대곤봉).
  베기는 대각선(오른쪽 위 뒤로 치켜듦 → 왼쪽 아래 앞으로 — 옆모습에서도 칼이 몸 앞을 지나감).
  동작은 키(체형 틀 doll_anims — 보통 체형에만, 다른 체형은 그것을 씀; 관절 → [[초, [x, y, z 회전 도]]], hips_pos = 엉덩이 이동, fps 박자로 끊어 도트 장면처럼, interp step, hold = 끝 자세 유지):
  서 있기(부위를 1도트씩만 옮기는 숨쉬기 — 아래 '숨쉬기 서 있기'), 걷기(오른발 앞 → 내려앉음 → 지나감 → 올라섬, 좌우 바꿔 반복, 팔은 다리와 엇갈림),
  근접 셋(무기 종류 motion으로 고름, 없으면 피해 종류 vfx.melee_style — 모두 준비 → 맞는 순간 vfx SWING_HIT 0.26에 내딛음 → 따라감 → 복귀): 베기 attack_slash(오른쪽 위 뒤로 치켜듦 → 몸을 틀며 왼쪽 아래 앞으로 비스듬히 내려벰),
  찌르기 attack_thrust(주먹을 허리로 당김 → 크게 내딛으며 곧게 뻗음), 둔기 attack_blunt(두 팔을 머리 위 뒤로 → 웅크리며 내려찍기, 무겁게 오래 멈춤), attack_melee = attack_slash 옛 이름. 활(몸을 비틀고 왼팔 겨눔 → 시위 당김 → 놓는 순간 SHOT_RELEASE 0.5 손이 뒤로 튐), 시전 둘(손을 가슴에 모아 웅크림 → CAST_RELEASE 0.3에 — 범위·회복·강화 cast는 두 팔을 위로 펼치며 발끝으로 솟음, 탄·맞히기·원뿔·선 cast_point는 한 손을 대상 쪽으로 뻗으며 내딛음),
  맞음(뒤로 젖혀 밀림·팔 벌어짐), 피하기 dodge(빗나간 대상이 맞는 순간 옆으로 몸을 빼며 팔을 들어 막음), 점프 jump(웅크림 → 팔을 휘두르며 솟아 다리를 접음 → 웅크려 착지 — 한 번에 2~6칸 옮기면),
  밀치기 shove(두 손을 가슴에 모음 → 내딛으며 밀어냄 — 플레이어 밀치기만, AI 밀치기는 아직), 일어나기 rise(쓰러진 뒤 다시 서면 — 앉음 → 웅크림 → 섬, 누운 방향에서 바라보던 쪽으로 되돎),
  쓰러짐(down — 무릎 꺾임 → 뒤로 넘어져 누운 채, 화면 가로로 눕게 넘어지며 돈다; actor_view는 인형이면 판을 돌리지 않고 이 동작). 확인 시트: `xvfb-run godot --path . --rendering-driver opengl3 res://tools/doll_sheet.tscn -- --out=<png> --species= --anim=idle,walk`.
- 무기 스킬 동작(2026-12-12): 무기 액션 48개(data/rules/weapon_actions.json)마다 동작 이름 = 액션 id(wa_sweep 등), 근접은 두손 변형 _2h(쉬는 자세만 두손 쥔 자세, 왼팔은 IK), 원거리는 `"ranged": true`(활·석궁 — 놓는 순간 0.5), 원거리 무기로 쓴 기법·묘기는 wa_shot.
  만드는 곳 tools/skill_motions.py(동작을 짧게 적어 body_templates.json 보통 체형 doll_anims에 써 넣음 — 손으로 고치지 말고 이 파일을 고쳐 다시 돌린다). 근접 맞음 키 0.26·원거리 놓음 0.5(vfx 박자, tests/test_skill_motions.gd가 검사).
  아이템 동작(2026-12-13 — 같은 파일 ITEM_MOTIONS, 두손 변형 없음, 마시기는 동작 없음): item_feed·item_coat·item_throw·item_heave·item_toss, 박자는 vfx_items 상수(ANIM_LEN — tests/test_item_fx.gd가 길이 검사).
  손 소품 scenes/battle/doll_prop.gd: 병(FLASK)·작은 병(VIAL — 바르기, 왼손)·자루(POUCH)를 손 관절 아래 item_prop으로 붙이고 그 손 무기를 숨김(clear가 되돌림), 축은 손 +z(아래팔을 들면 위) — 손 공(반지름 ≈ 2.2) 너머에 둬야 안 묻힘. 시트 `doll_sheet --prop=flask|vial|pouch`.
  몸 돌기 키 spin([초, [도, 0, 0]] — doll_rig._yaw가 바라보는 쪽에 더함: 휩쓸기·쓸어 베기·넘어뜨리기·현혹 사격·베기 묘기).
  규칙 → 화면: 공격 attack["weapon_action"] = 액션 id(_weapon_action·_special_attack·반격), 정밀 공격 res["precision"], 모든 무기 액션 EventBus.on_weapon_action({creature, key, target})(자세·지휘·도발처럼 공격 없는 것도 — 밀고 들어가기는 scripts/rules/weapon_reactions.gd).
  actor_view._skill_anim(공격 신호 — 동작의 ranged가 공격 종류와 맞을 때만)·_on_weapon_action(같은 프레임에 이미 튼 wa_ 동작이면 그대로). 확인 `doll_sheet -- --anim=wa_sweep,wa_impale --times=0.1,0.18,0.26,0.36,0.5,0.7 --weapon=greatsword`.
  몬스터 그림은 도트 변환본 assets/pixel_actors(tools/pixelize_actors.py — 같은 이름의 큰 원화 assets/monsters(에셋팩 반실사)에서, 키 84 × 크기 배율 화소로 축소(몬스터만 지형 도트보다 2배 촘촘 — 2026-11-27 결정; 2배 → 쿠와하라 → 평균), 대비 키우기(평균 밝기 유지), 명암 테(왼쪽 위 밝게·오른쪽 아래 어둡게), 그림별 팔레트, 테두리는 굽지 않음(화면 외곽선이 1도트로) — 그림 1화소 = 지형 도트 절반).
- 캐릭터 생성·외형(2026-12-04): 생성 화면 scenes/ui/character_creation.gd(BG3 배치 — 진행 목록·아이콘 격자·가운데 실제 인형·오른쪽 요약, 상태 creation_model.gd), 게임 시작 때 맵 고르기 뒤 → WorldBuilder leader_spec(같은 클래스 자리, 파티 맨 앞, `--create=0` 끔).
  외형 data/rules/appearance.json(체형 body_m·body_f = 종족마다 성별 하나, 피부 팔레트, 머리 모양 parts, 머리·눈 색, 눈 모양 cell = assets/ui/creation/eyes.png, 수염) → spec.appearance → Cutout.look 덮어쓰기
  (scripts/rules/appearance.gd) → 인형 doll_rig._build_hair·_build_beard(3D 부품), 초상 부품 tools/art/portrait_ink/hair.py(이름이 같은 2D 그림). 확인 tools/appearance_sheet.gd·doll_sheet `--hairs=`. tests/test_appearance.gd.
- 체형 틀: 보통(인간·엘프·드로우·하프엘프·하프오크·티플링·아스트란), 작은(하플링·노움), 드워프는 작은 체형 변형. 드래곤본은 보통 체형 임시(전용 틀은 나중), 골리앗은 없다.
- 장비는 `sprite_parts`로 부위를 바꿔 끼우고, 재질·등급은 색 바꾸기 셰이더로 표현한다.
- 장비 형태(2026-12-12): 장비 코드는 doll_rig에서 떼어 냄 — 갑옷·머리·망토·손·발 scenes/battle/doll_gear.gd, 무기 doll_weapon.gd, 부품 그리기 doll_parts.gd.
  Cutout.item_look이 형태 사전 form을 붙인다(scripts/rules/gear_form.gd — 등급 rank·주제 theme·크기 scale·빛 색 accent + 무리별 부품: 칼 guard·blade·pommel·adorn(2),
  도끼·둔기 head·spike, 창 head·lugs, 지팡이 top, 활 tips·riser, 석궁 prongs, 방패 form·emblem·rim, 갑옷 pauldron·back·collar·chest·tasset, 머리 crest(2)·visor,
  손 cuff·knuckle, 발 knee·heel, 망토 cut·mantle·clasp). 부품 수·크기는 등급으로(GearForm.POINTS·SCALE), 값은 이름 주제(THEME_WORDS)·이름 낱말(NAME_HINTS — 뿔 투구 = 뿔)·id 해시로 고르고,
  item_looks의 look_<id> "form"이 덮어쓴다(전설 16개). 바탕 모양이 없는 머리·손·발·망토 마법 장비는 이름 낱말로 바탕(GearForm.synth_base — 투구·통투구·두건·모자·관·가면, 건틀릿·감싼 천·팔찌, 장화·신·각반).
  활은 scenes/battle/doll_bow.gd(2026-12-13): 원점 = 줌통(옛 활은 원점이 시위라 손과 활이 어긋남), 크기 ×1.2·활대 굵기 2, 시위는 끝 → 깍지 두 토막(카메라를 향한 1도트 띠 — STRING_PX), 화살(nocked_arrow). 쏘는 동작은 키 draw [x 0 시위 제자리 ~ 1 턱밑, y 1 = 놓음] — doll_bow.draw가 활을 과녁선(가슴 → 왼손)에 세우고(바깥 CANT 14°, 앞·뒤로 쏠 때는 활 면을 화면 쪽으로 SCREEN_CHEAT 45°), 오른손을 IK로 시위 → 가슴(깍지 자리 = 가슴 좌표로 오른 어깨 줄·어깨선 ANCHOR_DROP 3 아래·가슴 앞면 ANCHOR_FRONT 0.5 앞 — 가운데에 두면 아래팔이 몸통을 뚫었다; 당김 길이 상한 활 길이 × DRAW_K 0.55, 팔꿈치는 ELBOW_POLE (1, 0.3, -1)로 몸통 바깥 어깨 높이 — 활 쏘는 팔꿈치, 몸을 튼 자세라 옆모습에서 몸 뒤로 보임), 앞·뒤·대각선으로 쏘면 몸을 가까운 옆모습 쪽으로 AIM_TURN 50°까지 틂(doll_bow.aim_turn — doll_rig._yaw), 화면 돌림은 늘 화면 가로축 쪽으로, 놓아도 손은 끝까지 당긴 자리 그대로(뒤로 빼지 않음 — 사용자) 있다가 draw x가 줄며 동작 키 자세로 부드럽게 돌아옴(기본 쏘기는 끝 직전까지, 놓을 때 팔 동작이 있는 기법은 0.66초까지 — skill_motions build가 draw 키를 정리, 관절 순서 정렬로 다시 만들어도 같은 결과), 시위는 손까지 꺾이고 화살은 놓기 전까지(tools/skill_motions.py bow_keys도 draw 키). 활(왼손)은 doll_weapon.bow_face로 휜 면(배)을 화면 가로 쪽으로 — 서 있기·걷기는 곧추(16°, 아래 끝이 땅에 닿지 않게) 들고, 쏘기 등 다른 동작은 배를 화면 쪽으로 0.85만큼 돌림(앞·뒷모습에서 모로 서 선 하나로 보이던 것), 활대는 밝은 나무·굵기 1.6(2026-12-13). 한손 근접 무기(HANG — 칼·단검·도끼·망치·메이스·곤봉)는 서 있기·걷기에서 doll_weapon.hang으로 날을 아래로 늘어뜨린다(기울기는 화면 평면 안으로만 — 앞·뒤 모습 바깥·옆모습 앞, 땅에 닿지 않게 날 길이 meta len으로 22~60°, 어깨 흔들림 ×0.6; 2026-12-13). 근접 무기는 무기 관절 아래 축으로 -45°(YAW) 돌린 마디에, 방패는 -75°(SHIELD_YAW) — 날 면·방패 면이 앞·옆모습 모두에서 보이게. 시트 `doll_sheet --gear='w=<무기>,a=<갑옷>,h=,c=,g=,f=,o=|...'`(줄마다 한 벌). 테스트 tests/test_gear_form.gd.
- **갑옷 계열·쇠 음영(2026-12-12 2차)**: 바탕 갑옷 → 계열(gear_form ARMOR_FAMILY: robe·leather·hide·medium·heavy), 몸통은 scenes/battle/doll_armor.gd STYLE대로
  부위를 나눠 짓는다 — 판금: 속 사슬 위 8각 흉갑(앞 모서리 = 등줄)·아래 테·배 판 3겹(틈으로 속이 보임)·목 가리개·겹 어깨(돔 + 띠 판, Armor.pauldron — 형태 부품 어깨도 이것)·팔꿈치·무릎 판·허리 판 2장,
  반판금·띠 갑옷·흉갑은 그 일부(흉갑 밑 = 누빔 천), 사슬 = 사슬 깃·가죽 어깨 덮개·멜빵, 가죽 = 접은 깃·앞 여밈·끈, 생가죽 = 털 어깨, 천(누빔) = 누빔 깃 → 등급이 있으면 긴 로브·넓은 소매·허리 천·앞 자락·단 테.
  등급 부품 순서도 계열마다(ARMOR_ORDER). 등급 색: 천·가죽 = 주제 칠보 천 색(CLOTH_TINT, 등급 있을 때), 쇠 = 매우 희귀↑ 그을린·푸른·창백한 강철(METAL_TINT),
  테 = 희귀 청동·매우 희귀↑ 금(TRIM — 흉갑 테·어깨 테·무기 코등이), 무기 날 = 희귀↑ 주제 날 쇠(BLADE_TINT), 전설 = 날·흉갑 가운데 은은한 빛줄. 주제 색은 채도를 낮췄다(쨍한 원색 금지).
- **재질 kind 6 날(BLADE)**: 칼·단검·도끼·창 날은 잡음 없는 두 단(가운데 등줄 기준 한쪽 밝게) + 옆면 밝은 날 선. **쇠(kind 3)**: 빛 쪽 면 + 위를 향할수록(하늘 반사) 밝게,
  짙은 띠 너머는 땅 반사(따뜻한 중간) — 잡음 거의 없이 단을 깔끔하게. 쇠·천 모두 시선과 직각인 가장자리를 어둡게(부위 경계). 머리는 8각 머리통 + 6각 턱(앞 모서리 = 턱 끝) + 코, 머리카락 반구도 9각.
  확대 확인: 시트를 `--scale=1`로 굽고 인물 덩어리만 잘라 키워 본다(도트 단위로 봐야 단이 보인다).
- **아이템 아이콘(2026-12-12 2차)**: 장비 아이콘은 인형을 찍지 않고 같은 외형 데이터(Cutout.item_look — 모양·머리·코등이·폭·휨·form 부품·색)로 2D 도트를 그린다(docs/tech/ui.md 아이템 아이콘).
  장갑 모양(손바닥·굽은 손가락·엄지·건틀릿 손등 판)과 무릎 덮개 장화 = 무릎까지(덮개가 떠 보이지 않게)는 입은 인형에 그대로.

- 걷기(2026-12-23): 팔다리만 돌리고 몸통은 고정 각(앞으로 5°), 오르내림은 `hips_dot`(정수 도트) — 얼굴·몸통 도트가 걸음마다 새로 찍히지 않는다.

## 숨쉬기 서 있기·눈·클래스 복장(2026-12-18)
- 서 있기(2026-12-23 다시): **관절을 돌리지도, 소수 도트로 옮기지도 않는다** — 인형은 3D를 1화소 = 1도트로 찍으므로 조금만 돌리거나 어중간하게 옮겨도 음영·윤곽이 새로 찍혀 몸이 지글거린다. idle·idle_2h(body_templates.json, interp step)의 `<관절>_dot` 키([가로, 세로, 0] 화면 도트, 부모 기준)로 윗몸(chest) → 머리(head) → 두 팔(shoulder_r·l — 무기도 함께) 차례로 1도트씩 오르내린다. doll_dots.shift가 카메라 화면과 나란히(깊이 그대로) 옮긴다. 두 팔은 늘 같은 박자(두손 무기 왼손 IK). 짐승은 doll_dots.beast_idle(몸·머리·날개·꼬리 끝·마디 — 8박자, 발은 땅에), 소용돌이(vortex)만 도는 기둥 그대로. 검사: test_cutout test_idle_moves_parts_by_whole_dots_only.
- 눈(doll_rig._build_eyes): appearance.json eye_styles[].doll {iris [w,h], white, lid, lash, brow, tilt, glint} — 캐릭터 생성에서 고른 눈 모양이 인형에도 나온다. 눈꺼풀·눈썹·속눈썹은 1도트.
- 클래스 기본 복장: 클래스 데이터 `outfit {tunic, accent, robe, bare_chest, skirt_color, head, cloak, hands, feet, parts}`(class.schema.json) → Cutout.apply_outfit이 비어 있는 장비 칸만 채운다(장비를 입으면 장비가 이김; robe = 갑옷 없을 때 천 로브, bare_chest = 맨몸 + 치마·허리띠). 덧옷 부품은 scenes/battle/doll_outfit.gd(tabard·emblem_sun·strap·straps_x·scarf·leaves·quiver·pouches·fur_mantle·sash·belt), 머리 모양 cavalier(깃 모자)는 doll_gear.


## 전면 개편 — 시안 05 (2026-12-23)
- 그림: doll.gdshader 7단 음영(옛 음영은 doll_classic), doll_contact(발밑). 얼굴 doll_face.gd · 머리 doll_head.gd · 자락 doll_cloth.gd · 덧장식 doll_extra.gd. 이름 있는 인물·사람형 몬스터 모습은 데이터.
- 동작 고르기 = `actor_motion.gd`(그림만 고른다, 규칙 판단 없음): 걸음(walk·run·sneak — 재생 속도 = 간 거리 / 보폭 `STRIDE`), 멈춤, 상태 자세 `STATE_POSE`(넘어짐·기절·공포·중독),
  공격(무기 모양 `BY_SHAPE`, 칼은 베기 ↔ 되베기 번갈아), 시전 5종, 피격(HP 1/4 넘으면 강하게·치명타·뒤에서·`HIT_BY_TYPE`), 쓰러짐 4종(앞·뒤·무릎·날아감).
- 새 동작 34개와 두손 변형은 `tools/base_motions.py`가 body_templates.json에 쓴다.
- 섞기·돌기: `doll_rig.smooth`가 true인 맵 캐릭터만 동작 사이 0.12초를 섞고 부드럽게 돈다. 초상·시트·테스트는 바로 그 자세.
- 자세는 15박자로 끊기고, 박자 경계를 타격 순간(`Vfx.SWING_HIT` 0.26초) 바로 앞으로 당겨 두었다(`_pose_key`의 0.15). 30fps에서 숫자와 한 프레임까지 어긋날 수 있다.
- 날 궤적 `doll_trail.gd`: 근접 날붙이만(`NO_TRAIL` = 활·석궁·투석·둔기·지팡이). 점은 인형 창에서 재고 띠는 캐릭터 판 위 겹으로 그린다(창 안에 그리면 검은 윤곽선이 둘러진다).
- 공격·시전은 시작할 때 목표를 본다(기회 공격·반격 포함). `hold`가 끝나면 sync를 한 번 건너뛴다 — 같은 상태로 기록돼 쓰러짐이 늦던 것.
- 탐험 몸짓: `scene_explore._reach` — 문·레버·계단·자물쇠·살펴보기 = interact, 전리품·시체·함정 = pickup.
- 테스트 `tests/test_actor_motion.gd`.

## 초상 — 굵은 도트 부품 겹치기(scenes/ui/pixel_portrait.gd, 2026-12-24)

- 원본은 필드 인형과 같은 `Cutout.look(c)` 하나. 외형·장비가 바뀌면 `key`가 바뀌어 초상도 다시 그려진다(따로 맞출 데이터 없음).
- 화풍 규칙(다시 그릴 때 먼저): **굵은 도트·또렷한 덩어리**. ① 빗금·점묘·가는 선 없음 ② 재질마다 4~5단, 그늘은 보라 쪽·빛은 노란 쪽으로 색이 돈다(`ramp`) ③ 얼굴은 이마·볼·코끝·턱 끝의 밝은 면 + 옆면 그늘 덩어리 ④ 눈·코·입은 도트를 글자로 하나씩 찍는다(face.py `dots`) ⑤ 머리는 굵은 다발 몇 개 + 띠 모양 빛 하나 ⑥ 둘레는 검은 윤곽 한 줄, 오른쪽 안쪽에 푸른 가장자리 빛(ink.gd `_rim`) ⑦ 털은 왼쪽이 밝고 오른쪽이 어두운 큰 덩어리.
- 크기 96×112도트. 그리개의 윤곽 좌표는 144×168로 적고 `SC`(2/3)로 줄여 찍는다. `dots`만 도트 좌표.
- 머리는 몸보다 `HEAD_DROP`(4도트) 내려 목을 짧게 한다.
- 구운 부품 그림 한 장(assets/portrait/parts.png + parts.json 자리표)을 `portrait/ink.gd`가 겹치고 고른 색을 입힌다. 화소 값은 색이 아니라 **색 자리 × 7 + 명암 단 + 1**이라 피부·머리·눈·옷 색이 무엇이든 부품은 하나다. png는 `importer="image"`(Image로 읽음)여야 한다.
- 색 자리(ink.py `SLOTS` = ink.gd `_palette` 줄 차례)·재질마다 다른 7단은 ink.gd `ramp`(살·머리·쇠·가죽·천·짐승 가죽). 흰머리는 가닥이 보이게 조금 눌러 둔다.
- 부품 이름 = 데이터 이름: `hair_*`(back·front·over) `beard_*`(_0·_1·_2 턱 너비, `_up` = 콧수염) `eye_*_<상태>` `brow_안_밖` `mouth_*`, 갑옷 `armor.pattern`, 어깨 `form.pauldron`, 겉치레 `outfit.parts`, 머리 장비 `head_look.shape`·`crest`, 짐승·괴물 `anatomy.skull`. 옷은 어깨 너비 셋(_s·_m·_l).
- 그림 고치기: `tools/art/portrait_ink/`(ink 도화지·face 얼굴·hair 머리와 수염·dress 옷과 모자·wear 재질 도구·beasts 짐승과 괴물) → `bake.py` → `godot --import`. 새 머리 모양·수염·눈·무늬를 데이터에 더하면 여기에도 같은 이름으로 그린다(빠지면 tests/test_art_pass.gd가 잡는다).
- 얼굴형: face.py `contour`에 남·여 윤곽이 따로 있고(남 = 각진 턱 모서리·넓고 긴 턱, 여 = 갸름하고 짧은 턱) 종족은 `BUILDS`가 거기에 더한다. 입은 바깥 윤곽에서 3도트 넘게 띄우고 턱 끝을 앞에 둔다 — 붙거나 턱이 물러나면 입이 튀어나와 보인다(검사 있음). 수염은 턱 너비 셋(_0 보통 · _1 넓은 · _2 갸름한).
- 수염은 턱 모서리(좌표 y 88)에서 시작한다 — 귀까지 올리지 않는다(검사 있음). 볼에는 광대 그늘을 넣지 않는다.
- 표정: 부르는 쪽이 `texture_for(c, "angry")`처럼 줄 수 있고, 비우면 `mood_of`(HP 절반 지침 · 4분의 1 고통 · 0 눈 감음 · 공포 상태) → 모습 데이터 `mood` → 씨앗. 표는 `MOODS`(눈 상태·눈썹·입). 짐승·괴물 머리는 표정이 하나다.
- 화면용 그림은 3배 확대 + 밉맵(`screen_image`), 칸의 필터는 `UiStyle.crisp`. 게임 화면의 칸은 `UiStyle.framed_tex(c, 보여 줄 도트, HP 글자만큼 올림)`·`face_tex`로 얼굴을 가운데에 둔다(얼굴 자리 = ink.gd `face_center`, 괴물은 `HEAD_AT` 표 — 새 머리 그림을 더하면 한 줄). 자를 때는 `region(tex, 도트 자리)`.
- 한 장에 약 10ms, 작업 스레드에서(스레드 없는 웹은 한 프레임에 한 장) 하고 다 되면 같은 텍스처에 채운다(헤드리스는 그 자리에서).
- 확인: tools/portrait_sheet.gd(`--rows=people,class,species,hair,eyes,beard,mood,monster --ids=all`). 옛 그림: `pixel_portrait_classic.gd`(실행 옵션 `--portrait=classic`).

## 몬스터 신체 구조 — art.doll.anatomy (2026-12-24)
- 사람형은 monster_body.gd(몸·발·손·자세·무게)·monster_head.gd(머리 — 2026-12-24 버섯 갓 `mushroom` 더함), 짐승은 beast_body.gd(몸·머리)·beast_moves.gd(동작), 초상은 portrait/ink.gd(HEADS·QUADS — 그림은 tools/art/portrait_ink/beasts.py). 값이 없으면 사람 몸 그대로.
- 코드에 몬스터 이름을 적지 않는다. 새 몬스터는 데이터에서 고른다:
  - `skull` 사람형: goblin·orc·shaggy·hyena·drake·brute·troll·giant·skull·corpse·gaunt·owl·devil(+`horns` up·ram·wide)·insect·helm·block·rock·shade
  - `skull` 짐승: canine·feline·lion·bear·badger·boar·bovine·equine·dragon·saurian, 소용돌이 몸은 flame·wave
  - `feet`: bare·claw·hoof·bone·block·none(짐승 기본 paw) — 이 키가 있으면 기본 가죽 신을 신기지 않는다(장화 아이템도 무시). `hands`: claw·fist·bone. `tail`: spike·spade(사람형), brush·tuft·mane·whip·spike·spade(짐승)
  - `body`: muscle·belly·spines·mane·fur·feathers·bones·plates·blocks·rocks·wraith·wounds·scales·loin / 짐승 ruff·shag·bristle·scutes·crest
  - `stance`: {crouch 무릎, splay 다리 벌림, arms 팔 벌림, neck 목 내밈}(도). `weight`: light·heavy·rigid·float — 걸음 흔들림·젖힘·버팀·밀림(monster_body.heft)
- 맞는 순간은 어떤 몸짓이든 0.26초(Vfx.SWING_HIT = beast_moves.HIT_AT). 치명타는 `rig.force` 1.5 → 몸짓이 커지고 짐승은 다른 공격(ALT)으로.
- 큰 생물 눈·입은 도트를 키우지 않고 더 촘촘한 무늬로(doll_face 도트의 `u` = 1) — 픽셀 밀도를 맞춘다.
- 확인: `tools/doll_sheet.tscn -- --monsters=a,b --anim=…`, `portrait_sheet.gd -- --rows=monster --ids=a,b`, 전후 비교 docs/art/samples/visual_overhaul/monsters_before_after.png. 테스트 test_monster_anatomy.gd(이름이 틀린 두개골·부위를 잡는다).
- 판의 앞뒤(발 금 아래·누운 몸·같은 줄·비치는 몸)는 actor_plane.gd — docs/tech/render.md 「캐릭터 판의 앞뒤」. 엎드리면(prone) 망토 아랫마디(`cloak2`)를 상체 젖힌 만큼 되돌린다(doll_cloth — 윗옷 자락이 망토를 뚫지 않게).
