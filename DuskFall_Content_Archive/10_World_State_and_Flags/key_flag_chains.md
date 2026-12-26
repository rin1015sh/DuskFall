# 큰 갈림길의 세계 변화 추적

이야기를 크게 가르는 깃발이 무엇에서 켜지고, 무엇을 바꾸고, 그것이 또 무엇을 켜는지 두 단계까지 그렸다. 빨강과 「막음」은 그 깃발이 켜지면 닫히는 콘텐츠다. 전체 목록은 깃발 문서에 있다.

## 1막 갈림길

### act1_refugees_saved

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) · 켜는 곳 4 · 바꾸는 곳 25 · 막는 곳 14

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act1_refugees_saved"]:::flag
  x2["대화 tithe_night/leonic_defy"]:::src
  x2 --> x1
  x3["대화 tithe_night/stand_down"]:::src
  x3 --> x1
  x4["대화 tithe_night/fight"]:::src
  x4 --> x1
  x5["바르탄 영지의 오드릭 바르탄( odric )"]:::src
  x5 --> x1
  x6["대화 border_threshold"]
  x1 --> x6
  x7["act2_started"]:::flag
  x6 ==> x7
  x8["대화 calledan_odric"]
  x1 --> x8
  x9["odric_met_3"]:::flag
  x8 ==> x9
  x8 ==> x9
  x8 ==> x9
  x10["대화 calledan_odric/lost 선택지 1"]
  x1 --> x10
  x11["대화 camp_torvan_act1/greet 선택지 5"]
  x1 --> x11
  x12["대화 eve_of_border"]
  x1 --> x12
  x13["act1_seven_truth"]:::flag
  x12 ==> x13
  x12 ==> x13
  x12 ==> x13
  x14["대화 recruit_leonic"]
  x1 --> x14
  x15["leonic_asked"]:::flag
  x14 ==> x15
  x16["leonic_met"]:::flag
  x14 ==> x16
  x14 ==> x16
  x17["대화 recruit_leonic/ledger 선택지 1"]:::neg
  x1 -. "막음" .-> x17
  x18["대화 recruit_leonic/ledger 선택지 2"]
  x1 --> x18
  x19["대화 tithe_night"]:::neg
  x1 -. "막음" .-> x19
  x20["대화 vartan_steward/greet 선택지 4"]
  x1 --> x20
  x21["호박 평원의 할다( halda )"]
  x1 --> x21
  x22["dead_halda"]:::flag
  x21 ==> x22
  x23["spared_halda"]:::flag
  x21 ==> x23
  x24["호박 평원의 치유사 오세( ose )"]
  x1 --> x24
  x25["dead_ose"]:::flag
  x24 ==> x25
  x26["spared_ose"]:::flag
  x24 ==> x26
  x27["그 밖의 27곳"]
  x1 --> x27
  x7 -. "막음" .-> x6
  x28["대화 camp_bruna_act1"]:::neg
  x7 -. "막음" .-> x28
  x29["대화 camp_bruna_act2"]
  x7 --> x29
  x30["대화 camp_iren_act1"]:::neg
  x7 -. "막음" .-> x30
  x31["대화 camp_iren_act2"]
  x7 --> x31
  x32["그 밖의 23곳"]
  x7 --> x32
  x9 --> x8
  x9 --> x8
  x9 --> x8
  x13 -. "막음" .-> x12
  x33["퀘스트 반해 낙인"]
  x13 --> x33
  x34["퀘스트 경계를 넘어"]
  x13 --> x34
  x13 -. "막음" .-> x12
  x13 --> x33
  x13 --> x34
  x13 -. "막음" .-> x12
  x13 --> x33
  x13 --> x34
  x35["대화 recruit_leonic/greet"]
  x15 --> x35
  x36["대화 recruit_leonic/greet 선택지 4"]:::neg
  x15 -. "막음" .-> x36
  x37["대화 tithe_night/greet 선택지 5"]
  x15 --> x37
  x38["퀘스트 점 찍힌 이름"]
  x15 --> x38
  x39["대화 recruit_leonic/after_saved"]:::neg
  x16 -. "막음" .-> x39
  x16 -. "막음" .-> x39
  x40["대화 ose_healer/greet 선택지 2"]:::neg
  x22 -. "막음" .-> x40
  x41["대화 ose_healer/greet 선택지 3"]
  x22 --> x41
  x42["왕도 칼레단의 할다( halda )"]:::neg
  x22 -. "막음" .-> x42
  x43["이름의 책  halda "]
  x22 --> x43
  x23 -. "막음" .-> x43
  x44["이름의 책  ose "]
  x25 --> x44
  x26 -. "막음" .-> x44
```

### act1_refugees_given

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) · 켜는 곳 1 · 바꾸는 곳 22 · 막는 곳 30

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act1_refugees_given"]:::flag
  x2["대화 tithe_night/given"]:::src
  x2 --> x1
  x3["대화 abbess_serei/shelter 선택지 2"]
  x1 --> x3
  x4["대화 border_threshold"]
  x1 --> x4
  x5["act2_started"]:::flag
  x4 ==> x5
  x6["대화 calledan_odric"]
  x1 --> x6
  x7["odric_met_3"]:::flag
  x6 ==> x7
  x6 ==> x7
  x6 ==> x7
  x8["대화 camp_bruna_act1/greet 선택지 2"]
  x1 --> x8
  x9["대화 camp_torvan_act1/greet 선택지 1"]
  x1 --> x9
  x10["대화 eve_of_border"]
  x1 --> x10
  x11["act1_seven_truth"]:::flag
  x10 ==> x11
  x10 ==> x11
  x10 ==> x11
  x12["대화 eve_of_border/greet 선택지 2"]
  x1 --> x12
  x13["대화 iren_convoy"]
  x1 --> x13
  x14["iren_convoy_complete"]:::flag
  x13 ==> x14
  x15["iren_let_one_go"]:::flag
  x13 ==> x15
  x16["대화 iren_tithe/greet 선택지 1"]:::neg
  x1 -. "막음" .-> x16
  x17["대화 recruit_leonic"]
  x1 --> x17
  x18["leonic_asked"]:::flag
  x17 ==> x18
  x19["leonic_met"]:::flag
  x17 ==> x19
  x17 ==> x19
  x20["대화 recruit_leonic/ledger 선택지 1"]:::neg
  x1 -. "막음" .-> x20
  x21["대화 recruit_leonic/ledger 선택지 2"]
  x1 --> x21
  x22["그 밖의 40곳"]
  x1 --> x22
  x5 -. "막음" .-> x4
  x23["대화 camp_bruna_act1"]:::neg
  x5 -. "막음" .-> x23
  x24["대화 camp_bruna_act2"]
  x5 --> x24
  x25["대화 camp_iren_act1"]:::neg
  x5 -. "막음" .-> x25
  x26["대화 camp_iren_act2"]
  x5 --> x26
  x27["그 밖의 23곳"]
  x5 --> x27
  x7 --> x6
  x7 --> x6
  x7 --> x6
  x11 -. "막음" .-> x10
  x28["퀘스트 반해 낙인"]
  x11 --> x28
  x29["퀘스트 경계를 넘어"]
  x11 --> x29
  x11 -. "막음" .-> x10
  x11 --> x28
  x11 --> x29
  x11 -. "막음" .-> x10
  x11 --> x28
  x11 --> x29
  x30["대화 abbess_serei/given_line"]
  x14 --> x30
  x14 -. "막음" .-> x13
  x31["대화 recruit_iren_camp/greet"]
  x14 --> x31
  x32["캠프의 이렌 콜( iren )"]
  x14 --> x32
  x33["바르탄 영지의 이렌 콜( iren )"]:::neg
  x14 -. "막음" .-> x33
  x34["그 밖의 1곳"]
  x14 --> x34
  x15 --> x30
  x35["대화 camp_iren_act1/greet 선택지 3"]
  x15 --> x35
  x15 -. "막음" .-> x13
  x36["대화 iren_hospice/truth 선택지 3"]
  x15 --> x36
  x37["대화 iren_last/greet 선택지 3"]
  x15 --> x37
  x38["그 밖의 4곳"]
  x15 --> x38
  x39["대화 recruit_leonic/greet"]
  x18 --> x39
  x40["대화 recruit_leonic/greet 선택지 4"]:::neg
  x18 -. "막음" .-> x40
  x41["대화 tithe_night/greet 선택지 5"]
  x18 --> x41
  x42["퀘스트 점 찍힌 이름"]
  x18 --> x42
  x43["대화 recruit_leonic/after_saved"]:::neg
  x19 -. "막음" .-> x43
  x19 -. "막음" .-> x43
```

### act1_odric_blackmailed

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) · 켜는 곳 1 · 바꾸는 곳 32 · 막는 곳 13

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act1_odric_blackmailed"]:::flag
  x2["대화 tithe_night/blackmail"]:::src
  x2 --> x1
  x3["대화 border_threshold"]
  x1 --> x3
  x4["act2_started"]:::flag
  x3 ==> x4
  x5["대화 calledan_odric"]
  x1 --> x5
  x6["odric_met_3"]:::flag
  x5 ==> x6
  x5 ==> x6
  x5 ==> x6
  x7["대화 debt_collector"]
  x1 --> x7
  x8["debt_forged"]:::flag
  x7 ==> x8
  x9["debt_shifted_to_odric"]:::flag
  x7 ==> x9
  x10["orso_given_to_house"]:::flag
  x7 ==> x10
  x11["대화 eve_of_border"]
  x1 --> x11
  x12["act1_seven_truth"]:::flag
  x11 ==> x12
  x11 ==> x12
  x11 ==> x12
  x13["대화 eve_of_border/greet 선택지 3"]
  x1 --> x13
  x14["대화 isern_observatory_door"]:::neg
  x1 -. "막음" .-> x14
  x15["대화 recruit_leonic"]
  x1 --> x15
  x16["leonic_asked"]:::flag
  x15 ==> x16
  x17["leonic_met"]:::flag
  x15 ==> x17
  x15 ==> x17
  x18["대화 recruit_leonic/ledger 선택지 1"]:::neg
  x1 -. "막음" .-> x18
  x19["대화 recruit_leonic/ledger 선택지 2"]
  x1 --> x19
  x20["대화 tithe_night"]:::neg
  x1 -. "막음" .-> x20
  x21["대화 vartan_steward/greet 선택지 5"]
  x1 --> x21
  x22["호박 평원의 수금 수사 페넬( fenel )"]
  x1 --> x22
  x23["dead_fenel"]:::flag
  x22 ==> x23
  x24["spared_fenel"]:::flag
  x22 ==> x24
  x25["그 밖의 33곳"]
  x1 --> x25
  x4 -. "막음" .-> x3
  x26["대화 camp_bruna_act1"]:::neg
  x4 -. "막음" .-> x26
  x27["대화 camp_bruna_act2"]
  x4 --> x27
  x28["대화 camp_iren_act1"]:::neg
  x4 -. "막음" .-> x28
  x29["대화 camp_iren_act2"]
  x4 --> x29
  x30["그 밖의 23곳"]
  x4 --> x30
  x6 --> x5
  x6 --> x5
  x6 --> x5
  x8 --> x7
  x31["왕도 칼레단의 수금 수사 페넬( fenel_last )"]
  x8 --> x31
  x32["퀘스트 미뤄진 헌납"]
  x8 --> x32
  x9 --> x7
  x9 --> x31
  x9 --> x32
  x10 --> x7
  x10 --> x31
  x10 --> x32
  x33["퀘스트 입장료"]
  x10 --> x33
  x34["에필로그  orso/orso_1 "]
  x10 --> x34
  x35["그 밖의 1곳"]
  x10 --> x35
  x12 -. "막음" .-> x11
  x36["퀘스트 반해 낙인"]
  x12 --> x36
  x37["퀘스트 경계를 넘어"]
  x12 --> x37
  x12 -. "막음" .-> x11
  x12 --> x36
  x12 --> x37
  x12 -. "막음" .-> x11
  x12 --> x36
  x12 --> x37
  x38["대화 recruit_leonic/greet"]
  x16 --> x38
  x39["대화 recruit_leonic/greet 선택지 4"]:::neg
  x16 -. "막음" .-> x39
  x40["대화 tithe_night/greet 선택지 5"]
  x16 --> x40
  x41["퀘스트 점 찍힌 이름"]
  x16 --> x41
  x42["대화 recruit_leonic/after_saved"]:::neg
  x17 -. "막음" .-> x42
  x17 -. "막음" .-> x42
  x43["대화 fenel_note"]:::neg
  x23 -. "막음" .-> x43
  x23 -. "막음" .-> x31
  x44["빛 없는 옥의 수금 수사 페넬( fenel_vault )"]:::neg
  x23 -. "막음" .-> x44
  x45["이름의 책  fenel "]
  x23 --> x45
  x46["대화 fenel_last/greet 선택지 1"]
  x24 --> x46
  x24 --> x43
  x24 --> x31
  x24 --> x44
  x24 -. "막음" .-> x45
