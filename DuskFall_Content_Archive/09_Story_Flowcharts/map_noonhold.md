# 흐름도: 한낮 수도원

[한낮 수도원](../02_World_and_Maps/noonhold.md)에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.

화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 91개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.

```mermaid
flowchart LR
  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;
  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;
  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;
  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;
  n0["한낮 수도원의 원장 하룬 벨( abbot_harun )<br/> abbot_harun  죽음(death…"]:::fight
  n1(["nh_harun_slain"]):::flag
  n2(["두 원장<br/>시작"]):::quest
  n3{"옛 원장 에드빈<br/>nh_edwin_noon"}:::dlg
  n4(["nh_mirrors_dark"]):::flag
  n5(["에필로그<br/>byroads/nh_dark"]):::epi
  n6["한낮 수도원 살펴보기 계단에 놓인 신발  stair_shoes…<br/>살펴보기 성공"]:::dlg
  n7(["nh_shoes_stair"]):::flag
  n8(["사라진 순례자<br/>시작"]):::quest
  n9["한낮 수도원의 벼랑의 푸른 어미( wyvern_mother )<br/> wyvern_mother  죽음(dea…"]:::fight
  n10(["nh_wyvern_slain"]):::flag
  n11["한낮 수도원의 벼랑의 푸른 어미( wyvern_baited )<br/> wyvern_baited  죽음(dea…"]:::fight
  n12(["벼랑의 그림자<br/>시작"]):::quest
  n13{"벼랑의 푸른 어미<br/>nh_wyvern"}:::dlg
  n14(["nh_wyvern_left"]):::flag
  n15{"사냥꾼 게르트<br/>nh_gert"}:::dlg
  n16(["nh_gert_met"]):::flag
  n17["한낮 수도원 살펴보기 빈 둥지  nest_scrape <br/>살펴보기 성공"]:::dlg
  n18(["nh_egg_stolen"]):::flag
  n19{"원장 하룬 벨<br/>nh_harun"}:::dlg
  n20(["nh_harun_down"]):::flag
  n21(["nh_harun_kept"]):::flag
  n22(["에필로그<br/>byroads/nh_bright"]):::epi
  n23(["nh_harun_yielded"]):::flag
  n24["한낮 수도원 살펴보기 순례 명부  pilgrim_registe…<br/>살펴보기 성공"]:::dlg
  n25(["nh_register"]):::flag
  n26{"한낮의 파수 수사<br/>nh_monk"}:::dlg
  n27(["nh_monks_told"]):::flag
  n28{"욜 하른<br/>nh_yol"}:::dlg
  n29(["nh_yol_free"]):::flag
  n30(["nh_yol_met"]):::flag
  n31{"옛 원장 에드빈<br/>nh_edwin"}:::dlg
  n32(["nh_edwin_free"]):::flag
  n33{"헤스타 하른<br/>nh_hesta"}:::dlg
  n34(["nh_hesta_reunited"]):::flag
  n35(["nh_hesta_truth"]):::flag
  n36(["nh_hesta_met"]):::flag
  n37(["nh_hesta_lie"]):::flag
  n38(["nh_mirror_broken"]):::flag
  n39["한낮 수도원 물체·장치  noon_great_mirror <br/>장치 작동"]:::dlg
  n40["한낮 수도원 살펴보기 협곡에 쌓인 재  gorge_ash <br/>살펴보기 성공"]:::dlg
  n41(["nh_ash_seen"]):::flag
  n42["한낮 수도원 살펴보기 재 더미  ash_heap <br/>살펴보기 성공"]:::dlg
  n43["한낮 수도원 물체·장치  egg_cradle <br/>장치 작동"]:::dlg
  n44(["nh_has_egg"]):::flag
  n45{"치유사 유니<br/>nh_yuni"}:::dlg
  n46(["nh_yuni_free"]):::flag
  n47(["nh_yuni_met"]):::flag
  n48(["nh_brand_truth"]):::flag
  n49["한낮 수도원의 헤스타 하른( hesta )<br/> hesta  죽음"]:::fight
  n50(["dead_hesta_harn"]):::flag
  n51["한낮 수도원 물체·장치  bait_stake <br/>장치 작동"]:::dlg
  n52(["nh_bait_set"]):::flag
  n53(["nh_bait_known"]):::flag
  n54["한낮 수도원 살펴보기 피 묻은 벼랑길  blood_steps <br/>살펴보기 성공"]:::dlg
  n55(["nh_blood_seen"]):::flag
  n56["한낮 수도원 살펴보기 부러진 활  broken_bow <br/>살펴보기 성공"]:::dlg
  n57["한낮 수도원 살펴보기 강론대의 두루마리  nave_sermon…<br/>살펴보기 성공"]:::dlg
  n58(["nh_old_sermon"]):::flag
  n0 --> n1
  n1 --> n2
  n3 -->|"(받아 든다)"| n4
  n4 --> n2
  n4 --> n5
  n6 --> n7
  n7 --> n8
  n9 --> n10
  n11 --> n10
  n10 --> n12
  n13 -->|"(앞니를 집는다) 판정 동물 조련(지혜) DC 1…"| n14
  n14 --> n12
  n15 -->|"다녀올게요."| n16
  n16 --> n12
  n17 --> n18
  n18 -.->|"조건"| n15
  n18 --> n12
  n19 -->|"(일으켜 세워 데리고 나간다) 판정 설득(매력) DC 14"| n20
  n0 --> n20
  n20 --> n2
  n19 -->|"(값을 받는다)"| n21
  n19 -->|"(서랍을 비운다)"| n21
  n21 --> n2
  n21 --> n22
  n19 -->|"(일으켜 세워 데리고 나간다) 판정 설득(매력) DC 14"| n23
  n23 --> n2
  n24 --> n25
  n25 -.->|"조건"| n19
  n25 --> n8
  n26 -->|"문을 열어 주세요. 아직 갇힌 사람이… 판정 설득(매력) DC 12"| n27
  n27 -.->|"조건"| n19
  n27 --> n8
  n28 -->|"많이요. 지하에 재 버리는 구멍이 있…"| n29
  n28 -->|"지하에 재 버리는 구멍이 있어요. 그…"| n29
  n29 -.->|"조건"| n19
  n29 --> n8
  n28 -->|"많이요. 지하에 재 버리는 구멍이 있…"| n30
  n28 -->|"지하에 재 버리는 구멍이 있어요. 그…"| n30
  n28 -->|"거기서 나온 사람은 하나도 없어요. … 판정 설득(매력) DC 13 실패"| n30
  n28 -->|"타고 싶으면 타세요. 안 말려요."| n30
  n30 -.->|"조건"| n19
  n30 --> n8
  n31 -->|"정오의 방에서 봬요."| n32
  n32 -.->|"조건"| n19
  n32 --> n2
  n33 -->|"(샌들을 받는다)"| n34
  n34 --> n8
  n33 -->|"(곁에 앉아 있는다)"| n35
  n35 --> n8
  n33 -->|"찾아볼게요."| n36
  n33 -->|"안 되죠. 가서 볼게요."| n36
  n33 -->|"욜 하른이라고 했죠. 찾아볼게요."| n36
  n33 -->|"아직 찾는 중이에요."| n36
  n36 -.->|"조건"| n28
  n36 --> n8
  n33 -->|"(보낸다) 판정 기만(매력) DC 13"| n37
  n37 --> n8
  n3 -->|"(조각 하나를 집는다)"| n38
  n39 --> n38
  n38 -.->|"조건"| n26
  n38 --> n2
  n40 --> n41
  n42 --> n41
  n41 -.->|"조건"| n26
  n41 -.->|"조건"| n28
  n41 --> n8
  n43 --> n44
  n44 -.->|"조건"| n13
  n44 --> n12
  n45 -->|"처마에서 보자."| n46
  n46 --> n8
  n45 -->|"아직이야. 조금만 더 기다려."| n47
  n45 -->|"처마에서 보자."| n47
  n47 --> n8
  n31 -->|"정오의 방에서 봬요."| n48
  n19 -->|"(일으켜 세워 데리고 나간다) 판정 설득(매력) DC 14"| n48
  n26 -->|"문을 열어 주세요. 아직 갇힌 사람이… 판정 설득(매력) DC 12"| n48
  n45 -->|"나가자. 문은 열려 있어."| n48
  n45 -->|"조금만 더 숨어 있어. 다시 올게."| n48
  n48 --> n8
  n49 --> n50
  n50 --> n8
  n51 --> n52
  n52 --> n12
  n15 -->|"염소 좀 빌릴게요."| n53
  n53 --> n12
  n54 --> n55
  n56 --> n55
  n55 --> n12
  n57 --> n58
  n58 --> n2
```

## 이 그림의 대화

[nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md), [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md), [nh_gert](../04_Dialogue_Database/nh_gert.md), [nh_harun](../04_Dialogue_Database/nh_harun.md), [nh_monk](../04_Dialogue_Database/nh_monk.md), [nh_yol](../04_Dialogue_Database/nh_yol.md), [nh_edwin](../04_Dialogue_Database/nh_edwin.md), [nh_hesta](../04_Dialogue_Database/nh_hesta.md), [nh_yuni](../04_Dialogue_Database/nh_yuni.md)
