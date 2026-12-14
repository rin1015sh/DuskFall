# 에셋 빈 곳 조사 (2026-12-14)

> 기본 메카닉 도구(테스트 공간·디버그 패널)를 만들며, 게임 규칙에는 있는데 그림·소리가 없거나 그림은 있는데 규칙이 없는 곳을 셌다.
> 숫자는 데이터·코드 검색으로 센 값이다(이름을 코드에서 조합하는 곳은 빠졌을 수 있음).

## 1. 규칙은 있는데 그림이 없음 (바로 만들거나 연결할 것)

| 무엇 | 지금 | 필요한 것 | 기존 에셋으로? |
| --- | --- | --- | --- |
| 상태 아이콘 | **2026-12-14 끝(데이터 icon, 202개 전부·그림 90장)** — 전엔 상태 202개 중 24개만 전용 아이콘, 178개는 일반 'debuff' 아이콘 | 상태마다 아이콘(초상 옆 칸) | **반쯤 가능** — assets/statuses에 113장 있는데 25장만 씀(88장 놀고 있음: bleeding·frost·haste·exhaustion·vulnerable·taunt·confusion·curse·regen_stopped 등). 짝지은 뒤 모자란 것만 새로 |
| 표면 그림 | 표면 24종 중 vines(덩굴)·caltrops(마름쇠)·ball_bearings(쇠구슬)·overgrowth(무성한 풀)가 맵에 안 그려짐, 구름 illusory_image도 | 바닥 그림 4 + 구름 1 | 덩굴·풀은 키트 nature·flora로 가능, 마름쇠·쇠구슬은 새로 |
| 함정 그림 | 함정 그림이 아예 그려지지 않았음 → **2026-12-14 연결함**(scenes/battle/map_traps.gd — 발견·발동한 함정을 키트 trap·special 그림으로, art_spent = 발동 뒤) | — | 키트 그대로 |
| 함정 발동 연출 | 발동하면 피해 숫자·표면만, 소리·튀는 효과 없음 | 가시 솟음·화살·불 뿜기·가스 효과, 딸깍 소리 | pixel_fx 일부 재사용 + 새 효과 몇 개 |
| 반응 기능 신호·야생 변신 | ROADMAP 0-fx 남은 것 | 반응 신호 효과, 짐승 변신 그림 | — |

## 2. 그림은 있는데 규칙(메카닉)이 없음 (메카닉 도구로 만들 후보 — 룰북 결정 필요)

DAS 키트 special·trap 61종 중 지금 규칙이 다루는 것: 압력판형 함정(밟으면 발동)·부서지는 물체(기름통·상자)·자물쇠 상자.
아래는 그림만 있고 규칙이 없다. 룰북 5단계 '함정의 다른 해법 — 주변 장치 조작'이 말만 있고 장치가 없다.

| 장치 | 키트 그림 | 필요한 규칙 |
| --- | --- | --- |
| 문(잠긴 문·쇠살문·사슬 문) | locked_door(wood_chained·iron_barred·open), doorway, gateway, bars | **2026-12-14 끝(scripts/rules/doors.gd)** — 남은 것: 앞면 그림뿐이라 남북 벽(옆벽) 문 그림이 없음, 쇠살문·2칸 gateway 미연결 |
| 레버·단추·사슬·밸브·권양기 | lever, wall_lever, wall_button, floor_button, pull_chain, valve_wheel, winch, wall_switch, sconce_switch | **레버 2026-12-14 끝(scripts/rules/levers.gd — 문·함정·플래그)**. 남은 것: 벽 레버·단추·사슬 그림 잇기(같은 lever 데이터에 art만 바꾸면 됨 — 벽 장식 층 놓기 확인 필요), 다리·물 대상 |
| 숨은 통로 | secret_panel(closed·ajar·open), examine_spot | 살펴보기로 찾기 → 열림 |
| 봉인·열쇠 받침 | seal_barrier, seal_wall, door_seal, keyhole_plate, lock_pedestal, chained_lock | 열쇠 아이템·주문으로 풀기 |
| 화약통 | powder_keg(intact·lit·exploded) | 폭발 피해(지금 물체 내용물은 표면만 쏟음 — 피해가 없다) |
| 움직이는 함정 | pendulum, blade_trap, spear_wall, flame_jet, gas_vent | 라운드마다 정해진 칸을 치는 함정(지금 함정은 밟을 때 한 번뿐) |
| 무너지는 바닥·구덩이 | collapse_floor, pit_trap | 떨어짐(낙하 피해·아래층) |
| 포털·균열 | portal, rift | 순간 이동 칸 |
| 마법진·룬 돌·수정 | magic_circle, rune_ring, rune_stone, crystal | 오라(칸 안 버프·디버프)·퍼즐 |

## 3. 소리 빈 곳

소리 키 44개(data/rules/audio.json). 없는 것: 함정 딸깍·발동, 레버·문 삐걱(door_open은 있음), 나무 부서짐(통·상자), 폭발, 물 튐·불붙음,
산·독·사령·광휘·정신 주문(fire·cold·lightning·thunder·arcane·dark만), 회복·강화, 몬스터 울음, 환경음(amb_dread 하나 — 숲·동굴·마을 없음).

## 4. 맵·레벨용(스토리보드 뒤)

DAS 키트에 이미 있음(대부분 안 씀): 도시 68·실내 26·여관 14·대장간 23·상점 22·신전 23·은행 16·가구 35.
마을·실내 맵을 만들 때 도트판(assets/pixel_kit)으로 바로 쓸 수 있다. 사람 NPC는 인형(doll_rig)이라 옷·머리 조합으로 늘린다.

## 추천 순서

1. 상태 아이콘 짝짓기(놀고 있는 88장 먼저) — 그림 새로 안 그려도 크게 나아짐.
2. 문·레버 장치(메카닉 도구 다음 단계 — 룰북 5단계에 규칙을 먼저 정함).
3. 함정 발동 연출·소리, 빠진 표면 그림 4종.
4. 화약통 폭발·움직이는 함정·무너지는 바닥(규칙 결정 뒤).
