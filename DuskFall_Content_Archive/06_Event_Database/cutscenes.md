# 컷신

47개. 한 번 보면 `cut_<id>` 깃발이 서서 다시 나오지 않는다. 화면 움직임은 줄이고 글과 순서를 실었다.

## amber_arrive

[호박 정원](../02_World_and_Maps/amber_garden.md) · 호박 정원에 도착하면 · `data/cutscenes/amber_arrive.json:1`

- 글: 발밑에서 흙길이 뚝 끝납니다.
- 소리: `amb_dread`
- 글: 그 앞으로는 디딜 땅이 없습니다. 정원이 저녁 하늘 한가운데에 떠 있습니다.
- 제목: **호박 정원** — 왕이 끝나지 않게 붙잡아 둔 순간들

## amber_defied

[호박 정원](../02_World_and_Maps/amber_garden.md) · 전투 중에 조건이 맞으면(true) · `data/cutscenes/amber_defied.json:1`

조건: `garden_breaking`

- 글: 허공에 멈춰 있던 꽃잎들이 한꺼번에 떨어집니다.
- 소리: `far_bell`
- 글: 정원 귀퉁이가 갈라져 나갑니다. 꽃밭 하나가 통째로 기울어 하늘로 미끄러집니다.
- 소리: `thunder`

## calledan_arrive

[왕도 칼레단](../02_World_and_Maps/calledan.md) · 왕도 칼레단에 도착하면 · `data/cutscenes/calledan_arrive.json:1`

- 글: 등 뒤에서 성문이 닫힙니다. 돌아봐도 문을 닫은 사람은 [whisper]없습니다.[/whisper]
- 소리: `door_open`
- 글: 종이 등들이 줄에서 떨어지다 말고 하늘에 걸려 있습니다.
- 제목: **칼레단** — 축제의 날, 열다섯 해째

## calledan_gate

[왕도 칼레단](../02_World_and_Maps/calledan.md) · 구역 「해시계탑 정문 광장」에 들어서면 · `data/cutscenes/calledan_gate.json:1`

조건: 꺼짐(`gate_open`) 그리고 꺼짐(`lamplighter_remembers`)

- 글: 광장 바닥이 통째로 해시계입니다. 탑의 그림자가 한 자리에 붙어 있고, 그 자리만 돌이 하얗게 얼었습니다.
- 글: 꺼진 등들 앞에 등지기 하나가 서 있습니다. 불이 켜진 것은 그가 든 등뿐입니다.
- 소리: `amb_dread`
- 제목: **해시계 광장** — 꺼진 등 일곱

## cells_wake

[초소 지하 감방](../02_World_and_Maps/tithe_cells.md) · 초소 지하 감방에 도착하면 · `data/cutscenes/cells_wake.json:1`

- 글: 당신은 길에서 붙잡혔습니다. 자루를 쓰고, 마차에 실리고, 계단을 내려왔습니다. 까닭은 아무도 말해 주지 않았습니다.
- 글: 사흘째 밤, 땅 밑까지 [wave]꿀렁했습니다.[/wave] 물그릇은 엎어지지 않았습니다. 흔들린 것은 [b]하늘[/b]이었습니다.
- 소리: `thunder`
- 글: 그리고 당신의 손등에 [gold]잿빛 반쪽 해[/gold]가 떠올랐습니다. 아프지는 않습니다.
- 제목: **초소 지하 감방** — 해가 흔들린 밤