```

### goblins_resettled

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled) · 켜는 곳 1 · 바꾸는 곳 16 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["goblins_resettled"]:::flag
  x2["대화 greyear_hollow/resettle"]:::src
  x2 --> x1
  x3["대화 calledan_inn_halda/greet 선택지 4"]
  x1 --> x3
  x4["대화 calledan_inn_merchant/greet 선택지 4"]
  x1 --> x4
  x5["대화 calledan_inn_orel/greet 선택지 5"]
  x1 --> x5
  x6["대화 greyear_hollow"]
  x1 --> x6
  x7["goblins_scattered"]:::flag
  x6 ==> x7
  x8["goblins_slain"]:::flag
  x6 ==> x8
  x9["goblins_sold"]:::flag
  x6 ==> x9
  x10["대화 recruit_bruna/terms 선택지 2"]
  x1 --> x10
  x11["대화 recruit_bruna/waiting 선택지 4"]
  x1 --> x11
  x12["잿개울 골짜기의 고블린 전사( farm_settler_a )"]
  x1 --> x12
  x13["잿개울 골짜기의 고블린 전사( farm_settler_b )"]
  x1 --> x13
  x14["잿개울 골짜기의 고블린 전사( farm_settler_c )"]
  x1 --> x14
  x15["잿개울 골짜기 화면  story23 "]
  x1 --> x15
  x16["회색귀 옛 굴의 회색귀 두목 그루샥( grushak )"]
  x1 --> x16
  x17["dead_grushak"]:::flag
  x16 ==> x17
  x18["spared_grushak"]:::flag
  x16 ==> x18
  x19["회색귀 옛 굴의 회색귀 두목 그루샥( grushak_well )"]
  x1 --> x19
  x20["그 밖의 4곳"]
  x1 --> x20
  x7 --> x6
  x21["회색귀 옛 굴의 굴에 돌아온 망령( shade_0 )"]
  x7 --> x21
  x22["회색귀 옛 굴의 굴에 돌아온 망령( shade_1 )"]
  x7 --> x22
  x23["회색귀 옛 굴의 굴에 돌아온 망령( shade_2 )"]
  x7 --> x23
  x24["회색귀 옛 굴의 굴에 돌아온 망령( shade_3 )"]
  x7 --> x24
  x25["그 밖의 3곳"]
  x7 --> x25
  x8 --> x21
  x8 --> x22
  x8 --> x23
  x8 --> x24
  x26["회색귀 옛 굴 살펴보기 굶어 쓰러진 자리  starved_camp "]
  x8 --> x26
  x27["그 밖의 2곳"]
  x8 --> x27
  x28["대화 abbess_serei/shelter 선택지 3"]
  x9 --> x28
  x9 --> x6
  x29["저녁의 집 본원 살펴보기 줄 끝의 작은 형체들  greyears_froz…"]
  x9 --> x29
  x30["바르탄 영지의 사슬에 묶인 회색귀( chained_greyear_0 )"]
  x9 --> x30
  x31["바르탄 영지의 사슬에 묶인 회색귀( chained_greyear_1 )"]
  x9 --> x31
  x32["그 밖의 6곳"]
  x9 --> x32
  x33["대화 recruit_torvan"]:::neg
  x17 -. "막음" .-> x33
  x17 -. "막음" .-> x16
  x17 -. "막음" .-> x19
  x34["퀘스트 남쪽 길의 고블린"]
  x17 --> x34
  x35["그 밖의 1곳"]
  x17 --> x35
  x36["이름의 책  grushak "]:::neg
  x18 -. "막음" .-> x36
```

### goblins_sold

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#goblins_sold) · 켜는 곳 1 · 바꾸는 곳 11 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["goblins_sold"]:::flag
  x2["대화 greyear_hollow/sold"]:::src
  x2 --> x1
  x3["대화 abbess_serei/shelter 선택지 3"]
  x1 --> x3
  x4["대화 greyear_hollow"]
  x1 --> x4
  x5["goblins_resettled"]:::flag
  x4 ==> x5
  x6["goblins_scattered"]:::flag
  x4 ==> x6
  x7["goblins_slain"]:::flag
  x4 ==> x7
  x8["저녁의 집 본원 살펴보기 줄 끝의 작은 형체들  greyears_froz…"]
  x1 --> x8
  x9["found_greyears_frozen"]:::flag
  x8 ==> x9
  x10["바르탄 영지의 사슬에 묶인 회색귀( chained_greyear_0 )"]
  x1 --> x10
  x11["바르탄 영지의 사슬에 묶인 회색귀( chained_greyear_1 )"]
  x1 --> x11
  x12["바르탄 영지의 사슬에 묶인 회색귀( chained_greyear_2 )"]
  x1 --> x12
  x13["바르탄 영지 살펴보기 사슬에 묶인 회색귀  chained_greyears…"]
  x1 --> x13
  x14["퀘스트 움푹 땅의 회색귀"]
  x1 --> x14
  x15["에필로그  regions/greyears_wake "]
  x1 --> x15
  x16["종  bell_2 "]
  x1 --> x16
  x17["사건 장부  d_goblins_sold "]
  x1 --> x17
  x18["대화 calledan_inn_halda/greet 선택지 4"]
  x5 --> x18
  x19["대화 calledan_inn_merchant/greet 선택지 4"]
  x5 --> x19
  x20["대화 calledan_inn_orel/greet 선택지 5"]
  x5 --> x20
  x5 --> x4
  x21["대화 recruit_bruna/terms 선택지 2"]
  x5 --> x21
  x22["그 밖의 11곳"]
  x5 --> x22
  x6 --> x4
  x23["회색귀 옛 굴의 굴에 돌아온 망령( shade_0 )"]
  x6 --> x23
  x24["회색귀 옛 굴의 굴에 돌아온 망령( shade_1 )"]
  x6 --> x24
  x25["회색귀 옛 굴의 굴에 돌아온 망령( shade_2 )"]
  x6 --> x25
  x26["회색귀 옛 굴의 굴에 돌아온 망령( shade_3 )"]
  x6 --> x26
  x27["그 밖의 3곳"]
  x6 --> x27
  x7 --> x23
  x7 --> x24
  x7 --> x25
  x7 --> x26
  x28["회색귀 옛 굴 살펴보기 굶어 쓰러진 자리  starved_camp "]
  x7 --> x28
  x29["그 밖의 2곳"]
  x7 --> x29
  x30["퀘스트 저녁의 집"]
  x9 --> x30
  x31["퀘스트 회색귀의 옛 굴"]
  x9 --> x31
```

### goblins_scattered

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#goblins_scattered) · 켜는 곳 1 · 바꾸는 곳 8 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["goblins_scattered"]:::flag
  x2["대화 greyear_hollow/scatter"]:::src
  x2 --> x1
  x3["대화 greyear_hollow"]
  x1 --> x3
  x4["goblins_resettled"]:::flag
  x3 ==> x4
  x5["goblins_slain"]:::flag
  x3 ==> x5
  x6["goblins_sold"]:::flag
  x3 ==> x6
  x7["회색귀 옛 굴의 굴에 돌아온 망령( shade_0 )"]
  x1 --> x7
  x8["회색귀 옛 굴의 굴에 돌아온 망령( shade_1 )"]
  x1 --> x8
  x9["회색귀 옛 굴의 굴에 돌아온 망령( shade_2 )"]
  x1 --> x9
  x10["회색귀 옛 굴의 굴에 돌아온 망령( shade_3 )"]
  x1 --> x10
  x11["회색귀 옛 굴 살펴보기 굶어 쓰러진 자리  starved_camp "]
  x1 --> x11
  x12["gw_starved"]:::flag
  x11 ==> x12
  x13["퀘스트 움푹 땅의 회색귀"]
  x1 --> x13
  x14["사건 장부  d_goblins_scattered "]
  x1 --> x14
  x15["대화 calledan_inn_halda/greet 선택지 4"]
  x4 --> x15
  x16["대화 calledan_inn_merchant/greet 선택지 4"]
  x4 --> x16
  x17["대화 calledan_inn_orel/greet 선택지 5"]
  x4 --> x17
  x4 --> x3
  x18["대화 recruit_bruna/terms 선택지 2"]
  x4 --> x18
  x19["그 밖의 11곳"]
  x4 --> x19
  x5 --> x7
  x5 --> x8
  x5 --> x9
  x5 --> x10
  x5 --> x11
  x20["그 밖의 2곳"]
  x5 --> x20
  x21["대화 abbess_serei/shelter 선택지 3"]
  x6 --> x21
  x6 --> x3
  x22["저녁의 집 본원 살펴보기 줄 끝의 작은 형체들  greyears_froz…"]
  x6 --> x22
  x23["바르탄 영지의 사슬에 묶인 회색귀( chained_greyear_0 )"]
  x6 --> x23
  x24["바르탄 영지의 사슬에 묶인 회색귀( chained_greyear_1 )"]
  x6 --> x24
  x25["그 밖의 6곳"]
  x6 --> x25
  x26["퀘스트 회색귀의 옛 굴"]
  x12 --> x26
```

### goblins_slain

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#goblins_slain) · 켜는 곳 1 · 바꾸는 곳 7 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["goblins_slain"]:::flag
  x2["대화 greyear_hollow/fight"]:::src
  x2 --> x1
  x3["회색귀 옛 굴의 굴에 돌아온 망령( shade_0 )"]
  x1 --> x3
  x4["회색귀 옛 굴의 굴에 돌아온 망령( shade_1 )"]
  x1 --> x4
  x5["회색귀 옛 굴의 굴에 돌아온 망령( shade_2 )"]
  x1 --> x5
  x6["회색귀 옛 굴의 굴에 돌아온 망령( shade_3 )"]
  x1 --> x6
  x7["회색귀 옛 굴 살펴보기 굶어 쓰러진 자리  starved_camp "]
  x1 --> x7
  x8["gw_starved"]:::flag
  x7 ==> x8
  x9["퀘스트 움푹 땅의 회색귀"]
  x1 --> x9
  x10["종  bell_2 "]
  x1 --> x10
  x11["퀘스트 회색귀의 옛 굴"]
  x8 --> x11
