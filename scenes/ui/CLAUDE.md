# scenes/ui — 창·HUD

- 먼저 `docs/tech/ui.md`(BG3식 배치·알림·레벨 업 창·손맛·입력)를 본다.
- 색·틀·글꼴은 `ui_style.gd` 하나로(색 표 단일 출처 — DAMAGE_COL·SCHOOL_COL·RARITY_COL 등), 이름 글은 UiText. 새 화면도 이 스타일을 쓴다.
- 화면에 보이는 텍스트는 `{"ko": ..., "en": ...}` 둘 다. iPad 대상: 누르고 있는 키를 쓰지 않고, 모든 동작은 누르는 메뉴로도 된다.
- 버튼은 딸깍 소리가 기본(meta sfx로 바꿈·"" = 끔 — docs/tech/fx.md).
- 캡처 옵션은 ui.md에 창마다 적혀 있다(`--level_win`·`--defeat_win`·`--spellbook` 등).