뒤따르는 것: [`tc_prisoner`](../10_World_State_and_Flags/flags_stuv.md#tc_prisoner) → 대화 [dying_merchant/greet](../04_Dialogue_Database/dying_merchant.md#node-greet) 선택지 2; 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 2; 대화 [recruit_torvan_march/stranger](../04_Dialogue_Database/recruit_torvan_march.md#node-stranger) 선택지 1; 대화 [torvan_graves/greet](../04_Dialogue_Database/torvan_graves.md#node-greet) 선택지 5 등 6곳

## charcoal_wood_arrive

[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) · 숯굽는 숲에 도착하면 · `data/cutscenes/charcoal_wood_arrive.json:1`

- 글: 나무 타는 냄새가 납니다. 숲은 멀쩡합니다.
- 글: 흙무더기 넷이 연기를 뿜습니다. 하나는 희게, 하나는 누렇게, 하나는 푸르게. 넷째는 식어 있습니다.
- 글: 울타리 너머에서 투구 쓴 자가 숯 자루를 셉니다. 하나 셀 때마다 자루를 톡 두드려 줍니다.
- 제목: **숯굽는 숲** — 추운 쪽이 불을 피운다

## drowned_bells_arrive

[종골](../02_World_and_Maps/drowned_bells.md) · 종골에 도착하면 · `data/cutscenes/drowned_bells_arrive.json:1`

- 소리: `far_bell`
- 글: 길이 그대로 물속으로 들어갑니다. 지붕 몇 개가 물 위에 떠 있는 것처럼 보입니다.
- 글: 바람 한 점 없는데 종이 웁니다. 소리는 [wave]물 밑에서[/wave] 올라옵니다.
- 글: 골짜기 끝에 둑이 서 있습니다. 닫힌 수문에 물때가 사람 키만큼 앉았습니다.
- 제목: **종골** — 물 밑에서도 종은 때를 안다

## ember_arrive

[언덕길](../02_World_and_Maps/ember_road.md) · 언덕길에 도착하면 · `data/cutscenes/ember_arrive.json:1`

- 글: 산이 아직도 타고 있습니다. 나무 껍질 틈으로 벌건 속이 보입니다.
- 소리: `fire`
- 제목: **언덕길** — 피난 마차는 여기까지 왔다

## ember_ashcloaks

[언덕길](../02_World_and_Maps/ember_road.md) · 구역 「바위 협로」에 들어서면 · `data/cutscenes/ember_ashcloaks.json:1`

- 글: 바람도 없는데 재가 내립니다.
- 소리: `step_gravel`
- 글: 바위 위에 쌓인 재 더미가 일어섭니다. 망토를 쓴 사람들입니다.
- 소리: `armor`
- 소리: `bow_draw`
- 제목: **재망토**
- 소리: `combat_start`

뒤따르는 것: [`cut_ember_ashcloaks`](../10_World_State_and_Flags/flags_abc.md#cut_ember_ashcloaks) → [언덕길](../02_World_and_Maps/ember_road.md) 화면 `mover42_ash_heap_0`(막힘); [언덕길](../02_World_and_Maps/ember_road.md) 화면 `mover43_ash_heap_1`(막힘); [언덕길](../02_World_and_Maps/ember_road.md) 화면 `mover44_ash_heap_2`(막힘); [언덕길](../02_World_and_Maps/ember_road.md) 화면 `mover45_ash_heap_3`(막힘)

## evening_arrive

[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) · 저녁의 집 본원에 도착하면 · `data/cutscenes/evening_arrive.json:1`

- 글: 길 끝에서 땅이 끊깁니다. 골짜기에 돌을 하나 차 넣습니다. 떨어지는 소리가 나지 않습니다.
- 글: 벼랑 위에 흰 집이 서 있고, 문 앞에는 사람들이 줄을 섰습니다. 새치기하는 사람도, 재촉하는 사람도 없습니다.
- 제목: **저녁의 집** — 아프지 않은 곳

## evening_shelter

[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) · 구역 「지하 쉼터」에 들어서면 · `data/cutscenes/evening_shelter.json:1`

조건: 꺼짐(`house_kept_freed`) 그리고 꺼짐(`evening_lamp_broken`)

- 글: 등불 하나가 켜져 있습니다.
- 글: 침상이 있고, 그 옆에 사람이 서 있습니다. 그 옆에도, 그 너머에도 [fade]계속 서 있습니다.[/fade]
- 소리: `amb_dread`
- 제목: **쉼터** — 안쪽 줄일수록 몸이 비쳐 보인다

## evening_wake

[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) · 그 맵에서 조건이 처음 맞는 순간 · `data/cutscenes/evening_wake.json:1`

조건: `house_kept_freed`

- 글: 저녁 등불이 꺼집니다. 방이 캄캄해지고, 누가 「불.」 하고 말합니다.
- 소리: `amb_dread`
- 글: 맨 바깥 줄에서 누군가 숨을 들이쉽니다.
- 소리: `step_stone`
- 소리: `step_stone`
- 글: 그다음 줄에서 기침 소리가 납니다. 손이 움직이고, 오래 서 있던 무릎이 꺾입니다.
- 소리: `step_stone`
- 소리: `step_stone`
- 글: 가장 안쪽 줄은 한참이 걸립니다. 그래도 하나씩 깨어납니다.
- 소리: `step_stone`
- 소리: `step_stone`
- 제목: **깨어난 저녁**

## fields_arrive

[호박 평원](../02_World_and_Maps/amber_fields.md) · 호박 평원에 도착하면 · `data/cutscenes/fields_arrive.json:1`

- 글: 벽을 지나는 동안에는 온갖 소리가 들렸습니다. 바람 소리, 종소리, 누가 당신을 부르는 듯한 소리까지.
- 소리: `far_bell`
- 글: 그 소리가 전부, [drop]뚝 끊겼습니다.[/drop]
- 제목: **호박 평원** — 바람이 멈춘 자리에 파도가 섰다
- 글: 그날 떨어진 [gold]해[/gold]가 저기서 아직 타고 있습니다. 벌써 십오 년째입니다.

## fields_crater

[호박 평원](../02_World_and_Maps/amber_fields.md) · 구역 「떨어진 해 구덩이」에 들어서면 · `data/cutscenes/fields_crater.json:1`

- 글: 흙이 녹아 유리가 되었습니다. 걸음마다 발밑에 저녁 하늘이 비칩니다.
- 소리: `fire`
- 제목: **떨어진 해 구덩이**
- 글: 그림자들은 해를 등지고 서 있습니다. 모두 [red]이쪽을 보고[/red] 있습니다.
- 소리: `dark`

## frozen_ford_arrive

[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) · 얼어붙은 여울에 도착하면 · `data/cutscenes/frozen_ford_arrive.json:1`

- 글: 눈송이가 떨어지다 말고 떠 있습니다. 손가락으로 밀자 밀려납니다.
- 글: 강이 통째로 얼었습니다. 그 가운데 나룻배에서 뱃사공이 이쪽으로 팔을 들고 있습니다. 팔은 내려오지 않습니다.
- 글: 건너편 둑에 언덕이 하나 앉아 있습니다. 언덕이 어깨를 들썩입니다.
- 제목: **얼어붙은 여울** — 새벽이 오기 한 시각 전

## giant_stair_arrive

[거인의 돌계단](../02_World_and_Maps/giant_stair.md) · 거인의 돌계단에 도착하면 · `data/cutscenes/giant_stair_arrive.json:1`

- 글: 계단 한 단이 집채만 합니다. 그 옆구리에 누가 사람 발에 맞는 계단을 따로 파 놓았습니다.
- 글: 위로 갈수록 돌빛이 새것입니다. 망치 소리가 한 번 나고, 먼지를 부는 소리가 납니다.
- 글: 계단은 멈춘 해를 향해 똑바로 올라가다가, 세 단이 모자란 자리에서 끊겨 있습니다.
- 제목: **거인의 돌계단** — 해까지 사천백 년

## gnomon_anchors

[해시계탑](../02_World_and_Maps/gnomon.md) · 구역 「닻의 방」에 들어서면 · `data/cutscenes/gnomon_anchors.json:1`

- 글: 네 사람이 빛기둥 속에 서 있습니다. 빛은 이들의 가슴에서 나와 위로 빨려 올라갑니다.
- 소리: `arcane`

## gnomon_arrive

[해시계탑](../02_World_and_Maps/gnomon.md) · 해시계탑에 도착하면 · `data/cutscenes/gnomon_arrive.json:1`

조건: 꺼짐(`gnomon_climbed`)

- 글: 이 탑에는 울릴 종이 없습니다. 대신 꼭대기에 [gold]해[/gold]가 걸려 있습니다.
- 소리: `far_bell`
- 제목: **해시계탑** — 열다섯 해를 붙들린 저녁
- 글: 동쪽 벽에 버려진 비계가 붙어 있습니다. 그 위로 3층 창 하나가 열려 있는 것이 보입니다.

## gnomon_endless

[해시계탑](../02_World_and_Maps/gnomon.md) · 그 맵에서 조건이 처음 맞는 순간 · `data/cutscenes/gnomon_endless.json:1`

조건: `world_endless`

- 글: 그림자가 멈춥니다. 이제 종은 다시 울리지 않습니다.
- 소리: `amb_dread`

## gnomon_hall

[해시계탑](../02_World_and_Maps/gnomon.md) · 구역 「hall」에 들어서면 · `data/cutscenes/gnomon_hall.json:1`

- 소리: `door_open`
- 글: 커다란 추가 어둠을 가르며 지나갑니다. 탑 가운데가 지하에서 예배당까지 뻥 뚫려 있습니다.
- 글: 추가 지나갈 때마다 굳어 있던 것들이 한 뼘씩 움직입니다.

## gnomon_king

[해시계탑](../02_World_and_Maps/gnomon.md) · 구역 「gnomon_top」에 들어서면 · `data/cutscenes/gnomon_king.json:1`

조건: 꺼짐(`vesperon_fight`) 그리고 꺼짐(`act3_vesperon_fell`) 그리고 꺼짐(`act3_vesperon_yielded`) 그리고 꺼짐(`act3_sided_with_vesperon`) 그리고 꺼짐(`act3_claimed_seat`)

- 글: 탑은 여기서 끝납니다. 꼭대기 바닥 전체가 해시계입니다.
- 글: 바늘의 그림자가 당신의 발밑까지 덮고 있습니다. 발등이 서늘합니다.
- 소리: `amb_dread`
- 제목: **베스페론** — 해를 붙든 왕

## gnomon_last_light

[해시계탑](../02_World_and_Maps/gnomon.md) · 그 맵에서 조건이 처음 맞는 순간 · `data/cutscenes/gnomon_last_light.json:1`

조건: `world_sun_set`

- 소리: `far_bell`
- 글: 그림자가 길어집니다. 당신의 것도, 왕의 것도.

## gnomon_ring

[해시계탑](../02_World_and_Maps/gnomon.md) · 전투 중에 조건이 맞으면(true) · `data/cutscenes/gnomon_ring.json:1`

조건: `top_shaking`

- 소리: `thunder`
- 글: 해가 크게 출렁입니다. 바깥 바닥의 이음매가 벌어지기 시작합니다.
- 소리: `glass_break`
- 글: 바깥 고리가 곧 무너집니다. [shout]안쪽 판으로 가야 합니다![/shout]

## greyear_warren_arrive

[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) · 회색귀 옛 굴에 도착하면 · `data/cutscenes/greyear_warren_arrive.json:1`

- 글: 굴 어귀에 작은 발자국이 수백 개나 찍혀 있습니다. 그런데 모두 나가는 쪽뿐입니다.
- 글: 숲 바닥의 버섯들이 천천히 부풀었다가 꺼집니다. [wave]모두 같은 박자로[/wave] 숨을 쉬는 것 같습니다.
- 제목: **회색귀 옛 굴** — 숨 쉬는 것은 우리만이 아니다

## high_pass_arrive

[고갯길](../02_World_and_Maps/high_pass.md) · 고갯길에 도착하면 · `data/cutscenes/high_pass_arrive.json:1`

- 글: 들판이 끝나는 자리에서 땅도 끝납니다. 남은 것은 벼랑에 붙은 길 하나입니다.
- 글: 돌다리 밑으로 구름이 지나갑니다. 멀리서 가죽 돛이 펄럭이는 소리가 납니다.
- 제목: **고갯길** — 관문으로 가는 벼랑길

## lent_market_arrive

[하루장터](../02_World_and_Maps/lent_market.md) · 하루장터에 도착하면 · `data/cutscenes/lent_market_arrive.json:1`

- 글: 흥정하는 소리, 우는 아기, 누가 놓친 접시. 며칠 만에 듣는 소리들입니다.
- 글: 기둥마다 모래등이 걸려 있습니다. 모래가 다 떨어지면 불도 꺼집니다.
- 글: 등이 꺼진 골목에서는 사람들이 물속을 걷듯 느리게 움직입니다.
- 제목: **하루장터** — 값은 하루부터

## lightless_gaol_arrive

[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) · 빛 없는 옥에 도착하면 · `data/cutscenes/lightless_gaol_arrive.json:1`

- 글: 우물 바닥은 바싹 말라 있습니다. 벽에는 누가 손톱으로 그은 줄이 스무 개 남아 있습니다.
- 글: 저 앞에서 등불 하나가 흔들리며 지나갑니다. 그 불빛 밖으로는 [whisper]아무것도 보이지 않습니다.[/whisper]
- 제목: **빛 없는 옥** — 등불을 든 쪽이 간수다

## memory_arena_arrive

[기억의 투기장](../02_World_and_Maps/memory_arena.md) · 기억의 투기장에 도착하면 · `data/cutscenes/memory_arena_arrive.json:1`

- 글: 발밑에서 글자가 바스락거립니다. 문장 하나를 지나자 모래가 됩니다.
- 글: 투기장 관중석이 꽉 찼습니다. 다들 입을 벌리고 있는데, 소리는 아직 안 적혔습니다.
- 글: 높은 자리에서 젊은 왕이 손을 듭니다. 이 책에서 그는 한 번도 지지 않습니다.
- 제목: **기억의 투기장** — 왕이 이긴 싸움들 — 여덟 장

## name_library_arrive

[이름의 서고](../02_World_and_Maps/name_library.md) · 이름의 서고에 도착하면 · `data/cutscenes/name_library_arrive.json:1`

- 글: 왕립 서고 아래에 서고가 하나 더 있습니다. 책장 넘기는 소리와 동전 세는 소리가 납니다.
- 글: 쇠로 된 사서가 발소리도 없이 책을 꽂습니다. 벽에 '정숙'이라고 붙어 있습니다.
- 글: 긴 의자마다 사람들이 번호표를 쥐고 앉아 있습니다. 당신이 들어서자 모두 고개를 듭니다. 자기를 부르러 온 줄 알고.
- 제목: **이름의 서고** — 번호표를 뽑아 주십시오

## noonhold_arrive

[한낮 수도원](../02_World_and_Maps/noonhold.md) · 한낮 수도원에 도착하면 · `data/cutscenes/noonhold_arrive.json:1`

- 글: 계단이 천 개입니다. 난간의 낙서는 오백 번째쯤에서 끊깁니다.
- 글: 처마 밑에서 순례자들이 그늘 한 뼘을 놓고 다투고 있습니다.
- 글: 위쪽에서 거울 하나가 돌아갑니다. 그러자 빛이 벽을 훑고 지나갑니다.
- 제목: **한낮 수도원** — 그림자가 허락되지 않는 곳

## observatory_arrive

[옛 천문관](../02_World_and_Maps/old_observatory.md) · 옛 천문관에 도착하면 · `data/cutscenes/observatory_arrive.json:1`

- 글: 숲이 조용합니다. 나뭇잎들이 떨어지다 말고 허공에 떠 있습니다.
- 글: 나무 사이로 푸른 구리 돔이 보입니다. 닫힌 틈마다 새 둥지가 들어찼습니다.
- 제목: **옛 천문관** — 답은 언제나 절반

## observatory_dome

[옛 천문관](../02_World_and_Maps/old_observatory.md) · 그 맵에서 조건이 처음 맞는 순간 · `data/cutscenes/observatory_dome.json:1`

조건: `ob_dome_open`

- 글: 렌즈가 제자리에 맞물리고, 탑 전체가 부르르 떱니다.
- 소리: `door_open`
- 글: 돔이 갈라집니다. 묵은 둥지가 우수수 쏟아지고, [gold]빛[/gold]이 렌즈를 지나 아래층까지 떨어집니다.
- 소리: `arcane`

## olune_arrive

[올루네 사원](../02_World_and_Maps/olune_sanctum.md) · 올루네 사원에 도착하면 · `data/cutscenes/olune_arrive.json:1`

- 소리: `far_bell`
- 글: 무덤들이 물에 잠겨 있습니다. 누군가 띄워 보낸 장례 등이 비석에 부딪히고는 돌아 나갑니다.
- 제목: **올루네 사원** — 하루를 닫는 종이 열다섯 해째 울리지 않는다

## olune_goddess

[올루네 사원](../02_World_and_Maps/olune_sanctum.md) · 구역 「올루네의 지성소」에 들어서면 · `data/cutscenes/olune_goddess.json:1`

조건: 모두 꺼짐(`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced` 또는 `olune_released` 또는 `olune_given_to_king`)

- 글: 돌로 된 두 팔이 신자석을 감싸 안고 있습니다.
- 소리: `amb_dread`
- 글: 그 두 팔 끝에 [gold]여신[/gold]이 누워 있습니다. 눈이 반쯤 떠져 있습니다.
- 소리: `far_bell`
- 제목: **올루네** — 하루를 닫는 손

뒤따르는 것: [`olune_watching`](../10_World_State_and_Flags/flags_opqr.md#olune_watching) → [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover20_olune_closed`(막힘); [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover21_olune_open`; [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 화면 `mover22_olune_after`; 컷신 `olune_rest`([올루네 사원](../02_World_and_Maps/olune_sanctum.md))

## olune_rest

[올루네 사원](../02_World_and_Maps/olune_sanctum.md) · 그 맵에서 조건이 처음 맞는 순간 · `data/cutscenes/olune_rest.json:1`

조건: `olune_watching` 그리고 (`bruna_goddess_released` 또는 `olune_released`)

- 글: 돌로 된 눈꺼풀이 내려옵니다. 예배당 어디선가 코 고는 소리가 납니다.
- 소리: `far_bell`

## olune_water_e

[올루네 사원](../02_World_and_Maps/olune_sanctum.md) · 그 맵에서 조건이 처음 맞는 순간 · `data/cutscenes/olune_water_e.json:1`

조건: `os_bell_e`

- 소리: `far_bell`
- 글: 동쪽 정원의 물이 빠집니다. 물이 있던 바닥에 계단 하나가 입을 벌리고 있습니다.

## olune_water_w

[올루네 사원](../02_World_and_Maps/olune_sanctum.md) · 그 맵에서 조건이 처음 맞는 순간 · `data/cutscenes/olune_water_w.json:1`

조건: `os_bell_w`

- 소리: `far_bell`
- 글: 종소리가 물 위를 건너가자, 서쪽 정원의 물이 땅속으로 내려갑니다. 묘당으로 가는 길이 드러났습니다.

## seventh_arrive

[일곱째 관문](../02_World_and_Maps/seventh_gate.md) · 일곱째 관문에 도착하면 · `data/cutscenes/seventh_arrive.json:1`

- 글: 아무 소리도 들리지 않습니다. 굴뚝에서 나온 연기마저 그 위에 그대로 서 있습니다.
- 글: 길은 성벽 끝에서 끊기고, 집들은 그 벽 아래에 매달려 있습니다. 위로는 쇠사슬이 마을을 가로지릅니다.
- 제목: **일곱째 관문** — 열려 있었던 문

## seventh_falls

[일곱째 관문](../02_World_and_Maps/seventh_gate.md) · 그 맵에서 조건이 처음 맞는 순간 · `data/cutscenes/seventh_falls.json:1`

조건: `seventh_anchor_cut`

- 글: 쇠사슬이 [shake]웁니다.[/shake]
- 소리: `thunder`
- 글: 하늘이 손가락 한 마디만큼 내려앉습니다. 멀리서 종이 한 번 웁니다.
- 소리: `far_bell`
- 글: 광장에서 누군가 숨을 몰아쉽니다. 곧이어 또 한 사람이 따라 숨을 쉽니다.
- 제목: **내려앉은 하늘**

## seventh_rine

[일곱째 관문](../02_World_and_Maps/seventh_gate.md) · 구역 「rine_spot」에 들어서면 · `data/cutscenes/seventh_rine.json:1`

조건: 꺼짐(`seventh_anchor_cut`) 그리고 꺼짐(`torvan_daughter_woken`)

- 글: 모두가 문을 향해 뛰고 있습니다. 먼지까지 뒤꿈치에 그대로 떠 있습니다.
- 글: 그런데 한 아이만 뒤를 돌아보고 있습니다. 손을 내민 채로.

## starwreck_arrive

[별배 무덤](../02_World_and_Maps/starwreck.md) · 별배 무덤에 도착하면 · `data/cutscenes/starwreck_arrive.json:1`

- 글: 벼랑이 쩍 갈라져 있습니다. 갈라진 돌이 아직 따뜻합니다.
- 글: 갈라진 자리에 배가 한 척 박혀 있습니다. 바다까지는 걸어서 열흘 길입니다.
- 글: 갑판에 불이 켜져 있고, 누가 구령을 부르는 소리가 들립니다. 잠시 뒤 [wave]똑같은 구령[/wave]이 또 들려옵니다.
- 제목: **별배 무덤** — 마지막 한 시간이 끝나지 않는다

## vale_arrive

[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) · 잿개울 골짜기에 도착하면 · `data/cutscenes/vale_arrive.json:1`

조건: 꺼짐(`tc_prisoner`)

- 글: 그날 밤, 하늘이 한 번 [wave]꿀렁했습니다.[/wave] 아침에 보니 손등에 잿빛 반원이 있었습니다.
- 소리: `far_bell`
- 글: 숲길을 막고 마차 여러 대가 부서져 있습니다. 남자 하나가 고블린 넷과 마주 서 있습니다.
- 글: 빈자리가 많은 골짜기입니다. 굴뚝이 여섯인데 연기는 하나뿐입니다.
- 제목: **잿개울 골짜기** — 저녁이 먼저 닿은 골짜기

## vale_from_below

[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) · 잿개울 골짜기에 도착하면 · `data/cutscenes/vale_from_below.json:1`

조건: `tc_prisoner`

- 글: 계단 끝의 뚜껑문을 밀자 바깥 공기가 들어옵니다. 며칠 만입니다.
- 소리: `far_bell`
- 글: 숲길에 마차 여러 대가 부서져 있습니다. 창살 달린 마차도 한 대 있습니다. 당신이 실려 온 마차입니다.
- 글: 그 앞에서 남자 하나가 칼을 짚고 고블린 넷과 마주 서 있습니다.
- 제목: **잿개울 골짜기** — 저녁이 먼저 닿은 골짜기

## vale_hollow

[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) · 구역 「고블린 움푹 땅」에 들어서면 · `data/cutscenes/vale_hollow.json:1`

- 글: 매달아 놓은 뼈들이 바람에 부딪칩니다. 이불을 기워 만든 천이 펄럭입니다.
- 제목: **고블린 분지**

## vartan_arrive

[바르탄 영지](../02_World_and_Maps/vartan_march.md) · 바르탄 영지에 도착하면 · `data/cutscenes/vartan_arrive.json:1`

- 글: 천막이 끝도 없이 서 있습니다. 바퀴 자국은 모두 동쪽으로 오다가 여기서 끊깁니다.
- 제목: **바르탄 영지** — 빚으로 지은 집
- 글: 그 너머에 [gold]빛의 벽[/gold]이 서 있습니다. 벽은 하늘까지 닿아 있습니다.

뒤따르는 것: [`cut_vartan_arrive`](../10_World_State_and_Flags/flags_abc.md#cut_vartan_arrive) → 대화 [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md)

## vartan_border

[바르탄 영지](../02_World_and_Maps/vartan_march.md) · 구역 「황혼 경계」에 들어서면 · `data/cutscenes/vartan_border.json:1`

- 글: 가까이 다가가자 소리부터 사라집니다. 바람 소리도, 당신의 발소리도 [fade]들리지 않습니다.[/fade]
- 소리: `arcane`
- 제목: **황혼 경계** — 여기서부터 해가 지지 않는다

## vartan_tithe

[바르탄 영지](../02_World_and_Maps/vartan_march.md) · 구역 「tithe_gate」에 들어서면 · `data/cutscenes/vartan_tithe.json:1`

조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)

- 글: 밧줄 하나에 열두 사람이 묶여 있습니다. 앞사람이 걸으면 뒷사람이 끌려갑니다.
- 글: 우는 사람은 하나도 없습니다. 맨 뒤의 남자가 옆 사람에게 웃어 보입니다. 저 너머에서는 안 아프대요.
- 제목: **헌납의 밤**