```

### ashcloak_truce

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#ashcloak_truce) · 켜는 곳 1 · 바꾸는 곳 9 · 막는 곳 2

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["ashcloak_truce"]:::flag
  x2["대화 ashcloak_ambush/truce"]:::src
  x2 --> x1
  x3["대화 ashcloak_ambush"]
  x1 --> x3
  x4["ashcloak_fled"]:::flag
  x3 ==> x4
  x5["ashcloak_heraldry"]:::flag
  x3 ==> x5
  x6["ashcloak_reluctant"]:::flag
  x3 ==> x6
  x7["대화 eve_of_border/greet 선택지 1"]
  x1 --> x7
  x8["대화 kiln_couple"]
  x1 --> x8
  x9["kiln_message"]:::flag
  x8 ==> x9
  x10["kiln_porridge"]:::flag
  x8 ==> x10
  x11["대화 marok_camp/greet 선택지 6"]
  x1 --> x11
  x12["호박 평원의 재망토 정찰병( crater_scout_0 )"]:::neg
  x1 -. "막음" .-> x12
  x13["호박 평원의 재망토 정찰병( crater_ally_0 )"]
  x1 --> x13
  x14["호박 평원의 재망토 정찰병( crater_scout_1 )"]:::neg
  x1 -. "막음" .-> x14
  x15["호박 평원의 재망토 정찰병( crater_ally_1 )"]
  x1 --> x15
  x16["캠프의 사이라 벨( sayra )"]
  x1 --> x16
  x17["퀘스트 재 망토"]
  x1 --> x17
  x18["사건 장부  d_ashcloak_truce "]
  x1 --> x18
  x4 --> x3
  x19["대화 ashcloak_hunt"]
  x4 --> x19
  x20["대화 ashcloak_hunt/greet 선택지 1"]
  x4 --> x20
  x21["대화 ashcloak_hunt/greet 선택지 2"]
  x4 --> x21
  x22["대화 marok_camp/greet 선택지 7"]
  x4 --> x22
  x23["그 밖의 4곳"]
  x4 --> x23
  x24["대화 ashcloak_ambush/greet 선택지 3"]
  x5 --> x24
  x25["대화 ashcloak_ambush/decide 선택지 2"]
  x6 --> x25
  x26["대화 ashcloak_ambush/greet 선택지 1"]
  x9 --> x26
  x9 --> x8
  x27["대화 kiln_couple/rocks 선택지 1"]:::neg
  x9 -. "막음" .-> x27
  x10 -. "막음" .-> x8
```

### ashcloak_fled

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled) · 켜는 곳 2 · 바꾸는 곳 9 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["ashcloak_fled"]:::flag
  x2["대화 ashcloak_ambush/withdraw"]:::src
  x2 --> x1
  x3["언덕길의 사이라 벨( sayra )"]:::src
  x3 --> x1
  x4["대화 ashcloak_ambush"]
  x1 --> x4
  x5["ashcloak_heraldry"]:::flag
  x4 ==> x5
  x6["ashcloak_reluctant"]:::flag
  x4 ==> x6
  x7["ashcloak_slain"]:::flag
  x4 ==> x7
  x8["대화 ashcloak_hunt"]
  x1 --> x8
  x9["seen_ashcloak_hunt"]:::flag
  x8 ==> x9
  x10["대화 ashcloak_hunt/greet 선택지 1"]
  x1 --> x10
  x11["대화 ashcloak_hunt/greet 선택지 2"]
  x1 --> x11
  x12["대화 marok_camp/greet 선택지 7"]
  x1 --> x12
  x13["호박 평원의 재망토 정찰대( hunt_scout_0 )"]
  x1 --> x13
  x14["호박 평원의 재망토 정찰대( hunt_scout_1 )"]
  x1 --> x14
  x15["호박 평원의 재망토 정찰대( hunt_scout_2 )"]
  x1 --> x15
  x16["퀘스트 재 망토"]
  x1 --> x16
  x17["대화 ashcloak_ambush/greet 선택지 3"]
  x5 --> x17
  x18["대화 ashcloak_ambush/decide 선택지 2"]
  x6 --> x18
  x7 --> x8
  x19["대화 ashcloak_hunt/greet 선택지 3"]
  x7 --> x19
  x20["대화 kiln_couple"]
  x7 --> x20
  x21["대화 marok_camp/greet 선택지 1"]
  x7 --> x21
  x22["호박 평원의 재망토 복수조( hunt_avenger_0 )"]
  x7 --> x22
  x23["그 밖의 28곳"]
  x7 --> x23
  x24["호박 평원의 재망토 복수조( rr_ashcloak_0 )"]:::neg
  x9 -. "막음" .-> x24
  x25["호박 평원의 재망토 복수조( rr_ashcloak_1 )"]:::neg
  x9 -. "막음" .-> x25
  x26["호박 평원의 재망토 복수조( rr_ashcloak_2 )"]:::neg
  x9 -. "막음" .-> x26
  x27["호박 평원의 재망토 복수조( rr_ashcloak_3 )"]:::neg
  x9 -. "막음" .-> x27
  x28["호박 평원의 재망토 복수조( rr_ashcloak_4 )"]:::neg
  x9 -. "막음" .-> x28
  x29["그 밖의 4곳"]
  x9 --> x29
```

### ashcloak_slain

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#ashcloak_slain) · 켜는 곳 1 · 바꾸는 곳 24 · 막는 곳 9

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["ashcloak_slain"]:::flag
  x2["대화 ashcloak_ambush/fight"]:::src
  x2 --> x1
  x3["대화 ashcloak_hunt"]
  x1 --> x3
  x4["seen_ashcloak_hunt"]:::flag
  x3 ==> x4
  x5["대화 ashcloak_hunt/greet 선택지 3"]
  x1 --> x5
  x6["대화 kiln_couple"]
  x1 --> x6
  x7["kiln_message"]:::flag
  x6 ==> x7
  x8["kiln_porridge"]:::flag
  x6 ==> x8
  x9["대화 marok_camp/greet 선택지 1"]
  x1 --> x9
  x10["호박 평원의 재망토 복수조( hunt_avenger_0 )"]
  x1 --> x10
  x11["호박 평원의 재망토 복수조( hunt_avenger_1 )"]
  x1 --> x11
  x12["호박 평원의 재망토 복수조( hunt_avenger_2 )"]
  x1 --> x12
  x13["호박 평원의 재망토 복수조( hunt_avenger_3 )"]
  x1 --> x13
  x14["호박 평원의 재망토 복수조( hunt_avenger_4 )"]
  x1 --> x14
  x15["호박 평원의 재망토 복수조( rr_ashcloak_0 )"]
  x1 --> x15
  x16["rr_ashcloak_done"]:::flag
  x15 ==> x16
  x17["호박 평원의 재망토 복수조( rr_ashcloak_1 )"]
  x1 --> x17
  x18["호박 평원의 재망토 복수조( rr_ashcloak_2 )"]
  x1 --> x18
  x19["그 밖의 21곳"]
  x1 --> x19
  x4 -. "막음" .-> x15
  x4 -. "막음" .-> x17
  x4 -. "막음" .-> x18
  x20["호박 평원의 재망토 복수조( rr_ashcloak_3 )"]:::neg
  x4 -. "막음" .-> x20
  x21["호박 평원의 재망토 복수조( rr_ashcloak_4 )"]:::neg
  x4 -. "막음" .-> x21
  x22["그 밖의 4곳"]
  x4 --> x22
  x23["대화 ashcloak_ambush/greet 선택지 1"]
  x7 --> x23
  x7 --> x6
  x24["대화 kiln_couple/rocks 선택지 1"]:::neg
  x7 -. "막음" .-> x24
  x8 -. "막음" .-> x6
  x25["호박 평원의 황혼 물든 마법사( rr_house_0 )"]:::neg
  x16 -. "막음" .-> x25
  x26["호박 평원의 황혼 물든 마법사( rr_house_1 )"]:::neg
  x16 -. "막음" .-> x26
  x27["호박 평원의 사제 시종( rr_house_2 )"]:::neg
  x16 -. "막음" .-> x27
  x28["호박 평원의 저녁의 집 수사( rr_house_3 )"]:::neg
  x16 -. "막음" .-> x28
  x29["호박 평원의 저녁의 집 수사( rr_house_4 )"]:::neg
  x16 -. "막음" .-> x29
  x30["그 밖의 6곳"]
  x16 --> x30
```

## 2막 갈림길

### act2_started

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act2_started) · 켜는 곳 1 · 바꾸는 곳 19 · 막는 곳 9

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act2_started"]:::flag
  x2["대화 border_threshold/cross"]:::src
  x2 --> x1
  x3["대화 border_threshold"]:::neg
  x1 -. "막음" .-> x3
  x4["대화 camp_bruna_act1"]:::neg
  x1 -. "막음" .-> x4
  x5["대화 camp_bruna_act2"]
  x1 --> x5
  x6["대화 camp_iren_act1"]:::neg
  x1 -. "막음" .-> x6
  x7["대화 camp_iren_act2"]
  x1 --> x7
  x8["대화 camp_isern_act1"]:::neg
  x1 -. "막음" .-> x8
  x9["대화 camp_isern_act2"]
  x1 --> x9
  x10["isern_left"]:::flag
  x9 ==> x10
  x11["대화 camp_leonic_act1"]:::neg
  x1 -. "막음" .-> x11
  x12["대화 camp_leonic_act2"]
  x1 --> x12
  x13["대화 camp_orso_act1"]:::neg
  x1 -. "막음" .-> x13
  x14["대화 camp_orso_act2"]
  x1 --> x14
  x15["대화 camp_sayra_act1"]:::neg
  x1 -. "막음" .-> x15
  x16["그 밖의 16곳"]
  x1 --> x16
  x17["대화 isern_maren/greet 선택지 2"]
  x10 --> x17
  x18["대화 isern_maren/greet 선택지 3"]:::neg
  x10 -. "막음" .-> x18
  x19["퀘스트 부치지 못한 편지"]
  x10 --> x19
