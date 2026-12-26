# 흐름도: 빛 없는 옥

[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 73개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0["빛 없는 옥 물체·장치  storm_winch <br/>장치 작동"]:::dlg
  n1(["lg_gate_up"]):::flag
  n2(["등불 없는 탈출<br/>시작"]):::quest
  n3["빛 없는 옥 물체·장치  shackle_havel <br/>장치 작동(lg_saved 3개 모두)"]:::dlg
  n4(["lg_saved_3"]):::flag
  n5["빛 없는 옥 물체·장치  shackle_siena <br/>장치 작동(lg_saved 3개 모두)"]:::dlg
  n6["빛 없는 옥 물체·장치  shackle_pavel <br/>장치 작동(lg_saved 3개 모두)"]:::dlg
  n7["빛 없는 옥 물체·장치  shackle_miro <br/>장치 작동(lg_saved 3개 모두)"]:::dlg
  n8["빛 없는 옥 물체·장치  shackle_dorna <br/>장치 작동(lg_saved 3개 모두)"]:::dlg
  n9["빛 없는 옥 물체·장치  shackle_vera <br/>장치 작동(lg_saved 3개 모두)"]:::dlg
  n10(["에필로그<br/>byroads/lg_home"]):::epi
  n11(["lg_saved_6"]):::flag
  n12(["lg_saved_1"]):::flag
  n13{"간수장 바스크<br/>lg_bask"}:::dlg
  n14(["lg_dealt"]):::flag
  n15(["왕을 재판한 사람<br/>시작"]):::quest
  n16(["lg_sold"]):::flag
  n17["빛 없는 옥 살펴보기 심문실 화로  ash_brazier <br/>살펴보기 성공"]:::dlg
  n18(["lg_half"]):::flag
  n19{"판사 로엔 하스트<br/>lg_roen"}:::dlg
  n20(["lg_verdict"]):::flag
  n21(["lg_judge_free"]):::flag
  n22{"심부름꾼 미로<br/>lg_miro"}:::dlg
  n23(["lg_met_miro"]):::flag
  n24{"형리 타울<br/>lg_taul"}:::dlg
  n25(["lg_taul_left"]):::flag
  n26(["마지막 형<br/>시작"]):::quest
  n27["빛 없는 옥 물체·장치  master_bar <br/>장치 작동"]:::dlg
  n28(["lg_riot"]):::flag
  n29(["lg_taul_oath"]):::flag
  n30(["lg_taul_wild"]):::flag
  n31(["lg_taul_ended"]):::flag
  n32{"여덟 사람의 뼈<br/>dead_gaol_eight"}:::dlg
  n33(["lg_drain_known"]):::flag
  n34{"재망토 하벨<br/>lg_waiting"}:::dlg
  n35["빛 없는 옥 살펴보기 수문 앞의 뼈  gate_dead <br/>살펴보기 성공"]:::dlg
  n36["빛 없는 옥 살펴보기 죄수 명부  gaol_register <br/>살펴보기 성공"]:::dlg
  n37(["lg_register"]):::flag
  n38{"자동 장면<br/>lg_descend"}:::dlg
  n39(["lg_rule"]):::flag
  n40{"서기 도르나<br/>lg_dorna"}:::dlg
  n41(["lg_judge_known"]):::flag
  n42["빛 없는 옥 살펴보기 문에 새긴 글  last_door_wor…<br/>살펴보기 성공"]:::dlg
  n43(["lg_last_words"]):::flag
  n44(["lg_met_taul"]):::flag
  n45["빛 없는 옥의 형리 타울( taul_wild )<br/> taul_wild  죽음(death_f…"]:::fight
  n46(["lg_taul_down"]):::flag
  n0 --> n1
  n1 --> n2
  n3 --> n4
  n5 --> n4
  n6 --> n4
  n7 --> n4
  n8 --> n4
  n9 --> n4
  n4 --> n2
  n4 --> n10
  n3 --> n11
  n5 --> n11
  n6 --> n11
  n7 --> n11
  n8 --> n11
  n9 --> n11
  n11 --> n2
  n3 --> n12
  n5 --> n12
  n6 --> n12
  n7 --> n12
  n8 --> n12
  n9 --> n12
  n12 --> n2
  n13 -->|"손, 물에 담가. …고마워. 판정 설득(매력) DC 14"| n14
  n13 -->|"(돈을 챙긴다)"| n14
  n14 --> n15
  n13 -->|"(돈을 챙긴다)"| n16
  n16 --> n15
  n17 --> n18
  n18 -.->|"조건"| n13
  n18 --> n15
  n19 -->|"(고개를 숙인다)"| n20
  n20 -.->|"조건"| n13
  n20 --> n15
  n19 -->|"배수로에서 봬요."| n21
  n21 --> n15
  n22 -->|"이번엔 우리가 남아서 돌릴게."| n23
  n23 --> n2
  n24 -->|"(문을 닫는다)"| n25
  n25 --> n26
  n27 --> n28
  n28 --> n2
  n24 -->|"거기서 봐요."| n29
  n29 --> n26
  n24 -->|"(빈 방을 본다)"| n30
  n30 --> n26
  n24 -->|"(두건을 챙긴다)"| n31
  n31 --> n26
  n32 -->|"이 물길은 어디로 나가요?"| n33
  n22 -->|"이번엔 우리가 남아서 돌릴게."| n33
  n34 -->|"(감개 쪽을 본다)"| n33
  n35 --> n33
  n33 --> n2
  n36 --> n37
  n37 --> n2
  n38 -->|"(불을 낮춘다)"| n39
  n39 --> n2
  n40 -->|"여덟 부요? 판결문 말이에요?"| n41
  n40 -->|"그 판결문이 뭔데요?"| n41
  n19 -->|"왕을 재판하셨다면서요."| n41
  n19 -->|"배수로에서 봬요."| n41
  n19 -->|"조금 더 찾아볼게요."| n41
  n41 --> n15
  n42 --> n43
  n43 --> n26
  n24 -->|"거기서 봐요."| n44
  n24 -->|"(빈 방을 본다)"| n44
  n24 -->|"(두건을 챙긴다)"| n44
  n24 -->|"(문을 닫는다)"| n44
  n44 --> n26
  n45 --> n46
  n46 --> n26
```

## 이 그림의 대화

[lg_bask](../04_Dialogue_Database/lg_bask.md), [lg_roen](../04_Dialogue_Database/lg_roen.md), [lg_miro](../04_Dialogue_Database/lg_miro.md), [lg_taul](../04_Dialogue_Database/lg_taul.md), [dead_gaol_eight](../04_Dialogue_Database/dead_gaol_eight.md), [lg_waiting](../04_Dialogue_Database/lg_waiting.md), [lg_descend](../04_Dialogue_Database/lg_descend.md), [lg_dorna](../04_Dialogue_Database/lg_dorna.md)
