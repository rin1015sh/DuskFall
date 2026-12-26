# 흐름도: 마지막 종과 결말

마지막 종 앞의 선택과 해시계탑을 떠나는 선택이 어느 결말로 가는지 그렸다. 점선은 그 말을 고르기 위한 조건이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 51개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0["gnomon_threshold/away<br/>(돌아선다. 해는 남의 손에 맡기고, 여기서 영…"]:::dlg
  n1(["act3_walked_away"]):::flag
  n2["last_bell/free_fell<br/>(해가 지게 둔다)"]:::dlg
  n3(["act3_sun_set_free"]):::flag
  n4["last_bell/free_yielded<br/>(해가 지게 둔다. 늙은 왕이 이름을 읽는다)"]:::dlg
  n5["last_bell/player<br/>(해를 잡는다)"]:::dlg
  n6(["act3_player_caught_sun"]):::flag
  n7["last_bell/keep<br/>(손가락을 편다. 끝을 남긴다)"]:::dlg
  n8(["player_kept_endings"]):::flag
  n9["last_bell/erase<br/>(손을 쥔다. 끝을 없앤다)"]:::dlg
  n10(["player_erased_endings"]):::flag
  n11["last_bell/vesperon<br/>(왕과 함께 당긴다)"]:::dlg
  n12(["act3_vesperon_caught_sun"]):::flag
  n13["last_bell/rewritten<br/>(이세른의 계산대로, 지는 해를 브루나에게 보낸…"]:::dlg
  n14(["act3_rite_rewritten"]):::flag
  n15["last_bell/shatter<br/>(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번…"]:::dlg
  n16(["act3_gnomon_shattered"]):::flag
  n17(["world_sun_set"]):::flag
  n18(["world_endless"]):::flag
  n19(["에필로그<br/>world/walked_freed"]):::epi
  n20(["에필로그<br/>world/walked"]):::epi
  n21(["에필로그<br/>last/walked"]):::epi
  n22(["에필로그<br/>world/names_read"]):::epi
  n23(["에필로그<br/>world/sunset"]):::epi
  n24(["에필로그<br/>regions/gate_village"]):::epi
  n25(["에필로그<br/>regions/sanctuary"]):::epi
  n26(["에필로그<br/>regions/greyears_wake"]):::epi
  n27(["에필로그<br/>regions/den_pup"]):::epi
  n28(["에필로그<br/>regions/ashcloaks"]):::epi
  n29(["에필로그<br/>last/full"]):::epi
  n30(["에필로그<br/>world/player_night"]):::epi
  n31(["에필로그<br/>world/player_endless"]):::epi
  n32(["에필로그<br/>world/king_god"]):::epi
  n33(["에필로그<br/>world/gentle"]):::epi
  n34(["에필로그<br/>regions/gate_evening"]):::epi
  n35(["에필로그<br/>world/shattered"]):::epi
  n36(["에필로그<br/>regions/mill"]):::epi
  n37(["에필로그<br/>regions/house_grows"]):::epi
  n38(["에필로그<br/>last/endless"]):::epi
  n39(["act3_vesperon_fell"]):::flag
  n40(["act3_vesperon_yielded"]):::flag
  n41(["act3_claimed_seat"]):::flag
  n42(["mark_spread_3"]):::flag
  n43(["act3_sided_with_vesperon"]):::flag
  n44(["bruna_mantle_taken"]):::flag
  n45(["isern_reversed_calc"]):::flag
  n0 --> n1
  n2 --> n3
  n4 --> n3
  n5 --> n6
  n7 --> n8
  n9 --> n10
  n11 --> n12
  n13 --> n14
  n15 --> n16
  n2 --> n17
  n4 --> n17
  n7 --> n17
  n13 --> n17
  n15 --> n17
  n0 --> n18
  n9 --> n18
  n11 --> n18
  n1 --> n19
  n1 --> n20
  n1 --> n21
  n3 --> n22
  n3 --> n23
  n3 --> n24
  n3 --> n25
  n3 --> n26
  n3 --> n27
  n3 --> n28
  n6 --> n29
  n8 --> n30
  n10 --> n31
  n12 --> n32
  n14 --> n33
  n14 --> n34
  n14 --> n25
  n14 --> n27
  n14 --> n28
  n16 --> n35
  n17 --> n36
  n18 --> n37
  n18 --> n38
  n39 -.->|"조건"| n2
  n40 -.->|"조건"| n4
  n41 -.->|"조건"| n5
  n42 -.->|"조건"| n5
  n41 -.->|"조건"| n7
  n42 -.->|"조건"| n7
  n41 -.->|"조건"| n9
  n42 -.->|"조건"| n9
  n43 -.->|"조건"| n11
  n44 -.->|"조건"| n13
  n45 -.->|"조건"| n13
```
