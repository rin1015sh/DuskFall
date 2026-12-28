# camp_party — 동료

| 항목 | 내용 |
|---|---|
| 화자 | 동료 / Companion |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 16 · 선택지 0(조건 0, 판정 0) · 끝 16 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 0/16 방문 |
| 원본 | `data/dialogues/camp_party.json` |
| 기획 메모(원본 note_ko) | 캠프에서 동료를 파티에 들이거나(join_) 남겨 둘 때(rest_)의 대답 — camp_party.gd가 노드를 고른다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프에서 동료를 들이거나 쉬게 할 때(동료마다 join_·rest_ 노드 하나) | 조건 없음(항상) | `scripts/rules/camp_party.gd` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [join_torvan](#node-join_torvan) | `data/dialogues/camp_party.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0(["join_torvan<br/>토르방이 칼을 차고 먼저 일어섭니다. 「…"])
  class n0 fin
  n1(["rest_torvan<br/>「그래. 불은 내가 보지.」 토르방은 숫…"])
  class n1 fin
  n2(["join_isern<br/>「삼 분만 주세요. 정확히는 사 분이요.…"])
  class n2 fin
  n3(["rest_isern<br/>「좋아요. 밀린 계산이 열한 쪽인데, 돌…"])
  class n3 fin
  n4(["join_tis<br/>「일당은? …농담이야. 간다, 가.」 동…"])
  class n4 fin
  n5(["rest_tis<br/>「유급 휴가지? 대답 없으면 그런 줄 안…"])
  class n5 fin
  n6(["join_bruna<br/>「잠깐, 신발 좀 신고요. 이런 염— 아…"])
  class n6 fin
  n7(["rest_bruna<br/>「나야 좋죠. 냄비 옆자리는 내 거예요,…"])
  class n7 fin
  n8(["join_leonic<br/>「예, 함께 가겠습니다.」 레오닉이 모자…"])
  class n8 fin
  n9(["rest_leonic<br/>「알겠습니다. 다들 돌아오실 때까지 깨어…"])
  class n9 fin
  n10(["join_iren<br/>「갈게요. 담요만 개어 놓고요.」"])
  class n10 fin
  n11(["rest_iren<br/>「네. 숨 좀 돌리고 있을게요. …진짜로…"])
  class n11 fin
  n12(["join_sayra<br/>사이라가 화살을 손끝으로 셉니다. 「스물…"])
  class n12 fin
  n13(["rest_sayra<br/>「알았어. 망은 내가 볼게. …다치지 마…"])
  class n13 fin
  n14(["join_orso<br/>「드디어 순회공연이군! 짐은 각자 드는 …"])
  class n14 fin
  n15(["rest_orso<br/>「나 빼고 재미 보면 외상으로 달아 둔다…"])
  class n15 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node join_torvan

`data/dialogues/camp_party.json:13` · 화자 동료 · **대화 끝**

> 토르방이 칼을 차고 먼저 일어섭니다. 「가지.」

### node rest_torvan

`data/dialogues/camp_party.json:21` · 화자 동료 · **대화 끝**

> 「그래. 불은 내가 보지.」 토르방은 숫돌을 다시 무릎에 올립니다.

### node join_isern

`data/dialogues/camp_party.json:29` · 화자 동료 · **대화 끝**

> 「삼 분만 주세요. 정확히는 사 분이요. 잉크병 마개가 어디 있는지 모르겠거든요.」

### node rest_isern

`data/dialogues/camp_party.json:37` · 화자 동료 · **대화 끝**

> 「좋아요. 밀린 계산이 열한 쪽인데, 돌아오시면 아홉 쪽쯤 남아 있을 거예요.」

### node join_tis

`data/dialogues/camp_party.json:45` · 화자 동료 · **대화 끝**

> 「[grin]일당은? …농담이야. 간다, 가.[/grin]」 동전이 소매 속으로 사라집니다.

### node rest_tis

`data/dialogues/camp_party.json:53` · 화자 동료 · **대화 끝**

> 「유급 휴가지? 대답 없으면 그런 줄 안다.」

### node join_bruna

`data/dialogues/camp_party.json:61` · 화자 동료 · **대화 끝**

> 「잠깐, 신발 좀 신고요. 이런 염— 아니, 양말 한 짝 어디 갔어. 됐어요, 가요.」

### node rest_bruna

`data/dialogues/camp_party.json:69` · 화자 동료 · **대화 끝**

> 「나야 좋죠. 냄비 옆자리는 내 거예요, 아무도 앉지 말라고 해요.」

### node join_leonic

`data/dialogues/camp_party.json:77` · 화자 동료 · **대화 끝**

> 「예, 함께 가겠습니다.」 레오닉이 모자를 집었다가, 잠시 보고는 짐 위에 도로 놓습니다.

### node rest_leonic

`data/dialogues/camp_party.json:85` · 화자 동료 · **대화 끝**

> 「알겠습니다. 다들 돌아오실 때까지 깨어 있겠습니다. 정말로 졸지 않겠습니다.」

### node join_iren

`data/dialogues/camp_party.json:93` · 화자 동료 · **대화 끝**

> 「갈게요. 담요만 개어 놓고요.」

### node rest_iren

`data/dialogues/camp_party.json:101` · 화자 동료 · **대화 끝**

> 「네. 숨 좀 돌리고 있을게요. …진짜로요, 이번엔.」

### node join_sayra

`data/dialogues/camp_party.json:109` · 화자 동료 · **대화 끝**

> 사이라가 화살을 손끝으로 셉니다. 「스물둘. 됐어, 가자.」

### node rest_sayra

`data/dialogues/camp_party.json:117` · 화자 동료 · **대화 끝**

> 「알았어. 망은 내가 볼게. …다치지 마.」

### node join_orso

`data/dialogues/camp_party.json:125` · 화자 동료 · **대화 끝**

> 「[grin]드디어 순회공연이군! 짐은 각자 드는 걸로 하고.[/grin]」

### node rest_orso

`data/dialogues/camp_party.json:133` · 화자 동료 · **대화 끝**

> 「나 빼고 재미 보면 외상으로 달아 둔다. 이자 붙어.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join_torvan](#node-join_torvan) | 바로 | 변화 없음 |
| [rest_torvan](#node-rest_torvan) | 바로 | 변화 없음 |
| [join_isern](#node-join_isern) | 바로 | 변화 없음 |
| [rest_isern](#node-rest_isern) | 바로 | 변화 없음 |
| [join_tis](#node-join_tis) | 바로 | 변화 없음 |
| [rest_tis](#node-rest_tis) | 바로 | 변화 없음 |
| [join_bruna](#node-join_bruna) | 바로 | 변화 없음 |
| [rest_bruna](#node-rest_bruna) | 바로 | 변화 없음 |
| [join_leonic](#node-join_leonic) | 바로 | 변화 없음 |
| [rest_leonic](#node-rest_leonic) | 바로 | 변화 없음 |
| [join_iren](#node-join_iren) | 바로 | 변화 없음 |
| [rest_iren](#node-rest_iren) | 바로 | 변화 없음 |
| [join_sayra](#node-join_sayra) | 바로 | 변화 없음 |
| [rest_sayra](#node-rest_sayra) | 바로 | 변화 없음 |
| [join_orso](#node-join_orso) | 바로 | 변화 없음 |
| [rest_orso](#node-rest_orso) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
