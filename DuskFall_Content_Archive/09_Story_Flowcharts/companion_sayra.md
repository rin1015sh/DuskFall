# 흐름도: 사이라 벨

[사이라 벨](../03_NPC_Database/sayra.md)의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: [놓은 손](../05_Quest_Database/cq_sayra.md)

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 92개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"사이라 벨<br/>recruit_sayra"}:::dlg
  n1(["sayra_recruited"]):::flag
  n2{"사이라 벨<br/>camp_sayra_act1"}:::dlg
  n3(["sayra_will_tell"]):::flag
  n4(["sayra_secret_kept"]):::flag
  n5(["sayra_told_origin"]):::flag
  n6(["sayra_recognized_torvan"]):::flag
  n7{"재망토 단장 마로크<br/>marok_camp"}:::dlg
  n8(["sayra_marok_accepts"]):::flag
  n9(["sayra_exiled"]):::flag
  n10{"사이라 벨<br/>sayra_gate"}:::dlg
  n11(["sayra_let_go_revealed"]):::flag
  n12(["sayra_forgiven"]):::flag
  n13(["sayra_confessed_torvan"]):::flag
  n14(["sayra_confessed_player"]):::flag
  n15(["sayra_kept_rine_secret"]):::flag
  n16{"사이라 벨<br/>camp_sayra_act3"}:::dlg
  n17(["sayra_took_oath"]):::flag
  n18(["sayra_cast_cloak"]):::flag
  n19{"사이라 벨<br/>sayra_last"}:::dlg
  n20(["sayra_lowered_bow"]):::flag
  n21(["sayra_fought_last"]):::flag
  n22{"자동 장면<br/>last_bell"}:::dlg
  n23(["world_sun_set"]):::flag
  n24{"자동 장면<br/>gnomon_threshold"}:::dlg
  n25(["world_endless"]):::flag
  n26(["에필로그<br/>sayra"]):::epi
  n27(["에필로그<br/>sayra/sayra_4"]):::epi
  n28(["에필로그<br/>sayra/sayra_6"]):::epi
  n29(["에필로그<br/>sayra/sayra_3"]):::epi
  n30(["에필로그<br/>sayra/sayra_1"]):::epi
  n31(["에필로그<br/>sayra/sayra_2"]):::epi
  n32(["에필로그<br/>regions/mill"]):::epi
  n33(["에필로그<br/>byroads/fenel_mother"]):::epi
  n34(["에필로그<br/>byroads/fenel_name"]):::epi
  n35(["에필로그<br/>byroads/orel_beds"]):::epi
  n36(["에필로그<br/>torvan/torvan_1"]):::epi
  n37(["에필로그<br/>torvan/torvan_4"]):::epi
  n38(["에필로그<br/>torvan/torvan_7"]):::epi
  n39(["에필로그<br/>tis/tis_4"]):::epi
  n40(["에필로그<br/>tis/tis_5"]):::epi
  n41(["에필로그<br/>isern/isern_1"]):::epi
  n42(["에필로그<br/>isern/isern_4"]):::epi
  n43(["에필로그<br/>bruna/bruna_2"]):::epi
  n44(["에필로그<br/>bruna/bruna_4"]):::epi
  n45(["에필로그<br/>leonic/leonic_1"]):::epi
  n46(["에필로그<br/>leonic/leonic_3"]):::epi
  n47(["에필로그<br/>sayra/sayra_5"]):::epi
  n48(["에필로그<br/>orso/orso_1"]):::epi
  n49(["에필로그<br/>orso/orso_3"]):::epi
  n50(["에필로그<br/>orso/orso_4"]):::epi
  n51(["에필로그<br/>orso/orso_5"]):::epi
  n52(["에필로그<br/>iren/iren_1"]):::epi
  n53(["에필로그<br/>iren/iren_6_haskin"]):::epi
  n54(["에필로그<br/>iren/iren_6"]):::epi
  n55(["에필로그<br/>iren/iren_8"]):::epi
  n56(["에필로그<br/>iren/iren_9"]):::epi
  n57(["에필로그<br/>iren/iren_10"]):::epi
  n58(["에필로그<br/>love_torvan/love_torvan_sun"]):::epi
  n59(["에필로그<br/>love_tis/love_tis_sun"]):::epi
  n60(["에필로그<br/>love_isern/love_isern_sun"]):::epi
  n61(["에필로그<br/>love_bruna/love_bruna_sun"]):::epi
  n62(["에필로그<br/>love_leonic/love_leonic_sun"]):::epi
  n63(["에필로그<br/>love_iren/love_iren_sun"]):::epi
  n64(["에필로그<br/>love_sayra/love_sayra_sun"]):::epi
  n65(["에필로그<br/>love_orso/love_orso_sun"]):::epi
  n66(["에필로그<br/>regions/house_grows"]):::epi
  n67(["에필로그<br/>torvan/torvan_5"]):::epi
  n68(["에필로그<br/>torvan/torvan_8"]):::epi
  n69(["에필로그<br/>tis/tis_2"]):::epi
  n70(["에필로그<br/>tis/tis_3"]):::epi
  n71(["에필로그<br/>tis/tis_6"]):::epi
  n72(["에필로그<br/>isern/isern_5"]):::epi
  n73(["에필로그<br/>isern/isern_6"]):::epi
  n74(["에필로그<br/>bruna/bruna_3"]):::epi
  n75(["에필로그<br/>bruna/bruna_5"]):::epi
  n76(["에필로그<br/>leonic/leonic_5"]):::epi
  n77(["에필로그<br/>orso/orso_6"]):::epi
  n78(["에필로그<br/>love_torvan/love_torvan_endless"]):::epi
  n79(["에필로그<br/>love_tis/love_tis_endless"]):::epi
  n80(["에필로그<br/>love_isern/love_isern_endless"]):::epi
  n81(["에필로그<br/>love_bruna/love_bruna_endless"]):::epi
  n82(["에필로그<br/>love_leonic/love_leonic_endless"]):::epi
  n83(["에필로그<br/>love_iren/love_iren_endless"]):::epi
  n84(["에필로그<br/>love_sayra/love_sayra_endless"]):::epi
  n85(["에필로그<br/>love_orso/love_orso_endless"]):::epi
  n86(["에필로그<br/>last/endless"]):::epi
  n0 -->|"이제 같이 갈래?"| n1
  n2 -->|"네 입으로 말해. 숨기다 들키면 더 … 판정 설득(매력) DC 13"| n3
  n2 -->|"말하지 마. 네 일이잖아."| n4
  n2 -->|"어디 출신이야?"| n5
  n2 -->|"토르방이 일곱째 관문 경비병이었대."| n6
  n7 -->|"숨기려면 숨길 수 있었어요. 제 발로… 판정 설득(매력) DC 12"| n8
  n7 -->|"숨기려면 숨길 수 있었어요. 제 발로… 판정 설득(매력) DC 12 실패"| n9
  n10 -->|"아는 애야?"| n11
  n10 -->|"토르방, 그 손을 놓게 만든 건 당신… 판정 설득(매력) DC 14"| n12
  n10 -->|"토르방, 그 손을 놓게 만든 건 당신… 판정 설득(매력) DC 14"| n13
  n10 -->|"토르방, 그 손을 놓게 만든 건 당신… 판정 설득(매력) DC 14 실패"| n13
  n10 -->|"네 잘못 아니야."| n14
  n10 -->|"아무한테도 말 안 할게."| n15
  n16 -->|"명령이잖아. 지켜도 돼."| n17
  n16 -->|"태워 버려."| n18
  n19 -->|"사이라. 나는 끝을 남길 거야. 믿어… 판정 설득(매력) DC 16"| n20
  n19 -->|"사이라. 나는 끝을 남길 거야. 믿어… 판정 설득(매력) DC 16 실패"| n21
  n22 -->|"(해가 지게 둔다)"| n23
  n22 -->|"(해가 지게 둔다. 늙은 왕이 이름을…"| n23
  n22 -->|"(손가락을 편다. 끝을 남긴다)"| n23
  n22 -->|"(이세른의 계산대로, 지는 해를 브루…"| n23
  n22 -->|"(해시계 바늘을 부순다. 해를 붙든 …"| n23
  n24 -->|"(돌아선다. 해는 남의 손에 맡기고,…"| n25
  n22 -->|"(손을 쥔다. 끝을 없앤다)"| n25
  n22 -->|"(왕과 함께 당긴다)"| n25
  n1 --> n26
  n3 -.->|"조건"| n7
  n8 --> n27
  n9 --> n28
  n11 -.->|"조건"| n19
  n12 --> n29
  n17 -.->|"조건"| n19
  n21 --> n30
  n21 --> n31
  n23 --> n32
  n23 --> n33
  n23 --> n34
  n23 --> n35
  n23 --> n36
  n23 --> n37
  n23 --> n38
  n23 --> n39
  n23 --> n40
  n23 --> n41
  n23 --> n42
  n23 --> n43
  n23 --> n44
  n23 --> n45
  n23 --> n46
  n23 --> n30
  n23 --> n29
  n23 --> n27
  n23 --> n47
  n23 --> n48
  n23 --> n49
  n23 --> n50
  n23 --> n51
  n23 --> n52
  n23 --> n53
  n23 --> n54
  n23 --> n55
  n23 --> n56
  n23 --> n57
  n23 --> n58
  n23 --> n59
  n23 --> n60
  n23 --> n61
  n23 --> n62
  n23 --> n63
  n23 --> n64
  n23 --> n65
  n25 --> n66
  n25 --> n67
  n25 --> n68
  n25 --> n69
  n25 --> n70
  n25 --> n71
  n25 --> n72
  n25 --> n73
  n25 --> n74
  n25 --> n75
  n25 --> n76
  n25 --> n77
  n25 --> n78
  n25 --> n79
  n25 --> n80
  n25 --> n81
  n25 --> n82
  n25 --> n83
  n25 --> n84
  n25 --> n85
  n25 --> n86
```

## 이 그림의 대화

[recruit_sayra](../04_Dialogue_Database/recruit_sayra.md), [camp_sayra_act1](../04_Dialogue_Database/camp_sayra_act1.md), [marok_camp](../04_Dialogue_Database/marok_camp.md), [sayra_gate](../04_Dialogue_Database/sayra_gate.md), [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md), [sayra_last](../04_Dialogue_Database/sayra_last.md), [last_bell](../04_Dialogue_Database/last_bell.md), [gnomon_threshold](../04_Dialogue_Database/gnomon_threshold.md)
