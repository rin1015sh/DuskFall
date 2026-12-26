# 흐름도: 잿개울 골짜기

[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 171개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"이야기꾼 니브<br/>greyear_hollow"}:::dlg
  n1(["goblins_sold"]):::flag
  n2(["움푹 땅의 회색귀<br/>시작"]):::quest
  n3(["에필로그<br/>regions/greyears_wake"]):::epi
  n4{"통행소 산적<br/>bandit_toll"}:::dlg
  n5(["bandit_toll_passed"]):::flag
  n6(["다리 통행소의 산적<br/>시작"]):::quest
  n7(["goblins_resettled"]):::flag
  n8(["에필로그<br/>regions/greyears"]):::epi
  n9{"브루나 오스케<br/>recruit_bruna"}:::dlg
  n10(["bruna_song_sung"]):::flag
  n11(["사당의 무덤<br/>시작"]):::quest
  n12{"회색귀 두목 그루샥<br/>goblin_toll"}:::dlg
  n13(["goblin_toll_passed"]):::flag
  n14(["남쪽 길의 고블린<br/>시작"]):::quest
  n15(["goblins_scattered"]):::flag
  n16(["goblins_fed_watch"]):::flag
  n17(["greyear_story_heard"]):::flag
  n18{"감독관 브렉<br/>vartan_recruiter"}:::dlg
  n19(["vartan_recruiter_met"]):::flag
  n20(["bruna_asked"]):::flag
  n21(["여섯 사람의 이름<br/>시작"]):::quest
  n22["잿개울 골짜기 구역 길가 사당<br/>구역의 적을 모두 처리"]:::dlg
  n23(["bruna_graves_laid"]):::flag
  n24(["bruna_fight_together"]):::flag
  n25(["knows_dusk_handprint"]):::flag
  n26["잿개울 골짜기 살펴보기 장례 기록장  shrine_regist…<br/>살펴보기 성공"]:::dlg
  n27(["반해 낙인<br/>시작"]):::quest
  n28(["잿개울의 치유사<br/>시작"]):::quest
  n29["잿개울 골짜기 살펴보기 통행세 판  toll_board <br/>살펴보기 성공"]:::dlg
  n30(["bruna_names_found"]):::flag
  n31(["bruna_names_given"]):::flag
  n32(["bruna_graves_minded"]):::flag
  n33{"이세른 몰라스<br/>recruit_isern"}:::dlg
  n34(["isern_met"]):::flag
  n35(["떼어 간 석 줄<br/>시작"]):::quest
  n36(["isern_asked"]):::flag
  n37["잿개울 골짜기 살펴보기 글자가 있는 디딤돌  isern_lin…<br/>살펴보기 성공"]:::dlg
  n38(["isern_line_shrine"]):::flag
  n39["잿개울 골짜기 살펴보기 농가 울타리의 고임돌  isern_li…<br/>살펴보기 성공"]:::dlg
  n40(["isern_line_farm"]):::flag
  n41["잿개울 골짜기 살펴보기 다리 옆 빨랫돌  isern_line_…<br/>살펴보기 성공"]:::dlg
  n42(["isern_line_bridge"]):::flag
  n43(["inscription_dusk_rune"]):::flag
  n44(["isern_knows_script"]):::flag
  n45{"티스 마르로우<br/>recruit_tis"}:::dlg
  n46(["tis_not_bandit"]):::flag
  n47(["tis_fled_toll"]):::flag
  n48{"토르방 하르크<br/>recruit_torvan"}:::dlg
  n49(["torvan_met"]):::flag
  n50(["열셋<br/>시작"]):::quest
  n51["잿개울 골짜기의 회색귀 두목 그루샥( grushak )<br/> grushak  죽음"]:::fight
  n52(["dead_grushak"]):::flag
  n53(["grushak_ran"]):::flag
  n54(["torvan_knows_cargo"]):::flag
  n55{"토르방 하르크<br/>torvan_graves"}:::dlg
  n56(["torvan_graves_done"]):::flag
  n57(["tower_bluff"]):::flag
  n58(["torvan_recruited"]):::flag
  n59(["일곱째 관문<br/>시작"]):::quest
  n60(["에필로그<br/>torvan"]):::epi
  n61(["isern_recruited"]):::flag
  n62(["부치지 못한 편지<br/>시작"]):::quest
  n63(["에필로그<br/>isern"]):::epi
  n64{"티스 마르로우<br/>tis_road"}:::dlg
  n65(["tis_recruited"]):::flag
  n66(["마지막 인사<br/>시작"]):::quest
  n67(["에필로그<br/>tis"]):::epi
  n68(["bruna_recruited"]):::flag
  n69(["하루를 닫는 노래<br/>시작"]):::quest
  n70(["에필로그<br/>bruna"]):::epi
  n71{"죽은 마부<br/>dead_caravan"}:::dlg
  n72(["knows_wagon_chest"]):::flag
  n73{"쓰러진 상인 하몬<br/>dying_merchant"}:::dlg
  n74(["knows_brush_goblin"]):::flag
  n75["잿개울 골짜기 살펴보기 발자국  road_tracks <br/>살펴보기 성공"]:::dlg
  n76(["goblins_slain"]):::flag
  n77(["heard_ashbrook_healer"]):::flag
  n78["잿개울 골짜기 살펴보기 마차에 꽂힌 쪽지  hamon_note…<br/>살펴보기 성공"]:::dlg
  n79(["heard_house_rumor"]):::flag
  n80(["저녁의 집<br/>시작"]):::quest
  n81["잿개울 골짜기 구역 south_road<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n82(["zone_cleared:south_road"]):::flag
  n83["잿개울 골짜기 살펴보기 국경 표석  border_stone <br/>살펴보기 성공"]:::dlg
  n84(["border_stone_read"]):::flag
  n85(["isern_lines_done"]):::flag
  n86(["torvan_asked"]):::flag
  n87(["torvan_unsure"]):::flag
  n88["잿개울 골짜기 구역 다리 통행소<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n89(["zone_cleared:toll"]):::flag
  n90{"두목 하르트 벤<br/>tower_captain"}:::dlg
  n91(["tower_stood_down"]):::flag
  n92(["에필로그<br/>regions/seventh_post"]):::epi
  n93(["tower_paid_off"]):::flag
  n94(["tower_driven_off"]):::flag
  n95["잿개울 골짜기 구역 무너진 감시탑<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n96(["zone_cleared:tower"]):::flag
  n97["잿개울 골짜기 구역 고블린 움푹 땅<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n98(["zone_cleared:hollow"]):::flag
  n99{"귀가 찢긴 늑대<br/>beast_farm_wolves"}:::dlg
  n100(["vale_wolves_spared"]):::flag
  n101(["잿개울 골짜기의 짐승들<br/>시작"]):::quest
  n102["잿개울 골짜기 구역 불탄 농가<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n103(["zone_cleared:farm"]):::flag
  n104["잿개울 골짜기 살펴보기 늑대 시체  dusk_wolf_corp…<br/>살펴보기 성공"]:::dlg
  n105(["saw_dusk_wolf"]):::flag
  n106{"알을 품은 거미<br/>beast_grove_spiders"}:::dlg
  n107(["grove_spiders_spared"]):::flag
  n108["잿개울 골짜기 구역 거미 숲<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n109(["zone_cleared:grove"]):::flag
  n110(["tc_tis_met<br/>초소 지하 감방에서"]):::flag
  n111(["tc_tis_gold<br/>초소 지하 감방에서"]):::flag
  n112(["tc_prisoner<br/>초소 지하 감방에서"]):::flag
  n113(["tc_freed_corin<br/>초소 지하 감방에서"]):::flag
  n0 -->|"사슬은 없어요. 일하면 밥이 나오고요… 판정 기만(매력) DC 12"| n1
  n1 --> n2
  n1 --> n3
  n4 -->|"물이 이렇게 얕은데 다리값을 내라고?… 판정 설득(매력) DC 15"| n5
  n4 -->|"탑의 두목이 우리를 불렀어. 늦으면 … 판정 기만(매력) DC 12"| n5
  n4 -->|"탑 위 두목한테 맞는 게 무섭지? 두… 판정 위협(매력) DC 12"| n5
  n4 -->|"자, 받아. (금화 40닢) 판정 금화 40 지불"| n5
  n5 --> n6
  n0 -->|"남쪽에 불탄 농가가 비어 있어요. 거… 판정 설득(매력) DC 15"| n7
  n7 --> n2
  n7 --> n8
  n9 -->|"(노래를 따라 부른다) 판정 종교(지능) DC 13"| n10
  n10 --> n11
  n12 -->|"상자를 열면 반은 너희 거야. 대신 … 판정 설득(매력) DC 10"| n13
  n12 -->|"내 식량 나눠 줄게. 지금, 여기서."| n13
  n12 -->|"우리끼리 싸워 봐야 둘 다 손해야. … 판정 설득(매력) DC 20(기…"| n13
  n12 -->|"덤불에 숨은 놈까지 다 해도 몇 안 … 판정 위협(매력) DC 12"| n13
  n12 -->|"자, 20닢. 세어 봐. (금화 20… 판정 금화 20 지불"| n13
  n12 -->|"(금화를 꺼낸다) 판정 금화 10 지불"| n13
  n13 --> n14
  n0 -->|"이 골짜기에서 나가. 지금 당장. 판정 위협(매력) DC 14"| n15
  n15 --> n2
  n12 -->|"상자를 열면 반은 너희 거야. 대신 … 판정 설득(매력) DC 10"| n16
  n12 -->|"내 식량 나눠 줄게. 지금, 여기서."| n16
  n16 -.->|"조건"| n0
  n16 --> n14
  n16 --> n2
  n0 -->|"왜 여기 숨어 있어요?"| n17
  n0 -->|"그 항아리, 종균이죠? 흙을 말리면 …"| n17
  n17 --> n2
  n18 -->|"사람이 아니어도 된다고요?"| n19
  n18 -->|"'상관없다'는 말, 저도 여러 번 들…"| n19
  n19 -.->|"조건"| n0
  n19 --> n2
  n9 -->|"여섯 맞아요. 이제 삽 내려놔도 돼요…"| n20
  n20 --> n21
  n22 --> n23
  n23 -.->|"조건"| n9
  n23 --> n11
  n9 -->|"같이 막을게요."| n24
  n9 -->|"(노래를 따라 부른다) 판정 종교(지능) DC 13 실패"| n24
  n24 --> n11
  n9 -->|"치유사를 찾고 있었어요. 이 손등의 …"| n25
  n26 --> n25
  n25 --> n27
  n25 --> n28
  n25 --> n11
  n29 --> n30
  n30 -.->|"조건"| n9
  n30 --> n21
  n9 -->|"이름을 찾았어요. 다리 통행세 판에 …"| n31
  n31 --> n21
  n9 -->|"농가에 고블린 할머니가 들어왔어요. …"| n32
  n32 --> n21
  n33 --> n34
  n34 --> n35
  n33 -->|"같이 갈래요? 혼자 있기엔 위험한 데…"| n36
  n36 --> n35
  n37 --> n38
  n38 -.->|"조건"| n33
  n38 --> n35
  n39 --> n40
  n40 -.->|"조건"| n33
  n40 --> n35
  n41 --> n42
  n42 -.->|"조건"| n33
  n42 --> n35
  n33 --> n43
  n43 --> n35
  n33 --> n44
  n44 --> n35
  n45 --> n46
  n46 --> n6
  n45 -->|"우리랑 가. 싫으면 지금 여기서 크게… 판정 위협(매력) DC 12"| n47
  n45 -->|"(산적들에게) 어이, 너희 점쟁이가 …"| n47
  n47 --> n6
  n48 --> n49
  n49 --> n50
  n51 --> n52
  n52 --> n14
  n51 --> n53
  n53 --> n14
  n48 -->|"창살 달린 마차요. 저, 거기 실려 …"| n54
  n55 -->|"창살 달린 마차요. 저, 거기 실려 …"| n54
  n54 --> n50
  n55 -->|"(말없이 삽을 하나 더 집는다)"| n56
  n56 --> n50
  n4 -->|"탑의 두목이 우리를 불렀어. 늦으면 … 판정 기만(매력) DC 12"| n57
  n57 --> n6
  n55 -->|"그럴게요. 몇 번을 물어도요."| n58
  n55 -->|"대답 못 할 때도 있을 거예요. 그때…"| n58
  n55 -->|"일어나. 죽은 놈들은 어디 안 가. … 판정 위협(매력) DC 14"| n58
  n58 --> n50
  n58 --> n59
  n58 --> n60
  n33 -->|"세 줄이 다 모였어요. 이제 뭐라고 …"| n61
  n61 --> n35
  n61 --> n62
  n61 --> n63
  n64 -->|"그냥 '같이 가자' 하면 돼."| n65
  n64 -->|"값은 나중에 정하자. 가자."| n65
  n65 --> n6
  n65 --> n66
  n65 --> n67
  n9 -->|"이제 갈 수 있겠어요?"| n68
  n68 --> n11
  n68 --> n21
  n68 --> n69
  n68 --> n70
  n71 -->|"어디 숨겨 둔 게 있어요?"| n72
  n73 -->|"정신 차려요. 손 치워 봐요, 상처 …"| n72
  n12 -->|"너희, 며칠 굶었지?"| n72
  n12 -->|"(속마음 읽기) 네가 정말 원하는 게…"| n72
  n72 --> n14
  n12 -->|"덤불에 숨은 놈까지 다 해도 몇 안 … 판정 위협(매력) DC 12"| n74
  n75 --> n74
  n74 --> n14
  n0 -->|"이 골짜기에서 나가. 지금 당장. 판정 위협(매력) DC 14 실패 전투 뒤"| n76
  n76 --> n2
  n73 -->|"정신 차려요. 손 치워 봐요, 상처 …"| n77
  n73 -->|"이거 뭐예요? 우리 손등에 있는 거."| n77
  n78 --> n77
  n77 --> n27
  n77 --> n28
  n9 -->|"그럼 누가 고칠 수 있어요?"| n79
  n79 --> n27
  n79 --> n80
  n81 --> n82
  n82 --> n14
  n83 --> n84
  n84 --> n35
  n33 -->|"세 줄이 다 모였어요. 이제 뭐라고 …"| n85
  n85 --> n35
  n48 -->|"같이 가요. 혼자서는 무리예요."| n86
  n86 --> n50
  n55 -->|"같이 가자는 말, 아직 유효해요."| n87
  n87 --> n50
  n88 --> n89
  n89 --> n6
  n90 -->|"종이 울리면 문을 열어라."| n91
  n91 --> n6
  n91 --> n92
  n90 -->|"(금화 60닢을 내려놓는다) 이걸로 … 판정 금화 60 지불"| n93
  n93 --> n6
  n90 -->|"부하가 둘 남았네. 셈해 봐. 판정 위협(매력) DC 15"| n94
  n94 --> n6
  n95 --> n96
  n96 --> n6
  n97 --> n98
  n98 --> n2
  n99 -->|"(몸을 낮추고 옆으로 돌아앉는다. 눈… 판정 동물 조련(지혜) DC 1…"| n100
  n99 -->|"아니. 북쪽 강가에 빈 굴이 있어. …"| n100
  n99 -->|"(햄을 꺼내 던져 준다)"| n100
  n100 --> n101
  n102 --> n103
  n103 --> n101
  n104 --> n105
  n105 --> n101
  n106 -->|"숲길만 비워 주면 우리는 줄 하나 안… 판정 자연(지능) DC 12"| n107
  n106 -->|"(가진 햄을 실 위에 올려놓는다)"| n107
  n107 --> n101
  n108 --> n109
  n109 --> n101
  n110 -.->|"조건"| n45
  n111 -.->|"조건"| n45
  n112 -.->|"조건"| n48
  n113 -.->|"조건"| n48
  n112 -.->|"조건"| n55
  n113 -.->|"조건"| n55
  n111 -.->|"조건"| n64
  n112 -.->|"조건"| n73
```

## 이 그림의 대화

[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [bandit_toll](../04_Dialogue_Database/bandit_toll.md), [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md), [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md), [recruit_isern](../04_Dialogue_Database/recruit_isern.md), [recruit_tis](../04_Dialogue_Database/recruit_tis.md), [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md), [torvan_graves](../04_Dialogue_Database/torvan_graves.md), [tis_road](../04_Dialogue_Database/tis_road.md), [dead_caravan](../04_Dialogue_Database/dead_caravan.md), [dying_merchant](../04_Dialogue_Database/dying_merchant.md), [tower_captain](../04_Dialogue_Database/tower_captain.md), [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md), [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md)