```

### house_kept_freed

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) · 켜는 곳 3 · 바꾸는 곳 39 · 막는 곳 18

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["house_kept_freed"]:::flag
  x2["대화 abbess_serei/freed_peace"]:::src
  x2 --> x1
  x3["대화 abbess_serei/freed_fight"]:::src
  x3 --> x1
  x4["대화 abbess_serei/lamp_broken"]:::src
  x4 --> x1
  x5["대화 abbess_serei"]
  x1 --> x5
  x6["evening_lamp_broken"]:::flag
  x5 ==> x6
  x7["found_greyears_frozen"]:::flag
  x5 ==> x7
  x8["house_protected"]:::flag
  x5 ==> x8
  x9["대화 fenel_last/line 선택지 2"]
  x1 --> x9
  x10["대화 house_cook"]
  x1 --> x10
  x11["house_bread_count"]:::flag
  x10 ==> x11
  x12["house_bread_got"]:::flag
  x10 ==> x12
  x13["대화 house_doubter"]
  x1 --> x13
  x14["house_saw_rows"]:::flag
  x13 ==> x14
  x15["house_wardens_away"]:::flag
  x13 ==> x15
  x16["대화 orel_letters/greet 선택지 1"]
  x1 --> x16
  x17["대화 orel_letters/greet 선택지 2"]:::neg
  x1 -. "막음" .-> x17
  x18["대화 vesperon_last/q2 선택지 3"]
  x1 --> x18
  x19["호박 평원의 황혼 물든 마법사( rr_house_0 )"]
  x1 --> x19
  x20["rr_house_done"]:::flag
  x19 ==> x20
  x21["호박 평원의 황혼 물든 마법사( rr_house_1 )"]
  x1 --> x21
  x22["호박 평원의 사제 시종( rr_house_2 )"]
  x1 --> x22
  x23["호박 평원의 저녁의 집 수사( rr_house_3 )"]
  x1 --> x23
  x24["호박 평원의 저녁의 집 수사( rr_house_4 )"]
  x1 --> x24
  x25["그 밖의 45곳"]
  x1 --> x25
  x6 --> x5
  x26["대화 abbess_serei/shelter 선택지 6"]:::neg
  x6 -. "막음" .-> x26
  x27["저녁의 집 본원의 늘어진 그림자( long_shadow_0 )"]:::neg
  x6 -. "막음" .-> x27
  x28["저녁의 집 본원의 늘어진 그림자( long_shadow_1 )"]:::neg
  x6 -. "막음" .-> x28
  x29["저녁의 집 본원의 늘어진 그림자( long_shadow_2 )"]:::neg
  x6 -. "막음" .-> x29
  x30["그 밖의 5곳"]
  x6 --> x30
  x31["퀘스트 저녁의 집"]
  x7 --> x31
  x32["퀘스트 회색귀의 옛 굴"]
  x7 --> x32
  x8 --> x5
  x33["대화 calledan_factions/greet 선택지 4"]
  x8 --> x33
  x34["대화 calledan_factions/greet 선택지 5"]
  x8 --> x34
  x8 --> x16
  x8 -. "막음" .-> x17
  x35["그 밖의 6곳"]
  x8 --> x35
  x36["대화 abbess_serei/shelter 선택지 5"]
  x11 --> x36
  x37["대화 house_cook/greet 선택지 3"]:::neg
  x12 -. "막음" .-> x37
  x38["대화 house_waiting/greet 선택지 3"]
  x14 --> x38
  x15 --> x13
  x39["저녁의 집 본원의 경비 수사( cloister_warden_0 )"]:::neg
  x15 -. "막음" .-> x39
  x40["저녁의 집 본원의 경비 수사( cloister_warden_1 )"]:::neg
  x15 -. "막음" .-> x40
  x41["저녁의 집 본원의 경비 수사( praying_warden_0 )"]
  x15 --> x41
  x42["저녁의 집 본원의 경비 수사( praying_warden_1 )"]
  x15 --> x42
  x43["호박 평원의 재망토 복수조( rr_ashcloak_0 )"]:::neg
  x20 -. "막음" .-> x43
  x44["호박 평원의 재망토 복수조( rr_ashcloak_1 )"]:::neg
  x20 -. "막음" .-> x44
  x45["호박 평원의 재망토 복수조( rr_ashcloak_2 )"]:::neg
  x20 -. "막음" .-> x45
  x46["호박 평원의 재망토 복수조( rr_ashcloak_3 )"]:::neg
  x20 -. "막음" .-> x46
  x47["호박 평원의 재망토 복수조( rr_ashcloak_4 )"]:::neg
  x20 -. "막음" .-> x47
  x48["그 밖의 7곳"]
  x20 --> x48
```

### house_protected

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#house_protected) · 켜는 곳 1 · 바꾸는 곳 10 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["house_protected"]:::flag
  x2["대화 abbess_serei/protected"]:::src
  x2 --> x1
  x3["대화 abbess_serei"]
  x1 --> x3
  x4["evening_lamp_broken"]:::flag
  x3 ==> x4
  x5["found_greyears_frozen"]:::flag
  x3 ==> x5
  x6["house_kept_freed"]:::flag
  x3 ==> x6
  x7["대화 calledan_factions/greet 선택지 4"]
  x1 --> x7
  x8["대화 calledan_factions/greet 선택지 5"]
  x1 --> x8
  x9["대화 orel_letters/greet 선택지 1"]
  x1 --> x9
  x10["대화 orel_letters/greet 선택지 2"]:::neg
  x1 -. "막음" .-> x10
  x11["왕도 칼레단의 원장 세레이 담( serei_square )"]
  x1 --> x11
  x12["dead_serei"]:::flag
  x11 ==> x12
  x13["spared_serei"]:::flag
  x11 ==> x13
  x14["퀘스트 저녁의 집"]
  x1 --> x14
  x15["에필로그  regions/house_grows "]
  x1 --> x15
  x16["종  bell_3 "]
  x1 --> x16
  x17["bell_3"]:::flag
  x16 ==> x17
  x18["사건 장부  d_house_protected "]
  x1 --> x18
  x4 --> x3
  x19["대화 abbess_serei/shelter 선택지 6"]:::neg
  x4 -. "막음" .-> x19
  x20["저녁의 집 본원의 늘어진 그림자( long_shadow_0 )"]:::neg
  x4 -. "막음" .-> x20
  x21["저녁의 집 본원의 늘어진 그림자( long_shadow_1 )"]:::neg
  x4 -. "막음" .-> x21
  x22["저녁의 집 본원의 늘어진 그림자( long_shadow_2 )"]:::neg
  x4 -. "막음" .-> x22
  x23["그 밖의 5곳"]
  x4 --> x23
  x5 --> x14
  x24["퀘스트 회색귀의 옛 굴"]
  x5 --> x24
  x6 --> x3
  x25["대화 fenel_last/line 선택지 2"]
  x6 --> x25
  x26["대화 house_cook"]
  x6 --> x26
  x27["대화 house_doubter"]
  x6 --> x27
  x6 --> x9
  x28["그 밖의 52곳"]
  x6 --> x28
  x12 -. "막음" .-> x7
  x12 --> x8
  x12 --> x9
  x12 -. "막음" .-> x10
  x12 -. "막음" .-> x11
  x29["그 밖의 6곳"]
  x12 --> x29
  x30["이름의 책  serei "]:::neg
  x13 -. "막음" .-> x30
  x31["호박 평원의 미오의 어머니( mio_mother )"]
  x17 --> x31
  x32["호박 평원의 미오( mio )"]
  x17 --> x32
  x33["호박 평원 화면  mood0 "]
  x17 --> x33
  x34["종골 화면  mood0 "]
  x17 --> x34
  x35["하루장터 화면  mood0 "]
  x17 --> x35
  x36["그 밖의 1곳"]
  x17 --> x36
```

### house_seized

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#house_seized) · 켜는 곳 2 · 바꾸는 곳 10 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["house_seized"]:::flag
  x2["대화 abbess_serei/seized"]:::src
  x2 --> x1
  x3["대화 abbess_serei/seize_fight"]:::src
  x3 --> x1
  x4["대화 abbess_serei"]
  x1 --> x4
  x5["evening_lamp_broken"]:::flag
  x4 ==> x5
  x6["found_greyears_frozen"]:::flag
  x4 ==> x6
  x7["house_kept_freed"]:::flag
  x4 ==> x7
  x8["대화 calledan_factions/greet 선택지 6"]
  x1 --> x8
  x9["대화 camp_torvan_act2/greet 선택지 4"]
  x1 --> x9
  x10["대화 orel_letters/greet 선택지 1"]
  x1 --> x10
  x11["대화 orel_letters/greet 선택지 2"]:::neg
  x1 -. "막음" .-> x11
  x12["왕도 칼레단의 원장 세레이 담( serei_square )"]
  x1 --> x12
  x13["dead_serei"]:::flag
  x12 ==> x13
  x14["spared_serei"]:::flag
  x12 ==> x14
  x15["왕도 칼레단의 젊은 수사( house_asks )"]
  x1 --> x15
  x16["퀘스트 저녁의 집"]
  x1 --> x16
  x17["종  bell_3 "]
  x1 --> x17
  x18["bell_3"]:::flag
  x17 ==> x18
  x19["사건 장부  d_house_seized "]
  x1 --> x19
  x5 --> x4
  x20["대화 abbess_serei/shelter 선택지 6"]:::neg
  x5 -. "막음" .-> x20
  x21["저녁의 집 본원의 늘어진 그림자( long_shadow_0 )"]:::neg
  x5 -. "막음" .-> x21
  x22["저녁의 집 본원의 늘어진 그림자( long_shadow_1 )"]:::neg
  x5 -. "막음" .-> x22
  x23["저녁의 집 본원의 늘어진 그림자( long_shadow_2 )"]:::neg
  x5 -. "막음" .-> x23
  x24["그 밖의 5곳"]
  x5 --> x24
  x6 --> x16
  x25["퀘스트 회색귀의 옛 굴"]
  x6 --> x25
  x7 --> x4
  x26["대화 fenel_last/line 선택지 2"]
  x7 --> x26
  x27["대화 house_cook"]
  x7 --> x27
  x28["대화 house_doubter"]
  x7 --> x28
  x7 --> x10
  x29["그 밖의 52곳"]
  x7 --> x29
  x30["대화 calledan_factions/greet 선택지 4"]:::neg
  x13 -. "막음" .-> x30
  x31["대화 calledan_factions/greet 선택지 5"]
  x13 --> x31
  x13 --> x10
  x13 -. "막음" .-> x11
  x13 -. "막음" .-> x12
  x32["그 밖의 6곳"]
  x13 --> x32
  x33["이름의 책  serei "]:::neg
  x14 -. "막음" .-> x33
  x34["호박 평원의 미오의 어머니( mio_mother )"]
  x18 --> x34
  x35["호박 평원의 미오( mio )"]
  x18 --> x35
  x36["호박 평원 화면  mood0 "]
  x18 --> x36
  x37["종골 화면  mood0 "]
  x18 --> x37
  x38["하루장터 화면  mood0 "]
  x18 --> x38
  x39["그 밖의 1곳"]
  x18 --> x39
```

### seventh_anchor_cut

