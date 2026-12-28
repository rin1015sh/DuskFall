# 조우

맵마다 전투 구역의 적과 덧붙은 장치다. 난이도 배율은 `data/rules/difficulty.json`.

## 호박 평원

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 타는 두렁 | 적: 불 정령 ×1 | `af_ember` | — |
| 떨어진 해 구덩이 | 적: 호박 망령 ×4, 재망토 정찰병 ×2 · 증원 2번 | `af_crater` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| (이름 없는 구역 `field_wraiths_a`) | 적: 호박 망령 ×2, 새참을 알리던 이 ×1 | — | alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| (이름 없는 구역 `field_wraiths_b`) | 적: 호박 망령 ×4, 와이번 ×1 · 증원 1번 | `af_wraiths_b` | alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 꺼진 등불 길 | 적: 늘어진 그림자 ×3, 등불 끄던 이 ×1 · 매복 있음 · 증원 2번 | `af_lamps` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 멈춘 축제 행렬 | 적: 황혼 물든 마법사 ×2, 사제 시종 ×1, 저녁의 집 수사 ×2, 재망토 복수조 ×6, 황혼 사냥개 ×6 · 매복 있음 · 증원 2번 | `af_royal_road` | alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

## 호박 정원

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 호박 정원 | 적: 왕비의 석상 ×1, 첫째의 석상 ×1, 둘째의 석상 ×1, 셋째의 석상 ×1, 손자의 석상 ×1, 스승의 석상 ×1 · 구역을 빠져나가면 끝남 | `ag_keepers` | dead, fight, x_erase |

## 잿개울 골짜기

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 코볼트 굴 앞 | 적: 코볼트 전사 ×4 | `av_kobolds` | — |
| 불탄 농가 | 적: 늑대 ×2 · 증원 2번 | `av_farm` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 골짜기 남쪽 길목 | 적: 고블린 두목 ×1, 고블린 졸개 ×3, 일어선 피난민 ×2 · 조건이 맞으면 아군 참전 | — | dead, fight, min_fight, side_fight, x_erase |
| 다리 통행소 | 적: 산적 ×2 · 증원 3번 | `av_toll` | min_fight, side_fight |
| 고블린 움푹 땅 | 적: 고블린 두목 ×1, 고블린 전사 ×2 · 증원 2번 | `av_hollow` | dead, fight, x_erase |
| 무너진 감시탑 | 적: 산적 두목 ×1, 산적 ×1 · 증원 1번 | `av_tower` | dead, fight, x_erase |
| 거미 숲 | 적: 거대 거미 ×2 · 증원 2번 | `av_grove` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 길가 사당 | 적: 일어선 피난민 ×6 · 조건이 맞으면 아군 참전 | — | dead, fight, min_fight, side_fight, x_erase |

## 왕도 칼레단

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 등 꺼진 뒷마당 | 적: 뿔 악마 ×1 | `ca_devil` | — |
| 축제 거리 | 적: 호박 망령 ×5, 축제 종지기 ×1 | `ca_festival` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 축제 광장 | 적: 재망토 기사 ×4, 원장 세레이 담 ×1, 저녁의 집 수사 ×2, 황혼 물든 마법사 ×3 · 증원 3번 · 구역을 빠져나가면 끝남 · 조건이 맞으면 아군 참전 | `ca_square` | alt, black, dead, fight, leave, solo, talk |
| 천문원 구역 | 적: 황혼 물든 마법사 ×5 · 증원 2번 | `ca_observatory` | alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 서쪽 망루 | 적: 깊은 그림자 ×5 · 증원 1번 | `ca_west_tower` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 칼레단 하수로 | 적: 거대 거미 ×4, 깊은 그림자 ×3 · 증원 1번 | `ca_sewer` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

## 숯굽는 숲

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 놀들의 먹이터 | 적: 놀 전사 ×4 | `cw_gnolls` | — |
| (이름 없는 구역 `west_ditch`) | 적: 놀 전사 ×1 | — | — |
| 늑대 웅덩이 | 적: 워그 ×3 | `cw_hollow` | side, side_fight |

## 종골

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 물 위의 종루 | 적: 물에 묻힌 사람 ×3 · 증원 2번 · 4라운드 버티면 끝남 | `db_belfry` | side, side_fight |
| 물에 묻은 마을 | 적: 물에 묻힌 사람 ×4, 종 울리는 망자 ×1 · 증원 2번 | `db_street` | side, side_fight |
| 종 구덩이 | 적: 물에 묻힌 종장이 하겐 ×1, 물에 묻힌 사람 ×2, 종 울리는 망자 ×1 | `db_pit` | side_fight |

