# 시각 변경 기록 (VISUAL_CHANGELOG)

> 화면이 달라진 묶음마다 한 칸. 자세한 것은 `log/`, 날짜별 작업은 [DEVLOG](../../DEVLOG.md).

## 2027-01-02 · L1 빛과 반응 ([기록](log/L1_light.md))

| 바뀐 것 | 전 → 후 | 파일 | 부작용·주의 |
| --- | --- | --- | --- |
| 불 그림자 | 늘 해 방향 → 불 반대쪽 | `cast_shadow.gdshader`, `kit3d.gd`, `lamp_field.*` | 묶음 그물의 그리기 범위가 2칸 넓어짐 |
| 바닥 결 | 평평함 → 불 쪽이 밝고 반대쪽이 어두움 | `ruin_terrain.gdshader`, `terrain_ruin.gd` | 밝은 맵에서는 거의 안 보임 |
| 불 일렁임 | 모두 같은 박자 → 불마다 다름 | `pixel_light.gdshader`, `lamp_field.gd` | 없음 |
| 등불·횃불 색, 밤 색 | 푸른 돌에서 누런 초록 → 호박색, 어둠은 차갑게 | `map_view.gd`, `screen_look.gd` | 모든 등불 맵의 색이 조금 따뜻해짐 |
| 인물 옆 빛 | 없음 → 불 쪽 옆면만 | `pixel_light.gdshader` | 인형 자체는 그대로 |
| 창 빛 | 없음 → 바닥에 창 모양 | `window_light.*`, `building_styles.gd` | 남쪽 벽 창만 |
| 풀·물 반응 | 없음 → 발자리에 눕고 물결 | `step_field.*`, `prop.gdshader`, `overlay.gdshader` | 한 번에 24자리까지 |
| 막음 | 피하기와 같은 동작 → 막는 자세·불티·쇳소리 | `vfx_guard.gd`, `body_templates.json` | 판정은 그대로 |
| 창 열림·장비 칸 | 바로 나타남 → 0.1초, 낀 칸 반짝 | `ui_motion.gd` | 입력을 기다리게 하지 않음 |
| 든 횃불 | 걷는 동안 빛이 제자리 → 따라옴 | `light_field.gd`, `battle_scene.gd` | 한 칸에 약 12ms(이 컴퓨터) |

## 2027-01-02 · M3~M8 ([검수](log/M8_final.md))

화면 전체 1도트, 활엽수·가구 입체, 벼랑·벽·실내 빛, UI 겹침. 자세한 것은 `log/M3_*`~`M8_final.md`.

## 2027-01-01 · M0~M2

진단, 바닥 디테일 정리. `log/M2_ground.md`.

## 더 할 수 있는 것

- 아이패드에서 속도와 손맛 확인.
- 평면 가구 39종을 입체로(어두운 맵에서 둘레보다 어둡게 보인다).
- 얼음 바닥의 빛 반응.
