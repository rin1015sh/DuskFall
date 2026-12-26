# 흐름도: 본편 한눈에 보기

위에서 아래로 본편 맵이 이어지고, 맵마다 큰 갈림길 하나씩이 매달려 있다. 점선은 앞에서 고른 결과가 뒤 갈림길의 조건이 되는 곳이다. 맵 화살표의 글은 이동 조건이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 78개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart TD
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0(["초소 지하 감방<br/>tithe_cells"]):::map
  n1(["잿개울 골짜기<br/>ashbrook_vale"]):::map
  n2(["언덕길<br/>ember_road"]):::map
  n3(["바르탄 영지<br/>vartan_march"]):::map
  n4(["호박 평원<br/>amber_fields"]):::map
  n5(["저녁의 집 본원<br/>house_of_evening"]):::map
  n6(["옛 천문관<br/>old_observatory"]):::map
  n7(["일곱째 관문<br/>seventh_gate"]):::map
  n8(["올루네 사원<br/>olune_sanctum"]):::map
  n9(["호박 정원<br/>amber_garden"]):::map
  n10(["왕도 칼레단<br/>calledan"]):::map
  n11(["해시계탑<br/>gnomon"]):::map
  n12{"십일조의 밤: 피난민<br/>tithe_night"}:::dlg
  n13(["act1_refugees_saved"]):::flag
  n14(["act1_refugees_given"]):::flag
  n15(["act1_odric_blackmailed"]):::flag
  n16{"회색귀 골짜기: 고블린<br/>greyear_hollow"}:::dlg
  n17(["goblins_resettled"]):::flag
  n18(["goblins_sold"]):::flag
  n19(["goblins_scattered"]):::flag
  n20(["goblins_slain"]):::flag
  n21{"잿빛 망토의 매복<br/>ashcloak_ambush"}:::dlg
  n22(["ashcloak_truce"]):::flag
  n23(["ashcloak_fled"]):::flag
  n24(["ashcloak_slain"]):::flag
  n25{"저녁의 집<br/>abbess_serei"}:::dlg
  n26(["house_kept_freed"]):::flag
  n27(["house_protected"]):::flag
  n28(["house_seized"]):::flag
  n29{"일곱째 닻<br/>seventh_anchor"}:::dlg
  n30(["seventh_anchor_cut"]):::flag
  n31(["seventh_anchor_kept"]):::flag
  n32{"올루네의 끝<br/>olune_last"}:::dlg
  n33(["bruna_goddess_released"]):::flag
  n34(["bruna_mantle_taken"]):::flag
  n35(["bruna_voice_embraced"]):::flag
  n36(["olune_released"]):::flag
  n37(["olune_given_to_king"]):::flag
  n38{"정원의 베스페론<br/>garden_vesperon"}:::dlg
  n39(["vesperon_heard_out"]):::flag
  n40(["vesperon_defied"]):::flag
  n41(["vesperon_bargained"]):::flag
  n42{"첫 꿈의 표식<br/>dream_garden_1"}:::dlg
  n43(["긴 휴식 때 자동"]):::map
  n44(["mark_spread_1"]):::flag
  n45(["mark_refused_1"]):::flag
  n46{"셋째 꿈의 표식<br/>dream_garden_3"}:::dlg
  n47(["mark_spread_2"]):::flag
  n48(["mark_refused_2"]):::flag
  n49{"넷째 꿈의 표식<br/>dream_garden_4"}:::dlg
  n50(["mark_spread_3"]):::flag
  n51(["mark_refused_3"]):::flag
  n52{"칼레단 광장의 편<br/>calledan_factions"}:::dlg
  n53(["act3_with_ashcloak"]):::flag
  n54(["act3_with_house"]):::flag
  n55(["act3_alone"]):::flag
  n56{"여벌 닻<br/>spare_anchor"}:::dlg
  n57(["anchors_given"]):::flag
  n58(["anchors_left"]):::flag
  n59{"이세른과 마렌<br/>isern_maren"}:::dlg
  n60(["isern_reversed_calc"]):::flag
  n61(["isern_took_heir"]):::flag
  n62(["isern_fled_with_maren"]):::flag
  n63{"마지막 종<br/>last_bell"}:::dlg
  n64(["act3_sun_set_free"]):::flag
  n65(["act3_vesperon_caught_sun"]):::flag
  n66(["act3_player_caught_sun"]):::flag
  n67(["act3_rite_rewritten"]):::flag
  n68(["act3_gnomon_shattered"]):::flag
  n0 --> n1
  n1 --> n2
  n2 --> n3
  n3 -->|"대화 border_threshold"| n4
  n4 --> n9
  n4 --> n8
  n4 --> n5
  n4 --> n6
  n4 --> n7
  n4 -->|"대화 calledan_threshold"| n10
  n10 --> n11
  n3 --> n12
  n12 -->|"레오닉, 당신이 막아요. 당신 땅이기… 판정 설득(매력) DC 12"| n13
  n12 -->|"좋아요. 이백에 하죠."| n14
  n12 -->|"그 장부, 지금 내 손에 있어. 올해… 판정 위협(매력) DC 14"| n15
  n1 --> n16
  n16 -->|"남쪽에 불탄 농가가 비어 있어요. 거… 판정 설득(매력) DC 15"| n17
  n16 -->|"사슬은 없어요. 일하면 밥이 나오고요… 판정 기만(매력) DC 12"| n18
  n16 -->|"이 골짜기에서 나가. 지금 당장. 판정 위협(매력) DC 14"| n19
  n16 -->|"이 골짜기에서 나가. 지금 당장. 판정 위협(매력) DC 14 실패 전투 뒤"| n20
  n2 --> n21
  n21 -->|"죽 식기 전에 같이 내려가요. 판정 설득(매력) DC 10"| n22
  n21 -->|"활 내려. 다섯으로는 우리 못 막아. 판정 위협(매력) DC 16"| n23
  n21 -->|"활 내려. 다섯으로는 우리 못 막아. 판정 위협(매력) DC 16 실패 전투 뒤"| n24
  n5 --> n25
  n25 -->|"이 사람들을 놓아주세요. 판정 설득(매력) DC 18"| n26
  n25 -->|"그대로 두세요. 대신 왕께 가는 길을…"| n27
  n25 -->|"이제 이 집은 우리 거야. 수사들부터… 판정 위협(매력) DC 18"| n28
  n7 --> n29
  n29 -->|"끊을게요. 전할 말 있어요?"| n30
  n29 -->|"아직은 못 끊어요. 더 버텨 줘요."| n31
  n8 --> n32
  n32 -->|"편히 보내 드려요, 브루나. 당신 일…"| n33
  n32 -->|"마지막 빛을 받아요, 브루나. 누군가…"| n34
  n32 -->|"그 목소리는 대답이라도 해 줬잖아요.…"| n35
  n32 -->|"내가 손을 잡을게요. 이제 쉬세요."| n36
  n32 -->|"그 자리, 왕에게 넘겨요. 당신은 이…"| n37
  n9 --> n38
  n38 -->|"기억은 해 둘게요. 약속은 아니에요."| n39
  n38 -->|"더 들을 것 없어요. 여기서 당신을 …"| n40
  n38 -->|"리네를 토르방한테 돌려줄 수 있어요?"| n41
  n43 -->|"!dream1_seen"| n42
  n42 -->|"(손을 잡는다) 어떻게 쓰는 건지 알…"| n44
  n42 -->|"(손을 뺀다) 내 것도 아닌 힘은 됐…"| n45
  n43 -->|"act2_started · !dream3_seen · house_truth_seen knows_seven_a…"| n46
  n46 -->|"(손을 잡는다)"| n47
  n46 -->|"(손을 잡지 않는다) 내 발로 걸을게…"| n48
  n43 -->|"act3_started · !dream4_seen"| n49
  n49 -->|"(손을 잡는다)"| n50
  n49 -->|"(손을 잡지 않는다) 그런 건 쥐고 …"| n51
  n10 --> n52
  n52 -->|"(마로크에게) 약속대로 왔어요. 우리…"| n53
  n52 -->|"(세레이에게) 원장님, 저 문 좀 열…"| n54
  n52 -->|"이세른, 저 마법사들 중에 오스렐이 …"| n55
  n11 --> n56
  n56 -->|" 이렌  이렌. 저 빛 속에 서 줘요…"| n57
  n56 -->|"하나도 안 줘. 다들 뛰어!"| n58
  n11 --> n59
  n59 -->|"계산을 뒤집어요, 이세른."| n60
  n59 -->|"왕의 제안을 받아들여요."| n61
  n59 -->|"계산은 두고, 마렌을 데리고 가요."| n62
  n11 --> n63
  n63 -->|"(해가 지게 둔다)"| n64
  n63 -->|"(왕과 함께 당긴다)"| n65
  n63 -->|"(해를 잡는다)"| n66
  n63 -->|"(이세른의 계산대로, 지는 해를 브루…"| n67
  n63 -->|"(해시계 바늘을 부순다. 해를 붙든 …"| n68
  n27 -.->|"조건"| n52
  n60 -.->|"조건"| n63
  n30 -.->|"막음"| n52
  n30 -.->|"조건"| n52
  n14 -.->|"조건"| n25
  n18 -.->|"조건"| n25
  n28 -.->|"조건"| n52
  n50 -.->|"조건"| n63
  n50 -.->|"막음"| n63
  n45 -.->|"조건"| n21
  n34 -.->|"조건"| n63
```

## 이 그림의 대화

[tithe_night](../04_Dialogue_Database/tithe_night.md), [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md), [abbess_serei](../04_Dialogue_Database/abbess_serei.md), [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md), [olune_last](../04_Dialogue_Database/olune_last.md), [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md), [dream_garden_1](../04_Dialogue_Database/dream_garden_1.md), [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md), [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md), [calledan_factions](../04_Dialogue_Database/calledan_factions.md), [spare_anchor](../04_Dialogue_Database/spare_anchor.md), [isern_maren](../04_Dialogue_Database/isern_maren.md), [last_bell](../04_Dialogue_Database/last_bell.md)
