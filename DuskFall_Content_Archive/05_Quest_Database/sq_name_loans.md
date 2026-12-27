# 이름 대부계 (sq_name_loans)

> 왕립 서고 아래에서 악마가 이름을 담보로 잡고 약속을 빌려준다. 갚을 날은 다음 해가 뜰 때다.

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Bureau of Name Loans |
| 영어 설명 | Beneath the Royal Archive, a devil lends promises and takes names as collateral. Every debt falls due at the next sunrise. |
| 갈래 | 지역·곁가지 퀘스트 |
| 상태 | **구현 완료** |
| 시작하게 하는 인물 | [이름 없는 여자](../03_NPC_Database/nl_marthe.md), [채권관 벨리크](../03_NPC_Database/nl_belic.md) |
| 관련 인물 | [이름 없는 여자](../03_NPC_Database/nl_marthe.md), [채권관 벨리크](../03_NPC_Database/nl_belic.md), [감사관 시세라](../03_NPC_Database/nl_sissera.md), [사서](../03_NPC_Database/nl_golem.md) |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 끝나는 단계 | `free_void`, `free_evicted`, `free_dead`, `free_stolen`, `bribed` |
| 실패 단계 | 없음(일지가 실패로 바뀌지 않는다) |
| 포기·무시 | 포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`). |
| 시간·사건에 따른 변화 | 직접 걸린 종 조건 없음 |
| 완료 확인 | 줄거리 시뮬레이션 side, side_fight에서 완료 깃발이 켜짐 |
| 원본 | `data/content/regions/name_library_quests.json:5` |

일지는 저장된 진행 번호가 아니라 깃발에서 그때그때 만들어진다. 그래서 단계에는 순서가 없고, 조건이 맞는 단계가 모두 적힌다. 완료 표시가 있는 단계가 하나라도 맞으면 끝난 일이 된다.

## 흐름도

초록은 완료, 빨강은 실패, 노랑은 켜는 곳이 없는 조건이다. 점선은 앞 단계의 깃발이 있어야 열리는 길이다.

```mermaid
flowchart TD
  classDef done fill:#d8efd8,stroke:#3a7a3a,color:#111;
  classDef fail fill:#f3d6d2,stroke:#a03a30,color:#111;
  classDef src fill:#eef1f6,stroke:#66728a,color:#111;
  classDef bad fill:#fff2b8,stroke:#b08a00,stroke-dasharray:4 3,color:#111;
  classDef next fill:#e8def5,stroke:#6a4a9a,color:#111;
  Q(["퀘스트 시작<br/>이름 대부계"])
  p1["이름 없는 여자<br/>대화 nl_marthe/greet"]:::src
  p2["이름 없는 여자<br/>대화 nl_marthe/named"]:::src
  p3["채권관 벨리크<br/>대화 nl_belic/greet"]:::src
  p4["채권관 벨리크<br/>대화 nl_belic/robbed"]:::src
  p5["이름의 서고 살펴보기 대부 약정서  nl_contract "]:::src
  s_marthe["이름을 맡긴 여자가 기다리는 방에 있다. 제 이름도, 아들의 …"]
  s_belic["채권관 벨리크가 삼천 개의 이름을 쥐고 있다. 해를 풀면 빚이…"]
  s_clause["약정서에 따르면 담보는 왕의 이름책에 오를 수 있는 이름뿐이다…"]
  s_margin["벨리크가 도서관 책에 낙서를 하고 한 장을 찢어 갔다. 사서가…"]
  p6["이름의 서고 살펴보기 『계약법 총론』  nl_margin "]:::src
  s_gone["벨리크가 사라졌다. 대부계 안쪽의 지레로 이름장을 연다."]
  p7["감사관 시세라<br/>대화 nl_sissera/void2<br/>벨리크는요?"]:::src
  p8["채권관 벨리크<br/>대화 nl_belic/flee<br/>감사관한테 뭐라고 할 거예요?"]:::src
  p9["사서<br/>대화 nl_golem/evict<br/>규칙 셋째 줄이요."]:::src
  p10["이름의 서고의 채권관 벨리크( nl_belic )<br/> nl_belic  죽음"]:::src
  s_free_void(["완료<br/>약정이 모두 무효가 되고, 이름들이 돌아갔다."]):::done
  p11["이름의 서고 물체·장치  nl_jars <br/>장치 작동"]:::src
  s_free_evicted(["완료<br/>벨리크는 책을 훼손한 죄로 쫓겨났고, 이름들이 돌아갔다."]):::done
  s_free_dead(["완료<br/>벨리크가 죽고, 이름들이 돌아갔다."]):::done
  s_free_stolen(["완료<br/>벨리크 몰래 이름병을 모두 열었다."]):::done
  n_nl_void{{"nl_void 꺼져 있음"}}
  n_nl_evicted{{"nl_evicted 꺼져 있음"}}
  n_dead_nl_belic{{"dead_nl_belic 꺼져 있음"}}
  s_bribed(["완료<br/>벨리크의 돈을 받고 입을 다물기로 했다."]):::done
  p12["채권관 벨리크<br/>대화 nl_belic/bribe<br/>(돈을 받는다)"]:::src
  n_nl_names_free{{"nl_names_free 꺼져 있음"}}
  Q -. "nl_clause" .-> p12
  Q -. "nl_clause" .-> p7
  Q -.-> p10
  Q -.-> p11
  Q -.-> p6
  Q -.-> p8
  n_dead_nl_belic --> s_free_stolen
  n_nl_evicted --> s_free_stolen
  n_nl_names_free --> s_bribed
  n_nl_void --> s_free_stolen
  p1 --> Q
  p1 --> s_marthe
  p10 --> s_free_dead
  p10 --> s_gone
  p11 --> s_free_dead
  p11 --> s_free_evicted
  p11 --> s_free_stolen
  p11 --> s_free_void
  p12 --> s_bribed
  p2 --> Q
  p2 --> s_marthe
  p3 --> Q
  p3 --> s_belic
  p4 --> Q
  p4 --> s_belic
  p5 --> Q
  p5 --> s_clause
  p6 --> s_margin
  p7 --> s_free_void
  p7 --> s_gone
  p8 --> s_free_evicted
  p8 --> s_gone
  p9 --> s_free_evicted
  p9 --> s_gone
  s_margin -. "nl_margin" .-> p9
