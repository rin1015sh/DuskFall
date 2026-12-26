# 흐름도: 잿개울 골짜기

[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 80개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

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
  n12(["goblins_scattered"]):::flag
  n13(["greyear_story_heard"]):::flag
  n14{"감독관 브렉<br/>vartan_recruiter"}:::dlg
  n15(["vartan_recruiter_met"]):::flag
  n16(["bruna_fight_together"]):::flag
  n17{"티스 마르로우<br/>recruit_tis"}:::dlg
  n18(["tis_not_bandit"]):::flag
  n19(["tower_bluff"]):::flag
  n20(["tis_fled_toll"]):::flag
  n21(["goblins_slain"]):::flag
  n22(["tis_recruited"]):::flag
  n23(["마지막 인사<br/>시작"]):::quest
  n24(["에필로그<br/>tis"]):::epi
  n25(["bruna_recruited"]):::flag
  n26(["하루를 닫는 노래<br/>시작"]):::quest
  n27(["에필로그<br/>bruna"]):::epi
  n28(["knows_dusk_handprint"]):::flag
  n29["잿개울 골짜기 살펴보기 장례 기록장  shrine_regist…<br/>살펴보기 성공"]:::dlg
  n30(["반해 낙인<br/>시작"]):::quest
  n31(["잿개울의 치유사<br/>시작"]):::quest
  n32(["heard_house_rumor"]):::flag
  n33(["저녁의 집<br/>시작"]):::quest
  n34["잿개울 골짜기 구역 다리 통행소<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n35(["zone_cleared:toll"]):::flag
  n36{"두목 하르트 벤<br/>tower_captain"}:::dlg
  n37(["tower_stood_down"]):::flag
  n38(["에필로그<br/>regions/seventh_post"]):::epi
  n39(["tower_paid_off"]):::flag
  n40(["tower_driven_off"]):::flag
  n41["잿개울 골짜기 구역 무너진 감시탑<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n42(["zone_cleared:tower"]):::flag
  n43["잿개울 골짜기 구역 고블린 움푹 땅<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n44(["zone_cleared:hollow"]):::flag
  n45{"귀가 찢긴 늑대<br/>beast_farm_wolves"}:::dlg
  n46(["vale_wolves_spared"]):::flag
  n47(["잿개울 골짜기의 짐승들<br/>시작"]):::quest
  n48["잿개울 골짜기 구역 불탄 농가<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n49(["zone_cleared:farm"]):::flag
  n50["잿개울 골짜기 살펴보기 늑대 시체  dusk_wolf_corp…<br/>살펴보기 성공"]:::dlg
  n51(["saw_dusk_wolf"]):::flag
  n52{"알을 품은 거미<br/>beast_grove_spiders"}:::dlg
  n53(["grove_spiders_spared"]):::flag
  n54["잿개울 골짜기 구역 거미 숲<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n55(["zone_cleared:grove"]):::flag
  n56(["goblins_fed_watch<br/>무너진 초소에서"]):::flag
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
  n0 -->|"이 골짜기에서 나가. 지금 당장. 판정 위협(매력) DC 14"| n12
  n12 --> n2
  n0 -->|"왜 여기 숨어 있어요?"| n13
  n0 -->|"그 항아리, 종균이죠? 흙을 말리면 …"| n13
  n13 --> n2
  n14 -->|"사람이 아니어도 된다고요?"| n15
  n14 -->|"'상관없다'는 말, 저도 여러 번 들…"| n15
  n15 -.->|"조건"| n0
  n15 --> n2
  n9 -->|"같이 막을게요."| n16
  n9 -->|"(노래를 따라 부른다) 판정 종교(지능) DC 13 실패"| n16
  n16 --> n11
  n17 --> n18
  n18 --> n6
  n4 -->|"탑의 두목이 우리를 불렀어. 늦으면 … 판정 기만(매력) DC 12"| n19
  n19 --> n6
  n17 -->|"(산적들에게) 어이, 너희 점쟁이가 …"| n20
  n20 --> n6
  n0 -->|"이 골짜기에서 나가. 지금 당장. 판정 위협(매력) DC 14 실패 전투 뒤"| n21
  n21 --> n2
  n17 -->|"우리랑 가. 싫으면 지금 여기서 크게… 판정 위협(매력) DC 12"| n22
  n17 -->|"입 다물게. 여기서 언제까지 버틸 거…"| n22
  n17 -->|"사실 나도 저 자루 보고 왔어. 같이… 판정 기만(매력) DC 14"| n22
  n17 -->|"네 장갑 밑에도 있네. 이 표식."| n22
  n22 --> n6
  n22 --> n23
  n22 --> n24
  n9 -->|"(노래를 따라 부른다) 판정 종교(지능) DC 13"| n25
  n9 -->|"다 눕혔어요. 이제 삽 내려놔도 돼요…"| n25
  n25 --> n11
  n25 --> n26
  n25 --> n27
  n9 -->|"치유사를 찾고 있어요. 이 손등의 낙…"| n28
  n29 --> n28
  n28 --> n30
  n28 --> n31
  n28 --> n11
  n9 -->|"그럼 누가 고칠 수 있어요?"| n32
  n32 --> n30
  n32 --> n33
  n34 --> n35
  n35 --> n6
  n36 -->|"종이 울리면 문을 열어라."| n37
  n37 --> n6
  n37 --> n38
  n36 -->|"(금화 60닢을 내려놓는다) 이걸로 … 판정 금화 60 지불"| n39
  n39 --> n6
  n36 -->|"부하가 둘 남았네. 셈해 봐. 판정 위협(매력) DC 15"| n40
  n40 --> n6
  n41 --> n42
  n42 --> n6
  n43 --> n44
  n44 --> n2
  n45 -->|"(몸을 낮추고 옆으로 돌아앉는다. 눈… 판정 동물 조련(지혜) DC 1…"| n46
  n45 -->|"아니. 북쪽 강가에 빈 굴이 있어. …"| n46
  n45 -->|"(햄을 꺼내 던져 준다)"| n46
  n46 --> n47
  n48 --> n49
  n49 --> n47
  n50 --> n51
  n51 --> n47
  n52 -->|"숲길만 비워 주면 우리는 줄 하나 안… 판정 자연(지능) DC 12"| n53
  n52 -->|"(가진 햄을 실 위에 올려놓는다)"| n53
  n53 --> n47
  n54 --> n55
  n55 --> n47
  n56 -.->|"조건"| n0
```

## 이 그림의 대화

[greyear_hollow](../04_Dialogue_Database/greyear_hollow.md), [bandit_toll](../04_Dialogue_Database/bandit_toll.md), [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md), [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md), [recruit_tis](../04_Dialogue_Database/recruit_tis.md), [tower_captain](../04_Dialogue_Database/tower_captain.md), [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md), [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md)
