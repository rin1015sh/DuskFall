# 맨발의 농부 (felik)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 맨발의 농부 |
| 영어 이름 | A Barefoot Farmer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `farmer` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_felik`](../10_World_State_and_Flags/flags_def.md#dead_felik)이(가) 켜진다. |
| 관련 퀘스트 | [왼짝 장화](../05_Quest_Database/sq_left_boot.md)(퀘스트 단계 ask, 퀘스트 단계 buried (완료), 퀘스트 단계 done (완료), 퀘스트 단계 doubt, 퀘스트 단계 lost (실패), 퀘스트 단계 truth, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 등장: 루트별 안내자 — 선: 피난민 대표 **할다**(인간 농부, friendly), 악: 이렌(동료), 기회주의: 없음 `docs/story/02_act2.md:80`
- 흐름: 1) 귀가 먹먹하다(연출) 2) 가장 가까운 굳은 사람 — 추수하다 멈춘 농부, 낫이 공중에 3) 동료 바크(파티에 있으면): `docs/story/02_act2.md:82`
- 브루나: (굳은 농부에게) "…누워야 하는데. 다들 서 있네." / "...They should be lying down. Everyone's standing." `docs/story/02_act2.md:86`
- · 브란의 엉덩이 · 가벼운 감탄 · 농부, 상인 · `docs/story/VOICE_GUIDE.md:113`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | — | 56,101 | `felik` | 중립 | 꺼짐(`bt_done`) | [sq_felik](../04_Dialogue_Database/sq_felik.md) | `data/maps/ashbrook_vale.json:572` |

겉모습: 인형 설정 `{"hair": "#6a5a48", "skin": "#c89a78", "tunic": "#7a6238", "weapon": ""}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_felik`](../10_World_State_and_Flags/flags_def.md#dead_felik) | 퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 lost (실패) |

## 상황별 대사 전문

### 대화 sq_felik

전체 분기: [sq_felik](../04_Dialogue_Database/sq_felik.md) · 기획 메모: 작은 퀘스트 '왼짝 장화' — 농부의 거짓말. 뒤축에 불탄 농가 주인의 반지가 들어 있다.

- 언제: 잿개울 골짜기의 맨발의 농부에게 말 걸기(칸 56,101) — 꺼짐(`bt_done`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `ask`
- 말머리: `bt_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [ask](../04_Dialogue_Database/sq_felik.md#node-ask) | 시작 | 농부 하나가 길가에 앉아 맨발을 주무르고 있습니다. 오른발에만 장화를 신었군요. 「아, 여보시오. 혹시 [b]왼짝 장화[/b] 못 봤소? 까치가 물어 갔어. 진짜요. 이만한 까치가.」 농부가 두 팔을 벌려 보입니다. | `mag`, `nosee`, `ok`, `see`, `sell` |
| [mag](../04_Dialogue_Database/sq_felik.md#node-mag) | `ask` 1번 | 「반짝이는 걸 좋아하잖소. 버클이 놋쇠거든. 저기 [b]고블린 놈들 땅 서쪽[/b], 좁은 골짜기 바위 꼭대기에 둥지가 있어요. 내가 올라가 보려 했는데, 보시다시피 발이 이래서.」 | `nosee`, `ok`, `see` |
| [see](../04_Dialogue_Database/sq_felik.md#node-see) | `ask` 2번 성공; `mag` 1번 성공 | 농부는 장화 이야기를 할 때마다 불탄 농가 쪽을 흘끔거립니다. 그리고 버클보다 [b]뒤축[/b] 이야기를 먼저 하려다 말을 삼켰습니다. 잃어버린 것이 정말 장화일까요? | `heel`, `ok` |
| [nosee](../04_Dialogue_Database/sq_felik.md#node-nosee) | `ask` 2번 실패; `mag` 1번 실패 | 농부는 발바닥의 가시를 뽑느라 얼굴을 찡그리고 있습니다. 하지만 이야기는 어딘가 매끄럽지 않습니다. | `ok` |
| [heel](../04_Dialogue_Database/sq_felik.md#node-heel) | `see` 1번 | 「[wary]뒤축? 뒤축이야 뭐… 굽이지.[/wary] 장화에 굽 말고 뭐가 있겠소.」 농부가 하나 남은 장화를 엉덩이 밑으로 밀어 넣습니다. | `ok` |
| [ok](../04_Dialogue_Database/sq_felik.md#node-ok) | `ask` 3번; `mag` 2번; `see` 2번; `nosee` 1번; `heel` 1번; `again` 5번 | 「고맙소! 사례는 하리다. 열… 아니, [b]다섯[/b] 닢.」 | 끝 |
| [sell](../04_Dialogue_Database/sq_felik.md#node-sell) | `ask` 4번 | 「한 짝짜리 장화를 누가 사오?」 농부가 코웃음을 치다가 진지해집니다. 「…혹시 아는 사람 있소?」 | 끝 |
| [again](../04_Dialogue_Database/sq_felik.md#node-again) | 시작 | 「찾았소? 까치 둥지는 올라가 봤고?」 농부가 맨발을 탈탈 텁니다. | `back`, `know`, `lie`, `mine`, `ok` |
| [back](../04_Dialogue_Database/sq_felik.md#node-back) | `again` 2번 | 농부가 장화를 낚아채 품에 안더니, 등을 돌리고 뒤축부터 만져 봅니다. 어깨가 눈에 띄게 내려앉습니다. 「[smile]아이고, 고맙소. 정말로.[/smile] 자, 다섯 닢. 약속은 약속이니까.」 농부는 한 번도 돌아보지 않고 남쪽으로 절뚝이며 갑니다. | 끝 |
| [lie](../04_Dialogue_Database/sq_felik.md#node-lie) | `again` 3번 | 농부의 웃음이 천천히 지워집니다. 「…그 집 사람들은 이미 다 죽어 있었소. [slow]불난 다음 날 갔지.[/slow] 안주인 손에 반지가 있더군. 그 사람은 이제 쓸 데가 없고, 나는 겨울에 애가 둘 죽었고. [shake]그래서 뺐소.[/shake] 뒤축에 넣고 뛰다가 고블린 땅에서 벗겨졌고. 까치는… 까치는 그냥 내가 싫어하는 새요.」 | `bury`, `mine`, `ok`, `pity` |
| [know](../04_Dialogue_Database/sq_felik.md#node-know) | `again` 1번 | 뒤축이 돌아가고, 은반지 하나가 당신과 농부 사이의 흙 위에 떨어집니다. 농부는 줍지 않습니다. 당신이 건넨 장화를 안고 가만히 있습니다. 「…열었군.」 | `lie2`, `pity` |
| [lie2](../04_Dialogue_Database/sq_felik.md#node-lie2) | `know` 1번 | 「불탄 집 안주인 손에서. 이미 죽어 있었소. [slow]나는 겨울에 애가 둘 죽었고.[/slow]」 농부가 반지를 주워 당신 쪽으로 내밉니다. 손이 떨립니다. 「가져가시오. 이걸 넣고 걸으면 발이 아파.」 | `bury`, `names`, `ring` |
| [names](../04_Dialogue_Database/sq_felik.md#node-names) | `lie2` 3번 | 농부가 입을 열었다가 닫고, 다시 엽니다. 「…[slow]리스하고, 톰.[/slow]」 그는 한 번 더, 이번에는 조금 크게 말합니다. 「리스하고 톰. 겨울 뒤로 소리 내어 말한 적이 없었소.」 농부가 반지를 꽉 쥡니다. 「이건 제자리에 갖다 놓으리다.」 | 끝 |
| [bury](../04_Dialogue_Database/sq_felik.md#node-bury) | `lie` 1번; `lie2` 1번 | 농부는 고개를 끄덕이고 장화 끈을 맵니다. 두 짝을 다 신고 서니 생각보다 키가 큰 사람이군요. 「무덤은 내가 파리다. 삽질은 할 줄 아니까. …[slow]고맙소.[/slow] 욕을 할 줄 알았는데.」 | 끝 |
| [pity](../04_Dialogue_Database/sq_felik.md#node-pity) | `lie` 2번; `know` 2번 | 농부가 장화를 끌어안고 고개를 숙입니다. 무슨 말을 하려다가 끝내 하지 못하고, 남쪽으로 절뚝이며 갑니다. 몇 걸음 만에 멈춰 서서 맨발로 땅을 한 번 문지릅니다. 부끄러워하는 것 같습니다. | 끝 |
| [ring](../04_Dialogue_Database/sq_felik.md#node-ring) | `lie2` 2번 | 당신의 손바닥에 놓인 반지는 아직 미지근합니다. 농부는 장화를 신고 일어나, 이번에는 절뚝이지 않고 걸어갑니다. | 끝 |
| [mine](../04_Dialogue_Database/sq_felik.md#node-mine) | `again` 4번; `lie` 3번 | 「[angry]허, 이런 날강도를 봤나![/angry]」 농부가 하나 남은 장화를 벗어 치켜들었다가, 도로 신습니다. 던지고 나면 맨발이 둘이 됩니다. | 끝 |
