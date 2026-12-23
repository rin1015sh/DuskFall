# 캐릭터 전면 개편 전후 (2026-12-23)

기준은 시안 05(명암 단계 확장, [char_lab](../char_lab/README.md)). 같은 도구·같은 인물·같은 장면으로 찍었다.

- `compare_classes.png` — 클래스 12명(왼쪽 셋 = 전, 오른쪽 셋 = 후: 앞·옆·비스듬히)
- `play_attack_spell.png` — 실제 게임 연속 장면(test_arena, 시드 3, 30fps). 1줄 베기 전 · 2줄 베기 후 · 3줄 유도 화살 주문 전 · 4줄 후
- `before/`·`after/` — `tools/char_sheet.tscn` 시트(classes·species·faces·people·beasts, after에는 cast도). people·beasts는 `--scale=2`

복구: 개편 전 코드는 커밋 `0c55f811`. 동작만 되돌리려면 `scenes/battle/actor_motion.gd` 연결을, 효과만 되돌리려면 `vfx_cast.gd`·`doll_trail.gd` 호출을 뺀다.