[깃발 문서](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) · 켜는 곳 2 · 바꾸는 곳 29 · 막는 곳 32

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["seventh_anchor_cut"]:::flag
  x2["대화 seventh_anchor/cut"]:::src
  x2 --> x1
  x3["일곱째 관문의 카스 엘스( kas )"]:::src
  x3 --> x1
  x4["대화 calledan_factions/greet 선택지 1"]:::neg
  x1 -. "막음" .-> x4
  x5["대화 calledan_factions/greet 선택지 2"]
  x1 --> x5
  x6["대화 marok_camp/greet 선택지 8"]
  x1 --> x6
  x7["대화 sayra_gate"]
  x1 --> x7
  x8["sayra_confessed_player"]:::flag
  x7 ==> x8
  x9["sayra_confessed_torvan"]:::flag
  x7 ==> x9
  x7 ==> x9
  x10["대화 sky_sinks"]
  x1 --> x10
  x11["대화 torvan_faces"]:::neg
  x1 -. "막음" .-> x11
  x12["대화 torvan_rine"]
  x1 --> x12
  x13["rine_knows_father"]:::flag
  x12 ==> x13
  x14["torvan_daughter_left"]:::flag
  x12 ==> x14
  x15["torvan_daughter_woken"]:::flag
  x12 ==> x15
  x16["대화 torvan_rine/greet 선택지 1"]
  x1 --> x16
  x17["왕도 칼레단의 테반 루크( teven )"]:::neg
  x1 -. "막음" .-> x17
  x18["왕도 칼레단 장면 인물  teven_beam "]:::neg
  x1 -. "막음" .-> x18
  x19["왕도 칼레단 살펴보기 무너진 망루  tower_shut "]
  x1 --> x19
  x20["그 밖의 49곳"]
  x1 --> x20
  x21["퀘스트 놓은 손"]
  x8 --> x21
  x22["대화 camp_sayra_act2/greet 선택지 2"]
  x9 --> x22
  x9 --> x21
  x9 --> x22
  x9 --> x21
  x23["대화 rine_camp"]
  x13 --> x23
  x24["퀘스트 일곱째 관문"]
  x13 --> x24
  x25["대화 camp_torvan_act2/greet 선택지 2"]
  x14 --> x25
  x26["대화 torvan_gate/greet 선택지 5"]
  x14 --> x26
  x27["대화 torvan_gate/held"]
  x14 --> x27
  x28["대화 torvan_gate/stayed"]
  x14 --> x28
  x14 -. "막음" .-> x12
  x29["그 밖의 3곳"]
  x14 --> x29
  x30["대화 camp_torvan_act2/greet 선택지 1"]
  x15 --> x30
  x15 -. "막음" .-> x25
  x31["대화 camp_torvan_act2/greet 선택지 4"]
  x15 --> x31
  x32["대화 camp_torvan_act2/greet 선택지 6"]
  x15 --> x32
  x33["대화 garden_vesperon/greet 선택지 3"]:::neg
  x15 -. "막음" .-> x33
  x34["그 밖의 19곳"]
  x15 --> x34
```

### seventh_anchor_kept

[깃발 문서](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_kept) · 켜는 곳 1 · 바꾸는 곳 7 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["seventh_anchor_kept"]:::flag
  x2["대화 seventh_anchor/kept"]:::src
  x2 --> x1
  x3["왕도 칼레단 맵 변화  seventh_anchor_kept "]
  x1 --> x3
  x4["퀘스트 일곱 닻"]
  x1 --> x4
  x5["퀘스트 서쪽 망루의 닻"]
  x1 --> x5
  x6["에필로그  regions/gate_evening "]
  x1 --> x6
  x7["종  bell_4 "]
  x1 --> x7
  x8["bell_4"]:::flag
  x7 ==> x8
  x9["사건 장부  d_seventh_anchor_kept "]
  x1 --> x9
  x10["대화 gw_pib_after/greet 선택지 2"]
  x8 --> x10
  x11["호박 평원 화면  mood1 "]
  x8 --> x11
  x12["종골 화면  mood1 "]
  x8 --> x12
  x13["저녁의 집 본원 화면  mood0 "]
  x8 --> x13
  x14["하루장터 화면  mood1 "]
  x8 --> x14
```

### olune_released

