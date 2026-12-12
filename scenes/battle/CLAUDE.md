# scenes/battle — 맵 화면·인형·효과 (표현 계층)

규칙 엔진은 화면 좌표를 모른다. 이 폴더는 판정 결과만 구독해 그린다 — 규칙 판단을 여기에 넣지 않는다.

고치는 파일에 맞는 문서만 먼저 읽는다:

| 파일 | 문서 |
| --- | --- |
| map_view.gd · terrain_natural.gd · pixel_view.gd · view3d.gd · *.gdshader(terrain·floor·overlay·pixel_*) | `docs/tech/render.md` |
| vfx.gd · pixel_fx.gd · fx_floor.gdshader | `docs/tech/fx.md` |
| doll_rig.gd · beast_rig.gd · cutout_*.gd · actor_view.gd · doll*.gdshader | `docs/tech/doll.md` |
| battle_scene.gd · scene_*.gd · highlights.gd · input_router.gd | `docs/tech/ui.md`(입력·화면 배치 — 「battle_scene 파일 구성」), 성능은 `docs/tech/perf.md` |

- 큰 파일 주의: map_view.gd는 상한(1,200줄)을 넘었다(battle_scene은 2026-12-12 scene_*.gd로 나눔 — 기능은 맞는 모듈에 더한다) — 통째로 읽지 말고 grep으로 함수를 찾아 그 부분만 읽고,
  기능을 더할 때는 새 파일로 떼어 낸다(`tools/file_size_baseline.json`보다 커지면 /verify 실패).
- 칸 모양이 화면에 보이면 고친다(규칙은 격자, 그림은 격자가 아니다). 그림 바꾼 뒤 캡처로 확인 — `xvfb-run -a godot --path . --rendering-driver opengl3 ... --shot=<png>`.
