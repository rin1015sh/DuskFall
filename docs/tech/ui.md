# UI·입력

> 구현 메모(코드 위치·셰이더·캡처 옵션). 2026-12-07 CLAUDE.md에서 옮김 — 이 갈래를 고칠 때 읽고, 바꾸면 여기를 고친다.
> 결정 이유는 결정 기록(규칙 docs/rules/changes.md · 아트 docs/art/ART_DIRECTION.md 4절 · 맵 docs/maps/MAP_PIPELINE.md 5절)에.

- battle_scene 파일 구성(2026-12-12 나눔): scenes/battle/battle_scene.gd(class_name BattleScene — 상태 변수·_ready·_process·입력·카메라·칸 고르기·_refresh·_travel)이 모듈을 하나씩 갖는다 — 모듈은 RefCounted, 씬 상태는 `s.<변수>`.
  hud = scene_hud.gd(_build_ui·초상 카드·레벨 업 표·창 토글·탐험 탭 버튼) · aim_ui = scene_aim.gd(미리보기 계산·대상 막대·확정) · explore_ui = scene_explore.gd(탐험 칸 행동·다가가기·WASD) ·
  dialog_ui = scene_dialog.gd(대화·판정 창·조사·전리품·상점) · flow = scene_flow.gd(세계 올리기/내리기·캠프·전투 시작·보스 등장·AI 턴·휴식·저장/불러오기) ·
  turn_ctl = scene_turns.gd(_advance·수동 턴제·턴 끝·전투 걸음·모아 시전) · act_ui = scene_actions.gd(단축 막대 행동·칸 실행·칸 정보) · capture = scene_capture.gd(캡처 인자). 바닥 표시 highlights.gd, 레벨 업 화살표 level_arrow.gd.
  이름 문자열(call_deferred)·다른 파일이 부르는 함수는 씬에 둔다. 고친 뒤 `tools/scene_smoke.gd` 해시로 전후 비교.
