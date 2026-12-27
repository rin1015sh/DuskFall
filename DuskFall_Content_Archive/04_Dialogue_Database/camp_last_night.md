# camp_last_night — 마지막 야영

| 항목 | 내용 |
|---|---|
| 화자 | 마지막 야영 / The Last Camp |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 42 · 선택지 73(조건 16, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 73/73 실행, 줄거리 시뮬레이션이 노드 18/42 방문 |
| 원본 | `data/dialogues/camp_last_night.json` |
| 기획 메모(원본 note_ko) | [3-05] 해시계탑 오르기 전 마지막 긴 휴식(성문 밖 야영). 동료 사이 B13 + 각 동료 3단계 대화로 가는 안내. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 우선순위 70 | `dream4_seen` 그리고 (`act3_alone` 또는 `act3_with_ashcloak` 또는 `act3_with_house`) 그리고 꺼짐(`last_night_seen`) | `data/dialogues/camp_last_night.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_last_night.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>칼레단 성벽 아래에 모닥불을 피웠습니다.…"]
  n1["torvan<br/>토르방: 「고맙다는 말은 내려가서 한다.…"]
  n2["tis<br/>티스: 「내일 날씨는 저녁. 마지막으로.…"]
  n3["isern<br/>이세른: 「내일 내가 틀리면 고쳐 줘요.…"]
  n4["bruna<br/>브루나: 「종은 닦아 놨고요, 삽은 안 …"]
  n5["leonic<br/>레오닉: 「함께여서 다행입니다.」 늘 그…"]
  n6["iren<br/>이렌: 「별 얘기는 내일 밤에 해요. 그…"]
  n7["sayra<br/>사이라: 「쏠 일 없게 해 줘. 부탁이야…"]
  n8["orso<br/>오르소: 「끝나면 술 한잔! 내가 산다.…"]
  n9(["sleep<br/>당신은 불을 끄고 자리에 눕습니다. 불이…<br/>⚑last_night_seen"])
  class n9 fin
  n10["torvan_1<br/>토르방: 「…둘이면 안 닫힐 수도 있다.…<br/>⚑night_torvan<br/>⚑vow_torvan"]
  n11["torvan_2<br/>토르방이 주머니에서 깎다 만 나무 말을 …<br/>⚑night_torvan"]
  n12["torvan_3<br/>토르방: 「무섭다. 무서운 놈이 보초를 …<br/>⚑night_torvan"]
  n13["tis_1<br/>손가락 사이를 돌던 동전이 딱 멈춥니다.…<br/>⚑night_tis<br/>⚑vow_tis"]
  n14["tis_2<br/>티스: 「…내 거. 웃기지. 남의 목소리…<br/>⚑night_tis"]
  n15["tis_3<br/>티스: 「하나나? 통 크네. 좋아. '나…<br/>⚑night_tis"]
  n16["isern_1<br/>이세른: 「깨워 놓고 코를 골았다고 놀릴…<br/>⚑night_isern<br/>⚑vow_isern"]
  n17["isern_2<br/>이세른이 쥐고 있던 분필을 내려놓습니다.…<br/>⚑night_isern"]
  n18["isern_3<br/>이세른: 「'마렌에게.' 거기까지 썼어요…<br/>⚑night_isern"]
  n19["bruna_1<br/>브루나가 큰 소리로 웃다가 얼른 제 입을…<br/>⚑night_bruna<br/>⚑vow_bruna"]
  n20["bruna_2<br/>브루나가 손가락을 하나씩 펴 가며 셉니다…<br/>⚑night_bruna"]
  n21["bruna_3<br/>브루나: 「했죠. 대답은 없고요. …근데…<br/>⚑night_bruna"]
  n22["leonic_1<br/>레오닉: 「…아니요.」 레오닉은 늘 하던…<br/>⚑night_leonic<br/>⚑vow_leonic"]
  n23["leonic_2<br/>레오닉이 모자챙을 쥔 채 잠시 망설이다가…<br/>⚑night_leonic"]
  n24["leonic_3<br/>레오닉이 멀쩡한 모자를 두 번이나 고쳐 …<br/>⚑night_leonic"]
  n25["iren_1<br/>이렌: 「…그럼 한 번은 돌아올게요. 잡…<br/>⚑night_iren<br/>⚑vow_iren"]
  n26["iren_2<br/>그러고 보니 이렌의 가슴이 움직이지 않습…<br/>⚑night_iren"]
  n27["iren_3<br/>이렌이 그 맛이 떠오르는지 웃습니다. 이…<br/>⚑night_iren"]
  n28["sayra_1<br/>사이라가 왼손 장갑을 벗습니다. 손등의 …<br/>⚑night_sayra<br/>⚑vow_sayra"]
  n29["sayra_2<br/>사이라: 「…자라고? 열다섯 해 만에 듣…<br/>⚑night_sayra"]
  n30["sayra_3<br/>사이라: 「맞은 적이 없어. 열네 살 때…<br/>⚑night_sayra"]
  n31["orso_1<br/>오르소가 손바닥을 내밉니다. 오르소: 「…<br/>⚑night_orso<br/>⚑vow_orso"]
  n32["orso_2<br/>오르소: 「있지! 한 줄이 반음 낮은 걸…<br/>⚑night_orso"]
  n33["orso_3<br/>오르소가 그 줄을 튕겨 들려줍니다. 당신…<br/>⚑night_orso"]
  n34["torvan_love<br/>토르방: 「내일 말할까 했는데, 내일은 …<br/>⚑night_torvan<br/>⚑vow_torvan"]
  n35["tis_love<br/>티스가 동전 하나를 도로 가져가 입을 맞…<br/>⚑night_tis<br/>⚑vow_tis"]
  n36["isern_love<br/>이세른이 접은 종이를 건넵니다. 지금 읽…<br/>⚑night_isern<br/>⚑vow_isern"]
  n37["bruna_love<br/>브루나: 「달걀이요. 네 개. 아니, 큰…<br/>⚑night_bruna<br/>⚑vow_bruna"]
  n38["leonic_love<br/>레오닉이 놀라 고개를 듭니다. 매일 묻던…<br/>⚑night_leonic<br/>⚑vow_leonic"]
  n39["iren_love<br/>이렌이 제 손목의 반쪽을 당신 것에 갖다…<br/>⚑night_iren<br/>⚑vow_iren"]
  n40["sayra_love<br/>사이라가 오른쪽 장갑 낀 손으로 그 손을…<br/>⚑night_sayra<br/>⚑vow_sayra"]
  n41["orso_love<br/>오르소: 「거의. 끝 소절만 비워 놨어.…<br/>⚑night_orso<br/>⚑vow_orso"]
  n0 -->|"🔒1. (토르방 곁에 앉는다)"| n1
  n0 -->|"🔒2. (티스 곁에 앉는다)"| n2
  n0 -->|"🔒3. (이세른 곁에 앉는다)"| n3
  n0 -->|"🔒4. (브루나 곁에 앉는다)"| n4
  n0 -->|"🔒5. (레오닉 곁에 앉는다)"| n5
  n0 -->|"🔒6. (이렌 곁에 앉는다)"| n6
  n0 -->|"🔒7. (사이라 곁에 앉는다)"| n7
  n0 -->|"🔒8. (오르소 곁에 앉는다)"| n8
  n0 -->|"9. (불을 끄고 눕는다)"| n9
  n1 -->|"1. 내일 문이 닫히면, 이번엔 같이 …"| n10
  n1 -->|"2. 나무 말은 다 깎았어요?"| n11
  n1 -->|"3. 무서워요?"| n12
  n1 -->|"🔒4. (말없이 그의 손을 잡는다)"| n34
  n2 -->|"1. 그 왕, 우리 둘이 속이자."| n13
  n2 -->|"2. 지금 누구 목소리가 제일 듣고 싶…"| n14
  n2 -->|"3. 내일은 거짓말 하지 마. 하나만 …"| n15
  n2 -->|"🔒4. (동전 두 개를 꺼내 보인다)"| n35
  n3 -->|"1. 쓰러지면 내가 깨울게요."| n16
  n3 -->|"2. 계산은 끝났어요?"| n17
  n3 -->|"3. 편지는 썼어요?"| n18
  n3 -->|"🔒4. 오늘 편지는 썼어요?"| n36
  n4 -->|"1. 내일은 우리 장례 치르지 말아요."| n19
  n4 -->|"2. 술은 뭐가 제일 좋아요?"| n20
  n4 -->|"3. 기도는 했어요?"| n21
  n4 -->|"🔒4. 내일모레 아침은 뭐예요?"| n37
  n5 -->|"1. 내일은 내가 옆에 설게요."| n22
  n5 -->|"2. 오늘은 모자 벗고 얘기해요."| n23
  n5 -->|"3. 칭찬 하나 할게요. 여기까지 잘 …"| n24
  n5 -->|"🔒4. 오늘도 함께 있겠습니다."| n38
  n6 -->|"1. 끝이 와도 내가 손을 잡고 있을게…"| n25
  n6 -->|"2. 숨은 쉬고 있어요?"| n26
  n6 -->|"3. 경계 밖에서 먹은 것 중에 뭐가 …"| n27
  n6 -->|"🔒4. (손목의 흰 천을 보여 준다)"| n39
  n7 -->|"1. 활 말고, 손을 빌려줘."| n28
  n7 -->|"2. 보초는 내가 설게."| n29
  n7 -->|"3. 장갑은 왜 자꾸 고쳐 껴?"| n30
  n7 -->|"🔒4. (왼쪽 장갑을 끼고 손을 내민다)"| n40
  n8 -->|"1. 거래하자. 내가 치면 너도 치는 …"| n31
  n8 -->|"2. 내일 부를 노래는 있어?"| n32
  n8 -->|"3. 그 줄, 왜 안 고쳐?"| n33
  n8 -->|"🔒4. 그 노래, 다 썼어요?"| n41
  n10 -->|"1. …"| n0
  n11 -->|"1. …"| n0
  n12 -->|"1. …"| n0
  n13 -->|"1. …"| n0
  n14 -->|"1. …"| n0
  n15 -->|"1. …"| n0
  n16 -->|"1. …"| n0
  n17 -->|"1. …"| n0
  n18 -->|"1. …"| n0
  n19 -->|"1. …"| n0
  n20 -->|"1. …"| n0
  n21 -->|"1. …"| n0
  n22 -->|"1. …"| n0
  n23 -->|"1. …"| n0
  n24 -->|"1. …"| n0
  n25 -->|"1. …"| n0
  n26 -->|"1. …"| n0
  n27 -->|"1. …"| n0
  n28 -->|"1. …"| n0
  n29 -->|"1. …"| n0
  n30 -->|"1. …"| n0
  n31 -->|"1. …"| n0
  n32 -->|"1. …"| n0
  n33 -->|"1. …"| n0
  n34 -->|"1. …"| n0
  n35 -->|"1. …"| n0
  n36 -->|"1. …"| n0
  n37 -->|"1. …"| n0
  n38 -->|"1. …"| n0
  n39 -->|"1. …"| n0
  n40 -->|"1. …"| n0
  n41 -->|"1. …"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_last_night.json:10` · 화자 마지막 야영

> 칼레단 성벽 아래에 모닥불을 피웠습니다. 올려다보면 해시계탑의 바늘이 해를 찌를 듯 서 있습니다. 그때 [gold]종이 웁니다.[/gold] 벌써 여섯 번째입니다. 그 울림이 다 가라앉고 나서야, 다들 하나씩 입을 엽니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방 곁에 앉는다) | [동행: torvan] 그리고 꺼짐(`night_torvan`) | → [torvan](#node-torvan) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `10` |
| 2 | (티스 곁에 앉는다) | [동행: tis] 그리고 꺼짐(`night_tis`) | → [tis](#node-tis) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `10` |
| 3 | (이세른 곁에 앉는다) | [동행: isern] 그리고 꺼짐(`night_isern`) | → [isern](#node-isern) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | (브루나 곁에 앉는다) | [동행: bruna] 그리고 꺼짐(`night_bruna`) | → [bruna](#node-bruna) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, x_rite) · 엔진 실행 | `10` |
| 5 | (레오닉 곁에 앉는다) | [동행: leonic] 그리고 꺼짐(`night_leonic`) | → [leonic](#node-leonic) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `10` |
| 6 | (이렌 곁에 앉는다) | [동행: iren] 그리고 꺼짐(`night_iren`) | → [iren](#node-iren) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |
| 7 | (사이라 곁에 앉는다) | [동행: sayra] 그리고 꺼짐(`night_sayra`) | → [sayra](#node-sayra) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `10` |
| 8 | (오르소 곁에 앉는다) | [동행: orso] 그리고 꺼짐(`night_orso`) | → [orso](#node-orso) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 9 | (불을 끄고 눕는다) | — | → [sleep](#node-sleep) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node torvan

`data/dialogues/camp_last_night.json:11` · 화자 마지막 야영

> 토르방: 「고맙다는 말은 내려가서 한다.」

조건부 대사 — [동료가 가장 많이 본 표식: torvan_mercy]일 때 위 글 대신:

> 토르방: 「칼 뽑기 전에 한 번씩 멈추더군. 답답했다. …난 그때 [b]안 멈췄다.[/b] 명령이라서.」

조건부 대사 — [동료가 가장 많이 본 표식: torvan_sacrifice]일 때 위 글 대신:

> 토르방: 「너는 늘 문 쪽에 선다. 닫히는 쪽에. …그 자리, [b]내가 안다.[/b]」

조건부 대사 — [동료가 가장 많이 본 표식: torvan_cruelty]일 때 위 글 대신:

> 토르방: 「15년 전 내 상관이 너 같았다. 틀린 말을 안 했다. …그래서 [b]따랐다.[/b]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내일 문이 닫히면, 이번엔 같이 잡아요. | — | → [torvan_1](#node-torvan_1) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `11` |
| 2 | 나무 말은 다 깎았어요? | — | → [torvan_2](#node-torvan_2) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 무서워요? | — | → [torvan_3](#node-torvan_3) | 구현 완료 — 엔진 실행 | `11` |
| 4 | (말없이 그의 손을 잡는다) | [love: torvan] | → [torvan_love](#node-torvan_love) | 구현 완료 — 엔진 실행 | `11` |

### node tis

`data/dialogues/camp_last_night.json:12` · 화자 마지막 야영

> 티스: 「[grin]내일 날씨는 저녁. 마지막으로. 아, 이 예보는 공짜야.[/grin]」

조건부 대사 — [동료가 가장 많이 본 표식: tis_deceit]일 때 위 글 대신:

> 티스가 손가락 사이로 동전을 굴리며 당신을 봅니다. 티스: 「[grin]당신 거짓말 늘었더라. 눈도 안 깜박이고. …누가 가르쳤나 몰라.[/grin]」

조건부 대사 — [동료가 가장 많이 본 표식: tis_freedom]일 때 위 글 대신:

> 티스: 「[smile]가둬 놓은 건 다 열고 다녔지, 우리. 새장도, 사람도. 나도 그중 하나인 거 알지?[/smile]」

조건부 대사 — [동료가 가장 많이 본 표식: tis_order]일 때 위 글 대신:

> 티스: 「당신, 규칙대로 하는 거 좋아하잖아. 난 규칙대로 하면 진작 감옥이야. …근데 [slow]왜 안 넘겼어?[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 왕, 우리 둘이 속이자. | — | → [tis_1](#node-tis_1) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `12` |
| 2 | 지금 누구 목소리가 제일 듣고 싶어? | — | → [tis_2](#node-tis_2) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 내일은 거짓말 하지 마. 하나만 빼고. | — | → [tis_3](#node-tis_3) | 구현 완료 — 엔진 실행 | `12` |
| 4 | (동전 두 개를 꺼내 보인다) | [love: tis] | → [tis_love](#node-tis_love) | 구현 완료 — 엔진 실행 | `12` |

### node isern

`data/dialogues/camp_last_night.json:13` · 화자 마지막 야영

> 이세른: 「내일 내가 틀리면 고쳐 줘요. 정확히는, 내일도요.」

조건부 대사 — `isern_memory_restored` 그리고 [동료가 가장 많이 본 표식: isern_honesty]일 때 위 글 대신:

> 이세른: 「당신은 틀리면 틀렸다고 하더라. 난 그걸 146년 만에 배웠어. 그것도 편지 한 통에 두들겨 맞고.」

조건부 대사 — `isern_memory_restored` 그리고 [동료가 가장 많이 본 표식: isern_order]일 때 위 글 대신:

> 이세른: 「당신은 순서가 맞아. 묻고, 그다음에 정하잖아. 난 정하고 나서 물었어. [whisper]마렌한테도.[/whisper]」

조건부 대사 — `isern_memory_restored` 그리고 [동료가 가장 많이 본 표식: isern_deceit]일 때 위 글 대신:

> 이세른: 「당신 거짓말, 세어 봤어. 숫자는 말 안 할게. 나는 나한테까지 숨긴 사람이니까.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른: 「[sad]내일 내가 틀리면 고쳐 줘. 15년 전에도 고쳐 주는 사람이 하나 있었는데, [slow]내가 안 들었어.[/slow][/sad]」

조건부 대사 — [동료가 가장 많이 본 표식: isern_honesty]일 때 위 글 대신:

> 이세른: 「당신은 틀리면 틀렸다고 말하더군요. 146년을 살고도 내가 익히지 못한 재능이니, 드물다고 해도 과장은 아닐 거예요.」

조건부 대사 — [동료가 가장 많이 본 표식: isern_order]일 때 위 글 대신:

> 이세른: 「[smile]당신은 순서가 맞아요. 먼저 묻고, 그다음에 정하잖아요. 마렌이 봤으면 좋아했을 거예요. 늘 내 순서를 고쳐 놓던 사람이니까요.[/smile]」

조건부 대사 — [동료가 가장 많이 본 표식: isern_deceit]일 때 위 글 대신:

> 이세른: 「당신이 한 거짓말을 세어 봤어요. 버릇이라서요. 몇 번인지 정확히 댈 수 있지만 대지 않을게요. 감춘 것이 있기로는 나도 마찬가지니까요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 쓰러지면 내가 깨울게요. | — | → [isern_1](#node-isern_1) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 계산은 끝났어요? | — | → [isern_2](#node-isern_2) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 편지는 썼어요? | — | → [isern_3](#node-isern_3) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 오늘 편지는 썼어요? | [love: isern] | → [isern_love](#node-isern_love) | 구현 완료 — 엔진 실행 | `13` |

### node bruna

`data/dialogues/camp_last_night.json:14` · 화자 마지막 야영

> 브루나: 「종은 닦아 놨고요, 삽은 안 챙겼어요. 내일은 쓸 일 없게 하려고요.」

조건부 대사 — [동료가 가장 많이 본 표식: bruna_mercy]일 때 위 글 대신:

> 브루나: 「[smile]당신 덕에 장례를 몇 번 덜 했어요. 신발이 덜 닳았더라니까요. 일이 줄어서 기분 좋은 건 또 처음이네.[/smile]」

조건부 대사 — [동료가 가장 많이 본 표식: bruna_sacrifice]일 때 위 글 대신:

> 브루나: 「[stern]요즘 자꾸 맨 앞에 서죠. 저기요, 저 그런 사람 많이 묻어 봤거든요? 그러지 마요. …아니, 해요. 대신 [slow]나 보이는 데서요.[/slow][/stern]」

조건부 대사 — [동료가 가장 많이 본 표식: bruna_cruelty]일 때 위 글 대신:

> 브루나: 「당신이 보낸 사람들 이름, 제가 적어 뒀어요. 원망하는 거 아니에요. 술 마시면 잊어버리니까, [whisper]누구 하나는 적어 둬야죠.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내일은 우리 장례 치르지 말아요. | — | → [bruna_1](#node-bruna_1) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, x_rite) · 엔진 실행 | `14` |
| 2 | 술은 뭐가 제일 좋아요? | — | → [bruna_2](#node-bruna_2) | 구현 완료 — 엔진 실행 | `14` |
| 3 | 기도는 했어요? | — | → [bruna_3](#node-bruna_3) | 구현 완료 — 엔진 실행 | `14` |
| 4 | 내일모레 아침은 뭐예요? | [love: bruna] | → [bruna_love](#node-bruna_love) | 구현 완료 — 엔진 실행 | `14` |

### node leonic

`data/dialogues/camp_last_night.json:15` · 화자 마지막 야영

> 레오닉: 「[smile]함께여서 다행입니다.[/smile]」 늘 그 앞에 붙던 '예의상'이라는 말이 오늘은 없습니다.

조건부 대사 — [동료가 가장 많이 본 표식: leonic_order]일 때 위 글 대신:

> 레오닉: 「[smile]약속을 지키는 분이더군요. 저희 집에서는 그런 분을 두고 순진하다고 했습니다만… 저는 순진한 분이 좋습니다.[/smile]」

조건부 대사 — [동료가 가장 많이 본 표식: leonic_honesty]일 때 위 글 대신:

> 레오닉: 「듣기 싫은 말씀을 제 앞에서 해 주신 분은 당신이 처음입니다. 다들 제 아버지를 보아 참으셨거든요.」

조건부 대사 — [동료가 가장 많이 본 표식: leonic_greed]일 때 위 글 대신:

> 레오닉: 「[sad]값을 잘 매기시더군요. 제 아버지도 그러셨습니다. …죄송합니다. [whisper]드려서는 안 될 말씀이었습니다.[/whisper][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내일은 내가 옆에 설게요. | — | → [leonic_1](#node-leonic_1) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `15` |
| 2 | 오늘은 모자 벗고 얘기해요. | — | → [leonic_2](#node-leonic_2) | 구현 완료 — 엔진 실행 | `15` |
| 3 | 칭찬 하나 할게요. 여기까지 잘 왔어요. | — | → [leonic_3](#node-leonic_3) | 구현 완료 — 엔진 실행 | `15` |
| 4 | 오늘도 함께 있겠습니다. | [love: leonic] | → [leonic_love](#node-leonic_love) | 구현 완료 — 엔진 실행 | `15` |

### node iren

`data/dialogues/camp_last_night.json:16` · 화자 마지막 야영

> 이렌: 「[smile]별 얘기는 내일 밤에 해요. [whisper]그때는 보일 테니까요.[/whisper][/smile]」

조건부 대사 — [동료가 가장 많이 본 표식: iren_mercy]일 때 위 글 대신:

> 이렌: 「당신은 끝까지 손을 놓지 않더군요. 저는 안 놓는 법만 배웠어요. 보내는 법은 [slow]당신한테 배웠고.[/slow]」

조건부 대사 — [동료가 가장 많이 본 표식: iren_order]일 때 위 글 대신:

> 이렌: 「정해진 대로 하는 게 편하죠. 저도 그랬어요. 원장님이 정하시면 저는 손만 잡으면 됐으니까.」

조건부 대사 — [동료가 가장 많이 본 표식: iren_cruelty]일 때 위 글 대신:

> 이렌: 「[sad]당신 곁에서 죽은 사람들은 손이 차가웠어요. 제가 잡아 봤거든요. …[whisper]그것도 저녁이긴 하네요.[/whisper][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 끝이 와도 내가 손을 잡고 있을게요. | — | → [iren_1](#node-iren_1) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `16` |
| 2 | 숨은 쉬고 있어요? | — | → [iren_2](#node-iren_2) | 구현 완료 — 엔진 실행 | `16` |
| 3 | 경계 밖에서 먹은 것 중에 뭐가 제일 맛있었어요? | — | → [iren_3](#node-iren_3) | 구현 완료 — 엔진 실행 | `16` |
| 4 | (손목의 흰 천을 보여 준다) | [love: iren] | → [iren_love](#node-iren_love) | 구현 완료 — 엔진 실행 | `16` |

### node sayra

`data/dialogues/camp_last_night.json:17` · 화자 마지막 야영

> 사이라: 「[sad]쏠 일 없게 해 줘. 부탁이야.[/sad]」

조건부 대사 — [동료가 가장 많이 본 표식: sayra_freedom]일 때 위 글 대신:

> 사이라: 「너랑 다니면서 명령 안 들은 지… 꽤 됐어. 이상하지. 밤에 잠이 와.」

조건부 대사 — [동료가 가장 많이 본 표식: sayra_honesty]일 때 위 글 대신:

> 사이라: 「넌 숨긴 걸 말하라고 안 했어. 네 걸 먼저 말했지. …그게 더 치사해. 말하게 되잖아.」

조건부 대사 — [동료가 가장 많이 본 표식: sayra_order]일 때 위 글 대신:

> 사이라: 「네가 말하면 다들 움직이더라. 단장님도 그랬어. …그래서 가끔 무서워. 너 말고, [tremble]내가.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 활 말고, 손을 빌려줘. | — | → [sayra_1](#node-sayra_1) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `17` |
| 2 | 보초는 내가 설게. | — | → [sayra_2](#node-sayra_2) | 구현 완료 — 엔진 실행 | `17` |
| 3 | 장갑은 왜 자꾸 고쳐 껴? | — | → [sayra_3](#node-sayra_3) | 구현 완료 — 엔진 실행 | `17` |
| 4 | (왼쪽 장갑을 끼고 손을 내민다) | [love: sayra] | → [sayra_love](#node-sayra_love) | 구현 완료 — 엔진 실행 | `17` |

### node orso

`data/dialogues/camp_last_night.json:18` · 화자 마지막 야영

> 오르소: 「[grin]끝나면 술 한잔! 내가 산다. 외상도 아니고, 거래도 아니고, 그냥 산다고.[/grin]」

조건부 대사 — [동료가 가장 많이 본 표식: orso_freedom]일 때 위 글 대신:

> 오르소: 「[grin]너 때문에 손님들이 다 깨어나면 난 뭘 파냐? [shout]폐업이야, 폐업![/shout] …축하해. 나 이런 축하 잘 안 해.[/grin]」

조건부 대사 — [동료가 가장 많이 본 표식: orso_mercy]일 때 위 글 대신:

> 오르소: 「[smile]넌 사람 값은 안 깎더라. 나 같은 놈이 제일 곤란해하는 손님이야.[/smile]」

조건부 대사 — [동료가 가장 많이 본 표식: orso_cruelty]일 때 위 글 대신:

> 오르소: 「농담 하나 할까? …아니다. 네 앞에서는 요즘 농담이 빨라져. 그게 무슨 뜻인지는 [whisper]나만 알고 있을게.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 거래하자. 내가 치면 너도 치는 걸로. | — | → [orso_1](#node-orso_1) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `18` |
| 2 | 내일 부를 노래는 있어? | — | → [orso_2](#node-orso_2) | 구현 완료 — 엔진 실행 | `18` |
| 3 | 그 줄, 왜 안 고쳐? | — | → [orso_3](#node-orso_3) | 구현 완료 — 엔진 실행 | `18` |
| 4 | 그 노래, 다 썼어요? | [love: orso] | → [orso_love](#node-orso_love) | 구현 완료 — 엔진 실행 | `18` |

### node sleep

`data/dialogues/camp_last_night.json:19` · 화자 마지막 야영 · **대화 끝**

> 당신은 불을 끄고 자리에 눕습니다. 불이 꺼져도 어두워지지는 않습니다. 해는 여전히 거기 있습니다.

도착 효과: 깃발 켬: [`last_night_seen`](../10_World_State_and_Flags/flags_klmn.md#last_night_seen)

### node torvan_1

`data/dialogues/camp_last_night.json:20` · 화자 마지막 야영

> 토르방: 「…둘이면 안 닫힐 수도 있다.」 토르방이 갑옷 끈을 확인합니다. 한 번 하고, 또 한 번 합니다. 토르방: 「[stern]됐다. 네 앞엔 [b]내가 선다.[/b] 명령 아니다.[/stern]」

도착 효과: 깃발 켬: [`night_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_torvan) / 깃발 켬: [`vow_torvan`](../10_World_State_and_Flags/flags_stuv.md#vow_torvan)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `20` |

### node torvan_2

`data/dialogues/camp_last_night.json:21` · 화자 마지막 야영

> 토르방이 주머니에서 깎다 만 나무 말을 꺼내 보여 줍니다. 토르방: 「다리 하나 남았다. 남겨 뒀다. 할 일이 있어야 돌아온다.」

도착 효과: 깃발 켬: [`night_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_torvan)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `21` |

### node torvan_3

`data/dialogues/camp_last_night.json:22` · 화자 마지막 야영

> 토르방: 「[b]무섭다.[/b] 무서운 놈이 보초를 잘 선다. 안 무서운 놈은 잔다.」

도착 효과: 깃발 켬: [`night_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_torvan)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `22` |

### node tis_1

`data/dialogues/camp_last_night.json:23` · 화자 마지막 야영

> 손가락 사이를 돌던 동전이 딱 멈춥니다. 티스: 「[surprise]해까지 속인 사람을? …그거 내 평생 제일 큰 판인데. 신호는 당신이 줘. 당신이 앞에서 치면, 내가 뒤에서.[/surprise]」

도착 효과: 깃발 켬: [`night_tis`](../10_World_State_and_Flags/flags_klmn.md#night_tis) / 깃발 켬: [`vow_tis`](../10_World_State_and_Flags/flags_stuv.md#vow_tis)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `23` |

### node tis_2

`data/dialogues/camp_last_night.json:24` · 화자 마지막 야영

> 티스: 「[sad]…[slow]내 거.[/slow] 웃기지. 남의 목소리는 백 개쯤 있는데.[/sad]」

도착 효과: 깃발 켬: [`night_tis`](../10_World_State_and_Flags/flags_klmn.md#night_tis)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `24` |

### node tis_3

`data/dialogues/camp_last_night.json:25` · 화자 마지막 야영

> 티스: 「[grin]하나나? 통 크네. 좋아. '나 안 무서워.'[/grin]」 그 말과 함께 손가락 사이를 돌던 동전이 멎습니다. 티스: 「[sad]…[whisper]방금 그게 그 하나였어.[/whisper][/sad]」

도착 효과: 깃발 켬: [`night_tis`](../10_World_State_and_Flags/flags_klmn.md#night_tis)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `25` |

### node isern_1

`data/dialogues/camp_last_night.json:26` · 화자 마지막 야영

> 이세른: 「깨워 놓고 코를 골았다고 놀릴 거잖아요.」 이세른이 하마터면 웃을 뻔합니다. 이세른: 「…알겠어요. 쓰러져도 한 번은 일어날게요. 깨우는 사람이 있는데 계속 누워 있는 건 앞뒤가 맞지 않으니까요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른: 「깨워 놓고 코 골았다고 놀릴 거면서.」 이세른이 하마터면 웃을 뻔합니다. 이세른: 「…알았어. 쓰러져도 한 번은 일어날게. 약속은 계산 안 하고 하는 거라며.」

도착 효과: 깃발 켬: [`night_isern`](../10_World_State_and_Flags/flags_klmn.md#night_isern) / 깃발 켬: [`vow_isern`](../10_World_State_and_Flags/flags_stuv.md#vow_isern)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `26` |

### node isern_2

`data/dialogues/camp_last_night.json:27` · 화자 마지막 야영

> 이세른이 쥐고 있던 분필을 내려놓습니다. 이세른: 「세 번 했고, 세 번 다 같은 답이 나왔어요. 답이 마음에 들지 않을 때는 대개 계산이 맞은 거예요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 쥐고 있던 분필을 내려놓습니다. 이세른: 「[tired]세 번. 세 번 다 같아. 15년 전에도 세 번 했어. 그때도 다 맞았고. [slow]맞는 게 문제였지.[/slow][/tired]」

도착 효과: 깃발 켬: [`night_isern`](../10_World_State_and_Flags/flags_klmn.md#night_isern)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `27` |

### node isern_3

`data/dialogues/camp_last_night.json:28` · 화자 마지막 야영

> 이세른: 「'마렌에게.' 거기까지 썼어요.」 그러고는 펜촉을 다시 잉크에 담급니다. 이세른: 「[smile]오늘은 그다음 줄도 쓸 수 있을 것 같아요.[/smile]」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 아무것도 쓰지 않은 편지지를 접어 주머니에 넣습니다. 이세른: 「안 써. 내일 직접 말하면 되니까. …[whisper]첫 줄은 연습해 뒀어.[/whisper]」

도착 효과: 깃발 켬: [`night_isern`](../10_World_State_and_Flags/flags_klmn.md#night_isern)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `28` |

### node bruna_1

`data/dialogues/camp_last_night.json:29` · 화자 마지막 야영

> 브루나가 큰 소리로 웃다가 얼른 제 입을 막습니다. 브루나: 「[grin]아, 시— 아니, 죄송해요. 네, 내일은 휴무예요. 쓰러진 사람한테는 이럴 거예요. '[b]누구 맘대로 누워? 일어나.[/b]' 저한테도요.[/grin]」

도착 효과: 깃발 켬: [`night_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_bruna) / 깃발 켬: [`vow_bruna`](../10_World_State_and_Flags/flags_stuv.md#vow_bruna)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, x_rite) · 엔진 실행 | `29` |

### node bruna_2

`data/dialogues/camp_last_night.json:30` · 화자 마지막 야영

> 브루나가 손가락을 하나씩 펴 가며 셉니다. 브루나: 「[smile]맥주, 능금주, 꿀술, 그리고 이름 모르는 거. 네 번째가 제일 좋아요. 누가 따라 줬는지만 기억나는 거.[/smile]」

도착 효과: 깃발 켬: [`night_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_bruna)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `30` |

### node bruna_3

`data/dialogues/camp_last_night.json:31` · 화자 마지막 야영

> 브루나: 「[smile]했죠. 대답은 없고요. …근데 없으니까 좋더라고요. [whisper]조용한 게 어떤 건지, 이제 아니까.[/whisper][/smile]」

도착 효과: 깃발 켬: [`night_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_bruna)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `31` |

### node leonic_1

`data/dialogues/camp_last_night.json:32` · 화자 마지막 야영

> 레오닉: 「…아니요.」 레오닉은 늘 하던 대로 모자를 고쳐 쓰지 않습니다. 레오닉: 「[stern][drop]앞에는 제가 서겠습니다.[/drop] 누가 저를 막아 주신 적은 많은데, 제가 막아 본 적은 한 번도 없어서요.[/stern]」

도착 효과: 깃발 켬: [`night_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_leonic) / 깃발 켬: [`vow_leonic`](../10_World_State_and_Flags/flags_stuv.md#vow_leonic)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `32` |

### node leonic_2

`data/dialogues/camp_last_night.json:33` · 화자 마지막 야영

> 레오닉이 모자챙을 쥔 채 잠시 망설이다가, 벗습니다. 레오닉: 「…바람이 부는군요. 여기까지는 들어온 적이 없어서, [slow]부는 줄도 몰랐어요.[/slow]」

조건부 대사 — `leonic_pact_broken`일 때 위 글 대신:

> 레오닉이 기다렸다는 듯이 모자를 벗습니다. 레오닉: 「계약을 깨던 날에도 벗었지요. 그때는 무서워서 바람이 부는 줄도 몰랐습니다.」 앞머리가 바람에 흔들립니다. 레오닉: 「[smile]…부는군요. [slow]계속 불고 있었겠지요.[/slow][/smile]」

조건부 대사 — (`leonic_pact_renegotiated` 또는 `leonic_paid_with_ally`)일 때 위 글 대신:

> 레오닉이 모자챙을 쥐고 망설이다가, 벗습니다. 그러고는 등불 쪽부터 살핍니다. 아무 일도 일어나지 않습니다. 레오닉: 「[surprise]…계약서에 모자 이야기는 없었습니다. 제가 멋대로 겁을 먹고 있었군요. 바람이 붑니다. 여기까지는 들어온 적이 없었는데요.[/surprise]」

도착 효과: 깃발 켬: [`night_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_leonic)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `33` |

### node leonic_3

`data/dialogues/camp_last_night.json:34` · 화자 마지막 야영

> 레오닉이 멀쩡한 모자를 두 번이나 고쳐 씁니다. 칭찬을 들으면 어쩔 줄을 모르는 모양입니다. 레오닉: 「[surprise]아. 그. 예. …날씨가 참. 저녁이군요.[/surprise]」

도착 효과: 깃발 켬: [`night_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_leonic)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `34` |

### node iren_1

`data/dialogues/camp_last_night.json:35` · 화자 마지막 야영

> 이렌: 「[smile]…그럼 [slow]한 번은 돌아올게요.[/slow] 잡은 손이 있으면 길을 안 잃는다고, 제가 남들한테 백 번쯤 말했거든요. 맞는지 한번 보죠.[/smile]」

도착 효과: 깃발 켬: [`night_iren`](../10_World_State_and_Flags/flags_klmn.md#night_iren) / 깃발 켬: [`vow_iren`](../10_World_State_and_Flags/flags_stuv.md#vow_iren)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `35` |

### node iren_2

`data/dialogues/camp_last_night.json:36` · 화자 마지막 야영

> 그러고 보니 이렌의 가슴이 움직이지 않습니다. 당신이 묻고 나서야 멎었던 숨이 돌아옵니다. 이렌: 「잠깐 쉰 거예요. …세고 있었어요? [whisper]미안해요, 걱정하게 해서.[/whisper]」

도착 효과: 깃발 켬: [`night_iren`](../10_World_State_and_Flags/flags_klmn.md#night_iren)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `36` |

### node iren_3

`data/dialogues/camp_last_night.json:37` · 화자 마지막 야영

> 이렌이 그 맛이 떠오르는지 웃습니다. 이렌: 「[smile]양파요. 구운 거. 안에서는 아무것도 안 타거든요. 탄 데가 제일 맛있었어요.[/smile]」

도착 효과: 깃발 켬: [`night_iren`](../10_World_State_and_Flags/flags_klmn.md#night_iren)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `37` |

### node sayra_1

`data/dialogues/camp_last_night.json:38` · 화자 마지막 야영

> 사이라가 왼손 장갑을 벗습니다. 손등의 [gold]반쪽 해[/gold]가 불빛에 드러납니다. 사이라: 「[stern]한 번 놓은 손이야. 알지? [drop]이번엔 안 놔.[/drop] 네가 맞을 거, 나도 맞아.[/stern]」

도착 효과: 깃발 켬: [`night_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_sayra) / 깃발 켬: [`vow_sayra`](../10_World_State_and_Flags/flags_stuv.md#vow_sayra)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `38` |

### node sayra_2

`data/dialogues/camp_last_night.json:39` · 화자 마지막 야영

> 사이라: 「[surprise]…자라고? 열다섯 해 만에 듣네, 그 말.[/surprise]」 사이라가 활을 내려놓습니다. 그래도 손 닿는 데입니다. 사이라: 「[tired]한 시간만.[/tired]」

도착 효과: 깃발 켬: [`night_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_sayra)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `39` |

### node sayra_3

`data/dialogues/camp_last_night.json:40` · 화자 마지막 야영

> 사이라: 「맞은 적이 없어. 열네 살 때 받은 거라…」 사이라가 말하면서 또 장갑을 고쳐 끼려다가 그만둡니다. 사이라: 「[sad]아니다. 장갑은 멀쩡해. [whisper]손이 문제지.[/whisper][/sad]」

도착 효과: 깃발 켬: [`night_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_sayra)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `40` |

### node orso_1

`data/dialogues/camp_last_night.json:41` · 화자 마지막 야영

> 오르소가 손바닥을 내밉니다. 오르소: 「[grin]선금은? …됐다. 외상으로 해 줄게. 평생 외상 준 적 없는데. 네 박자에 들어갈 테니까, 틀리지나 마.[/grin]」

도착 효과: 깃발 켬: [`night_orso`](../10_World_State_and_Flags/flags_klmn.md#night_orso) / 깃발 켬: [`vow_orso`](../10_World_State_and_Flags/flags_stuv.md#vow_orso)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `41` |

### node orso_2

`data/dialogues/camp_last_night.json:42` · 화자 마지막 야영

> 오르소: 「[grin][b]있지![/b] 한 줄이 반음 낮은 걸로. 왕이 조율해 달라고 하면 어떡하지? 왕한테도 출장비 받아도 되나?[/grin]」

도착 효과: 깃발 켬: [`night_orso`](../10_World_State_and_Flags/flags_klmn.md#night_orso)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `42` |

### node orso_3

`data/dialogues/camp_last_night.json:43` · 화자 마지막 야영

> 오르소가 그 줄을 튕겨 들려줍니다. 당신이 듣기에도 음이 조금 낮습니다. 오르소: 「[smile]고치면 누가 난 줄 알아. 엄마는 이 소리로 날 찾거든. [whisper]부엌에서도.[/whisper][/smile]」

도착 효과: 깃발 켬: [`night_orso`](../10_World_State_and_Flags/flags_klmn.md#night_orso)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `43` |

### node torvan_love

`data/dialogues/camp_last_night.json:44` · 화자 마지막 야영

> 토르방: 「내일 말할까 했는데, 내일은 바쁠 거다.」 그가 당신의 갑옷 끈을 확인합니다. 한 번, 두 번. 그리고 세 번째로 당신의 이마에 입을 맞춥니다. 「[whisper]…사랑한다. 됐다. 말했다.[/whisper]」

도착 효과: 깃발 켬: [`night_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_torvan) / 깃발 켬: [`vow_torvan`](../10_World_State_and_Flags/flags_stuv.md#vow_torvan) / {"type": "favor", "who": "torvan", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 5}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `44` |

### node tis_love

`data/dialogues/camp_last_night.json:45` · 화자 마지막 야영

> 티스가 동전 하나를 도로 가져가 입을 맞추고, 다시 당신의 손에 쥐여 줍니다. 티스: 「[whisper]내일 끝나면 받으러 갈게. 그러니까 너도 거기 있어야 돼. 이건 대사 아니야.[/whisper]」

도착 효과: 깃발 켬: [`night_tis`](../10_World_State_and_Flags/flags_klmn.md#night_tis) / 깃발 켬: [`vow_tis`](../10_World_State_and_Flags/flags_stuv.md#vow_tis) / {"type": "favor", "who": "tis", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 5}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `45` |

### node isern_love

`data/dialogues/camp_last_night.json:46` · 화자 마지막 야영

> 이세른이 접은 종이를 건넵니다. 지금 읽지 말라고 합니다. 겉에는 날짜가 적혀 있습니다. [gold]모레의 날짜[/gold]입니다. 이세른은 그 이상 설명하지 않고, 당신도 묻지 않습니다. 둘 다 모레에 있을 생각이니까요.

도착 효과: 깃발 켬: [`night_isern`](../10_World_State_and_Flags/flags_klmn.md#night_isern) / 깃발 켬: [`vow_isern`](../10_World_State_and_Flags/flags_stuv.md#vow_isern) / {"type": "favor", "who": "isern", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 5}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `46` |

### node bruna_love

`data/dialogues/camp_last_night.json:47` · 화자 마지막 야영

> 브루나: 「달걀이요. 네 개. [smile]아니, 큰일 하고 왔으니까 여섯 개.[/smile]」 그가 당신의 신발 끈을 묶어 줍니다. 풀리지 않는 매듭입니다. 「[tremble]돌아와서 풀어 달라고 해요. 나밖에 못 풀어, 이거.[/tremble]」

도착 효과: 깃발 켬: [`night_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_bruna) / 깃발 켬: [`vow_bruna`](../10_World_State_and_Flags/flags_stuv.md#vow_bruna) / {"type": "favor", "who": "bruna", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 5}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `47` |

### node leonic_love

`data/dialogues/camp_last_night.json:48` · 화자 마지막 야영

> 레오닉이 놀라 고개를 듭니다. 매일 묻던 것은 그녀였으니까요. 레오닉: 「[smile]…제가 여쭙기도 전에요.[/smile]」 모자 속의 종이배가 바스락거립니다. 그녀가 당신의 손등에 입을 맞춥니다. 「내일도 여쭙겠습니다. [stern]반드시.[/stern]」

도착 효과: 깃발 켬: [`night_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_leonic) / 깃발 켬: [`vow_leonic`](../10_World_State_and_Flags/flags_stuv.md#vow_leonic) / {"type": "favor", "who": "leonic", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 5}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `48` |

### node iren_love

`data/dialogues/camp_last_night.json:49` · 화자 마지막 야영

> 이렌이 제 손목의 반쪽을 당신 것에 갖다 댑니다. 찢긴 자리가 맞습니다. 이렌: 「내일 제가 이상한 말을 하면, 이걸 보여 주세요.」 숨이 한 번 멎고, 돌아옵니다. 「[whisper]그럼 돌아올게요. 어디에 있든.[/whisper]」

도착 효과: 깃발 켬: [`night_iren`](../10_World_State_and_Flags/flags_klmn.md#night_iren) / 깃발 켬: [`vow_iren`](../10_World_State_and_Flags/flags_stuv.md#vow_iren) / {"type": "favor", "who": "iren", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 5}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `49` |

### node sayra_love

`data/dialogues/camp_last_night.json:50` · 화자 마지막 야영

> 사이라가 오른쪽 장갑 낀 손으로 그 손을 잡습니다. 한 켤레가 됩니다. 사이라: 「…내일, 문이 닫히면.」 말하다 맙니다. 그러다 끝까지 말합니다. 「[drop]안 놔.[/drop] 둘 다 안 놓을 거야. 그럼 됐어.」

도착 효과: 깃발 켬: [`night_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_sayra) / 깃발 켬: [`vow_sayra`](../10_World_State_and_Flags/flags_stuv.md#vow_sayra) / {"type": "favor", "who": "sayra", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 5}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `50` |

### node orso_love

`data/dialogues/camp_last_night.json:51` · 화자 마지막 야영

> 오르소: 「거의. 끝 소절만 비워 놨어.」 그가 이번에는 천천히 말합니다. 겁을 먹지 않았거나, 겁먹은 채로도 괜찮은 것 같습니다. 「[smile]내일 끝나고 같이 채우자. 비워 둬야 [slow]돌아올 핑계[/slow]가 있지.[/smile]」

도착 효과: 깃발 켬: [`night_orso`](../10_World_State_and_Flags/flags_klmn.md#night_orso) / 깃발 켬: [`vow_orso`](../10_World_State_and_Flags/flags_stuv.md#vow_orso) / {"type": "favor", "who": "orso", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 5}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `51` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [sleep](#node-sleep) | greet「(불을 끄고 눕는다)」 | 깃발 켬: [`last_night_seen`](../10_World_State_and_Flags/flags_klmn.md#last_night_seen) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`last_night_seen`](../10_World_State_and_Flags/flags_klmn.md#last_night_seen) | 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [tis_last_night](../04_Dialogue_Database/tis_last_night.md) — 캠프 대화 조건<br>대화 [torvan_gate](../04_Dialogue_Database/torvan_gate.md) — 캠프 대화 조건<br>퀘스트 [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) — 퀘스트 단계 sixth<br>종 `bell_6` — 종이 울리는 조건 |
| [`night_torvan`](../10_World_State_and_Flags/flags_klmn.md#night_torvan) | 이 대화 안에서만 쓰임 |
| [`vow_torvan`](../10_World_State_and_Flags/flags_stuv.md#vow_torvan) | 약속 `torvan` — 약속이 전투에서 돌아옴 |
| [`night_tis`](../10_World_State_and_Flags/flags_klmn.md#night_tis) | 이 대화 안에서만 쓰임 |
| [`vow_tis`](../10_World_State_and_Flags/flags_stuv.md#vow_tis) | 약속 `tis` — 약속이 전투에서 돌아옴 |
| [`night_isern`](../10_World_State_and_Flags/flags_klmn.md#night_isern) | 이 대화 안에서만 쓰임 |
| [`vow_isern`](../10_World_State_and_Flags/flags_stuv.md#vow_isern) | 약속 `isern` — 약속이 전투에서 돌아옴 |
| [`night_bruna`](../10_World_State_and_Flags/flags_klmn.md#night_bruna) | 이 대화 안에서만 쓰임 |
| [`vow_bruna`](../10_World_State_and_Flags/flags_stuv.md#vow_bruna) | 약속 `bruna` — 약속이 전투에서 돌아옴 |
| [`night_leonic`](../10_World_State_and_Flags/flags_klmn.md#night_leonic) | 이 대화 안에서만 쓰임 |
| [`vow_leonic`](../10_World_State_and_Flags/flags_stuv.md#vow_leonic) | 약속 `leonic` — 약속이 전투에서 돌아옴 |
| [`night_iren`](../10_World_State_and_Flags/flags_klmn.md#night_iren) | 이 대화 안에서만 쓰임 |
| [`vow_iren`](../10_World_State_and_Flags/flags_stuv.md#vow_iren) | 약속 `iren` — 약속이 전투에서 돌아옴 |
| [`night_sayra`](../10_World_State_and_Flags/flags_klmn.md#night_sayra) | 이 대화 안에서만 쓰임 |
| [`vow_sayra`](../10_World_State_and_Flags/flags_stuv.md#vow_sayra) | 약속 `sayra` — 약속이 전투에서 돌아옴 |
| [`night_orso`](../10_World_State_and_Flags/flags_klmn.md#night_orso) | 이 대화 안에서만 쓰임 |
| [`vow_orso`](../10_World_State_and_Flags/flags_stuv.md#vow_orso) | 약속 `orso` — 약속이 전투에서 돌아옴 |