[깃발 문서](../10_World_State_and_Flags/flags_opqr.md#olune_released) · 켜는 곳 1 · 바꾸는 곳 7 · 막는 곳 4

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["olune_released"]:::flag
  x2["대화 olune_last/o_released"]:::src
  x2 --> x1
  x3["대화 olune_last"]:::neg
  x1 -. "막음" .-> x3
  x4["대화 serei_olune"]
  x1 --> x4
  x5["올루네 사원 장면 인물  olune "]:::neg
  x1 -. "막음" .-> x5
  x6["올루네 사원 화면  mood1 "]
  x1 --> x6
  x7["올루네 사원 화면  mover21_olune_open "]:::neg
  x1 -. "막음" .-> x7
  x8["올루네 사원 화면  mover22_olune_after "]
  x1 --> x8
  x9["컷신  olune_goddess (올루네 사원)"]:::neg
  x1 -. "막음" .-> x9
  x10["컷신  olune_rest (올루네 사원)"]
  x1 --> x10
  x11["종  bell_5 "]
  x1 --> x11
  x12["bell_5"]:::flag
  x11 ==> x12
  x13["사건 장부  d_olune_released "]
  x1 --> x13
  x14["대화 calledan_odric"]
  x12 --> x14
  x15["대화 ose_healer/greet 선택지 2"]
  x12 --> x15
  x16["호박 평원의 할다( halda )"]:::neg
  x12 -. "막음" .-> x16
  x17["호박 평원 살펴보기 경계가 서 있던 자리  border_gone "]
  x12 --> x17
  x18["호박 평원 맵 이동 → 바르탄, 먹힌 뒤"]
  x12 --> x18
  x19["그 밖의 7곳"]
  x12 --> x19
```

### olune_given_to_king

[깃발 문서](../10_World_State_and_Flags/flags_opqr.md#olune_given_to_king) · 켜는 곳 1 · 바꾸는 곳 5 · 막는 곳 4

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["olune_given_to_king"]:::flag
  x2["대화 olune_last/o_given"]:::src
  x2 --> x1
  x3["대화 olune_last"]:::neg
  x1 -. "막음" .-> x3
  x4["대화 serei_olune"]
  x1 --> x4
  x5["올루네 사원 장면 인물  olune "]:::neg
  x1 -. "막음" .-> x5
  x6["올루네 사원 화면  mover21_olune_open "]:::neg
  x1 -. "막음" .-> x6
  x7["올루네 사원 화면  mover22_olune_after "]
  x1 --> x7
  x8["컷신  olune_goddess (올루네 사원)"]:::neg
  x1 -. "막음" .-> x8
  x9["종  bell_5 "]
  x1 --> x9
  x10["bell_5"]:::flag
  x9 ==> x10
  x11["사건 장부  d_olune_given_to_king "]
  x1 --> x11
  x12["대화 calledan_odric"]
  x10 --> x12
  x13["대화 ose_healer/greet 선택지 2"]
  x10 --> x13
  x14["호박 평원의 할다( halda )"]:::neg
  x10 -. "막음" .-> x14
  x15["호박 평원 살펴보기 경계가 서 있던 자리  border_gone "]
  x10 --> x15
  x16["호박 평원 맵 이동 → 바르탄, 먹힌 뒤"]
  x10 --> x16
  x17["그 밖의 7곳"]
  x10 --> x17
```

### bruna_goddess_released

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#bruna_goddess_released) · 켜는 곳 1 · 바꾸는 곳 10 · 막는 곳 4

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["bruna_goddess_released"]:::flag
  x2["대화 olune_last/released"]:::src
  x2 --> x1
  x3["대화 camp_bruna_act2/greet 선택지 2"]
  x1 --> x3
  x4["대화 olune_last"]:::neg
  x1 -. "막음" .-> x4
  x5["대화 serei_olune"]
  x1 --> x5
  x6["올루네 사원 장면 인물  olune "]:::neg
  x1 -. "막음" .-> x6
  x7["올루네 사원 화면  mood1 "]
  x1 --> x7
  x8["올루네 사원 화면  mover21_olune_open "]:::neg
  x1 -. "막음" .-> x8
  x9["올루네 사원 화면  mover22_olune_after "]
  x1 --> x9
  x10["컷신  olune_goddess (올루네 사원)"]:::neg
  x1 -. "막음" .-> x10
  x11["컷신  olune_rest (올루네 사원)"]
  x1 --> x11
  x12["퀘스트 하루를 닫는 노래"]
  x1 --> x12
  x13["종  bell_5 "]
  x1 --> x13
  x14["bell_5"]:::flag
  x13 ==> x14
  x15["그 밖의 2곳"]
  x1 --> x15
  x16["대화 calledan_odric"]
  x14 --> x16
  x17["대화 ose_healer/greet 선택지 2"]
  x14 --> x17
  x18["호박 평원의 할다( halda )"]:::neg
  x14 -. "막음" .-> x18
  x19["호박 평원 살펴보기 경계가 서 있던 자리  border_gone "]
  x14 --> x19
  x20["호박 평원 맵 이동 → 바르탄, 먹힌 뒤"]
  x14 --> x20
  x21["그 밖의 7곳"]
  x14 --> x21
```

### bruna_mantle_taken

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#bruna_mantle_taken) · 켜는 곳 1 · 바꾸는 곳 9 · 막는 곳 4

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["bruna_mantle_taken"]:::flag
  x2["대화 olune_last/mantle"]:::src
  x2 --> x1
  x3["대화 camp_bruna_act2/greet 선택지 3"]
  x1 --> x3
  x4["대화 last_bell/greet 선택지 6"]
  x1 --> x4
  x5["대화 olune_last"]:::neg
  x1 -. "막음" .-> x5
  x6["대화 serei_olune"]
  x1 --> x6
  x7["대화 vesperon_last/q2 선택지 7"]
  x1 --> x7
  x8["올루네 사원 장면 인물  olune "]:::neg
  x1 -. "막음" .-> x8
  x9["올루네 사원 화면  mover21_olune_open "]:::neg
  x1 -. "막음" .-> x9
  x10["올루네 사원 화면  mover22_olune_after "]
  x1 --> x10
  x11["컷신  olune_goddess (올루네 사원)"]:::neg
  x1 -. "막음" .-> x11
  x12["퀘스트 하루를 닫는 노래"]
  x1 --> x12
  x13["에필로그  bruna/bruna_1 "]
  x1 --> x13
  x14["종  bell_5 "]
  x1 --> x14
  x15["bell_5"]:::flag
  x14 ==> x15
  x16["그 밖의 1곳"]
  x1 --> x16
  x17["대화 calledan_odric"]
  x15 --> x17
  x18["대화 ose_healer/greet 선택지 2"]
  x15 --> x18
  x19["호박 평원의 할다( halda )"]:::neg
  x15 -. "막음" .-> x19
  x20["호박 평원 살펴보기 경계가 서 있던 자리  border_gone "]
  x15 --> x20
  x21["호박 평원 맵 이동 → 바르탄, 먹힌 뒤"]
  x15 --> x21
  x22["그 밖의 7곳"]
  x15 --> x22
```

### bruna_voice_embraced

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#bruna_voice_embraced) · 켜는 곳 1 · 바꾸는 곳 12 · 막는 곳 4

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["bruna_voice_embraced"]:::flag
  x2["대화 olune_last/embraced"]:::src
  x2 --> x1
  x3["대화 bruna_high_priest"]
  x1 --> x3
  x4["bruna_put_down_bell"]:::flag
  x3 ==> x4
  x5["대화 olune_last"]:::neg
  x1 -. "막음" .-> x5
  x6["대화 serei_olune"]
  x1 --> x6
  x7["해시계탑의 브루나 오스케( high_priest_bruna )"]
  x1 --> x7
  x8["dead_bruna_foe"]:::flag
  x7 ==> x8
  x9["spared_bruna_foe"]:::flag
  x7 ==> x9
  x10["해시계탑의 저녁의 수사( chapel_brother_0 )"]
  x1 --> x10
  x11["해시계탑의 저녁의 수사( chapel_brother_1 )"]
  x1 --> x11
  x12["해시계탑의 저녁의 수사( chapel_brother_2 )"]
  x1 --> x12
  x13["올루네 사원 장면 인물  olune "]:::neg
  x1 -. "막음" .-> x13
  x14["올루네 사원 화면  mover21_olune_open "]:::neg
  x1 -. "막음" .-> x14
  x15["올루네 사원 화면  mover22_olune_after "]
  x1 --> x15
  x16["컷신  olune_goddess (올루네 사원)"]:::neg
  x1 -. "막음" .-> x16
  x17["퀘스트 하루를 닫는 노래"]
  x1 --> x17
  x18["그 밖의 4곳"]
  x1 --> x18
  x4 --> x17
  x19["에필로그  bruna/bruna_2 "]
  x4 --> x19
  x8 --> x17
  x20["이름의 책  bruna_foe "]
  x8 --> x20
  x9 -. "막음" .-> x20
```

### vesperon_heard_out

[깃발 문서](../10_World_State_and_Flags/flags_stuv.md#vesperon_heard_out) · 켜는 곳 1 · 바꾸는 곳 3 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["vesperon_heard_out"]:::flag
  x2["대화 garden_vesperon/heard"]:::src
  x2 --> x1
  x3["대화 garden_vesperon"]:::neg
  x1 -. "막음" .-> x3
  x4["대화 vesperon_last/greet 선택지 1"]
  x1 --> x4
  x5["대화 vesperon_last/q1 선택지 3"]
  x1 --> x5
  x6["퀘스트 정원의 노인"]
  x1 --> x6
```

### vesperon_defied

[깃발 문서](../10_World_State_and_Flags/flags_stuv.md#vesperon_defied) · 켜는 곳 1 · 바꾸는 곳 2 · 막는 곳 2

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["vesperon_defied"]:::flag
  x2["대화 garden_vesperon/defied"]:::src
  x2 --> x1
  x3["대화 garden_vesperon"]:::neg
  x1 -. "막음" .-> x3
  x4["대화 vesperon_last/greet 선택지 3"]
  x1 --> x4
  x5["호박 정원 장면 인물  vesperon "]:::neg
  x1 -. "막음" .-> x5
  x6["퀘스트 정원의 노인"]
  x1 --> x6
```

### vesperon_bargained

[깃발 문서](../10_World_State_and_Flags/flags_stuv.md#vesperon_bargained) · 켜는 곳 3 · 바꾸는 곳 1 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["vesperon_bargained"]:::flag
  x2["대화 garden_vesperon/b_torvan"]:::src
  x2 --> x1
  x3["대화 garden_vesperon/b_isern"]:::src
  x3 --> x1
  x4["대화 garden_vesperon/b_iren"]:::src
  x4 --> x1
  x5["퀘스트 정원의 노인"]
  x1 --> x5
```

### mark_spread_1

[깃발 문서](../10_World_State_and_Flags/flags_klmn.md#mark_spread_1) · 켜는 곳 1 · 바꾸는 곳 2 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["mark_spread_1"]:::flag
  x2["대화 dream_garden_1/accept"]:::src
  x2 --> x1
  x3["퀘스트 정원의 노인"]
  x1 --> x3
  x4["낙인의 힘  held_breath "]
  x1 --> x4
```

### mark_refused_1

[깃발 문서](../10_World_State_and_Flags/flags_klmn.md#mark_refused_1) · 켜는 곳 1 · 바꾸는 곳 4 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["mark_refused_1"]:::flag
  x2["대화 dream_garden_1/refuse"]:::src
  x2 --> x1
  x3["대화 ashcloak_ambush/decide 선택지 3"]
  x1 --> x3
  x4["대화 vesperon_last/q3 선택지 1"]
  x1 --> x4
  x5["퀘스트 정원의 노인"]
  x1 --> x5
  x6["낙인의 힘  clear_eyes "]
  x1 --> x6
```

### mark_spread_2

[깃발 문서](../10_World_State_and_Flags/flags_klmn.md#mark_spread_2) · 켜는 곳 1 · 바꾸는 곳 3 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["mark_spread_2"]:::flag
  x2["대화 dream_garden_3/accept"]:::src
  x2 --> x1
  x3["대화 ashcloak_hunt/greet 선택지 1"]:::neg
  x1 -. "막음" .-> x3
  x4["대화 ashcloak_hunt/greet 선택지 2"]
  x1 --> x4
  x5["퀘스트 정원의 노인"]
  x1 --> x5
  x6["낙인의 힘  evening_walk "]
  x1 --> x6
```

### mark_refused_2

[깃발 문서](../10_World_State_and_Flags/flags_klmn.md#mark_refused_2) · 켜는 곳 1 · 바꾸는 곳 2 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["mark_refused_2"]:::flag
  x2["대화 dream_garden_3/refuse"]:::src
  x2 --> x1
  x3["대화 vesperon_last/q3 선택지 1"]
  x1 --> x3
  x4["퀘스트 정원의 노인"]
  x1 --> x4
```

### mark_spread_3

[깃발 문서](../10_World_State_and_Flags/flags_klmn.md#mark_spread_3) · 켜는 곳 1 · 바꾸는 곳 7 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["mark_spread_3"]:::flag
  x2["대화 dream_garden_4/accept"]:::src
  x2 --> x1
  x3["대화 camp_sayra_act3/greet 선택지 3"]
  x1 --> x3
  x4["대화 last_bell/greet 선택지 3"]
  x1 --> x4
  x5["대화 last_bell/greet 선택지 4"]:::neg
  x1 -. "막음" .-> x5
  x6["대화 vesperon_last/greet 선택지 5"]
  x1 --> x6
  x7["대화 vesperon_last/claim"]
  x1 --> x7
  x8["act3_claimed_seat"]:::flag
  x7 ==> x8
  x9["퀘스트 정원의 노인"]
  x1 --> x9
  x10["에필로그  tis/tis_2 "]
  x1 --> x10
  x11["낙인의 힘  amber_gaze "]
  x1 --> x11
  x12["대화 bruna_bell"]
  x8 --> x12
  x13["대화 iren_last"]
  x8 --> x13
  x14["대화 iren_last/greet 선택지 4"]
  x8 --> x14
  x15["대화 last_bell"]
  x8 --> x15
  x8 --> x4
  x16["그 밖의 6곳"]
  x8 --> x16
```

### mark_refused_3

[깃발 문서](../10_World_State_and_Flags/flags_klmn.md#mark_refused_3) · 켜는 곳 1 · 바꾸는 곳 2 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["mark_refused_3"]:::flag
  x2["대화 dream_garden_4/refuse"]:::src
  x2 --> x1
  x3["대화 vesperon_last/q3 선택지 1"]
  x1 --> x3
  x4["퀘스트 정원의 노인"]
  x1 --> x4
```

## 3막 갈림길

### act3_started

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_started) · 켜는 곳 1 · 바꾸는 곳 18 · 막는 곳 7

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_started"]:::flag
  x2["대화 calledan_threshold/cross"]:::src
  x2 --> x1
  x3["대화 calledan_threshold"]:::neg
  x1 -. "막음" .-> x3
  x4["대화 camp_bruna_act2"]:::neg
  x1 -. "막음" .-> x4
  x5["대화 camp_bruna_act3"]
  x1 --> x5
  x6["대화 camp_iren_act2"]:::neg
  x1 -. "막음" .-> x6
  x7["대화 camp_iren_act3"]
  x1 --> x7
  x8["대화 camp_isern_act2"]:::neg
  x1 -. "막음" .-> x8
  x9["대화 camp_isern_act3"]
  x1 --> x9
  x10["대화 camp_leonic_act2"]:::neg
  x1 -. "막음" .-> x10
  x11["대화 camp_leonic_act3"]
  x1 --> x11
  x12["대화 camp_orso_act2"]:::neg
  x1 -. "막음" .-> x12
  x13["대화 camp_orso_act3"]
  x1 --> x13
  x14["대화 camp_sayra_act2"]:::neg
  x1 -. "막음" .-> x14
  x15["그 밖의 13곳"]
  x1 --> x15
```

### gate_open

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#gate_open) · 켜는 곳 12 · 바꾸는 곳 3 · 막는 곳 6

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["gate_open"]:::flag
  x2["대화 gnomon_gate/kept"]:::src
  x2 --> x1
  x3["대화 gnomon_gate/house_door"]:::src
  x3 --> x1
  x4["대화 gnomon_gate/lamp_down"]:::src
  x4 --> x1
  x5["대화 gnomon_gate/night_paid"]:::src
  x5 --> x1
  x6["왕도 칼레단의 점등인 카일렌 모르( lamplighter )"]:::src
  x6 --> x1
  x7["대화 gnomon_gate"]:::neg
  x1 -. "막음" .-> x7
  x8["왕도 칼레단의 늘어진 그림자( gate_shade_0 )"]:::neg
  x1 -. "막음" .-> x8
  x9["왕도 칼레단의 늘어진 그림자( gate_shade_1 )"]:::neg
  x1 -. "막음" .-> x9
  x10["왕도 칼레단의 늘어진 그림자( gate_shade_2 )"]:::neg
  x1 -. "막음" .-> x10
  x11["왕도 칼레단의 늘어진 그림자( gate_shade_3 )"]:::neg
  x1 -. "막음" .-> x11
  x12["왕도 칼레단 맵 이동 → 해시계탑"]
  x1 --> x12
  x13["왕도 칼레단 화면  mood13 "]
  x1 --> x13
  x14["컷신  calledan_gate (왕도 칼레단)"]:::neg
  x1 -. "막음" .-> x14
```

### act3_with_ashcloak

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) · 켜는 곳 3 · 바꾸는 곳 11 · 막는 곳 4

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_with_ashcloak"]:::flag
  x2["대화 calledan_factions/ashcloak"]:::src
  x2 --> x1
  x3["대화 calledan_factions/ashcloak_cut"]:::src
  x3 --> x1
  x4["대화 calledan_factions/ashcloak_heir"]:::src
  x4 --> x1
  x5["대화 camp_last_night"]
  x1 --> x5
  x6["last_night_seen"]:::flag
  x5 ==> x6
  x7["night_bruna"]:::flag
  x5 ==> x7
  x5 ==> x7
  x8["왕도 칼레단의 재망토 단장 마로크( marok_square )"]:::neg
  x1 -. "막음" .-> x8
  x9["왕도 칼레단의 재망토 기사( square_knight_0 )"]:::neg
  x1 -. "막음" .-> x9
  x10["왕도 칼레단의 재망토 기사( square_knight_1 )"]:::neg
  x1 -. "막음" .-> x10
  x11["왕도 칼레단의 재망토 기사( square_knight_2 )"]:::neg
  x1 -. "막음" .-> x11
  x12["왕도 칼레단의 재망토 기사( gate_knight_0 )"]
  x1 --> x12
  x13["왕도 칼레단의 재망토 기사( gate_knight_1 )"]
  x1 --> x13
  x14["왕도 칼레단의 재망토 기사( gate_knight_2 )"]
  x1 --> x14
  x15["왕도 칼레단의 재망토 기사( gate_knight_3 )"]
  x1 --> x15
  x16["왕도 칼레단의 다리야( dariya_gate )"]
  x1 --> x16
  x17["dead_dariya"]:::flag
  x16 ==> x17
  x18["spared_dariya"]:::flag
  x16 ==> x18
  x19["왕도 칼레단의 장터에서 온 빚꾼( lm_debtor_gate )"]
  x1 --> x19
  x20["왕도 칼레단 화면  mood1 "]
  x1 --> x20
  x21["그 밖의 3곳"]
  x1 --> x21
  x6 -. "막음" .-> x5
  x22["대화 gnomon_gate/greet 선택지 1"]:::neg
  x6 -. "막음" .-> x22
  x23["대화 tis_last_night"]
  x6 --> x23
  x24["대화 torvan_gate"]
  x6 --> x24
  x25["퀘스트 일곱 번의 종"]
  x6 --> x25
  x26["그 밖의 1곳"]
  x6 --> x26
  x27["대화 camp_last_night/greet 선택지 4"]:::neg
  x7 -. "막음" .-> x27
  x7 -. "막음" .-> x27
  x28["왕도 칼레단의 다리야( dariya_square )"]:::neg
  x17 -. "막음" .-> x28
  x29["왕도 칼레단의 장터에서 온 빚꾼( lm_debtor_square )"]:::neg
  x17 -. "막음" .-> x29
  x17 -. "막음" .-> x16
  x17 -. "막음" .-> x19
  x30["왕도 칼레단 아군 참전  gate_square "]:::neg
  x17 -. "막음" .-> x30
  x31["그 밖의 4곳"]
  x17 --> x31
  x32["이름의 책  dariya "]:::neg
  x18 -. "막음" .-> x32
```

### act3_with_house

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_with_house) · 켜는 곳 3 · 바꾸는 곳 8 · 막는 곳 5

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_with_house"]:::flag
  x2["대화 calledan_factions/house"]:::src
  x2 --> x1
  x3["대화 calledan_factions/house_seized"]:::src
  x3 --> x1
  x4["대화 calledan_factions/house_heir"]:::src
  x4 --> x1
  x5["대화 camp_last_night"]
  x1 --> x5
  x6["last_night_seen"]:::flag
  x5 ==> x6
  x7["night_bruna"]:::flag
  x5 ==> x7
  x5 ==> x7
  x8["대화 gnomon_gate/greet 선택지 5"]
  x1 --> x8
  x9["왕도 칼레단의 원장 세레이 담( serei_square )"]:::neg
  x1 -. "막음" .-> x9
  x10["왕도 칼레단의 저녁의 집 수사( square_brother_0 )"]:::neg
  x1 -. "막음" .-> x10
  x11["왕도 칼레단의 저녁의 집 수사( square_brother_1 )"]:::neg
  x1 -. "막음" .-> x11
  x12["왕도 칼레단의 저녁의 집 수사( gate_brother_0 )"]:::neg
  x1 -. "막음" .-> x12
  x13["왕도 칼레단의 저녁의 집 수사( gate_brother_1 )"]:::neg
  x1 -. "막음" .-> x13
  x14["왕도 칼레단의 다리야( dariya_gate )"]
  x1 --> x14
  x15["dead_dariya"]:::flag
  x14 ==> x15
  x16["spared_dariya"]:::flag
  x14 ==> x16
  x17["왕도 칼레단의 장터에서 온 빚꾼( lm_debtor_gate )"]
  x1 --> x17
  x18["왕도 칼레단 화면  mood1 "]
  x1 --> x18
  x19["퀘스트 재 망토"]
  x1 --> x19
  x20["퀘스트 저녁의 집"]
  x1 --> x20
  x21["그 밖의 1곳"]
  x1 --> x21
  x6 -. "막음" .-> x5
  x22["대화 gnomon_gate/greet 선택지 1"]:::neg
  x6 -. "막음" .-> x22
  x23["대화 tis_last_night"]
  x6 --> x23
  x24["대화 torvan_gate"]
  x6 --> x24
  x25["퀘스트 일곱 번의 종"]
  x6 --> x25
  x26["그 밖의 1곳"]
  x6 --> x26
  x27["대화 camp_last_night/greet 선택지 4"]:::neg
  x7 -. "막음" .-> x27
  x7 -. "막음" .-> x27
  x28["왕도 칼레단의 다리야( dariya_square )"]:::neg
  x15 -. "막음" .-> x28
  x29["왕도 칼레단의 장터에서 온 빚꾼( lm_debtor_square )"]:::neg
  x15 -. "막음" .-> x29
  x15 -. "막음" .-> x14
  x15 -. "막음" .-> x17
  x30["왕도 칼레단 아군 참전  gate_square "]:::neg
  x15 -. "막음" .-> x30
  x31["그 밖의 4곳"]
  x15 --> x31
  x32["이름의 책  dariya "]:::neg
  x16 -. "막음" .-> x32
```

### act3_alone

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_alone) · 켜는 곳 2 · 바꾸는 곳 6 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_alone"]:::flag
  x2["대화 calledan_factions/osrel"]:::src
  x2 --> x1
  x3["대화 calledan_factions/alone"]:::src
  x3 --> x1
  x4["대화 camp_last_night"]
  x1 --> x4
  x5["last_night_seen"]:::flag
  x4 ==> x5
  x6["night_bruna"]:::flag
  x4 ==> x6
  x4 ==> x6
  x7["왕도 칼레단의 다리야( dariya_gate )"]
  x1 --> x7
  x8["dead_dariya"]:::flag
  x7 ==> x8
  x9["spared_dariya"]:::flag
  x7 ==> x9
  x10["왕도 칼레단의 장터에서 온 빚꾼( lm_debtor_gate )"]
  x1 --> x10
  x11["왕도 칼레단 화면  mood1 "]
  x1 --> x11
  x12["퀘스트 재 망토"]
  x1 --> x12
  x13["퀘스트 해시계탑"]
  x1 --> x13
  x5 -. "막음" .-> x4
  x14["대화 gnomon_gate/greet 선택지 1"]:::neg
  x5 -. "막음" .-> x14
  x15["대화 tis_last_night"]
  x5 --> x15
  x16["대화 torvan_gate"]
  x5 --> x16
  x17["퀘스트 일곱 번의 종"]
  x5 --> x17
  x18["그 밖의 1곳"]
  x5 --> x18
  x19["대화 camp_last_night/greet 선택지 4"]:::neg
  x6 -. "막음" .-> x19
  x6 -. "막음" .-> x19
  x20["왕도 칼레단의 다리야( dariya_square )"]:::neg
  x8 -. "막음" .-> x20
  x21["왕도 칼레단의 장터에서 온 빚꾼( lm_debtor_square )"]:::neg
  x8 -. "막음" .-> x21
  x8 -. "막음" .-> x7
  x8 -. "막음" .-> x10
  x22["왕도 칼레단 아군 참전  gate_square "]:::neg
  x8 -. "막음" .-> x22
  x23["그 밖의 4곳"]
  x8 --> x23
  x24["이름의 책  dariya "]:::neg
  x9 -. "막음" .-> x24
```

### anchors_given

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#anchors_given) · 켜는 곳 2 · 바꾸는 곳 2 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["anchors_given"]:::flag
  x2["대화 spare_anchor/iren"]:::src
  x2 --> x1
  x3["대화 spare_anchor/isern"]:::src
  x3 --> x1
  x4["대화 spare_anchor"]:::neg
  x1 -. "막음" .-> x4
  x5["해시계탑 장면 인물  spare_beam "]
  x1 --> x5
  x6["퀘스트 해시계탑"]
  x1 --> x6
```

### anchors_left

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#anchors_left) · 켜는 곳 1 · 바꾸는 곳 2 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["anchors_left"]:::flag
  x2["대화 spare_anchor/none"]:::src
  x2 --> x1
  x3["대화 spare_anchor"]:::neg
  x1 -. "막음" .-> x3
  x4["대화 vesperon_last/q2 선택지 6"]
  x1 --> x4
  x5["퀘스트 해시계탑"]
  x1 --> x5
```

### isern_reversed_calc

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#isern_reversed_calc) · 켜는 곳 1 · 바꾸는 곳 2 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["isern_reversed_calc"]:::flag
  x2["대화 isern_maren/reversed"]:::src
  x2 --> x1
  x3["대화 isern_maren"]:::neg
  x1 -. "막음" .-> x3
  x4["대화 last_bell/greet 선택지 6"]
  x1 --> x4
  x5["퀘스트 부치지 못한 편지"]
  x1 --> x5
```

### isern_took_heir

[깃발 문서](../10_World_State_and_Flags/flags_ghij.md#isern_took_heir) · 켜는 곳 1 · 바꾸는 곳 4 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["isern_took_heir"]:::flag
  x2["대화 isern_maren/heir"]:::src
  x2 --> x1
  x3["대화 isern_maren"]:::neg
  x1 -. "막음" .-> x3
  x4["퀘스트 부치지 못한 편지"]
  x1 --> x4
  x5["에필로그  isern/isern_6 "]
  x1 --> x5
  x6["에필로그  isern/isern_7 "]
  x1 --> x6
```

### act3_vesperon_yielded

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_yielded) · 켜는 곳 1 · 바꾸는 곳 7 · 막는 곳 2

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_vesperon_yielded"]:::flag
  x2["대화 vesperon_last/yield"]:::src
  x2 --> x1
  x3["대화 bruna_bell"]
  x1 --> x3
  x4["bruna_rang_bell"]:::flag
  x3 ==> x4
  x5["bruna_silenced_bell"]:::flag
  x3 ==> x5
  x6["대화 iren_last"]
  x1 --> x6
  x7["iren_begged_player"]:::flag
  x6 ==> x7
  x8["iren_chose_end"]:::flag
  x6 ==> x8
  x9["iren_fought_last"]:::flag
  x6 ==> x9
  x10["대화 last_bell"]
  x1 --> x10
  x11["act3_gnomon_shattered"]:::flag
  x10 ==> x11
  x12["act3_player_caught_sun"]:::flag
  x10 ==> x12
  x13["act3_rite_rewritten"]:::flag
  x10 ==> x13
  x14["대화 last_bell/greet 선택지 2"]
  x1 --> x14
  x15["대화 vesperon_last"]:::neg
  x1 -. "막음" .-> x15
  x16["컷신  gnomon_king (해시계탑)"]:::neg
  x1 -. "막음" .-> x16
  x17["퀘스트 해시계탑"]
  x1 --> x17
  x18["에필로그  world/names_read "]
  x1 --> x18
  x19["종  bell_7 "]
  x1 --> x19
  x20["퀘스트 하루를 닫는 노래"]
  x4 --> x20
  x21["에필로그  bruna/bruna_4 "]
  x4 --> x21
  x5 --> x20
  x22["퀘스트 멈춘 숨"]
  x7 --> x22
  x23["에필로그  iren/iren_4 "]
  x7 --> x23
  x24["에필로그  iren/iren_5 "]
  x7 --> x24
  x8 --> x22
  x25["에필로그  iren/iren_6_haskin "]
  x8 --> x25
  x26["에필로그  iren/iren_6 "]
  x8 --> x26
  x27["에필로그  iren/iren_7 "]
  x8 --> x27
  x28["해시계탑의 이렌 콜( iren_foe )"]
  x9 --> x28
  x9 --> x22
  x29["에필로그  iren/iren_8 "]
  x9 --> x29
  x30["퀘스트 반해 낙인"]
  x11 --> x30
  x11 --> x17
  x31["에필로그  world/shattered "]
  x11 --> x31
  x32["에필로그  torvan/torvan_6 "]
  x11 --> x32
  x12 --> x30
  x12 --> x17
  x33["에필로그  last/full "]
  x12 --> x33
  x13 --> x30
  x13 --> x17
  x34["에필로그  world/gentle "]
  x13 --> x34
  x35["에필로그  regions/gate_evening "]
  x13 --> x35
  x36["에필로그  regions/sanctuary "]
  x13 --> x36
  x37["그 밖의 5곳"]
  x13 --> x37
```

### act3_vesperon_fell

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) · 켜는 곳 7 · 바꾸는 곳 10 · 막는 곳 2

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_vesperon_fell"]:::flag
  x2["대화 vesperon_last/fight"]:::src
  x2 --> x1
  x3["대화 vesperon_last/shaken"]:::src
  x3 --> x1
  x4["해시계탑의 베스페론( vesperon )"]:::src
  x4 --> x1
  x5["해시계탑 물체·장치  mirror_a "]:::src
  x5 --> x1
  x6["해시계탑 물체·장치  mirror_b "]:::src
  x6 --> x1
  x7["대화 bruna_bell"]
  x1 --> x7
  x8["bruna_rang_bell"]:::flag
  x7 ==> x8
  x9["bruna_silenced_bell"]:::flag
  x7 ==> x9
  x10["대화 iren_last"]
  x1 --> x10
  x11["iren_begged_player"]:::flag
  x10 ==> x11
  x12["iren_chose_end"]:::flag
  x10 ==> x12
  x13["iren_fought_last"]:::flag
  x10 ==> x13
  x14["대화 last_bell"]
  x1 --> x14
  x15["act3_gnomon_shattered"]:::flag
  x14 ==> x15
  x16["act3_player_caught_sun"]:::flag
  x14 ==> x16
  x17["act3_rite_rewritten"]:::flag
  x14 ==> x17
  x18["대화 last_bell/greet 선택지 1"]
  x1 --> x18
  x19["대화 vesperon_last"]:::neg
  x1 -. "막음" .-> x19
  x1 --> x5
  x1 --> x6
  x20["해시계탑 물체·장치  mirror_c "]
  x1 --> x20
  x21["해시계탑 물체·장치  mirror_d "]
  x1 --> x21
  x22["컷신  gnomon_king (해시계탑)"]:::neg
  x1 -. "막음" .-> x22
  x23["퀘스트 해시계탑"]
  x1 --> x23
  x24["종  bell_7 "]
  x1 --> x24
  x25["퀘스트 하루를 닫는 노래"]
  x8 --> x25
  x26["에필로그  bruna/bruna_4 "]
  x8 --> x26
  x9 --> x25
  x27["퀘스트 멈춘 숨"]
  x11 --> x27
  x28["에필로그  iren/iren_4 "]
  x11 --> x28
  x29["에필로그  iren/iren_5 "]
  x11 --> x29
  x12 --> x27
  x30["에필로그  iren/iren_6_haskin "]
  x12 --> x30
  x31["에필로그  iren/iren_6 "]
  x12 --> x31
  x32["에필로그  iren/iren_7 "]
  x12 --> x32
  x33["해시계탑의 이렌 콜( iren_foe )"]
  x13 --> x33
  x13 --> x27
  x34["에필로그  iren/iren_8 "]
  x13 --> x34
  x35["퀘스트 반해 낙인"]
  x15 --> x35
  x15 --> x23
  x36["에필로그  world/shattered "]
  x15 --> x36
  x37["에필로그  torvan/torvan_6 "]
  x15 --> x37
  x16 --> x35
  x16 --> x23
  x38["에필로그  last/full "]
  x16 --> x38
  x17 --> x35
  x17 --> x23
  x39["에필로그  world/gentle "]
  x17 --> x39
  x40["에필로그  regions/gate_evening "]
  x17 --> x40
  x41["에필로그  regions/sanctuary "]
  x17 --> x41
  x42["그 밖의 5곳"]
  x17 --> x42
```

### act3_walked_away

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_walked_away) · 켜는 곳 1 · 바꾸는 곳 8 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_walked_away"]:::flag
  x2["대화 gnomon_threshold/away"]:::src
  x2 --> x1
  x3["퀘스트 반해 낙인"]
  x1 --> x3
  x4["퀘스트 정원의 노인"]
  x1 --> x4
  x5["퀘스트 해시계탑"]
  x1 --> x5
  x6["퀘스트 입장료"]
  x1 --> x6
  x7["에필로그  world/walked_freed "]
  x1 --> x7
  x8["에필로그  world/walked "]
  x1 --> x8
  x9["에필로그  last/walked "]
  x1 --> x9
  x10["종  bell_7 "]
  x1 --> x10
```

## 결말

### act3_sun_set_free

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free) · 켜는 곳 2 · 바꾸는 곳 16 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_sun_set_free"]:::flag
  x2["대화 last_bell/free_fell"]:::src
  x2 --> x1
  x3["대화 last_bell/free_yielded"]:::src
  x3 --> x1
  x4["퀘스트 반해 낙인"]
  x1 --> x4
  x5["퀘스트 해시계탑"]
  x1 --> x5
  x6["에필로그  world/names_read "]
  x1 --> x6
  x7["에필로그  world/sunset "]
  x1 --> x7
  x8["에필로그  regions/gate_village "]
  x1 --> x8
  x9["에필로그  regions/sanctuary "]
  x1 --> x9
  x10["에필로그  regions/greyears_wake "]
  x1 --> x10
  x11["에필로그  regions/den_pup "]
  x1 --> x11
  x12["에필로그  regions/ashcloaks "]
  x1 --> x12
  x13["에필로그  byroads/db_bell "]
  x1 --> x13
  x14["에필로그  byroads/nh_dark "]
  x1 --> x14
  x15["에필로그  byroads/nh_bright "]
  x1 --> x15
  x16["그 밖의 4곳"]
  x1 --> x16
```

### act3_vesperon_caught_sun

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_caught_sun) · 켜는 곳 1 · 바꾸는 곳 3 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_vesperon_caught_sun"]:::flag
  x2["대화 last_bell/vesperon"]:::src
  x2 --> x1
  x3["퀘스트 반해 낙인"]
  x1 --> x3
  x4["퀘스트 해시계탑"]
  x1 --> x4
  x5["에필로그  world/king_god "]
  x1 --> x5
```

### act3_player_caught_sun

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_player_caught_sun) · 켜는 곳 1 · 바꾸는 곳 3 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_player_caught_sun"]:::flag
  x2["대화 last_bell/player"]:::src
  x2 --> x1
  x3["퀘스트 반해 낙인"]
  x1 --> x3
  x4["퀘스트 해시계탑"]
  x1 --> x4
  x5["에필로그  last/full "]
  x1 --> x5