- 메인 메뉴(2026-12-20, 옛 title_screen 대신): scenes/ui/main_menu.gd — 맵 인자·저장 없이 켜면 battle_scene._ready가 CanvasLayer 100에 띄우고 chosen을 기다린다.
  처음 = 밝은 위 화면(칼레단·해시계탑) + 로고 + '아무 곳이나 누르세요' → 누르거나 키 = 그림이 2.8초 동안 아래 닻의 방으로 내려가고(art.pan 0 → 1) 왼쪽에 단추:
  이어하기(가장 최근 저장)·새 게임(화면을 덮는 난이도 화면 scenes/ui/difficulty_screen.gd — 세 폭 가운데 하나를 고르면 늘 tithe_cells에서 배움 카드와 함께 시작, 건너뛰기 없음 2026-12-26)·불러오기(저장 창)·설정·제작진·나가기(웹 없음). 단추는 틀 없는 글(menu_panels.style_line — 저장이 없으면 이어하기·불러오기는 숨김). 난이도 그림은 assets/title/diff_story·diff_normal·diff_hard.png(세로)를 넣으면 저절로 쓰고, 없으면 key_art를 잘라 물들인다. 패널은 scenes/ui/menu_panels.gd(오른쪽 큰 틀, 단추 모양 style_button).
  설정 = 언어·소리 크기·전체 화면(scenes/ui/game_settings.gd — user://settings.cfg, battle_scene이 시작 때 apply, --lang 인자가 앞선다) + 개발용 '맵 골라 들어가기'(캠프 빼고 전부). 제작진 = SRD 저작자 표시(spells.json attribution 그대로)·글꼴·엔진.
  그림 scenes/ui/title_art.gd: 640×360 SubViewport(가장 가까운 점 확대, 화면을 덮게)로 사용자 일러스트를 도트로 옮긴 한 장 assets/title/key_art.png(640×960)을 본다 — pan 0 = 위 0~360, 1 = 아래 600~960(layout.json drop), 3.4초.
  움직임: 그림 셰이더 BASE_SHADER가 anim_mask.png를 읽음(R 폭포 밝은 띠가 아래로·G 가로 1~2도트 흔들림 — 나무 잎·들풀·깃발·B 밝은 물 반짝임 — 바다·웅덩이, 밝기 변화는 몇 단계로 끊음) + 해 빛살(RAYS_SHADER)·해/등불/횃불/닻 빛(더하기 맥박·깜박임)·새 떼·떨어지는 잎·폭포 물보라·빛줄기 먼지·닻과 횃불 불티·왼쪽 안개(FOG_SHADER).
  자리(해·등불·횃불·닻·안개 띠·잎 상자)는 layout.json. 메뉴 상태에서 왼쪽 어둠 띠(main_menu shade), '아무 곳이나 누르세요' 뒤 옅은 어둠 띠. 그림 굽기 tools/art/make_title_pixel.py(ART_DIRECTION 3절).
  캡처 `--title`(--shot과 함께 메뉴를 찍음) `--title_menu`(아래 화면) `--title_pan=<0~1>` `--title_descend_at=<프레임>` `--title_panel=new|options|credits|dev`.
- 화면 UI는 BG3 배치를 참고한다: 하단 단축 막대(scenes/ui/hotbar.gd — 초상·무기 세트·오른쪽 버튼은 칸 틀과 윗선·아랫선이 같음(_lane·_sync_band), 맨 아랫줄은 탭만, 오른쪽 버튼 = 전투 턴 종료(모래시계)·탐험 캠프(긴 휴식), 은신은 공용 행동 '숨기'(회색 — 탐험 중 은신 켜고 끄기, 켜지면 칸 선택 표시), 오른쪽 메뉴 칸과 아랫선 같음), 왼쪽 세로 파티 초상(옆 상태 아이콘 scenes/ui/status_icons.gd — 그림 = 상태 데이터 icon(assets/statuses, 202개 전부 — 2026-12-14), 대상 막대 칩·캐릭터 창 상태 줄도 같은 그림(icon_rect), 집중 주문이 맨 앞, 풀이 = 상태 이름 + 남은 턴, 최대 5개), 위 이니셔티브 초상 줄(scenes/ui/turn_order_bar.gd — 지금 차례 금테, 다음 라운드 합류 대기자 TurnManager.pending()은 구분선 뒤에 흐리게), 오른쪽 위 원형 미니맵, 캐릭터·소지품 창(I — scenes/ui/character_sheet.gd: 위 탭 소지품(파티원 나란히)·캐릭터·주문서, 왼쪽 종족·클래스·능력치·상태·저항·특성, 가운데 장비 칸·방어도·무기별 명중/피해, 오른쪽 검색·정렬(최신·가치·무게·유형)·소지품 칸·무게 막대. 장비 카드에 비교 줄(scenes/ui/equip_compare.gd — 명세로 임시 캐릭터 둘을 만들어 방어도·명중·피해·숙련을 엔진 그대로), 칸 메뉴에 버리기(Interact.drop_on_ground — 발밑 떨어진 물건 무더기)·묶음 전부 넘기기/캠프로/버리기. 모든 동작은 누르면 나오는 메뉴로도 된다 — iPad).
  소지품 칸을 한 번 누르면 아이템 카드(scenes/ui/item_card.gd — 테두리·이름 = 등급 색 ui_style.RARITY_COL: 일반 무색·고급 초록·희귀 파랑·매우 희귀 분홍·전설 노랑, 칸 바탕은 rarity_deep), 두 번 = 메뉴. 효과 글 = item_effect_text.lines(착용) + item_use_text.lines(쓰는 아이템: 마시기·던지기·화살·바르기·뿌리기·두루마리·보급품 — 2026-12-11), notes_ko(작업 메모)는 보이지 않는다.
  착용 효과 글은 scenes/ui/item_effect_text.gd 하나가 equip 키 전부를 한·영으로(카드·툴팁 공용). 마법 장비의 notes_ko는 변환 메모라 카드에 안 보인다. 카드 크기는 다음 프레임에 한 번 더 맞춘다(줄바꿈 높이).
- 살펴보기(2026-12-08, BG3 툴팁 속 용어): 설명 글은 Label 대신 scenes/ui/term_text.gd(RichTextLabel — show_text·make)로 쓰면 고유명사에 밑줄 링크(scenes/ui/glossary.gd link —
  상태·표면·용어·무기 속성·무기 액션 이름과 aliases, 한국어는 낱말 앞 경계만·뒤 조사 허용, 영어는 낱말 단위, 한 글자 이름·피해 종류 이름은 빼고, 정확히 가리킬 땐 Glossary.mark 토큰 → 기본 툴팁엔 Glossary.plain).
  T 키·화면 위 [살펴보기] 단추(오토로드 TermInspect — 설명 글이 보일 때만 뜸)로 모드를 켜면 링크를 눌러 풀이 카드, 카드 속 말도 눌러 겹쳐 연다(최대 4겹), 카드 밖 = 닫기, T·Esc = 끄기.
  글이 아닌 것(상태 칩·주문서 칸)은 TermText.attach(칸, 키). 풀이: data/rules/glossary.json(손으로 쓴 ko·en — 상태 90·표면 24·용어 49), 없으면 Glossary.auto_condition(효과 데이터), 주문은 행동 설명(레벨·사거리·주사위).
  쓰는 곳: 아이템 카드·행동 설명 카드(battle_scene info_body)·레벨 업·캐릭터 생성 글·살펴보기 창 줄·캐릭터 창 상태 칩·주문서 칸. 수동 턴제는 B로 옮김(사용자 결정).
  글보다 고르기가 먼저인 단추(생성 화면 외형 카드·색)는 메타 `pick_only`를 달아 살펴보기(T) 중에도 눌린다(2026-12-24).
  단추·모든 창(2026-12-18): [T 살펴보기] 단추는 화면 위가 아니라 가장 최근에 보인 설명 글(TermText)을 감싼 카드(PanelContainer) 오른쪽 위에 작게 붙는다(term_inspect.gd — 카드가 화면 밖이면 안쪽, 앵커가 없으면 위 가운데). 툴팁이 떠 있을 때 T = 그 툴팁을 풀이 카드로 고정(TermInspect.open_text — 첫 줄 제목, 나머지 TermText), 켜진 상태에서 툴팁 있는 칸(위로 4단계 부모까지)을 누르면 고정 — 글이 Label·툴팁뿐인 창에서도 T가 된다.
  색·틀은 scenes/ui/ui_style.gd 하나로(어두운 갈색 바탕, 청동·금 테두리, 둥근 모서리, 채도 낮춘 색, 제목 명조체). 새 화면도 이 스타일을 쓴다.
  틀 그림은 scenes/ui/ornate_box.gd(StyleBox — kind window·tooltip·slot·pill·bar·fill·sep). **2026-12-23부터 먹선 화풍**(docs/art/INK_STYLE.md UI 틀): 먹선 + 나무 띠 + 모서리 쇠판(corner_plate)·못(stud)·가운데 못판(knot)·제목 옆 쇠 막대(bar_arm). 사각형만 그려 틀 하나 = 그리기 한 번. 부르는 쪽은 그대로. panel()·slot()·pill()·bar_*()·테마 구분선·스크롤바·글 입력칸이 모두 이것을 돌려준다 — StyleBoxFlat을 새로 만들지 말고 이 함수들을 쓴다(덮어쓸 때는 duplicate()).
  그리기는 틀 하나 = 삼각형 목록 하나(batch_begin·batch_flush — 다각형·매끈한 선은 그리기 호출이 하나씩이라 둥근 단추 하나 7~30번이었다, 2026-12-20 렉 줄이기 5차). 새 도형도 _add_rect·_add_poly·_add_polyline으로 그리고, 밖에서 gold·vine·knot을 부를 때도 batch_begin·batch_flush로 감싼다. 칸·막대 틀은 사각형만(_vgrad_rects·_frame_rects).
  장식 부품 scenes/ui/ornate_parts.gd: 쇠 막대 제목(S.section — 창 안 소제목), 메달 탭 + 받침(캐릭터 창 위 가운데 소지품·캐릭터·주문서), 능력치 배지(ability_row — 내성 숙련 육각·주문 능력 별).
  캐릭터 창: 왼쪽 열 scenes/ui/sheet_left.gd(종족 → 클래스 인장 → 하위 직업 → N레벨 클래스 → 능력치 → 상태·저항·주목할 만한 특성 목록), 소지품 칸에 금화도(묶음 통째로 옮김), 무게 막대 = LoadBar(운반량·무거움·매우 무거움 눈금), 가운데 전신 = scenes/ui/doll_stage.gd(탐험 화면 도트 인형 doll_rig, 장비 그대로 — 파티 보기 열도).
  BG3식 정리(2026-12-06): 메뉴는 오른쪽 아래 세로 아이콘 칸(scenes/ui/menu_dock.gd — 캐릭터 I·주문 K·일지 J·지도 M), 미니맵 아래 둥근 아이콘(HP H·턴제 B·강조 G), 탐험 중 상태 글 없음(레벨·경험치·골드·영감은 캐릭터 창).
  텍스트 기록 창 없음(2026-12-06 — 규칙 기록 roll_log 글은 시험·sim용으로 그대로). 결과는 화면 알림(scenes/ui/notify_feed.gd): 오른쪽 = 획득(EventBus.on_item_gained ← Interact.gain — 줍기·전리품·대화·상점·주문, 파티 안 넘기기는 give라 없음)·일지 갱신·저장,
  위 가운데 굵은 글 = 경험치(on_xp_gained, 합침)·레벨 업 가능·레벨 업!, 단축 막대 위 가운데 = 실패 이유(_notify·못 쓰는 행동). 레벨 업은 왼쪽 초상 노란 위 화살표(scene_hud._level_badge) → 레벨 업 창(재주 단계는 scenes/ui/level_up_feat_page.gd — BG3식: 왼쪽 재주 목록(능력치 향상도 재주 하나, 못 고르는 것 자물쇠)·인형 자리에 설명 창(능력치 − 값 + 배정 k/n, 숙련·무기·주문·기법 고르기 k/n, 다 안 하면 "선택 보류 중!"), 캡처 `--level_step=feat:<재주>`; scenes/ui/level_up_window.gd — 생성 화면 배치: 첫 단계 '레벨 업' = 지금 직업 바로 올리기(큰 인장·얻는 것 칸 — 체력·특성·숙련·슬롯·주문·고를 것), 멀티클래스는 왼쪽 위 + 버튼 → 고르기 창(mc_open, 캡처 `--level_mc`)·하위 직업(인장 아이콘 scenes/ui/crest_icon.gd — 클래스 데이터 subclasses[].glyph, 생성 화면 직업·하위 직업도)·기능 선택·재주·주문(아는 주문형·주문서형만)·확인, 규칙 scripts/rules/level_up_plan.gd(이미 가진 고르는 기능이 count_by_level로 늘면 늘어난 수만 묻고 keep 뒤에 붙임 — 배틀 마스터 기법 등) → Progression.next_spec extra subclass·choices·learn_cantrips·learn_spells·swap_spell(아는 주문 하나 바꾸기 — 주문 단계 맨 위, 2026-12-13)·prepare(준비형·주문서형 '주문 준비' 단계 — LevelUpPlan.prepare_gain, 2026-12-13)·asi_pick, 캡처 `--xp= --level_win[=클래스] --level_step=`).
  레벨 업 선택지·설명 카드(2026-12-18): 고르는 기능의 선택지 이름·설명·아이콘은 scenes/ui/choice_info.gd 하나로(재주·주문·무기 액션·숙련/전문·option — option은 data/rules/choice_options.json(id `<그룹>__<선택지>`, 그룹 = 기능 id에서 끝 _N 뺀 것, name·desc ko/en·glyph) → requires_cap으로 열리는 기능 → 능력 태그 이름 → 피해 종류 순, 못 찾으면 found=false). 기능·주문·준비 단계는 인형 자리에 설명 카드(scenes/ui/level_up_detail.gd — 처음 누르면 설명만, 같은 칸 다시 누르면 고르기/빼기), 개요·요약·'새 특성' 칩의 아이콘을 누르면 전투 화면과 같은 행동 설명 카드(scenes/ui/info_card.gd — ActionInfo.describe를 popup, 바깥 누르면 닫힘). 캡처 `--level_sub=<하위 직업>`(배틀 마스터 기법 등).
  손맛(2026-12-06 검토 P1·P2): 못 쓰는 칸 흔들기 hotbar.shake·상자 S.slot_off/slot_pressed/pill_pressed, 패배 화면 scenes/ui/defeat_screen.gd(캡처 `--defeat_win`), 전환 페이드·지역 이름 scenes/ui/screen_fade.gd(캡처 `--fade=1`),
  Esc = close_top_window, 따라오는 HP 막대 scenes/ui/hp_bar.gd(대상 판 피해 미리보기·☠ 처치 가능 — preview damage, 주문도 Spellcasting.preview targets[].damage — 내성 주문은 실패 피해·저항 반영, 2026-12-12), 피해 숫자 vfx._text_fx(튀어 오름·비켜 쌓기), 마지막 적 vfx.finale(멈칫·느린 화면 → 승리 배너 페이드).
  흰 번쩍(actor_view FLASH_WHITE), 상태 이상 이름 글 vfx._cond_text, 고른 행동이 쓸 자원 깜박임(hotbar set_blink), 올려 쓰기 = 레벨 주문을 고른 뒤 단축 막대 위 슬롯 레벨을 누름(SpellSlotPips — 로마 숫자 + 회색 칸 안에 파란 네모 두 줄(2026-12-13 사용자, BG3식), level_pressed → hotbar._pick_slot → 시전자 meta slot_pick {spell, level} → Spellcasting.with_pick이 opts.slot으로, 한 번 쓰면 풀림 — 반응·두루마리엔 안 씀), 주사위 누르면 건너뜀(dice_roll.skip), 파티가 못 보는 적 턴은 쉼 0(_party_sees),
  보스 = 데이터 xp_category boss·miniboss(Vfx.is_boss — 등장 연출 scene_boss.gd, 위 큰 막대 scenes/ui/boss_bar.gd, 처치 finale(boss), 캡처 `--boss=<생물>`),
  죽은 적 그늘색 가라앉힘(actor_view DEAD_SHADE)·쓰러진 아군 사망 내성 점(Hud._death_dots), 마우스 올림 정보 = 칸 옆 상자 하나(칩 + 글, 대상 판은 이름·HP·상태).
  색 표 단일 출처 = ui_style(DAMAGE_COL·SCHOOL_COL·RARITY_COL·school_deep·rarity_deep·SCREEN_*·ACCENT), 이름 = UiText(damage_name·ability_name).
  전투 시작 = 배너(전투 시작!·기습!·기습당했다!) + 우선권 줄(scenes/ui/initiative_intro.gd — 턴 순서 초상·이니셔티브 숫자·기습 딱지, scene_flow._combat_intro). 캡처 `--give= --xp= --notify_err=`.
  큰 알림·우선권 줄은 큰 창(notify.blocked)·반응 창(init_intro.busy)이 떠 있으면 숨고 시간도 멈춘다. 체력 막대는 도트 단위로 그리고 겹치면 위로 비킨다(actor_view Hud.stack, tests/test_hud_stack.gd — 2027-01-02).

  주문 즐겨찾기 Actions.favorites(단축 막대 맨 앞, 주문서 ★), 화면 크기 바뀌면 battle_scene._on_viewport_resized. 캡처 `--fav=주문,주문`(--spellbook과), `--resize=WxH --resize_at=<프레임>`.
  연출 캡처(몬스터 행동은 `--do=monster:<행동 id>@x,y --monster=<id> --map=test_arena`, 아이템·행동 키는 `--do=act:<키>@x,y --give=<아이템>`(행동하는 캐릭터에게도 하나), 시트는 godot `--fixed-fps 30` — docs/tech/fx.md): `--do=<행동>@x,y --do_by=<생물> --do_from=x,y --do_at=<프레임> --shots=f1,f2,... --sheet_scale=0.5`(한 장 시트), `--roll=anim`(판정 주사위). 범위 주문 피해 숫자는 고리가 닿을 때(vfx._delay_for).
- 테스트 공간·디버그 패널(2026-12-14): 맵 data/maps/sandbox.json(시작 화면 '테스트 공간' — 허수아비 training_dummy 5개(AC 10·HP 999·이동 0·행동 없음·시야 0이라 먼저 덤비지 않음, 공격하면 전투)·풀밭·물·2단계 턱·기름통 2).
  scenes/ui/debug_panel.gd — F1 또는 왼쪽 위 DBG 단추(sandbox에서, 다른 맵은 `--debug=1`일 때 단추; F1은 어디서나), scene_hud._build_ui 끝에서 DebugPanel.attach → s.debug_panel.
  위: 고른 캐릭터 줄·대상 고르기(파티 + 비파티)·전투 시작/끝. 탭: 캐릭터(레벨 업 = 다음 레벨 경험치를 채우고 레벨 업 창, 최대 레벨 경험치, 완전 회복 = 보급품을 채워 긴 휴식, 짧은 휴식, 턴 행동 다시 채우기, 금화, HP 1, 파티 무적·허수아비 불사 — on_hp_zero prevented) ·
  아이템(무기·갑옷·아이템 찾기 → Interact.gain ×1·5·20) · 주문(찾기 → 고른 캐릭터 spells에) · 소환(MonsterFactory.spawn → 가까운 빈 칸, 적/중립, 전투 중이면 다음 라운드 합류, 대상·전부 지우기) ·
  상태·표면(상태 10턴 걸기/풀기, 표면·구름 반지름 1 놓기·반지름 2 지우기, 피해 5·20·100 유형별 Resolver.apply_damage, 회복 10) · 효과·동작(pixel_fx 이름·area/cone/line 범위 → vfx.demo, 인형 동작 키 → actor_view.play_motion, 모든 동작 차례로) · 기록(받은 피해 줄·합계).
  함정·장치 탭(scenes/ui/debug_traps.gd): 함정 견본 8(화살·가시 발판·낙석·화염 분사구·독가스·잠의 룬·덫줄·기름 단추 — 맵 traps와 같은 형식, 수치는 시험용)·물체 견본 4(기름통·잠긴 상자 DC 15/25·나무 상자) →
  단추 뒤 맵 칸 누르기(패널이 숨고 battle_scene._unhandled_input이 debug_panel.picking으로 넘김, Esc 취소), '발견된 상태로 놓기', 맵 함정 목록에서 발동(대상이 일으킴)·다시 장전·지우기·모두 발견.
  함정 그림 scenes/battle/map_traps.gd(_refresh마다 sync): 숨은 함정은 안 그림, 발견·발동·해제된 함정만 키트 그림 art(장전)·art_spent(발동 뒤, 맵 스키마), 해제는 흐리게.
  규칙 판단은 하지 않고 엔진 함수만 부른다. 점검 `godot --headless --path . -s res://tools/debug_panel_check.gd -- --map=sandbox --fast`, 캡처 `--map=sandbox --create=0 --debug_win=<탭 번호>`. sandbox에서 `--autoplay`면 허수아비 불사를 끈다(끝나지 않는 전투).
- 입력은 '미리보기 → 확정' 상태기계 하나로 처리한다. 여러 대상 주문은 BG3식으로 대상을 하나씩 모아 다 차면 시전(Enter·[시전]으로 먼저, Spellcasting.target_plan). 마우스는 올리기 = 미리보기(대상 막대·확률), 클릭 = 실행, 우클릭(끌지 않음)·Esc = 취소, 우클릭 끌기 = 화면 이동. 키(BG3식, 자리 키 physical_keycode — 한글 입력 상태에서도): WASD 탐험 중 고른 캐릭터 직접 걷기, 전투 중엔 내 차례 파티원이 키 한 번에 1칸(두 키 = 대각선, 이동력·기회 공격은 클릭 이동과 같다 — scene_turns._combat_step, 2026-11-30), 방향키 = 화면 이동, 1~0 단축 막대 칸, Space 턴 끝, T 살펴보기(설명 창의 밑줄 친 말 풀이 — TermInspect), B 수동 턴제 켜고 끄기(적 없는 턴제 — 적이 알아채면 진짜 전투), Z 점프, V 밀치기, H 모든 HP 보기·G 상호작용 물체 강조(켜고 끄기 — iPad 키보드라 누르고 있는 Shift·Alt를 쓰지 않는다, 미니맵 아래 같은 버튼), I·C 캐릭터, K 주문, J 퀘스트 일지, M 큰 지도. 터치는 첫 탭 = 미리보기, 같은 곳 두 번째 탭 = 실행, 길게 누르기 = 정보, 드래그 = 화면 이동, 핀치 = 확대.
  칸 고르기: 자연 지형은 그려진 비탈로(View3D.pick_drawn — 정수 높이 기둥으로 고르면 비탈에서 이웃 칸이 잡혀 명령이 씹혔다), 터치 두 번째 탭은 첫 탭 36px 안이면 실행(InputRouter.sticky). 원거리 공격·던지기·주문을 고르면 사거리 테두리(가리지 않는 흰 둥근 네모 — Highlights._range_ring), 벽·지형에 막히면 확률 밑 '가로막힘'(2026-12-06).
  이동·도약·밀치기 경로는 흰 선(걷는 길 = 칸 가운데를 둥글게 이은 곡선, 도약 = 점선 호)이고 도착 칸만 칸으로 칠한다(highlights.gd _path_line — 미리보기 path·path_from·jump, 2026-12-01).
  행동을 고르면 단축 막대 위에 설명 카드(scenes/ui/action_info.gd — 툴팁과 같은 글)가 떠 있다(마우스 올리기 대신). 터치면 자신 대상 행동도 첫 탭 = 고르기·카드, 같은 칸 다시 탭 = 실행. 고른 칸 다시 누르기·× = 취소.
  창·버튼은 터치 → 마우스 흉내로 받고(project.godot), 맵 입력 상태기계는 흉내 낸 마우스를 버린다.
  터치 끌기(2026-12-18): Godot ScrollContainer는 단추(STOP) 위에서 시작한 끌기로 스크롤하지 않아 오토로드 TouchScroll(scenes/ui/touch_scroll.gd)이 손가락 밑 가장 안쪽 스크롤 영역을 직접 움직이고(10px 넘으면 시작, 위에 뜬 CanvasLayer 우선), 끌기 중·뒤의 흉내 낸 마우스는 삼켜 단추가 눌리지 않는다. 맵(InputRouter)은 맵에서 시작한 손가락의 끌기·떼기를 창 위로 넘어가도 battle_scene._input에서 받고(tracking), 첫 손가락(index 0)이 새로 닿으면 남은 기록을 지운다(떼는 신호를 놓쳐 다음 터치가 핀치로 잡히던 문제), 핀치 뒤 남은 손가락 = 이동, 취소된 터치는 탭이 아님. tests/test_touch_scroll.gd.
  글꼴에 없는 기호 금지(2026-12-18): 웹·iPad에는 대체 글꼴이 없어 NotoSansKR에 없는 글자(⟲ ✕ ☠ ⚔ 등)는 이상한 문양으로 나온다 — tests/test_font_glyphs.gd가 코드 문자열·데이터 글을 글꼴과 대조. 돌려 보기 단추는 그린 둥근 화살표(scenes/ui/rotate_button.gd — make(±1)), 닫기는 ×.

## 큰 지도 창(2026-12-11)

- scenes/ui/map_window.gd — M 키·메뉴 칸 지도 버튼, Esc로 닫힘(battle_scene.close_top_window 목록). 캡처 `--map_win=1`.
- 지금 맵의 가 본 칸을 칸 1개 = 1화소 이미지로 만들어 확대(가장 가까운 화소), 안 가 본 곳은 옅은 안개 판. 칸 색은 미니맵과 같은 Minimap.cell_color.
- 위에 발견한 장소 이름(discoveries 구역 가운데)·일지 표시·찾은 길잡이 지점(금빛 고리 + 이름)·파티 점. 확대 휠·+/−·맞추기, 끌기로 옮김(터치도).
- 오른쪽 목록 = 찾은 길잡이 지점(지금 맵 먼저, 맵별). 지점(목록 또는 지도 위)을 누르면 빠른 이동: 같은 맵은 MapReveal.teleport, 다른 맵은 battle_scene._travel(맵, "wp:<id>").
  못 가는 때(전투 중·적이 알아챔/6칸 안에서 봄·쓰러진 동료)는 목록 위에 까닭 글, 버튼은 꺼짐.
- 미니맵도 가 본 칸만 그리고, 파티 칸이 바뀌면 MapReveal.update를 부른다(전투 중 기록 — 탐험 중은 exploration도 부름).
- 길잡이 지점을 찾으면 화면 알림(EventBus.on_waypoint_found).
- 아이템 아이콘: `ui_style.item_icon` → `pixel_icon` = 48×48 도트 아틀라스(assets/icons/items.png + items.json — tools/icon_bake.tscn이 굽는다) 칸의 AtlasTexture. **장비 = 입은 모형 사진**(tools/gear_camera.gd, docs/art/GEAR_DESIGN.md), 소모품 = 종류 틀(icon_paint.gd 32칸 그림을 48칸으로).
  아틀라스에 없는 새 장비는 바탕 모양의 칸, 새 소모품은 실행 중 icon_paint.paint_id, 시체(icon_path)·그래도 없는 것은 옛 그림(assets/items, icon_focus 잘라내기). 프로젝트 기본 필터가 nearest라 칸 크기로 늘려도 도트가 선다.
  명암(2026-12-23): scenes/ui/icon_tone.gd — doll.gdshader와 같은 7단, 쇠(채도 낮은 색)는 하늘·지평선 띠, 테두리는 오른쪽·아래에만 제 색 그늘(`icon_paint.look` "soft"). 이어 붙인 막대(활대·곤봉)는 rod_cells를 모아 _fill 한 번에(마디 그늘 방지).
  아이템 그림에는 ui_style.icon_material(채도 낮추기)을 씌우지 않는다. 단축 막대 무기 칸도 item_icon.
  소모품 그리기: icon_paint.gd = 엔진(법선 도형 ellipse·rect·rod·poly, bevel·ridge·glint·outline) + 종류 틀(물약·두루마리·던지는 것), 음식 icon_food.gd.
  물약 = 병 몸통 법선(공·통·원뿔) + 두꺼운 유리 둘레·빈 속·액체·수면·반사광·흰 반달 빛(icon_paint.flask·vessel — 기름·산·독 병도).
- 등급 표시(2026-12-25): 칸 = `ui_style.item_slot(등급)`(테두리 + 옅은 바탕) + `rarity_mark.gd` 마름모 1~4개(색을 못 가려도 읽힘). 소지품·장비·전리품 칸.
- 장착 전후(2026-12-25): 아이템 카드 아래 `wear_preview.gd` — 지금 모습 › 장착하면(Cutout.look_with로 장비를 바꾸지 않고 잰다, 누르면 돌아감). 반지는 손을, 목걸이는 초상의 목 자리를 크게(`trinket_preview.gd`). 글이 길면 카드 오른쪽에 세로로(item_card.fit). 전설은 내력 한 줄(gear_designs story). 캡처 `--give=<id> --sheet=1 --card=<id>`, 전리품 창 `--loot=<id,…>`(가까운 상자에 담아 연다), 창 크기는 `--` 앞에 `--resolution 1180x820`.
- 획득 알림: 희귀 이상 장비는 그림을 48도트로 키우고 등급을 적는다(notify_feed._grand — 0.3초), 전설은 화면 위 큰 글에 이름도.
- 은신 중 적 시야 원뿔(highlights.gd _explore_marks)은 본체가 보이는 적만 — scenes/battle/cone_view.gd(파티가 볼 수 있고 화면 안, 묶음이 바뀌면 다시 그림). 그림만 숨기고 발견 판정은 그대로.

## 컷신 (2026-12-24 — 스테이지 개별화)

- 데이터 `data/cutscenes/<id>.json`(cutscene_v1), 규칙 쪽 scripts/rules/cutscenes.gd(언제·한 번만 — 플래그 `cut_<id>`), 화면 scenes/battle/scene_cutscene.gd(줄 하나의 키는 머리말).
- `on`: arrive(맵 첫 도착)·zone(구역 첫 진입)·flags·combat. 클릭·터치·Space = 다음 줄, Esc·단추 = 건너뛰기(끝 상태는 똑같이 남는다). 화면이 없거나 빠른 실행이면 결과만 남긴다.
- `hush: true`는 온 소리를 죽인다(끝나면 되살림 — 호박 평원 도착). `mover: {id: {show·speed·drop·slide·amount}}`로 배경을 움직인다.
- 캡처: `--cutscene=<id> [--cut_step=<n>] --create=0`.

## 일지·상점·대화·일러스트 (2026-12-25 — 개선 기획)

- 일지 두 단(journal_window — 왼쪽 목록, 오른쪽 내용): 퀘스트 · 사람들 · 소식 · 이름의 책. 퀘스트 하나를 따라가면(`quest_track.gd`) 작은 지도와 화면 가장자리에 표시. 캡처 `--journal=people|news|names|<퀘스트>`.
- 소매치기 창은 훔칠 것과 난이도를 먼저 보인다(캡처 `--steal`). 상점은 선물·되사기·마법 진열이 갈린다. 소지품 창 [재료 섞기]는 craft_window(캡처 `--sheet=1 --craft=1`).
- 대화 선택지가 넘치면 목록만 스크롤한다. 종이 울릴 선택에는 해시계 표시(`weighs`). 귀한 물건을 얻으면 item_reveal이 한 번 크게 보여 준다.
- 장면 일러스트(plate_view.gd — 2026-12-27 화면을 덮고 대화창은 그 위에 남게 바꿈, 자리 data/content/plates.json, 기획·프롬프트 `docs/art/ILLUST_PLAN.md`):
  그림 `assets/illust/<id>.png`(720×480도트)가 있을 때만, 이야기마다 한 번. 판은 scene_hud가 대화창 뒤에 하나 만든다. `at` = `<대화>:<노드>` 또는 `cutscene:<id>`(그 컷신 줄에 `"plate"`가 있어야 한다).
  1.1초 그림만 보이고(`cover`가 대화창·서술 띠를 감춤, 누르면 바로) 대화가 닫히거나 `off` 노드·다음 그림에서 걷힌다. `pan` = 남는 가장자리로 흐름(−1~1), `air` = plate_air.gd, `<id>_front.png` = 앞 그림.
  `cast` = 파티원의 지금 모습(doll_rig, 그림과 같은 도트)을 그림 위에 — who `leader`·`party1~3`·story_id, `at` 발 자리, `tint` 빛 색. 대화창이 덮는 자리(`TALK`) 밖에만(시험 test_music_plate.gd).
  캡처 `--plate=<id>`, 그림 없는 자리까지 구도 틀로 보기 `--plate_guide`.
- 우두머리 등장(scene_boss.gd, data/content/boss_intros.json — 한 줄·동작·plate): 띠·다가가는 카메라·동작·이름. 전투는 그대로 흐르고 누르면 끝난다. 새 우두머리는 한 줄을 더한다(시험이 잡는다).
- 설정: 소리·음악·화면 흔들림 막대(game_settings.gd에 저장).

## 대화 글·나레이터 상자 (2026-12-25 — 지침 docs/story/VOICE_GUIDE.md)

- **표기는 하나**: 노드 글은 `서술 「말」 서술`(영어는 `Narration. "Speech."`). 선택지는 그대로 내뱉는 말이라 「」 없이, 행동은 `(괄호)`로. `*서술*`은 쓰지 않는다. `scenes/ui/talk_text.gd`가 서술을 흐린 색, 말을 밝은 색으로 나눠 칠한다.
- 기술 이름(`[설득]`)은 데이터에 적지 않는다 — 화면이 `skill`을 보고 붙인다. 숨은 판정으로 알아챈 덕에 열린 선택지는 `Dialogue.options`가 `noticed`를 달아 주고 화면이 `[통찰]`처럼 앞에 붙인다. 남의 이름 꼬리표(`[토르방]`)는 그 동료가 나선다는 뜻으로만 쓴다.
- 대화가 전투나 상점으로 이어져도 도착한 노드의 글을 먼저 보여 주고, 창을 닫을 때 전투·상점을 연다(`Dialogue.choose`의 `entered`).
- **나레이터 상자** `scenes/ui/narration_box.gd`: 조사·자물쇠·함정·레버의 결과를 아래 가운데에 한 문장씩. 누를 때까지 머문다. 게임은 멈추지 않고 대화창이 떠 있으면 기다린다. 부르는 길은 `EventBus.on_narrate(text, title)` 또는 `hud.narration.tell`.
- **대화창** `scenes/battle/dialog_pages.gd`(2026-12-26, 사용자가 고른 모양): 초상(150×175)이 창 위로 튀어나오고 이름판이 붙는다. **서술은 화면 위 가운데 띠**(`caption`), **말은 아래 창** — 자리로 가른다. 서술이 나오는 동안 아래 초상과 하던 말은 어둡다.
  글은 `TalkText.pages`가 문장으로 자른 것을 `TalkText.turns`가 **말하는 사람마다 한 차례**로 묶는다(네 문장까지는 문장마다 줄을 바꾸고, 넘으면 이어 쓴다. 말이 230px를 넘으면 그 안에서 굴림). 크기 16.
  초상은 `이름: 「말」`의 이름으로 파티·맵의 생물을 찾는다(`_find` — "토르방"도 "토르방 하르크"로). 못 찾으면 초상 없이 이름판만. 표정은 말에 단 표식(`[grin]`…, TalkText.MOODS) → 어조(TONE_MOOD) → 노드 `pose`(POSE_MOOD) → 담담한 얼굴(다쳤거나 모습 데이터에 mood가 있으면 그 얼굴). 노드를 열 때 나올 얼굴을 미리 그리고, 덜 그려졌으면 하던 얼굴을 둔다(`Portrait.pending`).
- **편지 창** `scenes/ui/letter_view.gd`: `[letter]` 글을 양피지(`assets/ui/letter/paper.webp`, 굽기 `tools/art/letter_paper.py`)에 전문을 펼친다. 대화창과 나레이터 상자가 하나를 함께 쓴다. ` / ` = 문단, 문단 끝 `. — 이름` = 오른쪽 서명, `[del]` = 줄 그은 글. 화면 오른쪽 위 ×(편지지 위에는 두지 않는다)·바깥 누르기·Space·Esc로 닫고, 대화에서는 [편지 다시 펼치기]로 또 본다. 건너뛰면 펼치지 않는다.
  누르기·Space·Enter·→ = 쓰는 중이면 마저 쓰고, 다 썼으면 다음 차례. [건너뛰기] = 선택지까지 한꺼번에, 숫자키 1~9 = 선택. 선택지는 마지막 차례 뒤에만 나오고 잠깐(GUARD) 누름을 안 받는다. 이미 읽은 글로 돌아오면 바로 선택지. 나레이터 상자·컷신 자막(scene_cutscene)·에필로그는 한 문장씩 갈아 끼운다.
- **호감도 알림** `scenes/ui/favor_feed.gd`: 파티 초상 오른쪽에 얼굴·이름·화살표(말 1·일 2·큰일 3개), 2초, 같은 사람은 합침. 대화창 위에 그린다. 막대 `bar(점수)`는 동료 창(sheet_left)·일지 '사람들'이 같이 쓴다.
- **타자** `scenes/ui/type_label.gd`: `play(쪽, 말하는 이, keep = 이어 쌓기, lead = 줄 앞 글)`·`finish()`. 크기는 어디서나 그 자리의 보통 크기(대화 16·나레이터 14). 서술은 송명체, 말은 본문 글꼴. 문장부호에서 쉰다. 글자 소리는 `scenes/audio/talk_voice.gd`(코드로 만든 소리 — 말하는 이마다 높이가 다름).
- **글자의 연기** `scenes/ui/talk_fx.gd`(RichTextEffect): 표식 `[shout] [shake] [tremble] [whisper] [slow] [drop] [fade] [wave] [red] [gold] [b]`. 쓰는 법은 지침 0.2-1, 새 표식은 `TalkText.TAGS` + `tools/story/revise.py` TAGS. 화면이 아닌 곳(기록)은 `TalkText.plain`.
- 설정: 글자 속도(0이면 한꺼번에)·글자 소리·화면·글자 흔들림(0이면 안 떨림). 캡처 `--dialogue=<물체·사람 이름> --page=<n>`.
- 장치 글 `scenes/ui/device_text.gd`: 레버·자물쇠·함정의 성공·실패 글. 새 장치의 판정 글은 여기에 더한다.


## 배움 카드 (2026-12-26, 화면 전체 2026-12-28)

- 그 상황이 처음 왔을 때 규칙 하나를 화면을 덮는 카드 한 장으로: 위 = 단순한 배경에 도트 아이콘(`assets/ui/tutor/<id>.png`, 480×210 도트), 아래 = TIP·제목·설명·확인. 세로로 긴 화면에서는 남는 높이를 설명이 갖는다(ART_RATIO). 글·조건 `data/content/tutorials.json`(tutorial_v1), 고르기 `scripts/rules/tutor.gd`(due·met), 그리기 `scenes/ui/tutor_card.gd`.
- 조건 `when`: map·zone·requires(대화 조건 문법)·combat(없으면 탐험 중에만)·my_turn·round·hurt·down·level_ready·carries(파티가 지닌 소모품 갈래: arrow·coat·throw)·seen(먼저 읽은 카드). 적힌 것이 모두 맞아야 하고, 여럿이면 `order`가 작은 것.
- 떠 있는 동안 `get_tree().paused`로 게임이 멈춘다(캡처 때는 아님). 대화·컷신·판정·적의 차례·화면 전환·다른 창이 있으면 그것이 끝난 뒤에 뜬다. 확인 = 단추·Space·Enter·Esc — 누른 채인 Space가 턴 종료로 새지 않게 뗄 때까지 삼킨다. 여는 순간 `router.reset()`(누르던 손가락 잊기). 상태 `world["tutor"] = {on, seen}`은 저장·맵 이동에 따라간다. 없으면(옛 저장) 꺼진 것.
- 다시 보기·켜고 끄기 = 일지 'TIP'. 새 카드를 더하면 그림도 한 장(`tools/art/tutor_art.py`의 @scene 함수 — 없으면 tests/test_tutor_card.gd가 실패). 캡처 `--tutorial=1`.

## 화면 밝기·글자 크기·게임 도중 설정 (2026-12-28)

- `scenes/ui/game_settings.gd`: `brightness`(0.5 = 만든 그대로) → `gamma()`가 pixel_post 셰이더 `user_gamma`로(맵 화면만, UI는 그대로). `text_size`(0~1) → `reading_px()`가 대화·편지·일지·자막 글자를 1.3배까지.
- 게임 도중에는 저장 창 아래 '설정'으로 연다(`save_window.open(…, in_game=true)`). 패널은 메인 메뉴와 같은 `menu_panels.options`이고, 열려 있는 동안 저장 목록은 숨긴다. 시험 tests/test_game_settings.gd.
- 스킬 아이콘·설명 카드(2026-12-28): 그림은 `scenes/ui/action_icons.gd`가 구운 그림판(assets/icons/skills.png)에서 키로 찾는다(`spell:`·`feature:`·`feat:`·`option:<묶음>:<값>`·행동 id). 새 스킬 = recipes.txt 한 줄 뒤 다시 굽기.
  누르면 설명: `InfoCard.clickable(칸, host, world, c, 키)`(뜬 카드)·`side_card`(창 옆 카드), 생물이 없는 화면은 world {}·c null. 아이콘 줄은 `scenes/ui/skill_chips.gd`. 전투·탐험 카드는 scene_hud `peek(키)`(대상을 고르지 않는 스킬은 5초), 자리는 왼쪽 아래. 오른쪽 위 흐린 큰 그림은 `skill_ghost.gd`.
  살펴보기 단추는 메타 `inspect_card`를 단 카드가 보일 때만 그 위에 뜬다 — 새 카드를 만들면 이 메타를 단다.
- 범위·사거리 표시(2026-12-28): 무기로 여럿을 치는 행동의 칸은 `scripts/rules/strike_area.gd`(미리보기 = 실행), 사거리 둘레는 `scenes/battle/aim_range.gd`.

## 판정 창 (2026-12-28)
- `scenes/ui/roll_window.gd`(흐름 before → rolling → tally → done) + `roll_frame.gd`(종 모양 금테 틀) + `roll_card.gd`(점수 카드·도움 카드) + `dice_roll.gd`(20면체). 띄우기는 `dialog_ui._visible_roll`, 결과는 `cb`.
- 자리는 1280×720 기준 `stage`에 놓고 화면에 맞춰 0.6~1.4배. 주사위는 화면 밖에서 굴러오므로 창 전체 층에 따로 그린다(`dice.place(자리, 반지름)`).
- 20면체: `FACES` 면 순서 = 숫자, `settle(n)` 멎은 자세, `pose(...)` 구르는 자리·높이·자세(남은 거리 ÷ 반지름만큼 되감음), 튀는 박자 `BOUNCES`(소리도 여기). 소리 만들기 `python3 tools/audio/make_dice.py`.
- 누르면 구르기·셈을 건너뛴다. 캡처: `--roll=before|adv|win|fail|nat20|nat1|anim`(anim은 `--fixed-fps 30 --shots=… --frames=95`, `--roll_adv`), 고른 말 `--roll_line=…`.

## 대화창 말 자리와 장면 그림의 대역 (2026-12-29)
- 말 자리 높이(`dialog_pages._fit`)는 매 프레임 잰다. RichTextLabel의 `minimum_size_changed`는 줄 수가 같으면 오지 않는다 — 신호로 되돌리지 않는다.
- `plates.json`의 `stand_in {image, cast, front}`: 원화(`assets/illust/<id>.png`)가 없을 때 까는 배경과 인형. 원화가 생기면 저절로 쓰지 않는다. `cast who "speaker"` = 대화 `speaker_look`(대화창 초상도 이것).
- 꿈의 정원 그림은 `tools/make_dream_garden.py`가 만든다.

## 큰 알림의 차례 (2027-01-02)
- `notify_feed.wait_big(초)`: 그동안 큰 글을 띄우지 않는다. 이미 떠 있던 글도 거두어 뒤로 미룬다(전투 시작 카드가 증원 안내를 가리던 것). 큰 창이 열린 동안에도 시간이 멈춘다. 시험 tests/test_hud_stack.gd.
- 줄바꿈(2027-01-02): `scenes/ui/word_wrap.gd`가 새로 생기는 Label·RichTextLabel·Button의 빈 언어를 `ko@lw=phrase`로 채워 띄어쓴 곳에서 끊는다(TermInspect가 시작할 때 건다). 글상자에 언어를 직접 주면 그대로 둔다.

- 창 움직임(2027-01-02, `ui_motion.gd`): `*_window.gd`와 캐릭터 창이 보일 때 0.1초 또렷해진다(scene_hud가 뿌리에서 지켜봄 — 새 창은 저절로). 닫기는 바로. 제 연출이 있는 판정 창은 뺀다. 방금 바뀐 장비 칸은 한 번 반짝인다.