## 언덕길

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 바위 협로 | 적: 재망토 부관 사이라 ×1, 재망토 기사 ×4 · 증원 1번 | `er_ambush` | dead, fight, min_fight, side_fight, x_erase |
| 불탄 마차 행렬 | 적: 늘어진 그림자 ×4 · 매복 있음 · 증원 2번 | `er_wreck` | alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 늑대 굴 | 적: 다이어 울프 ×1, 늑대 ×3 · 증원 2번 | `er_den` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

## 얼어붙은 여울

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 얼지 않는 웅덩이 | 적: 물 정령 ×2 | `ff_water` | — |
| 눈 덮인 사냥터 | 적: 젊은 백룡 ×1 | `ff_white_dragon` | — |
| 멈춘 강 | 적: 서리 망령 ×3 | `ff_ice` | side, side_fight |
| 얼음 밑 굴 | 적: 레모라즈 ×1 | — | side, side_fight |
| (이름 없는 구역 `worm_den`) | 적: 레모라즈 ×1 | `ff_worm` | — |

## 거인의 돌계단

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 그을린 비탈 | 적: 젊은 적룡 ×1 | `gs_red_dragon` | — |
| 깎다 만 채석장 | 적: 깎다 만 것 ×3 | `gs_quarry` | side, side_fight |

## 해시계탑

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| (이름 없는 구역 `hall`) | 적: 호박 망령 ×8 · 증원 2번 | `gn_floor1` | alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| (이름 없는 구역 `gallery`) | 적: 궁정 마법사 ×6, 왕의 시종 골렘 ×2 · 증원 1번 | `gn_floor2` | alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| (이름 없는 구역 `gnomon_top`) | 적: 이렌 콜 ×2, 사이라 벨 ×2 · 증원 2번 | `gn_top_echoes` | dead, fight, leave, min_fight, side_fight |

## 회색귀 옛 굴

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 안개 드는 빈터 | 적: 젊은 녹룡 ×1 | `gw_green_dragon` | — |
| 버섯 숲 | 적: 젊은 녹룡 ×1, 버섯 걸음이 ×2, 홀씨 피리꾼 ×1 | — | side, side_fight |
| 버섯밭 계단 | 적: 버섯 걸음이 ×3, 홀씨 피리꾼 ×1, 굴에 돌아온 망령 ×4 · 증원 1번 | `gw_warren` | side, side_fight |
| 어미버섯 굴 | 적: 어미버섯 ×1, 버섯 걸음이 ×2 · 증원 1번 | `gw_mother` | — |

## 고갯길

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 고갯길 골짜기 | 적: 트롤 ×1 | `hp_troll` | — |
| 둥지 바위 | 적: 와이번 ×2 | `hp_nest` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

## 하루장터

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| (이름 없는 구역 `vault_front`) | 적: 저울 골렘 ×1, 유리 사냥개 ×2 | `lm_vault` | side, side_fight |
| 모래 투기장 | 적: 개 부리는 이 오슬로 ×1, 유리 사냥개 ×8, 저울 골렘 ×1, 느린 칼 하단 ×1, 모래시계 조합 경비 ×2, 모래 재는 이 ×1 · 4라운드 버티면 끝남 | `lm_pit` | side, side_fight |
| 하루장터 | 적: 조합장 살로메 바인 ×1, 모래시계 조합 경비 ×4, 모래 재는 이 ×1 · 증원 1번 · 조건이 맞으면 아군 참전 | `lm_plaza` | — |
| 체질장 | 적: 조합장 살로메 바인 ×1, 모래시계 조합 경비 ×3, 모래 재는 이 ×1 | `lm_sift` | — |

## 빛 없는 옥

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 큰 배수로 | 적: 형리 타울 ×1, 간수장 바스크 ×1, 등불 간수 ×5, 사슬잡이 간수 ×1 · 증원 1번 · 4라운드 버티면 끝남 · 구역을 빠져나가면 끝남 · 조건이 맞으면 아군 참전 | `lg_drain` | side, side_fight |
| 첫째 옥 | 적: 등불 간수 ×3, 사슬잡이 간수 ×1 · 증원 1번 | `lg_block` | side, side_fight |
| 물 감옥 | 적: 물 밑의 죄수 ×4 · 증원 1번 | `lg_water` | side, side_fight |

