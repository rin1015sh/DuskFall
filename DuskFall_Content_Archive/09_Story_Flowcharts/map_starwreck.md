# 흐름도: 별배 무덤

[별배 무덤](../02_World_and_Maps/starwreck.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 44개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"항해사 아인<br/>sw_ain"}:::dlg
  n1(["sw_line_lit"]):::flag
  n2(["마지막 항해사<br/>시작"]):::quest
  n3(["에필로그<br/>byroads/sw_line"]):::epi
  n4(["sw_ain_ashore"]):::flag
  n5(["에필로그<br/>byroads/sw_ashore"]):::epi
  n6["별배 무덤 살펴보기 돌무더기 여덟  eleven_stones <br/>살펴보기 성공"]:::dlg
  n7(["sw_survivors"]):::flag
  n8["별배 무덤 물체·장치  starheart <br/>물체 부숨"]:::dlg
  n9(["sw_heart_broken"]):::flag
  n10(["스무 해째 추락<br/>시작"]):::quest
  n11(["sw_watchword"]):::flag
  n12(["sw_loop_broken"]):::flag
  n13["별배 무덤 물체·장치  hour_table <br/>장치 작동(순서 1.0/4.0번째)"]:::dlg
  n14["별배 무덤 물체·장치  hour_heart <br/>장치 작동(순서 4.0/4.0번째)"]:::dlg
  n15["별배 무덤 물체·장치  loop_cut <br/>장치 작동"]:::dlg
  n16["별배 무덤 물체·장치  hour_bell <br/>장치 작동(순서 2.0/4.0번째)"]:::dlg
  n17["별배 무덤 물체·장치  hour_sail <br/>장치 작동(순서 3.0/4.0번째)"]:::dlg
  n18{"선장 오르마<br/>sw_captain"}:::dlg
  n19(["sw_aboard"]):::flag
  n20["별배 무덤 살펴보기 복도의 당직 수칙  crew_rules <br/>살펴보기 성공"]:::dlg
  n21(["sw_order_known"]):::flag
  n22["별배 무덤의 항해사 아인( ain )<br/> ain  죽음"]:::fight
  n23(["dead_ain"]):::flag
  n24["별배 무덤의 항해사 아인( ain_camp )<br/> ain_camp  죽음"]:::fight
  n25["별배 무덤 살펴보기 별판의 셈  star_math <br/>살펴보기 성공"]:::dlg
  n26(["sw_loop_math"]):::flag
  n27["별배 무덤 살펴보기 떨어지는 불빛  falling_light <br/>살펴보기 성공"]:::dlg
  n28(["sw_fall_seen"]):::flag
  n29{"시계지기 유그<br/>sw_yug"}:::dlg
  n30(["sw_asked_by_yug"]):::flag
  n31["별배 무덤 살펴보기 항해 일지  ship_log <br/>살펴보기 성공"]:::dlg
  n32(["sw_log_read"]):::flag
  n33(["sw_iren_met_ain"]):::flag
  n34(["sw_to_isern"]):::flag
  n0 -->|"(외투를 받아 든다)"| n1
  n1 --> n2
  n1 --> n3
  n0 -->|"(같이 사다리를 내려간다)"| n4
  n0 -->|"(이세른이 두 손으로 받는다)"| n4
  n4 --> n2
  n4 --> n5
  n6 --> n7
  n7 -.->|"조건"| n0
  n7 --> n2
  n8 --> n9
  n9 --> n10
  n0 -->|"상냥하게요. 그럴게요."| n11
  n11 --> n2
  n8 --> n12
  n13 --> n12
  n14 --> n12
  n15 --> n12
  n16 --> n12
  n17 --> n12
  n12 --> n10
  n12 --> n2
  n18 -->|"고맙습니다, 선장님. 지금 가요."| n19
  n18 -->|"알아 올게요. 판정 설득(매력) DC 15"| n19
  n18 -->|"이번에는 다를 거예요. 판정 통찰(지혜) DC 15"| n19
  n19 --> n10
  n20 --> n21
  n21 -.->|"조건"| n18
  n21 --> n10
  n22 --> n23
  n24 --> n23
  n23 --> n2
  n25 --> n26
  n26 --> n10
  n27 --> n28
  n28 --> n10
  n29 -->|"해 볼게요."| n30
  n30 --> n10
  n31 --> n32
  n32 --> n10
  n0 -->|"(기다린다)"| n33
  n33 --> n2
  n0 -->|"(이세른이 두 손으로 받는다)"| n34
  n34 --> n2
```

## 이 그림의 대화

[sw_ain](../04_Dialogue_Database/sw_ain.md), [sw_captain](../04_Dialogue_Database/sw_captain.md), [sw_yug](../04_Dialogue_Database/sw_yug.md)
