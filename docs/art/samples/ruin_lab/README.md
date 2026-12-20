# 유적 실험실 견본 (2026-12-19, 4차)

사용자 요청: "양산형 RPG 같다 — 지금 빛 표현은 다 버리고, 첨부 그림(도트 폐허·청록 물 유적·깊은 협곡·가라앉은 성소) 느낌이 나게 도트로, 6개".
앞선 스타일 실험실(docs/art/samples/style_lab) 장면·빛은 쓰지 않고 새로 만들었다.

## 무엇이 새것인가

- **맵**: 「가라앉은 성소 협곡」 32×24(tools/style_lab/ruin/ruin_map.gd). 호수에서 잰 거리로 고리 단(물가 2·4·6·8)이 내려가는 구덩이,
  뒤 바위벽 12에 새긴 아치 회랑(가운데 큰 아치 굴에서 폭포 → 위 못 → 두 번째 폭포), 호수를 가로지르는 아치 돌다리, 가운데 섬 제단(선돌 고리·석상),
  징검 기둥, 남쪽 협곡 출구. 모서리는 볼록·오목 모두 깎아 칸 계단이 덜 보이게.
- **절벽**: 줄무늬 바위 대신 쪼개진 세로 바위 기둥(판 2~3개, 앞뒤 들쭉, 윗 모서리를 깎아 빛 받는 띠, 중간 턱 이끼). 쌓은 곳은 큰 다듬은 돌 + 갓돌.
- **재질**: make_ruin_textures.py — 재질마다 3~5색 덩이, 홀로 선 1도트 지움. 회록 판돌·청회 박석·올리브 풀·황토 마른 풀·이끼·붉은 잎·담쟁이·고사리.
- **색**: 참고 그림 네 장에서 k-평균으로 뽑은 팔레트(ruin/pal/*.json, 그림 자체는 저장소에 넣지 않음). 화면 끝에서 이 팔레트 색으로만 칠한다.
- **깊이 어둠**: 낮은 곳일수록 그늘 색으로 가라앉힘(참고 그림 3·4) — ruin_surface.gdshader.
- **도트**: 1000×560으로 그려 2배(1칸 = 32도트, 게임 도트 크기). 깊이로 1도트 윤곽.

## 견본

| 번호 | 기법 | 카메라 |
| --- | --- | --- |
| 1 도트 폐허 (`ruin_pixel`) | 흐린 날 부드러운 빛, 빛 4단계, 진한 윤곽, 그림 1 팔레트 | 게임(직교 51.3°) |
| 2 청록 물 유적 (`lagoon`) | 맑은 낮, 진한 청록 물, 붓 결(유화 필터 1) + 밝기 계단, 그림 2 팔레트 | 직교 60° |
| 3 깊은 협곡 (`canyon`) | 위에서 떨어지는 빛, 아래로 검게 가라앉음, 그림 3 팔레트 | 원근 66° |
| 4 가라앉은 성소 (`sanctum`) | 사방 어둡고 제단에만 빛 기둥(스포트 빛), 초록 물, 그림 4 팔레트 | 원근 76° |
| 5 아이소메트릭 (`iso`) | 1과 같은 그림, 남동쪽에서 — 남·동쪽 면이 다 보임 | 직교 45°·30° |
| 6 게임 적용안 (`game`) | 1의 윤곽 + 3의 깊이 어둠 + 1·2 팔레트 섞음 | 게임(직교 51.3°) |

비교: `compare.png`.

## 다시 찍기

```sh
python3 tools/style_lab/ruin/make_ruin_textures.py
python3 -I tools/style_lab/ruin/extract_palette.py <이름> <참고 그림> 44   # 팔레트(이미 있음)
xvfb-run -a godot --path . --rendering-driver opengl3 --resolution 2000x1120 res://tools/style_lab/ruin/ruin_lab.tscn -- --tech=game --out=<png>
```

맵 다시 만들기: `python3 tools/style_lab/ruin/gen_ruin_map.py <출력.txt>`로 높이·재질·절벽 글자를 뽑아 ruin_map.gd에 붙인다(회랑 뒤 절벽 2줄 x10~21은 손으로 m).
- game_stage1.png·game_stage1_zoom.png: 게임 적용 1단계 전후(왼쪽 옛 해질녘, 오른쪽 유적 모습 — hill_path·forest_ford·fallen_watch, 확대 2)
- game_stage2.png·game_stage2_zoom.png: 게임 적용 2단계 — 왼쪽 실험실 견본 6, 오른쪽 게임 시범 맵 sunken_ruin(유적 지형, 소품·건축은 3단계)
- game_maps_story.png: 이야기 맵 8장 가운데(2026-12-20 — 풀 섞기·키트 색 맞춤 뒤)
- game_maps_test.png: 시범·시험 맵 다섯 가운데(같은 날)
- game_stage4_test_maps.png: 시험 맵 넷 전(왼쪽)·후(오른쪽) — 위부터 sandbox·test_arena·forest_ford·terrain_presets_demo
- game_kit_tone.png: 키트 소품 색 맞춤 전(왼쪽)·후(오른쪽) — 바르탄 장원 막사(통·천막·돌)
- game_grass_mix.png: 키트 풀만(왼쪽) → 풀 다발 + 키트 풀 섞음(오른쪽), 위 잿개울 골짜기·아래 바르탄 장원
- game_grass_kit.png: 유적 지형 풀 — 새로 그린 풀 다발(위) → 원래 키트 바닥 풀(아래), 잿개울 골짜기
- game_stage4_maps.png: 게임 적용 4단계 나머지 맵 7장 전(왼쪽)·후(오른쪽) — 위부터 무너진 망루·언덕길·바르탄 장원 정문·호박 평원 마을·저녁의 집 회랑·캠프·언덕 오솔길
- game_stage4_ashbrook.png: 게임 적용 4단계 — 잿개울 골짜기 전(자연 지형·해질녘 마감, 왼쪽)·후(유적 지형·청록 물·건축 소품, 오른쪽): 감시탑 고원·통행소·농가·동쪽 숲 가장자리
- game_stage3.png·game_stage3_zoom.png: 게임 적용 3단계 — 왼쪽 견본 6, 오른쪽 sunken_ruin에 3D 건축 소품(회랑·폭포·다리·제단·나무), 확대 1은 다리 위 고블린
