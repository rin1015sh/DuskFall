# 흐름도: 무너진 초소

[무너진 초소](../02_World_and_Maps/fallen_watch.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 32개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"회색귀 두목 그루샥<br/>goblin_toll"}:::dlg
  n1(["goblin_toll_passed"]):::flag
  n2(["무너진 감시탑의 고블린<br/>시작"]):::quest
  n3(["goblins_fed_watch"]):::flag
  n4(["움푹 땅의 회색귀<br/>시작"]):::quest
  n5["무너진 초소의 회색귀 두목 그루샥( camp_boss )<br/> camp_boss  죽음"]:::fight
  n6(["dead_grushak"]):::flag
  n7{"죽은 마부<br/>dead_caravan"}:::dlg
  n8(["knows_cave_chest"]):::flag
  n9(["knows_cave_ledge"]):::flag
  n10{"토르방 하르크<br/>recruit_torvan"}:::dlg
  n11(["torvan_recruited"]):::flag
  n12(["일곱째 관문<br/>시작"]):::quest
  n13(["에필로그<br/>torvan"]):::epi
  n14{"쓰러진 상인 하몬<br/>dying_merchant"}:::dlg
  n15(["heard_ashbrook_healer"]):::flag
  n16["무너진 초소 살펴보기 마차 위 쪽지  hamon_note <br/>살펴보기 성공"]:::dlg
  n17(["반해 낙인<br/>시작"]):::quest
  n18(["잿개울의 치유사<br/>시작"]):::quest
  n19["무너진 초소 구역 clearing<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n20(["zone_cleared:clearing"]):::flag
  n21["무너진 초소 구역 고블린 동굴<br/>구역의 적을 모두 처리(쓰러뜨리거나 평화…"]:::dlg
  n22(["zone_cleared:cave"]):::flag
  n23(["감시탑의 비문<br/>시작"]):::quest
  n0 -->|"상자를 열면 반은 너희 거야. 대신 … 판정 설득(매력) DC 10"| n1
  n0 -->|"내 식량 나눠 줄게. 지금, 여기서."| n1
  n0 -->|"우리끼리 싸워 봐야 둘 다 손해야. … 판정 설득(매력) DC 20(기…"| n1
  n0 -->|"덤불에 숨은 놈까지 다 해도 몇 안 … 판정 위협(매력) DC 12"| n1
  n0 -->|"자, 20닢. 세어 봐. (금화 20… 판정 금화 20 지불"| n1
  n0 -->|"(금화를 꺼낸다) 판정 금화 10 지불"| n1
  n1 --> n2
  n0 -->|"상자를 열면 반은 너희 거야. 대신 … 판정 설득(매력) DC 10"| n3
  n0 -->|"내 식량 나눠 줄게. 지금, 여기서."| n3
  n3 --> n2
  n3 --> n4
  n5 --> n6
  n7 -->|"어디 숨겨 둔 게 있어요?"| n8
  n0 -->|"너희, 며칠 굶었지?"| n8
  n0 -->|"(속마음 읽기) 네가 정말 원하는 게…"| n8
  n8 --> n2
  n0 -->|"덤불에 숨은 놈까지 다 해도 몇 안 … 판정 위협(매력) DC 12"| n9
  n9 --> n2
  n10 -->|"그 다리로는 못 내려가요. 천부터 다… 판정 의학(지혜) DC 10"| n11
  n10 -->|"여기서 죽을 거면 칼은 두고 죽어. … 판정 위협(매력) DC 12"| n11
  n11 --> n12
  n11 --> n13
  n14 -->|"정신 차려요. 손 치워 봐요, 상처 …"| n15
  n14 -->|"이거 뭐예요? 우리 손등에 있는 거."| n15
  n16 --> n15
  n15 --> n17
  n15 --> n18
  n19 --> n20
  n20 --> n2
  n21 --> n22
  n22 --> n2
  n22 --> n23
```

## 이 그림의 대화

[goblin_toll](../04_Dialogue_Database/goblin_toll.md), [dead_caravan](../04_Dialogue_Database/dead_caravan.md), [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md), [dying_merchant](../04_Dialogue_Database/dying_merchant.md)