```

## 시작 조건

**`nl_marthe_met`**

- 대화 [nl_marthe/greet](../04_Dialogue_Database/nl_marthe.md#node-greet) · `data/dialogues/nl_marthe.json:10`
- 대화 [nl_marthe/named](../04_Dialogue_Database/nl_marthe.md#node-named) · `data/dialogues/nl_marthe.json:16`

**`nl_belic_met`**

- 대화 [nl_belic/greet](../04_Dialogue_Database/nl_belic.md#node-greet) · `data/dialogues/nl_belic.json:10`
- 대화 [nl_belic/robbed](../04_Dialogue_Database/nl_belic.md#node-robbed) · `data/dialogues/nl_belic.json:23`

**대화 태그 `nl_clause`**

- [이름의 서고](../02_World_and_Maps/name_library.md) 살펴보기 대부 약정서 `nl_contract` (살펴보기 성공) · `data/maps/name_library.json:175`

## 단계와 풀이 길

### marthe

일지 글: 이름을 맡긴 여자가 기다리는 방에 있다. 제 이름도, 아들의 이름도 기억하지 못한다.

영어: A woman in the waiting room has pawned her name. She can't remember it, or her son's.

조건: 깃발 `nl_marthe_met`

- 대화 [nl_marthe/greet](../04_Dialogue_Database/nl_marthe.md#node-greet) → [`nl_marthe_met`](../10_World_State_and_Flags/flags_klmn.md#nl_marthe_met) · `data/dialogues/nl_marthe.json:10`
- 대화 [nl_marthe/named](../04_Dialogue_Database/nl_marthe.md#node-named) → [`nl_marthe_met`](../10_World_State_and_Flags/flags_klmn.md#nl_marthe_met) · `data/dialogues/nl_marthe.json:16`
- 시뮬레이션에서 켜짐: side, side_fight

### belic

일지 글: 채권관 벨리크가 삼천 개의 이름을 쥐고 있다. 해를 풀면 빚이 모두 돌아온다.

영어: Belic, Officer of Debts, holds three thousand names. If the sun is set free, every debt comes due.

조건: 깃발 `nl_belic_met`

- 대화 [nl_belic/greet](../04_Dialogue_Database/nl_belic.md#node-greet) → [`nl_belic_met`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_met) · `data/dialogues/nl_belic.json:10`
- 대화 [nl_belic/robbed](../04_Dialogue_Database/nl_belic.md#node-robbed) → [`nl_belic_met`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_met) · `data/dialogues/nl_belic.json:23`
- 시뮬레이션에서 켜짐: side, side_fight

### clause

일지 글: 약정서에 따르면 담보는 왕의 이름책에 오를 수 있는 이름뿐이다. 그 책은 위층 왕립 서고에 있다.

영어: The agreement only covers names fit for the King's Book of Names. That book is upstairs, in the Royal Archive.

조건: 대화 태그 `nl_clause`

- [이름의 서고](../02_World_and_Maps/name_library.md) 살펴보기 대부 약정서 `nl_contract` (살펴보기 성공) → [`nl_clause`](../10_World_State_and_Flags/flags_klmn.md#nl_clause) · `data/maps/name_library.json:175`

### margin

일지 글: 벨리크가 도서관 책에 낙서를 하고 한 장을 찢어 갔다. 사서가 알면 가만있지 않을 것이다.

영어: Belic scribbled in a library book and tore out a page. The Librarian won't like that at all.

조건: 대화 태그 `nl_margin`

- [이름의 서고](../02_World_and_Maps/name_library.md) 살펴보기 『계약법 총론』 `nl_margin` (살펴보기 성공) → [`nl_margin`](../10_World_State_and_Flags/flags_klmn.md#nl_margin) · `data/maps/name_library.json:174`

### gone

일지 글: 벨리크가 사라졌다. 대부계 안쪽의 지레로 이름장을 연다.

영어: Belic is gone. The lever behind the counter opens the name vault.

조건: (깃발 `nl_void` 또는 깃발 `nl_evicted` 또는 깃발 `dead_nl_belic`)

- 대화 [nl_sissera/void2](../04_Dialogue_Database/nl_sissera.md#node-void2) 「벨리크는요?」 (조건 `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`)) → [`nl_void`](../10_World_State_and_Flags/flags_klmn.md#nl_void) · `data/dialogues/nl_sissera.json:15`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +350(맵별 배율 적용); 아이템 얻음: 지옥 단조 판금 갑옷 ×1
- 대화 [nl_belic/flee](../04_Dialogue_Database/nl_belic.md#node-flee) 「감사관한테 뭐라고 할 거예요?」 → [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) · `data/dialogues/nl_belic.json:24`
- 대화 [nl_golem/evict](../04_Dialogue_Database/nl_golem.md#node-evict) 「규칙 셋째 줄이요.」 (조건 `nl_margin` 그리고 꺼짐(`nl_void`) 그리고 꺼짐(`dead_nl_belic`)) → [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) · `data/dialogues/nl_golem.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 경험치 +300(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) (조건 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`); `nl_belic` 죽음) → [`dead_nl_belic`](../10_World_State_and_Flags/flags_def.md#dead_nl_belic) · `data/maps/name_library.json:17`
- 시뮬레이션에서 켜짐: side_fight

### free_void — 완료

일지 글: 약정이 모두 무효가 되고, 이름들이 돌아갔다.

영어: Every agreement was struck down, and the names went home.

조건: (깃발 `nl_names_free` 그리고 깃발 `nl_void`)

- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_jars` (장치 작동) → [`nl_names_free`](../10_World_State_and_Flags/flags_klmn.md#nl_names_free) · `data/maps/name_library.json:124`
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [nl_sissera/void2](../04_Dialogue_Database/nl_sissera.md#node-void2) 「벨리크는요?」 (조건 `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_names_free`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`)) → [`nl_void`](../10_World_State_and_Flags/flags_klmn.md#nl_void) · `data/dialogues/nl_sissera.json:15`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +350(맵별 배율 적용); 아이템 얻음: 지옥 단조 판금 갑옷 ×1

### free_evicted — 완료

일지 글: 벨리크는 책을 훼손한 죄로 쫓겨났고, 이름들이 돌아갔다.

영어: Belic was thrown out for damaging a book, and the names went home.

조건: (깃발 `nl_names_free` 그리고 깃발 `nl_evicted`)

- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_jars` (장치 작동) → [`nl_names_free`](../10_World_State_and_Flags/flags_klmn.md#nl_names_free) · `data/maps/name_library.json:124`
- 시뮬레이션에서 켜짐: side, side_fight
- 대화 [nl_belic/flee](../04_Dialogue_Database/nl_belic.md#node-flee) 「감사관한테 뭐라고 할 거예요?」 → [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) · `data/dialogues/nl_belic.json:24`
- 대화 [nl_golem/evict](../04_Dialogue_Database/nl_golem.md#node-evict) 「규칙 셋째 줄이요.」 (조건 `nl_margin` 그리고 꺼짐(`nl_void`) 그리고 꺼짐(`dead_nl_belic`)) → [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) · `data/dialogues/nl_golem.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 경험치 +200(맵별 배율 적용); 경험치 +300(맵별 배율 적용)
- 시뮬레이션에서 켜짐: side

### free_dead — 완료

일지 글: 벨리크가 죽고, 이름들이 돌아갔다.

영어: Belic is dead, and the names went home.

조건: (깃발 `nl_names_free` 그리고 깃발 `dead_nl_belic`)

- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_jars` (장치 작동) → [`nl_names_free`](../10_World_State_and_Flags/flags_klmn.md#nl_names_free) · `data/maps/name_library.json:124`
- 시뮬레이션에서 켜짐: side, side_fight
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) (조건 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`); `nl_belic` 죽음) → [`dead_nl_belic`](../10_World_State_and_Flags/flags_def.md#dead_nl_belic) · `data/maps/name_library.json:17`
- 시뮬레이션에서 켜짐: side_fight

### free_stolen — 완료

일지 글: 벨리크 몰래 이름병을 모두 열었다.

영어: You opened every jar behind Belic's back.

조건: (깃발 `nl_names_free` 그리고 아님 깃발 `nl_void` 그리고 아님 깃발 `nl_evicted` 그리고 아님 깃발 `dead_nl_belic`)

- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_jars` (장치 작동) → [`nl_names_free`](../10_World_State_and_Flags/flags_klmn.md#nl_names_free) · `data/maps/name_library.json:124`
- 시뮬레이션에서 켜짐: side, side_fight
- `nl_void`이(가) 꺼져 있어야 한다
- `nl_evicted`이(가) 꺼져 있어야 한다
- `dead_nl_belic`이(가) 꺼져 있어야 한다

### bribed — 완료

일지 글: 벨리크의 돈을 받고 입을 다물기로 했다.

영어: You took Belic's money and agreed to keep quiet.

조건: (깃발 `nl_bribed` 그리고 아님 깃발 `nl_names_free`)

- 대화 [nl_belic/bribe](../04_Dialogue_Database/nl_belic.md#node-bribe) 「(돈을 받는다)」 (조건 `nl_clause` 그리고 `read_book_of_names` 그리고 꺼짐(`nl_belic_scared`)) → [`nl_bribed`](../10_World_State_and_Flags/flags_klmn.md#nl_bribed) · `data/dialogues/nl_belic.json:17`
- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): 금화 +1000
- `nl_names_free`이(가) 꺼져 있어야 한다

## 닫히는 조건

아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.

| 먼저 켜지면 | 더는 켤 수 없는 것 |
|---|---|
| [`dead_nl_belic`](../10_World_State_and_Flags/flags_def.md#dead_nl_belic) | `nl_belic_met`, `nl_bribed`, `nl_evicted`, `nl_void` |
| [`dead_nl_marthe`](../10_World_State_and_Flags/flags_def.md#dead_nl_marthe) | `nl_marthe_met` |
| [`dead_nl_sissera`](../10_World_State_and_Flags/flags_def.md#dead_nl_sissera) | `nl_void` |
| [`nl_belic_scared`](../10_World_State_and_Flags/flags_klmn.md#nl_belic_scared) | `nl_bribed` |
| [`nl_evicted`](../10_World_State_and_Flags/flags_klmn.md#nl_evicted) | `dead_nl_belic`, `nl_belic_met`, `nl_bribed`, `nl_void` |
| [`nl_names_free`](../10_World_State_and_Flags/flags_klmn.md#nl_names_free) | `nl_void` |
| [`nl_void`](../10_World_State_and_Flags/flags_klmn.md#nl_void) | `dead_nl_belic`, `nl_belic_met`, `nl_bribed`, `nl_evicted` |

## 결과가 바꾸는 것

**`nl_marthe_met`** (단계 marthe)

- 대화 [nl_marthe](../04_Dialogue_Database/nl_marthe.md) — 시작 노드 갈림(again)

**`nl_belic_met`** (단계 belic)

- 대화 [nl_belic](../04_Dialogue_Database/nl_belic.md) — 시작 노드 갈림(again)
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면

**`nl_clause`** (단계 clause)

- 대화 [nl_belic/then](../04_Dialogue_Database/nl_belic.md#node-then) 선택지 2 — 선택지 조건
- 대화 [nl_belic/stop](../04_Dialogue_Database/nl_belic.md#node-stop) 선택지 1 — 선택지 조건
- 대화 [nl_belic/again](../04_Dialogue_Database/nl_belic.md#node-again) 선택지 2 — 선택지 조건
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 2 — 선택지 조건
- 대화 [nl_sissera/audit](../04_Dialogue_Database/nl_sissera.md#node-audit) 선택지 2 — 선택지 조건
- 대화 [nl_sissera/error](../04_Dialogue_Database/nl_sissera.md#node-error) 선택지 1 — 선택지 조건
- 대화 [nl_sissera/bribe](../04_Dialogue_Database/nl_sissera.md#node-bribe) 선택지 1 — 선택지 조건
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건

**`nl_margin`** (단계 margin)

- 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건
- 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건
- 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건

**`nl_void`** (단계 gone)

- 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(done)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_evicted`** (단계 gone)

- 대화 [nl_golem](../04_Dialogue_Database/nl_golem.md) — 시작 노드 갈림(after)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`dead_nl_belic`** (단계 gone)

- 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_names_free`** (단계 free_void)

- 대화 [nl_belic](../04_Dialogue_Database/nl_belic.md) — 시작 노드 갈림(robbed)
- 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(choose)
- 대화 [nl_marthe](../04_Dialogue_Database/nl_marthe.md) — 시작 노드 갈림(named)
- 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(closed)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/audit](../04_Dialogue_Database/nl_sissera.md#node-audit) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/error](../04_Dialogue_Database/nl_sissera.md#node-error) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) — 인물·적 등장 조건
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/nl_supper` — 에필로그 장면
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_void`** (단계 free_void)

- 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(done)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_names_free`** (단계 free_evicted)

- 대화 [nl_belic](../04_Dialogue_Database/nl_belic.md) — 시작 노드 갈림(robbed)
- 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(choose)
- 대화 [nl_marthe](../04_Dialogue_Database/nl_marthe.md) — 시작 노드 갈림(named)
- 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(closed)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/audit](../04_Dialogue_Database/nl_sissera.md#node-audit) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/error](../04_Dialogue_Database/nl_sissera.md#node-error) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) — 인물·적 등장 조건
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/nl_supper` — 에필로그 장면
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_evicted`** (단계 free_evicted)

- 대화 [nl_golem](../04_Dialogue_Database/nl_golem.md) — 시작 노드 갈림(after)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_names_free`** (단계 free_dead)

- 대화 [nl_belic](../04_Dialogue_Database/nl_belic.md) — 시작 노드 갈림(robbed)
- 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(choose)
- 대화 [nl_marthe](../04_Dialogue_Database/nl_marthe.md) — 시작 노드 갈림(named)
- 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(closed)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/audit](../04_Dialogue_Database/nl_sissera.md#node-audit) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/error](../04_Dialogue_Database/nl_sissera.md#node-error) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) — 인물·적 등장 조건
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/nl_supper` — 에필로그 장면
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`dead_nl_belic`** (단계 free_dead)

- 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_names_free`** (단계 free_stolen)

- 대화 [nl_belic](../04_Dialogue_Database/nl_belic.md) — 시작 노드 갈림(robbed)
- 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(choose)
- 대화 [nl_marthe](../04_Dialogue_Database/nl_marthe.md) — 시작 노드 갈림(named)
- 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(closed)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/audit](../04_Dialogue_Database/nl_sissera.md#node-audit) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/error](../04_Dialogue_Database/nl_sissera.md#node-error) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) — 인물·적 등장 조건
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/nl_supper` — 에필로그 장면
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_void`** (단계 free_stolen)

- 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(done)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_evicted`** (단계 free_stolen)

- 대화 [nl_golem](../04_Dialogue_Database/nl_golem.md) — 시작 노드 갈림(after)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`dead_nl_belic`** (단계 free_stolen)

- 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [채권관 벨리크](../03_NPC_Database/nl_belic.md)(`nl_belic`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 물체·장치 `nl_vault_bar` — 장치 사용 조건
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)

**`nl_bribed`** (단계 bribed)

- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)

**`nl_names_free`** (단계 bribed)

- 대화 [nl_belic](../04_Dialogue_Database/nl_belic.md) — 시작 노드 갈림(robbed)
- 대화 [nl_cornel](../04_Dialogue_Database/nl_cornel.md) — 시작 노드 갈림(choose)
- 대화 [nl_marthe](../04_Dialogue_Database/nl_marthe.md) — 시작 노드 갈림(named)
- 대화 [nl_sissera](../04_Dialogue_Database/nl_sissera.md) — 시작 노드 갈림(closed)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/greet](../04_Dialogue_Database/nl_sissera.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/audit](../04_Dialogue_Database/nl_sissera.md#node-audit) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/error](../04_Dialogue_Database/nl_sissera.md#node-error) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1 — 선택지 조건(꺼져 있어야 함)
- 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`) — 인물·적 등장 조건
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_0`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_1`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md)의 못 갚은 것(`nl_unpaid_2`) — 인물·적 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- [이름의 서고](../02_World_and_Maps/name_library.md) 장면 인물 `nl_waiting_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)
- 에필로그 `byroads/nl_supper` — 에필로그 장면
- 에필로그 `byroads/nl_foreclosed` — 에필로그 장면(꺼져 있어야 함)
