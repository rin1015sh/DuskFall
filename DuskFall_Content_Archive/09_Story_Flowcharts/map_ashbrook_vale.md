# 흐름도: 잿개울 골짜기

[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 232개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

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
  n56{"콩이<br/>sq_bean"}:::dlg
  n57(["wn_dog"]):::flag
  n58(["집이 어느 쪽이야<br/>시작"]):::quest
  n59{"맨발의 농부<br/>sq_felik"}:::dlg
  n60(["bt_met"]):::flag
  n61(["왼짝 장화<br/>시작"]):::quest
  n62(["bt_doubt"]):::flag
  n63{"꼬마 고블린 모기<br/>sq_midge"}:::dlg
  n64(["bt_kid"]):::flag
  n65(["bt_buried"]):::flag
  n66{"위니<br/>sq_winny_home"}:::dlg
  n67(["wn_home"]):::flag
  n68(["wn_done"]):::flag
  n69{"까치<br/>sq_magpie"}:::dlg
  n70(["bt_nest"]):::flag
  n71(["bt_got"]):::flag
  n72{"길 잃은 아이<br/>sq_winny"}:::dlg
  n73(["wn_met"]):::flag
  n74(["wn_walk"]):::flag
  n75{"마리엘<br/>sq_mariel"}:::dlg
  n76(["wn_mother"]):::flag
  n77(["wn_alone"]):::flag
  n78(["torvan_graves_done"]):::flag
  n79(["tower_bluff"]):::flag
  n80(["bt_done"]):::flag
  n81["잿개울 골짜기의 맨발의 농부( felik )<br/> felik  죽음"]:::fight
  n82(["dead_felik"]):::flag
  n83(["wn_shrine"]):::flag
  n84(["wn_latched"]):::flag
  n85(["torvan_recruited"]):::flag
  n86(["일곱째 관문<br/>시작"]):::quest
  n87(["에필로그<br/>torvan"]):::epi
  n88(["isern_recruited"]):::flag
  n89(["부치지 못한 편지<br/>시작"]):::quest
  n90(["에필로그<br/>isern"]):::epi
  n91{"티스 마르로우<br/>tis_road"}:::dlg
  n92(["tis_recruited"]):::flag
  n93(["마지막 인사<br/>시작"]):::quest
  n94(["에필로그<br/>tis"]):::epi
  n95(["bruna_recruited"]):::flag
  n96(["하루를 닫는 노래<br/>시작"]):::quest
  n97(["에필로그<br/>bruna"]):::epi
  n98{"죽은 마부<br/>dead_caravan"}:::dlg
  n99(["knows_wagon_chest"]):::flag
  n100{"쓰러진 상인 하몬<br/>dying_merchant"}:::dlg
  n101(["knows_brush_goblin"]):::flag
  n102["잿개울 골짜기 살펴보기 발자국  road_tracks <br/>살펴보기 성공"]:::dlg
  n103(["goblins_slain"]):::flag
  n104(["heard_ashbrook_healer"]):::flag
  n105["잿개울 골짜기 살펴보기 마차에 꽂힌 쪽지  hamon_note…<br/>살펴보기 성공"]:::dlg
  n106(["heard_house_rumor"]):::flag
  n107(["저녁의 집<br/>시작"]):::quest
  n108["잿개울 골짜기 구역 south_road<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n109(["zone_cleared:south_road"]):::flag
  n110["잿개울 골짜기 살펴보기 국경 표석  border_stone <br/>살펴보기 성공"]:::dlg
  n111(["border_stone_read"]):::flag
  n112(["isern_lines_done"]):::flag
  n113(["torvan_asked"]):::flag
  n114(["torvan_unsure"]):::flag
  n115["잿개울 골짜기 구역 다리 통행소<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n116(["zone_cleared:toll"]):::flag
  n117{"두목 하르트 벤<br/>tower_captain"}:::dlg
  n118(["tower_stood_down"]):::flag
  n119(["에필로그<br/>regions/seventh_post"]):::epi
  n120(["tower_paid_off"]):::flag
  n121(["tower_driven_off"]):::flag
  n122["잿개울 골짜기 구역 무너진 감시탑<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n123(["zone_cleared:tower"]):::flag
  n124["잿개울 골짜기 구역 고블린 움푹 땅<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n125(["zone_cleared:hollow"]):::flag
  n126{"귀가 찢긴 늑대<br/>beast_farm_wolves"}:::dlg
  n127(["vale_wolves_spared"]):::flag
  n128(["잿개울 골짜기의 짐승들<br/>시작"]):::quest
  n129["잿개울 골짜기 구역 불탄 농가<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n130(["zone_cleared:farm"]):::flag
  n131["잿개울 골짜기 살펴보기 늑대 시체  dusk_wolf_corp…<br/>살펴보기 성공"]:::dlg
  n132(["saw_dusk_wolf"]):::flag
  n133{"알을 품은 거미<br/>beast_grove_spiders"}:::dlg
  n134(["grove_spiders_spared"]):::flag
  n135["잿개울 골짜기 구역 거미 숲<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n136(["zone_cleared:grove"]):::flag
  n137(["wn_clue"]):::flag
  n138(["bt_truth"]):::flag
  n139(["tc_tis_met<br/>초소 지하 감방에서"]):::flag
  n140(["tc_tis_gold<br/>초소 지하 감방에서"]):::flag
  n141(["tc_prisoner<br/>초소 지하 감방에서"]):::flag
  n142(["tc_freed_corin<br/>초소 지하 감방에서"]):::flag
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
  n56 -->|"(쪼그려 앉아 손등을 내민다) 판정 동물 조련(지혜) DC 1…"| n57
  n56 -->|"(쪼그려 앉아 손등을 내민다) 판정 동물 조련(지혜) DC 1… 실패"| n57
  n56 -->|"너, 누굴 기다리는 거야?"| n57
  n57 --> n58
  n59 --> n60
  n60 --> n61
  n59 -->|"(농부가 어디를 보며 말하는지 살핀다… 판정 통찰(지혜) DC 12"| n62
  n62 --> n61
  n63 --> n64
  n64 -.->|"조건"| n59
  n64 --> n61
  n59 -->|"애들 이름이 뭐였어요?"| n65
  n59 -->|"반지는 농가에 묻어 줘요. 장화는 가…"| n65
  n65 --> n61
  n66 --> n67
  n67 --> n58
  n66 -->|"집 안에서 문 걸고 기다려. 콩이랑 …"| n68
  n66 -->|"언덕 너머 사당에 가 있자. 거기는 …"| n68
  n66 -->|"엄마는 농가 지하실에 계셔. 곧 오실…"| n68
  n68 --> n58
  n69 -->|"(새끼를 빈자리에 내려놓는다)"| n70
  n70 -.->|"조건"| n63
  n70 --> n61
  n63 -->|"새끼를 둥지에 올려 줬어."| n71
  n63 -->|"(발목부터 봐 준다) 판정 의학(지혜) DC 10"| n71
  n63 -->|"집이 바뀌면 되지. 이 모자가 더 따… 판정 설득(매력) DC 12"| n71
  n63 -->|"금화 다섯 닢이면 어때? 판정 금화 5 지불"| n71
  n63 -->|"(먹을 것을 내민다) 바꿀래?"| n71
  n63 -->|"(이를 드러내고 마주 으르렁거린다) 판정 위협(매력) DC 10"| n71
  n71 --> n61
  n72 --> n73
  n73 --> n58
  n72 -->|"(아이를 안아 든다) 같이 찾아보자."| n74
  n72 -->|"손 잡아. 네가 앞장서."| n74
  n72 -->|"콩이가 길을 안대. 저 녀석을 따라가…"| n74
  n74 -.->|"조건"| n66
  n74 --> n58
  n75 -->|"위니가 집에서 기다려요. 콩이랑 같이…"| n76
  n76 -.->|"조건"| n66
  n76 --> n58
  n72 -->|"혼자서도 갈 수 있잖아. 가 봐."| n77
  n77 --> n58
  n55 -->|"(말없이 삽을 하나 더 집는다)"| n78
  n78 --> n50
  n4 -->|"탑의 두목이 우리를 불렀어. 늦으면 … 판정 기만(매력) DC 12"| n79
  n79 --> n6
  n59 -->|"(장화를 돌려준다) 여기, 찾았어요."| n80
  n59 -->|"애들 이름이 뭐였어요?"| n80
  n59 -->|"반지는 농가에 묻어 줘요. 장화는 가…"| n80
  n59 -->|"이유는 안 물을게요. 잘 가요."| n80
  n59 -->|"(반지를 받는다)"| n80
  n59 -->|"장화는 내가 신기로 했어요."| n80
  n80 --> n61
  n81 --> n82
  n82 --> n61
  n66 -->|"언덕 너머 사당에 가 있자. 거기는 …"| n83
  n83 --> n58
  n66 -->|"집 안에서 문 걸고 기다려. 콩이랑 …"| n84
  n84 --> n58
  n55 -->|"그럴게요. 몇 번을 물어도요."| n85
  n55 -->|"대답 못 할 때도 있을 거예요. 그때…"| n85
  n55 -->|"일어나. 죽은 놈들은 어디 안 가. … 판정 위협(매력) DC 14"| n85
  n85 --> n50
  n85 --> n86
  n85 --> n87
  n33 -->|"세 줄이 다 모였어요. 이제 뭐라고 …"| n88
  n88 --> n35
  n88 --> n89
  n88 --> n90
  n91 -->|"그냥 '같이 가자' 하면 돼."| n92
  n91 -->|"값은 나중에 정하자. 가자."| n92
  n92 --> n6
  n92 --> n93
  n92 --> n94
  n9 -->|"이제 갈 수 있겠어요?"| n95
  n95 --> n11
  n95 --> n21
  n95 --> n96
  n95 --> n97
  n98 -->|"어디 숨겨 둔 게 있어요?"| n99
  n100 -->|"정신 차려요. 손 치워 봐요, 상처 …"| n99
  n12 -->|"너희, 며칠 굶었지?"| n99
  n12 -->|"(속마음 읽기) 네가 정말 원하는 게…"| n99
  n99 --> n14
  n12 -->|"덤불에 숨은 놈까지 다 해도 몇 안 … 판정 위협(매력) DC 12"| n101
  n102 --> n101
  n101 --> n14
  n0 -->|"이 골짜기에서 나가. 지금 당장. 판정 위협(매력) DC 14 실패 전투 뒤"| n103
  n103 --> n2
  n100 -->|"정신 차려요. 손 치워 봐요, 상처 …"| n104
  n100 -->|"이거 뭐예요? 우리 손등에 있는 거."| n104
  n105 --> n104
  n104 --> n27
  n104 --> n28
  n9 -->|"그럼 누가 고칠 수 있어요?"| n106
  n106 --> n27
  n106 --> n107
  n108 --> n109
  n109 --> n14
  n110 --> n111
  n111 --> n35
  n33 -->|"세 줄이 다 모였어요. 이제 뭐라고 …"| n112
  n112 --> n35
  n48 -->|"같이 가요. 혼자서는 무리예요."| n113
  n113 --> n50
  n55 -->|"같이 가자는 말, 아직 유효해요."| n114
  n114 --> n50
  n115 --> n116
  n116 --> n6
  n117 -->|"종이 울리면 문을 열어라."| n118
  n118 --> n6
  n118 --> n119
  n117 -->|"(금화 60닢을 내려놓는다) 이걸로 … 판정 금화 60 지불"| n120
  n120 --> n6
  n117 -->|"부하가 둘 남았네. 셈해 봐. 판정 위협(매력) DC 15"| n121
  n121 --> n6
  n122 --> n123
  n123 --> n6
  n124 --> n125
  n125 --> n2
  n126 -->|"(몸을 낮추고 옆으로 돌아앉는다. 눈… 판정 동물 조련(지혜) DC 1…"| n127
  n126 -->|"아니. 북쪽 강가에 빈 굴이 있어. …"| n127
  n126 -->|"(햄을 꺼내 던져 준다)"| n127
  n127 --> n128
  n129 --> n130
  n130 --> n128
  n131 --> n132
  n132 --> n128
  n133 -->|"숲길만 비워 주면 우리는 줄 하나 안… 판정 자연(지능) DC 12"| n134
  n133 -->|"(가진 햄을 실 위에 올려놓는다)"| n134
  n134 --> n128
  n135 --> n136
  n136 --> n128
  n56 -->|"너, 누굴 기다리는 거야?"| n137
  n66 -->|"잠깐만. 안을 먼저 볼게."| n137
  n137 --> n58
  n59 -->|"그 장화, 당신 거 맞아요?"| n138
  n59 -->|"어디서 난 거예요?"| n138
  n138 --> n61
  n139 -.->|"조건"| n45
  n140 -.->|"조건"| n45
  n141 -.->|"조건"| n48
  n142 -.->|"조건"| n48
  n141 -.->|"조건"| n55
  n142 -.->|"조건"| n55
  n140 -.->|"조건"| n91
  n141 -.->|"조건"| n100
```

## 이 그림의 대화

[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [bandit_toll](../04_Dialogue_Database/bandit_toll.md), [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md), [goblin_toll](../04_Dialogue_Database/goblin_toll.md), [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md), [recruit_isern](../04_Dialogue_Database/recruit_isern.md), [recruit_tis](../04_Dialogue_Database/recruit_tis.md), [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md), [torvan_graves](../04_Dialogue_Database/torvan_graves.md), [sq_bean](../04_Dialogue_Database/sq_bean.md), [sq_felik](../04_Dialogue_Database/sq_felik.md), [sq_midge](../04_Dialogue_Database/sq_midge.md), [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md), [sq_magpie](../04_Dialogue_Database/sq_magpie.md), [sq_winny](../04_Dialogue_Database/sq_winny.md), [sq_mariel](../04_Dialogue_Database/sq_mariel.md), [tis_road](../04_Dialogue_Database/tis_road.md), [dead_caravan](../04_Dialogue_Database/dead_caravan.md), [dying_merchant](../04_Dialogue_Database/dying_merchant.md), [tower_captain](../04_Dialogue_Database/tower_captain.md), [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md), [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md)