```

### player_kept_endings

[깃발 문서](../10_World_State_and_Flags/flags_opqr.md#player_kept_endings) · 켜는 곳 1 · 바꾸는 곳 1 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["player_kept_endings"]:::flag
  x2["대화 last_bell/keep"]:::src
  x2 --> x1
  x3["에필로그  world/player_night "]
  x1 --> x3
```

### player_erased_endings

[깃발 문서](../10_World_State_and_Flags/flags_opqr.md#player_erased_endings) · 켜는 곳 1 · 바꾸는 곳 2 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["player_erased_endings"]:::flag
  x2["대화 last_bell/erase"]:::src
  x2 --> x1
  x3["에필로그  world/player_endless "]
  x1 --> x3
  x4["에필로그  iren/iren_4 "]
  x1 --> x4
```

### act3_rite_rewritten

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_rite_rewritten) · 켜는 곳 1 · 바꾸는 곳 10 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_rite_rewritten"]:::flag
  x2["대화 last_bell/rewritten"]:::src
  x2 --> x1
  x3["퀘스트 반해 낙인"]
  x1 --> x3
  x4["퀘스트 해시계탑"]
  x1 --> x4
  x5["에필로그  world/gentle "]
  x1 --> x5
  x6["에필로그  regions/gate_evening "]
  x1 --> x6
  x7["에필로그  regions/sanctuary "]
  x1 --> x7
  x8["에필로그  regions/den_pup "]
  x1 --> x8
  x9["에필로그  regions/ashcloaks "]
  x1 --> x9
  x10["에필로그  torvan/torvan_3 "]
  x1 --> x10
  x11["에필로그  isern/isern_3 "]
  x1 --> x11
  x12["에필로그  bruna/bruna_1 "]
  x1 --> x12
```

### act3_gnomon_shattered

[깃발 문서](../10_World_State_and_Flags/flags_abc.md#act3_gnomon_shattered) · 켜는 곳 1 · 바꾸는 곳 4 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["act3_gnomon_shattered"]:::flag
  x2["대화 last_bell/shatter"]:::src
  x2 --> x1
  x3["퀘스트 반해 낙인"]
  x1 --> x3
  x4["퀘스트 해시계탑"]
  x1 --> x4
  x5["에필로그  world/shattered "]
  x1 --> x5
  x6["에필로그  torvan/torvan_6 "]
  x1 --> x6
```

### world_sun_set

[깃발 문서](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) · 켜는 곳 5 · 바꾸는 곳 32 · 막는 곳 0

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["world_sun_set"]:::flag
  x2["대화 last_bell/free_fell"]:::src
  x2 --> x1
  x3["대화 last_bell/free_yielded"]:::src
  x3 --> x1
  x4["대화 last_bell/keep"]:::src
  x4 --> x1
  x5["대화 last_bell/rewritten"]:::src
  x5 --> x1
  x6["대화 last_bell/shatter"]:::src
  x6 --> x1
  x7["컷신  gnomon_last_light (해시계탑)"]
  x1 --> x7
  x8["퀘스트 놓은 손"]
  x1 --> x8
  x9["에필로그  regions/mill "]
  x1 --> x9
  x10["에필로그  byroads/fenel_mother "]
  x1 --> x10
  x11["에필로그  byroads/fenel_name "]
  x1 --> x11
  x12["에필로그  byroads/orel_beds "]
  x1 --> x12
  x13["에필로그  torvan/torvan_1 "]
  x1 --> x13
  x14["에필로그  torvan/torvan_4 "]
  x1 --> x14
  x15["에필로그  torvan/torvan_7 "]
  x1 --> x15
  x16["에필로그  tis/tis_4 "]
  x1 --> x16
  x17["에필로그  tis/tis_5 "]
  x1 --> x17
  x18["에필로그  isern/isern_1 "]
  x1 --> x18
  x19["그 밖의 20곳"]
  x1 --> x19
```

### world_endless

[깃발 문서](../10_World_State_and_Flags/flags_wxyz.md#world_endless) · 켜는 곳 3 · 바꾸는 곳 16 · 막는 곳 1

```mermaid
flowchart LR
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;
  x1["world_endless"]:::flag
  x2["대화 gnomon_threshold/away"]:::src
  x2 --> x1
  x3["대화 last_bell/erase"]:::src
  x3 --> x1
  x4["대화 last_bell/vesperon"]:::src
  x4 --> x1
  x5["컷신  gnomon_endless (해시계탑)"]
  x1 --> x5
  x6["퀘스트 놓은 손"]
  x1 --> x6
  x7["에필로그  regions/house_grows "]
  x1 --> x7
  x8["에필로그  regions/seventh_post "]:::neg
  x1 -. "막음" .-> x8
  x9["에필로그  torvan/torvan_5 "]
  x1 --> x9
  x10["에필로그  torvan/torvan_8 "]
  x1 --> x10
  x11["에필로그  tis/tis_2 "]
  x1 --> x11
  x12["에필로그  tis/tis_3 "]
  x1 --> x12
  x13["에필로그  tis/tis_6 "]
  x1 --> x13
  x14["에필로그  isern/isern_5 "]
  x1 --> x14
  x15["에필로그  isern/isern_6 "]
  x1 --> x15
  x16["에필로그  bruna/bruna_3 "]
  x1 --> x16
  x17["그 밖의 5곳"]
  x1 --> x17
```
