# 흐름도: 별배 무덤

[별배 무덤](../02_World_and_Maps/starwreck.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 53개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"별 줍는 노인<br/>sq_osk"}:::dlg
  n1(["st_done"]):::flag
  n2(["별 줍는 사람<br/>시작"]):::quest
  n3(["st_asked"]):::flag
  n4{"항해사 아인<br/>sw_ain"}:::dlg
  n5(["sw_line_lit"]):::flag
  n6(["마지막 항해사<br/>시작"]):::quest
  n7(["에필로그<br/>byroads/sw_line"]):::epi
  n8(["sw_ain_ashore"]):::flag
  n9(["에필로그<br/>byroads/sw_ashore"]):::epi
  n10["별배 무덤 살펴보기 돌무더기 여덟  eleven_stones <br/>살펴보기 성공"]:::dlg
  n11(["sw_survivors"]):::flag
  n12["별배 무덤 물체·장치  starheart <br/>물체 부숨"]:::dlg
  n13(["sw_heart_broken"]):::flag
  n14(["스무 해째 추락<br/>시작"]):::quest
  n15(["sw_watchword"]):::flag
  n16(["sw_loop_broken"]):::flag
  n17["별배 무덤 물체·장치  hour_table <br/>장치 작동(순서 1.0/4.0번째)"]:::dlg
  n18["별배 무덤 물체·장치  hour_heart <br/>장치 작동(순서 4.0/4.0번째)"]:::dlg
  n19["별배 무덤 물체·장치  loop_cut <br/>장치 작동"]:::dlg
  n20["별배 무덤 물체·장치  hour_bell <br/>장치 작동(순서 2.0/4.0번째)"]:::dlg
  n21["별배 무덤 물체·장치  hour_sail <br/>장치 작동(순서 3.0/4.0번째)"]:::dlg
  n22{"선장 오르마<br/>sw_captain"}:::dlg
  n23(["sw_aboard"]):::flag
  n24["별배 무덤 살펴보기 복도의 당직 수칙  crew_rules <br/>살펴보기 성공"]:::dlg
  n25(["sw_order_known"]):::flag
  n26["별배 무덤의 별 줍는 노인( osk )<br/> osk  죽음"]:::fight
  n27(["dead_osk"]):::flag
  n28["별배 무덤의 항해사 아인( ain )<br/> ain  죽음"]:::fight
  n29(["dead_ain"]):::flag
  n30["별배 무덤의 항해사 아인( ain_camp )<br/> ain_camp  죽음"]:::fight
  n31["별배 무덤 살펴보기 별판의 셈  star_math <br/>살펴보기 성공"]:::dlg
  n32(["sw_loop_math"]):::flag
  n33["별배 무덤 살펴보기 떨어지는 불빛  falling_light <br/>살펴보기 성공"]:::dlg
  n34(["sw_fall_seen"]):::flag
  n35{"시계지기 유그<br/>sw_yug"}:::dlg
  n36(["sw_asked_by_yug"]):::flag
  n37["별배 무덤 살펴보기 항해 일지  ship_log <br/>살펴보기 성공"]:::dlg
  n38(["sw_log_read"]):::flag
  n39(["sw_iren_met_ain"]):::flag
  n40(["sw_to_isern"]):::flag
  n0 -->|"넷은 부러졌어요. 하나는… 빠졌고요."| n1
  n0 -->|"하나가 빠졌어요. 하지만 넷이 먼저 … 판정 조사(지능) DC 13"| n1
  n0 -->|"다섯 다 부러졌어요. 하늘이 그런 거… 판정 기만(매력) DC 12"| n1
  n0 -->|"(못을 도로 쥔다) 이건 내가 가질게…"| n1
  n1 --> n2
  n0 -->|"찾으면 가져올게요."| n3
  n3 --> n2
  n4 -->|"(외투를 받아 든다)"| n5
  n5 --> n6
  n5 --> n7
  n4 -->|"(같이 사다리를 내려간다)"| n8
  n4 -->|"(이세른이 두 손으로 받는다)"| n8
  n8 --> n6
  n8 --> n9
  n10 --> n11
  n11 -.->|"조건"| n4
  n11 --> n6
  n12 --> n13
  n13 --> n14
  n4 -->|"상냥하게요. 그럴게요."| n15
  n15 --> n6
  n12 --> n16
  n17 --> n16
  n18 --> n16
  n19 --> n16
  n20 --> n16
  n21 --> n16
  n16 --> n14
  n16 --> n6
  n22 -->|"고맙습니다, 선장님. 지금 가요."| n23
  n22 -->|"알아 올게요. 판정 설득(매력) DC 15"| n23
  n22 -->|"이번에는 다를 거예요. 판정 통찰(지혜) DC 15"| n23
  n23 --> n14
  n24 --> n25
  n25 -.->|"조건"| n22
  n25 --> n14
  n26 --> n27
  n27 --> n2
  n28 --> n29
  n30 --> n29
  n29 --> n6
  n31 --> n32
  n32 --> n14
  n33 --> n34
  n34 --> n14
  n35 -->|"해 볼게요."| n36
  n36 --> n14
  n37 --> n38
  n38 --> n14
  n4 -->|"(기다린다)"| n39
  n39 --> n6
  n4 -->|"(이세른이 두 손으로 받는다)"| n40
  n40 --> n6
```

## 이 그림의 대화

[sq_osk](../04_Dialogue_Database/sq_osk.md), [sw_ain](../04_Dialogue_Database/sw_ain.md), [sw_captain](../04_Dialogue_Database/sw_captain.md), [sw_yug](../04_Dialogue_Database/sw_yug.md)