## 기억의 투기장

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 왕이 이긴 싸움들 | 적: 형 카드룬 ×1, 아우 카드렉 ×1, 긴 겨울 ×1, 늪의 어머니 ×1, 거짓말하는 숲 ×1, 모래 위의 천둥 ×1, 성을 먹은 불 ×1, 재의 왕자 ×1, 계약을 쓴 자 ×1 | `ma_sand` | side, side_fight |

## 이름의 서고

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 되돌아온 책 | 적: 못 갚은 것 ×3 | `nl_stacks` | side |

## 한낮 수도원

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 마른 폭포 협곡 | 적: 재가 된 순례자 ×2, 재가 되라고 말하던 이 ×1 · 증원 1번 | `nh_gorge` | side, side_fight |
| 재 창고 | 적: 재가 된 순례자 ×12 | `nh_cellar` | side, side_fight |
| 와이번 둥지 | 적: 벼랑의 푸른 어미 ×1 | `nh_nest` | — |
| 미끼 터 | 적: 벼랑의 푸른 어미 ×1 | `nh_bait` | side, side_fight |

## 옛 천문관

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| (이름 없는 구역 `stacks`) | 적: 황혼 물든 마법사 ×3 · 증원 1번 | `ob_stacks` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| (이름 없는 구역 `calc_room`) | 적: 부원장 오스렐 ×1, 황혼 물든 마법사 ×3 · 증원 1번 | `ob_calc` | alt, black, dead, fight, solo, x_erase |

## 올루네 사원

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 담 밖의 풀밭 | 적: 키메라 ×1 | `os_chimera` | — |
| (이름 없는 구역 `cloister`) | 적: 일어선 사제 ×6 · 증원 2번 | `os_cloister` | dead, fight, leave, solo, talk, x_erase |
| 종탑 | 적: 종 지기 ×1, 일어선 사제 ×3 · 증원 2번 | `os_bell_tower` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

## 일곱째 관문

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 일곱째 관문 광장 | 적: 호박 망령 ×4, 성문 밑에서 굶던 이 ×1 · 증원 2번 | `sg_square` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| (이름 없는 구역 `tower_stair`) | 적: 늘어진 그림자 ×4 · 증원 2번 | `sg_tower_stair` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

## 별배 무덤

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 돌이 돌아앉는 자리 | 적: 흙 정령 ×1 | `sw_earth` | — |
| 파편밭 | 적: 별벌레 ×3, 별쇠 파수병 ×1 | — | side, side_fight |
| 부러진 뱃머리 | 적: 별벌레 ×2 | — | — |
| 갈라진 선체 | 적: 별벌레 ×2, 별쇠 파수병 ×1 | — | side, side_fight |
| 기운 갑판 | 적: 선장 오르마 ×1, 되풀이하는 선원 ×2, 되풀이하는 포수 ×2 · 증원 1번 | `sw_deck` | — |
| 별심장 방 | 적: 별심장 파수 ×1 · 증원 1번 | `sw_heart` | side_fight |

## 초소 지하 감방

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 수금꾼의 방 | 적: 수금꾼 ×1 | — | alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 내려앉는 복도 | 적: 달려온 수금꾼 ×3 · 구역을 빠져나가면 끝남 | — | alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 기름 창고 | 적: 짐꾼 ×1, 수금꾼 조장 ×1, 다락의 쇠뇌잡이 ×1, 수금꾼 ×1 · 조건이 맞으면 아군 참전 | — | alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

## 바르탄 영지

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| 저녁을 부르는 모임 | 적: 광신도 지도자 ×1, 광신도 ×4 | `vm_cult` | — |
| 버려진 초소 | 적: 호박 망령 ×2, 돌아오지 못한 말몰이 ×1 · 증원 2번 | `vm_border_watch` | alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

## 바르탄, 먹힌 뒤

| 구역 | 적 | 정한 조우 | 시뮬레이션 |
|---|---|---|---|
| (이름 없는 구역 `tithe_gate`) | 적: 황혼 사냥개 ×3, 와이트 ×1 | — | — |
| 등을 켜 둔 장원 | 적: 호박 망령 ×15, 깊은 그림자 ×3 | — | — |
