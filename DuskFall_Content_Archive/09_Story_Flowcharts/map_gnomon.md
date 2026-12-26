# 흐름도: 해시계탑

[해시계탑](../02_World_and_Maps/gnomon.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 108개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0{"베스페론<br/>vesperon_last"}:::dlg
  n1(["act3_vesperon_fell"]):::flag
  n2["해시계탑의 베스페론( vesperon )<br/> vesperon  죽음(death_fl…"]:::fight
  n3["해시계탑 물체·장치  mirror_a <br/>장치 작동(top_mirrors 4개 모…"]:::dlg
  n4["해시계탑 물체·장치  mirror_b <br/>장치 작동(top_mirrors 4개 모…"]:::dlg
  n5["해시계탑 물체·장치  mirror_c <br/>장치 작동(top_mirrors 4개 모…"]:::dlg
  n6["해시계탑 물체·장치  mirror_d <br/>장치 작동(top_mirrors 4개 모…"]:::dlg
  n7(["해시계탑<br/>시작"]):::quest
  n8(["act3_vesperon_yielded"]):::flag
  n9(["act3_sided_with_vesperon"]):::flag
  n10(["act3_claimed_seat"]):::flag
  n11{"마렌<br/>isern_maren"}:::dlg
  n12(["isern_reversed_calc"]):::flag
  n13(["부치지 못한 편지<br/>시작"]):::quest
  n14(["isern_took_heir"]):::flag
  n15(["isern_fled_with_maren"]):::flag
  n16{"베스페론<br/>spare_anchor"}:::dlg
  n17(["anchors_given"]):::flag
  n18(["anchors_left"]):::flag
  n19["해시계탑의 브루나 오스케( high_priest_bruna )<br/> high_priest_bruna  죽음"]:::fight
  n20(["dead_bruna_foe"]):::flag
  n21(["하루를 닫는 노래<br/>시작"]):::quest
  n22(["maren_freed"]):::flag
  n23{"이렌 콜<br/>iren_last"}:::dlg
  n24(["iren_fought_last"]):::flag
  n25(["멈춘 숨<br/>시작"]):::quest
  n26{"사이라 벨<br/>sayra_last"}:::dlg
  n27(["sayra_fought_last"]):::flag
  n28(["놓은 손<br/>시작"]):::quest
  n29{"자동 장면<br/>gnomon_threshold"}:::dlg
  n30(["world_endless"]):::flag
  n31{"자동 장면<br/>last_bell"}:::dlg
  n32(["world_sun_set"]):::flag
  n33(["knows_sunset_cost"]):::flag
  n34(["반해 낙인<br/>시작"]):::quest
  n35(["act3_sun_set_free"]):::flag
  n36(["act3_gnomon_shattered"]):::flag
  n37(["act3_player_caught_sun"]):::flag
  n38(["act3_vesperon_caught_sun"]):::flag
  n39(["act3_rite_rewritten"]):::flag
  n40(["act3_walked_away"]):::flag
  n41(["정원의 노인<br/>시작"]):::quest
  n42(["입장료<br/>시작"]):::quest
  n43(["mark_ash_fallen"]):::flag
  n44(["maren_met"]):::flag
  n45(["isern_holds_angle"]):::flag
  n46(["isern_made_anchor"]):::flag
  n47{"브루나 오스케<br/>bruna_bell"}:::dlg
  n48(["bruna_rang_bell"]):::flag
  n49{"브루나 오스케<br/>bruna_high_priest"}:::dlg
  n50(["bruna_put_down_bell"]):::flag
  n51(["bruna_silenced_bell"]):::flag
  n52(["iren_made_anchor"]):::flag
  n53(["iren_chose_end"]):::flag
  n54(["iren_kept_by_king"]):::flag
  n55(["iren_begged_player"]):::flag
  n56(["sayra_lowered_bow"]):::flag
  n57(["player_kept_endings"]):::flag
  n58(["player_erased_endings"]):::flag
  n59(["house_kept_freed<br/>저녁의 집 본원에서"]):::flag
  n60(["knows_wick<br/>호박 평원에서"]):::flag
  n61(["bruna_mantle_taken<br/>올루네 사원에서"]):::flag
  n62(["bargain_for_iren<br/>호박 정원에서"]):::flag
  n63(["torvan_daughter_woken<br/>일곱째 관문에서"]):::flag
  n64(["vesperon_heard_out<br/>호박 정원에서"]):::flag
  n65(["isern_memory_restored<br/>옛 천문관에서"]):::flag
  n66(["isern_letter_burned<br/>옛 천문관에서"]):::flag
  n67(["bargain_for_isern<br/>호박 정원에서"]):::flag
  n68(["iren_let_one_go<br/>바르탄 영지에서"]):::flag
  n69(["iren_turned<br/>저녁의 집 본원에서"]):::flag
  n70(["sayra_let_go_revealed<br/>일곱째 관문에서"]):::flag
  n71(["bruna_voice_embraced<br/>올루네 사원에서"]):::flag
  n0 -->|"더 들을 말 없어. (칼을 뽑는다) 전투 뒤"| n1
  n0 -->|"(왜 끝나야 하는지, 그 답만 닿았다… 판정 설득(매력) DC 20 실패 전투 뒤"| n1
  n2 --> n1
  n3 --> n1
  n4 --> n1
  n5 --> n1
  n6 --> n1
  n1 --> n7
  n0 -->|"(그의 손이 내려오기를 기다린다)"| n8
  n8 --> n7
  n0 -->|"당신을 도울게요. 같이 멈춰요, 영영…"| n9
  n9 --> n7
  n0 -->|"그 손 내려요. 심지는 내 손에 있어…"| n10
  n10 --> n7
  n11 -->|"계산을 뒤집어요, 이세른."| n12
  n12 --> n13
  n11 -->|"왕의 제안을 받아들여요."| n14
  n14 --> n13
  n11 -->|"계산은 두고, 마렌을 데리고 가요."| n15
  n15 --> n13
  n16 -->|" 이렌  이렌. 저 빛 속에 서 줘요…"| n17
  n16 -->|" 이세른  이세른. 저 자리를 맡아 …"| n17
  n17 --> n7
  n16 -->|"하나도 안 줘. 다들 뛰어!"| n18
  n18 -.->|"조건"| n0
  n18 --> n7
  n19 --> n20
  n20 --> n21
  n11 -->|"계산을 뒤집어요, 이세른."| n22
  n11 -->|"계산은 두고, 마렌을 데리고 가요."| n22
  n22 --> n13
  n23 -->|"별을 보고 싶다고 했잖아요. 밤이 와… 판정 설득(매력) DC 18 실패"| n24
  n24 --> n25
  n26 -->|"사이라. 나는 끝을 남길 거야. 믿어… 판정 설득(매력) DC 16 실패"| n27
  n27 --> n28
  n29 -->|"(돌아선다. 해는 남의 손에 맡기고,…"| n30
  n31 -->|"(손을 쥔다. 끝을 없앤다)"| n30
  n31 -->|"(왕과 함께 당긴다)"| n30
  n30 --> n28
  n31 -->|"(해가 지게 둔다)"| n32
  n31 -->|"(해가 지게 둔다. 늙은 왕이 이름을…"| n32
  n31 -->|"(손가락을 편다. 끝을 남긴다)"| n32
  n31 -->|"(이세른의 계산대로, 지는 해를 브루…"| n32
  n31 -->|"(해시계 바늘을 부순다. 해를 붙든 …"| n32
  n32 --> n28
  n0 -->|"정원에서 당신 말을 끝까지 들었어요.…"| n33
  n33 --> n34
  n31 -->|"(해가 지게 둔다)"| n35
  n31 -->|"(해가 지게 둔다. 늙은 왕이 이름을…"| n35
  n35 --> n34
  n35 --> n7
  n31 -->|"(해시계 바늘을 부순다. 해를 붙든 …"| n36
  n36 --> n34
  n36 --> n7
  n31 -->|"(해를 잡는다)"| n37
  n37 --> n34
  n37 --> n7
  n31 -->|"(왕과 함께 당긴다)"| n38
  n38 --> n34
  n38 --> n7
  n31 -->|"(이세른의 계산대로, 지는 해를 브루…"| n39
  n39 --> n34
  n39 --> n7
  n29 -->|"(돌아선다. 해는 남의 손에 맡기고,…"| n40
  n40 --> n34
  n40 --> n41
  n40 --> n7
  n40 --> n42
  n0 -->|"(손을 펴 보인다) 당신이 내민 손,…"| n43
  n43 --> n7
  n11 --> n44
  n44 --> n13
  n11 -->|"계산을 뒤집어요, 이세른."| n45
  n45 --> n13
  n16 -->|" 이세른  이세른. 저 자리를 맡아 …"| n46
  n46 --> n13
  n47 -->|"쳐요, 브루나."| n48
  n48 --> n21
  n49 -->|"양조장 이름이 뭐였죠? 판정 설득(매력) DC 15"| n50
  n50 --> n21
  n47 -->|"치지 말아요."| n51
  n51 --> n21
  n16 -->|" 이렌  이렌. 저 빛 속에 서 줘요…"| n52
  n52 --> n25
  n23 -->|"별을 보고 싶다고 했잖아요. 밤이 와… 판정 설득(매력) DC 18"| n53
  n53 --> n25
  n23 -->|"우리도 왕의 편이에요. 왕의 곁에 서…"| n54
  n54 --> n25
  n23 -->|"해는 내가 잡아요. 말해 봐요. 살고…"| n55
  n55 --> n25
  n26 -->|"사이라. 나는 끝을 남길 거야. 믿어… 판정 설득(매력) DC 16"| n56
  n56 --> n28
  n31 -->|"(손가락을 편다. 끝을 남긴다)"| n57
  n31 -->|"(손을 쥔다. 끝을 없앤다)"| n58
  n59 -.->|"조건"| n0
  n60 -.->|"조건"| n0
  n61 -.->|"조건"| n0
  n62 -.->|"조건"| n0
  n63 -.->|"조건"| n0
  n64 -.->|"조건"| n0
  n65 -.->|"조건"| n11
  n66 -.->|"조건"| n11
  n67 -.->|"조건"| n11
  n68 -.->|"조건"| n23
  n69 -.->|"조건"| n23
  n70 -.->|"조건"| n26
  n61 -.->|"조건"| n31
  n71 -.->|"조건"| n49
```

## 이 그림의 대화

[vesperon_last](../04_Dialogue_Database/vesperon_last.md), [isern_maren](../04_Dialogue_Database/isern_maren.md), [spare_anchor](../04_Dialogue_Database/spare_anchor.md), [iren_last](../04_Dialogue_Database/iren_last.md), [sayra_last](../04_Dialogue_Database/sayra_last.md), [gnomon_threshold](../04_Dialogue_Database/gnomon_threshold.md), [last_bell](../04_Dialogue_Database/last_bell.md), [bruna_bell](../04_Dialogue_Database/bruna_bell.md), [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md)
