"""회색귀 옛 굴 콘텐츠(월드 확장 R2): 몬스터·아이템·대화·퀘스트·조우. `python3 tools/maps/greyear_warren_story.py`"""
from content import *
R="greyear_warren"
PLANT=dict(vulnerabilities=["fire"],immunities=["poison"],condition_immunities=["poisoned","blinded"],senses={"darkvision_tiles":12})
CAP={"skin":"#6f6248","hair":"#9a3a2e","tunic":"#6f6248","skin_kind":"stone","bare":True,"eye_color":"#ffcf70","eye_doll":{"white":False},"body_mul":{"shoulder":0.9,"waist":1.25,"depth":1.2,"arm_r":1.2,"leg_r":1.35,"head_r":1.1},"anatomy":{"skull":"mushroom","hands":"fist","feet":"block","body":["rocks","spines"],"stance":{"crouch":10,"splay":12,"arms":14},"weight":"heavy"}}
monster("cap_walker","ogre",("버섯 걸음이","Cap Walker"),"자체(옛 굴). 식물 — 화염 취약. CR 3, 어깨로 밀치고 때릴 때마다 홀씨 독.",CAP,drop=("traits","multiattack"),
 creature_type="plant",size="medium",cr=3,xp=700,level=5,xp_category="combatant",ac=13,hp=62,speed_tiles=5,actions=[atk("cap_fist","버섯 주먹","Cap Fist",6,"2d6+4 bludgeoning, 1d6 poison")],multiattack={"count":2,"actions":["cap_fist"]},ai={"style":"melee","role":"brute"},**PLANT)
monster("spore_piper","dusk_mage",("홀씨 피리꾼","Spore Piper"),"자체(옛 굴). 식물 — 화염 취약. CR 3, 뒤에서 홀씨를 뿜어 중독시킨다(건강 14).",{**CAP,"hair":"#6a7a3a","skin":"#5a6246","body_mul":{"waist":0.8,"arm_r":0.9,"leg_r":0.9,"head_r":1.25},"anatomy":{"skull":"mushroom","hands":"claw","feet":"none","body":["wraith"],"weight":"float"}},drop=("traits","multiattack","spells","spellcasting","spell_slots"),
 creature_type="plant",size="medium",cr=3,xp=700,level=5,xp_category="combatant",ac=13,hp=48,speed_tiles=6,actions=[atk("spore_dart","홀씨 침","Spore Dart",6,"2d8+3 poison","ranged",1,12),atk("stalk","줄기 후려치기","Stalk Lash",5,"1d8+3 bludgeoning"),
  burst("spore_breath","홀씨 숨","Spore Breath","con",14,"3d6 poison",{"shape":"sphere","radius_tiles":2},10,"5-6",[{"type":"apply_condition","id":"poisoned","turns":1}])],ai={"style":"skirmisher","role":"caster"},**PLANT)
sh=json.load(open("data/monsters/amber_wraith.json"))["art"]["doll"]
monster("warren_shade","amber_wraith",("굴에 돌아온 망령","The Homecome Shade"),"자체(옛 굴). 바탕 호박 망령 그대로, 고블린 크기. 1막에서 죽거나 쫓겨난 회색귀가 집에 돌아온 것 — 정착시켰으면 나오지 않는다.",{**sh,"extras":["ears_big"],"tunic":"#5a4a30","body_mul":{"arm":1.1,"waist":0.8,"leg":0.7}},size="small")
monster("mother_cap","ogre",("어미버섯","The Mother Cap"),"자체 우두머리(옛 굴, 7레벨 넷). 제자리에서 움직이지 않는다. 큰 뿌리 둘을 끊으면 내리치기 주사위가 준다. 가스 찬 버섯·불에 약하다. 꿈 홀씨는 지혜 14(재충전 5-6), 전설 1.",
 {**CAP,"hair":"#a8324a","skin":"#6a5448","tunic":"#6a5448","eye_color":"#ffe0a0","body_mul":{"shoulder":1.2,"waist":1.7,"depth":1.6,"arm_r":1.4,"arm":1.3,"leg":0.5,"leg_r":1.8,"head_r":1.6},"anatomy":{"skull":"mushroom","hands":"claw","feet":"none","body":["wraith","rocks","spines"],"stance":{"splay":14,"arms":22},"weight":"heavy"}},drop=("traits",),
 creature_type="plant",size="large",cr=7,xp=2900,level=9,xp_category="miniboss",proficiency_bonus=3,ac=14,hp=168,speed_tiles=0,abilities={"str":20,"dex":6,"con":18,"int":14,"wis":16,"cha":14},saves={"str":8,"dex":-2,"con":7,"int":2,"wis":6,"cha":2},
 actions=[atk("cap_slam","갓 내리치기","Cap Slam",8,"2d8+5 bludgeoning, 1d8 poison",reach=3),atk("dream_lance","꿈의 가시","Dream Lance",7,"3d8 psychic","ranged",1,12),
  burst("dream_spores","꿈 홀씨","Dream Spores","wis",14,"3d8 psychic",{"shape":"sphere","radius_tiles":3},12,"5-6",[{"type":"apply_condition","id":"slowed","turns":1}])],
 multiattack={"count":2,"actions":["cap_slam","dream_lance"]},legendary={"count":1,"actions":["dream_lance"]},ai={"style":"melee"},**PLANT)
A=lambda **k:{"type":"advantage","side":"self","value":"advantage",**k}
M=lambda stat,add,**k:{"type":"modify","stat":stat,"add":add,**k}
SP=lambda i,r="long",n=1:{"id":i,"recharge":r,"uses":n}
book(R,"items",[
 item("spore_staff",("홀씨 지팡이","Spore Staff"),"magic","rare",420,"artene_staff","지팡이 +1, 주문 내성 DC +1. 악취 구름을 긴 휴식마다 1회. 어미버섯의 심지로 깎았다.",1.8,"wood",slot="weapon",base="quarterstaff",bonus=1,equip={"modifiers":[M("spell_save_dc",1)],"spells":[SP("stinking_cloud")]}),
 item("dreaming_cap",("꿈의 갓","The Dreaming Cap"),"magic","rare",380,"linen_hood","지혜 내성 +1, 정신 저항. 수면을 짧은 휴식마다 1회. 어미버섯을 살려 두고 꿈 하나를 준 값.",0.4,"cloth",slot="head",equip={"grants":{"resistances":["psychic"]},"modifiers":[M("saving_throw_flat",1,ability="wis")],"spells":[SP("sleep","short")]}),
 item("spore_mask",("홀씨 방독면","The Breather's Mask"),"magic","rare",340,"linen_hood","독 저항, 중독 면역. 숨구멍 갱도 끝까지 걸어간 이의 것.",0.5,"leather",slot="head",equip={"grants":{"resistances":["poison"],"condition_immunities":["poisoned"]}}),
 item("greyear_charm",("회색 귀 부적","Grey Ear Charm"),"magic","uncommon",80,"bluestone_amulet","손재주 +1, 은신 +1. 니브가 깎던 것. 뒷면에 이빨 셋(농담).",0.1,slot="amulet",equip={"skill_bonus":{"sleight_of_hand":1,"stealth":1}}),
 item("grushaks_grip",("그루샥의 악수","Grushak's Handshake"),"magic","rare",360,"drake_gloves","근력 내성 +1, 운동 +2. 맨손과 근접 무기 피해 +1. 새끼들을 옮겨 준 이에게 두목이 벗어 주었다.",0.4,"leather",slot="hands",equip={"skill_bonus":{"athletics":2},"modifiers":[M("saving_throw_flat",1,ability="str"),M("weapon_damage_flat",1)]}),
 item("spore_flask",("홀씨 병","Spore Flask"),"gear","uncommon",45,"mine_powder_pouch","던지기: 반경 2칸, 건강 DC 14 실패 시 독 3d6 + 중독 1턴.",0.3,use={"throw":{"radius":2,"save":"con","dc":14,"fail":[{"type":"damage","dice":"3d6","damage_type":"poison"},{"type":"apply_condition","id":"poisoned","turns":1}]}}),
],"회색귀 옛 굴(월드 확장 R2) 아이템")
talk("gw_grushak",("회색귀 두목 그루샥","Grushak of the Greyears"),"friendly",[
 N("greet","덤불에서 귀가 먼저 나온다. 「키 큰 친구. 할매가 그랬다. 너희가 이쪽으로 갈 거라고. 할매는 다 안다. 나는 이틀만 있다 간다. 발이 벌써 무겁다.」","A pair of ears comes out of the bushes first. \"Tall friend. Gran said you'd come this way. Gran knows everything. I can only stay two days. My feet are heavy already.\"",[
  O("「여기가 너희 옛 굴이야?」","\"Is this your old home?\"","home"),
  O("「안으로 들어가려고.」","\"We're going in.\"","way"),
  O("「위험하니 돌아가.」","\"Go home. It's dangerous here.\"","stay")]),
 N("home","「열다섯 해 전 우리 집. 버섯밭 여섯 단, 우물 하나, 새끼방 하나. 할매는 앞서 뛰었고 타브 할배는 우물에 남았다. 물 한 동이만 더 긷고 간다고.」 그루샥이 코를 훔친다. 「새끼 여덟도 남았다. 술래잡기하느라 안 들었다. 부르는 소리를.」","\"It was, fifteen years ago. Six terraces of mushrooms, one well, one nursery. Gran ran ahead. Old Tav stayed at the well. Said he'd draw one more bucket.\" Grushak wipes his nose. \"Eight little ones stayed too. They were playing tag. They didn't hear us calling.\"",[
  O("「찾으러 온 거구나.」","\"So you came for them.\"","way",fx="flag:gw_know_kids")]),
 N("way","「큰 입구는 안 좋다. 버섯이 걸어 다닌다. 원래 안 걸었다. 뒷길 있다. 남쪽 바위 뒤. 내가 밀면 열린다. 우물방으로 바로 간다.」","\"The big mouth's no good. The mushrooms walk now. They didn't use to. There's a back way, south, behind a rock. I push, it opens. Goes straight to the well room.\"",[
  O("「앞장서 줘.」","\"Lead the way.\"",fx="flag:gw_shortcut_open flag:gw_grushak_guides flag:gw_know_kids end"),
  O("「우리는 정면으로 갈게. 너는 우물방에서 기다려.」","\"We'll take the front. You wait at the well.\"",fx="flag:gw_grushak_guides flag:gw_know_kids end")]),
 N("stay","「안 간다. 할매한테 전할 말 받아 왔다. 타브 할배한테. 외웠다. 잊어버리면 할매가 나를 저주한다. 다정하게.」","\"No. Gran gave me words to carry to old Tav. I learned them by heart. If I forget, she'll curse me. Kindly.\"",[
  O("「그럼 같이 가자.」","\"Then come with us.\"","way")])],note="1막에서 회색귀를 정착시켰을 때만. 지름길을 열어 준다.")
talk("gw_grushak_well",("회색귀 두목 그루샥","Grushak of the Greyears"),"friendly",[
 N("greet","그루샥이 굳은 노인 옆에 쪼그려 앉아 있다. 두레박을 들여다본다. 「물이 아직 차다. 할배, 물 아직 차요.」","Grushak squats beside the frozen old goblin and peers into the bucket. \"Water's still cold. Grandda, it's still cold.\"",[
  O("「할머니 말씀을 전해 드려.」","\"Tell him what Gran said.\"","words",req="!gw_brother_told"),
  O("「새끼들을 옮길 수 있을까?」","\"Could we carry the little ones out?\"","carry",req="gw_know_kids !gw_kids_moved"),
  O("「왕도로 가는 길을 아니?」","\"Do you know a way into the capital?\"","map",req="!greyear_tunnel_map"),
  O("「곧 돌아올게.」","\"We'll be back soon.\"",fx="end")]),
 N("words","그루샥이 일어서서 가슴을 편다. 외운 것을 한 번에 쏟는다. 「할매가 그랬다. 버섯 많이 길러 놨다고. 지붕 샌다고. 네가 고치라고. 물은 됐으니 그만 긷고 오라고.」 숨을 쉰다. 「끝.」 노인은 대답하지 않는다. 두레박의 물이 한 번 흔들린다. 그루샥은 그것을 대답으로 친다.","Grushak stands up straight and lets it all out in one breath. \"Gran says she's grown plenty of mushrooms. Says the roof leaks. Says you're to fix it. Says never mind the water, stop hauling and come on.\" He breathes. \"That's all.\" The old goblin doesn't answer. The water in the bucket trembles once. Grushak decides that counts.",[
  O("「들으셨을 거야.」","\"I think he heard.\"","map",fx="flag:gw_brother_told xp:80")]),
 N("map","「할매가 젊어서 왕도에 훔치러 다녔다. 물길로. 그려 줬다. 물 관리청 밑에서 네모난 탑까지. 버섯 그림은 여기서 쉬었다는 뜻. 너 가져라. 나는 왕도 안 간다. 거기 고블린 없다. 맛없다.」","\"Gran used to go thieving in the capital when she was young. By the water. She drew it for me, from under the Water Office to the square tower. A mushroom means she rested there. You have it. I won't go to the capital. No goblins there. No good food.\"",[
  O("지도를 받는다.","Take the map.","greet2",fx="flag:greyear_tunnel_map")]),
 N("greet2","그루샥이 다시 노인 옆에 앉는다. 이번에는 등을 기댄다.","Grushak sits back down beside the old goblin, leaning against him this time.",[
  O("「새끼들을 옮길 수 있을까?」","\"Could we carry the little ones out?\"","carry",req="gw_know_kids !gw_kids_moved"),
  O("「곧 돌아올게.」","\"We'll be back soon.\"",fx="end")]),
 N("carry","「뿌리가 잡고 있다. 억지로 떼면 발목 부러진다. 마디가 셋이다. 셋 다 끊으면 놓는다. 그럼 내가 업는다. 여덟 번 왔다 갔다. 할 수 있다.」","\"The roots have them. Pull and the ankles snap. There are three knots. Cut all three and they'll let go. Then I carry them. Eight trips. I can do it.\"",[
  O("「끊었어. 옮기자.」","\"They're cut. Let's move them.\"","moved",req="gw_roots_cut"),
  O("「끊고 올게.」","\"We'll cut them.\"",fx="flag:gw_know_kids end")]),
 N("moved","여덟 번. 그루샥은 한 번도 쉬지 않는다. 마지막 아이를 내려놓고 줄을 세운다. 술래를 맨 앞에. 도망가는 애들을 뒤에. 「깨면 이어서 해야 하니까.」 그가 장갑을 벗어 내민다. 「할매가 그랬다. 빚지면 제일 좋은 걸 주라고.」","Eight trips. Grushak doesn't rest once. He sets down the last child and arranges them in a line, the one who's 'it' in front, the runners behind. \"So they can pick up where they stopped.\" He pulls off his gloves and holds them out. \"Gran says if you owe, you give the best thing you've got.\"",[
  O("장갑을 받는다.","Take the gloves.",fx="flag:gw_kids_moved give:grushaks_grip xp:120 end")]),
 N("done","「버섯 냄새가 바뀌었다. 집 냄새다.」 그루샥이 코를 킁킁거린다. 「이틀 됐다. 나 간다. 할매한테 다 말한다. 과장해서.」","\"The mushrooms smell different. Like home.\" Grushak sniffs. \"That's two days. I'm off. I'll tell Gran everything. I'll exaggerate.\"",[
  O("「조심해서 가.」","\"Safe travels.\"",fx="flag:gw_grushak_home end")])],
 starts=[("gw_kids_moved gw_mother_burned|gw_mother_asleep|gw_mother_spared","done")],note="우물방. 니브의 말·하수로 지도·새끼 옮기기(뿌리 마디 셋).",
 after=[("bruna","「여덟 번을 다 업었어요. 한 명도 끌지 않고요.」","\"He carried all eight. He didn't drag a single one.\"","gw_kids_moved")])
talk("gw_pib",("잠든 채 걷는 핍","Pib, Who Walks Asleep"),"indifferent",[
 N("greet","여덟 가운데 하나가 눈을 감은 채 돌아선다. 발목의 뿌리가 길게 늘어난다. 「…술래야? 나 안 숨었어. 엄마가 노래해서 못 숨었어.」","One of the eight turns around with her eyes shut, the root at her ankle stretching out behind. \"...Are you 'it'? I didn't hide. Mama was singing, so I couldn't hide.\"",[
  O("「엄마가 누구니?」","\"Who's Mama?\"","mama"),
  O("「넌 어떻게 말을 하니?」","\"How is it you can talk?\"","talk"),
  O("(뿌리를 끊었다) 「가자. 우물방으로.」","(The roots are cut) \"Come on. To the well room.\"","carry",req="gw_roots_cut"),
  O("「계속 자렴.」","\"Go back to sleep.\"",fx="flag:gw_know_kids end")]),
 N("mama","「갓 쓴 엄마. 저 아래. 우리 꿈을 먹어. 맛있대. 대신 안 아프게 해 준대. 안 늙게 해 준대.」 아이가 손가락을 꼽는다. 「꿈이 이제 세 개밖에 안 남았어. 술래잡기 꿈이랑, 버섯죽 꿈이랑, 할매 꿈.」","\"Mama with the cap. Down there. She eats our dreams. She says they're good. She says it won't hurt, and we won't get old.\" The child counts on her fingers. \"There are only three left. The tag dream, the mushroom porridge dream, and the Gran dream.\"",[
  O("「꿈이 다 없어지면 어떻게 되니?」","\"What happens when they're all gone?\"","gone",fx="flag:gw_heard_mother flag:gw_know_kids")]),
 N("gone","핍은 오래 생각한다. 감은 눈꺼풀 밑에서 눈이 움직인다. 「몰라. 저기 버섯 걸어 다니는 거 봤지? 걔들도 옛날에 꿈이 있었대.」","Pib thinks for a long time. Her eyes move beneath the lids. \"Don't know. Did you see the mushrooms walking about? Mama says they used to have dreams too.\"",[
  O("「…데리러 올게.」","\"...We'll come back for you.\"",fx="flag:gw_dreams_running_out end")]),
 N("talk","「제일 작아서. 뿌리가 나한테는 반만 감겼어. 그래서 반만 자.」","\"I'm the smallest. The roots only went halfway round me. So I'm only half asleep.\"",[
  O("「엄마가 누구니?」","\"Who's Mama?\"","mama"),O("「계속 자렴.」","\"Go back to sleep.\"",fx="flag:gw_know_kids end")]),
 N("carry","아이는 생각보다 가볍다. 하나씩 안아 나른다. 여덟 번째는 핍이다. 제 발로 걷겠다고 우긴다. 눈은 여전히 감은 채다. 「엄마가 울어. 근데 이제 작게 들려.」","The child weighs less than you expected. You carry them out one at a time. The eighth is Pib, who insists on walking, eyes still shut. \"Mama's crying. But it's quieter now.\"",[
  O("우물방에 줄을 세워 눕힌다.","Lay them out in a row by the well.",fx="flag:gw_kids_moved xp:120 give:potion_of_greater_healing end")])],note="굳은 새끼 여덟 가운데 반만 잠든 아이. 정착 갈래가 아니어도 새끼들을 옮길 수 있다.")
talk("gw_pib_after",("핍","Pib"),"friendly",[
 N("greet","핍이 우물가에 앉아 발을 흔든다. 눈은 반쯤 떴다. 「다른 애들은 아직 자. 해가 지면 깰 거래. 두레박 할배가 꿈에서 그랬어.」","Pib sits on the edge of the well, swinging her feet, eyes half open. \"The others are still asleep. They'll wake when the sun goes down. The bucket grandda told me in a dream.\"",[
  O("「해가 지면 꼭 깰 거야.」","\"They'll wake. I promise.\"",fx="end"),
  O("「엄마 노래가 아직 들리니?」","\"Can you still hear Mama singing?\"","song")]),
 N("song","「아니. 대신 배고파. 꿈에서는 배 안 고팠는데.」 아이는 그게 좋은 일이라는 듯 말한다.","\"No. I'm hungry, though. I was never hungry in the dream.\" She says it as if it were good news.",[
  O("먹을 것을 나눠 준다.","Share some food.",fx="end")])])
talk("gw_mother",("어미버섯","The Mother Cap"),"hostile",[
 N("greet","굴 가운데 붉은 갓이 숨을 쉰다. 목소리는 귀가 아니라 꿈에서 들린다. 니브를 닮은 목소리, 아이 목소리, 당신이 아는 누군가의 목소리. 「깨어 있는 것들이구나. 오랜만이야. 깨어 있는 꿈은 맛이 세지.」","In the middle of the cavern a red cap breathes. The voice comes not to your ears but to your dreams. It sounds like Niv, then like a child, then like someone you know. \"Waking ones. It's been so long. Waking dreams have such a strong taste.\"",[
  O("「새끼들을 왜 붙들고 있지?」","\"Why are you holding on to the children?\"","why"),
  O("「새끼들은 이미 데려갔다.」","\"The children are already gone.\"","gone",req="gw_kids_moved"),
  O("불을 켠다.","Light a flame.","fight")]),
 N("why","「너희 왕의 저녁이 저 애들을 바스러뜨리려 했어. 나는 뿌리를 감았지. 열다섯 해 동안 귀털 하나 안 상했어. 그 대신 꿈을 조금 먹었고. 공정하지 않니? 너희가 나를 태우면 저 애들은 오늘부터 닳기 시작해.」 거짓말이 아니다. 전부를 말한 것도 아니다.","\"The evening of your king would have crumbled them. I wound my roots around them. Fifteen years, and not a hair on their ears is harmed. In return I ate a few dreams. Isn't that fair? Burn me, and they begin to wear away today.\" It isn't a lie. It isn't all of it, either.",[
  O("「꿈이 셋밖에 안 남았다던데.」","\"The child says there are only three dreams left.\"","three",req="gw_dreams_running_out"),
  O("「그럼 계속 지켜라. 대신 내 꿈 하나를 두고 가겠다.」","\"Then keep them safe. I'll leave you one of my own dreams.\"","spare"),
  O("「새끼들을 놓아라.」","\"Let them go.\"",ck="cha intimidation 17 sleep fight"),
  O("「끝내자.」","\"Let's end this.\"","fight")]),
 N("three","숨이 멎는다. 처음으로. 「…그래. 셋. 그다음엔 걷게 되겠지. 저 바깥 것들처럼. 나도 처음엔 이러려던 게 아니야. 배가 고팠고, 저 애들은 따뜻했어.」","The breathing stops, for the first time. \"...Yes. Three. After that they'll walk, like the ones outside. I never meant it to come to this. I was hungry, and they were warm.\"",[
  O("(자연) 「홀씨로 돌아가 자라. 겨울을 나는 버섯처럼.」","(Nature) \"Go back to spores and sleep, the way mushrooms wait out the winter.\"",ck="int nature 14 sleep fight"),
  O("「내 꿈을 하나 주지. 저 셋은 남겨 둬.」","\"Take one of mine, and leave them their three.\"","spare"),
  O("「그러니까 끝내야 한다.」","\"That's why this has to end.\"","fight")]),
 N("gone","「알아. 발끝이 시리더라.」 갓이 조금 처진다. 「그럼 이제 나와 배고픔뿐이네. 너희 넷은 얼마나 꿀까.」","\"I know. My toes went cold.\" The cap droops a little. \"So it's only me and the hunger now. I wonder how much the four of you dream.\"",[
  O("(자연) 「아이들이 없으니 버틸 이유도 없다. 홀씨로 돌아가 자라.」","(Nature) \"With the children gone, you've no reason to hold on. Go back to spores. Sleep.\"",ck="int nature 13 sleep fight"),
  O("(설득) 「지켜 준 건 고맙다. 이제 쉬어라.」","(Persuasion) \"Thank you for keeping them. You can rest now.\"",ck="cha persuasion 14 sleep fight"),
  O("「넷 다 사양하지.」","\"You'll get nothing from us.\"","fight")]),
 N("sleep","붉은 갓이 천천히 닫힌다. 주름 사이에서 홀씨가 쏟아져 바닥에 눈처럼 쌓인다. 아이 목소리로 한 번 웃고, 굴이 조용해진다. 가운데 단단한 심지 하나가 남는다.","The red cap slowly folds shut. Spores pour from its gills and settle like snow. It laughs once in a child's voice, and the cavern goes quiet. A single hard stalk is left standing at the center.",[
  O("심지를 거둔다.","Take the stalk.",fx="pacify:gw_mother flag:gw_mother_asleep give:spore_staff xp:150 end")]),
 N("spare","무엇을 줄지 고를 수는 없다. 가느다란 뿌리가 이마에 닿았다 떨어진다. 무언가 하나가 비었다. 따뜻한 것이었다는 것만 안다. 「…맛있어라. 열 해는 가겠다.」 갓 하나가 툭 떨어져 발치로 굴러 온다.","You don't get to choose which. A thin root touches your forehead and draws away. Something is missing. All you know is that it was warm. \"...Oh, that's good. That will last me ten years.\" A small cap drops with a soft thud and rolls to your feet.",[
  O("갓을 집어 든다.","Pick up the cap.",fx="pacify:gw_mother flag:gw_mother_spared give:dreaming_cap xp:150 end")]),
 N("full","「열 해. 약속은 지켜.」 갓이 숨 쉬는 박자가 느긋해졌다.","\"Ten years. I keep my word.\" The cap breathes more slowly now.",[
  O("돌아선다.","Turn away.",fx="end"),O("「마음이 바뀌었다.」 불을 켠다.","\"I've changed my mind.\" Light a flame.","fight")]),
 N("fight","천장의 홀씨주머니가 한꺼번에 열린다. 「그럼 전부 두고 가.」","Every spore sac on the ceiling opens at once. \"Then leave me all of them.\"",fx="hostile:gw_mother end")],
 starts=[("gw_mother_spared","full")],note="우두머리. 재움(심지 → 지팡이)·살려 둠(꿈 하나 → 갓)·태움(싸움).",on_enter={"map":R,"zone":"mother_cap","npc":"mother_cap","requires":["!gw_mother_asleep","!gw_mother_spared","!gw_mother_burned"]},
 after=[("isern","「방금 무엇을 잃었는지 기억나나요? …그렇군요. 적어 두었어야 했는데.」","\"Do you remember what you just lost? ...I see. I should have written it down.\"","gw_mother_spared"),("iren","「굶주린 것이 다 악한 것은 아니지. 그래도 재워 줘서 다행이야.」","\"Not every hungry thing is wicked. Still, I'm glad you let it sleep.\"","gw_mother_asleep")])
q=json.load(open("data/content/quests.json"))
if any(x["id"]=="sq_greyear_warren" for x in q["quests"]):  # 옛 일지(맵 없이 글만 있던 것)는 지역 파일로 옮긴다
    t=open("data/content/quests.json").read(); i=t.index('"id": "sq_greyear_warren"'); a=t.rindex("{",0,i); _,e=json.JSONDecoder().raw_decode(t[a:]); b=a+e
    while t[b] in ", \n": b+=1
    if t[b]=="]": a=t.rindex(",",0,a); b=b; t=t[:a]+"\n  "+t[b:]
    else: t=t[:a]+t[b:]
    json.loads(t); open("data/content/quests.json","w").write(t)
book(R,"quests",[
 quest("sq_greyear_warren",("회색귀의 옛 굴","The Old Greyear Warren"),("니브 할매가 말한 해 지는 쪽의 버섯굴. 경계 안에 있다.","The mushroom warren Gran Niv spoke of, toward the sunset. It lies inside the border."),["map greyear_warren","tag gw_prints"],[
  ("resettled","flag gw_grushak_guides & flag gw_shortcut_open","정착한 회색귀의 두목 그루샥이 지름길을 열어 주었다.","Grushak of the resettled Greyears opened the shortcut for us."),
  ("grushak_waits","flag gw_grushak_guides & !flag gw_shortcut_open","그루샥은 뒷길로 먼저 가서 우물방에서 기다린다. 우리는 큰 입구로 들어간다.","Grushak went ahead by the back way and waits at the well. We take the big mouth."),
  ("starved","tag gw_starved","굴 입구 스무 걸음 앞에 회색귀 셋이 굶어 쓰러져 있었다. 우리가 내쫓은 이들이다.","Three Greyears lay starved twenty paces from home. We had driven them out."),
  ("frozen","flag found_greyears_frozen","니브 할매의 무리는 저녁의 집 쉼터에 굳어 있었다.","Gran Niv's band stood frozen in the House's sanctuary."),
  ("brother","tag gw_brother_seen","우물가에 니브의 동생 타브가 두레박을 든 채 굳어 있다.","Niv's brother Tav stands frozen at the well, bucket in hand."),
  ("map","flag greyear_tunnel_map","니브가 그린 칼레단 물길을 얻었다. 물 관리청 밑에서 해시계탑까지 이어진다.","We have Niv's drawing of the Calledan waterways, from beneath the Water Office to the Gnomon."),
  ("end_resettled","flag gw_brother_told","그루샥이 굳은 할배에게 할매의 말을 전했다.","Grushak passed Gran's words to old Tav.",1),
  ("cleared","zone warren","옛 굴이 조용해졌다.","The old warren is quiet.",1),
  ("end_sold","tag gw_claw_read","벽에 니브의 손톱 글씨가 있다. 「돌아온다. 다정하게 저주하러.」","On the wall, Niv's claw-marks: \"We'll be back. To curse you, kindly.\"",1)]),
 quest("sq_mother_cap",("어미버섯","The Mother Cap"),("굳은 새끼 여덟이 열다섯 해 동안 하나도 닳지 않았다. 무언가 그 꿈을 먹고 있다.","Eight frozen children haven't worn at all in fifteen years. Something is eating their dreams."),["tag gw_know_kids","flag gw_know_kids","flag gw_heard_mother","flag gw_kids_moved","flag gw_mother_burned","flag gw_mother_asleep","flag gw_mother_spared"],[
  ("kids","flag gw_know_kids","새끼들의 발목마다 버섯 뿌리가 감겨 있다.","Mushroom roots circle the children's ankles."),
  ("three","flag gw_dreams_running_out","남은 꿈은 셋. 다 먹히면 저 걸어 다니는 버섯이 된다.","Three dreams are left. When they are gone, the children will become the things that walk."),
  ("roots","flag gw_roots_cut","뿌리 마디 셋을 끊었다. 이제 새끼들을 옮길 수 있다.","We cut the three root knots. The children can be moved now."),
  ("moved","flag gw_kids_moved","새끼 여덟을 우물방으로 옮겼다.","We carried all eight children to the well room."),
  ("asleep","flag gw_mother_asleep","어미버섯이 홀씨로 돌아가 잠들었다.","The Mother Cap went back to spores and slept.",1),
  ("spared","flag gw_mother_spared","꿈 하나를 주고 어미버섯에게 새끼들을 맡겼다.","We gave up a dream and left the children in the Mother Cap's keeping.",1),
  ("burned_safe","flag gw_mother_burned & flag gw_kids_moved","새끼들을 옮긴 뒤 어미버섯을 쓰러뜨렸다.","We moved the children, then brought the Mother Cap down.",1),
  ("burned_lost","flag gw_mother_burned & !flag gw_kids_moved","어미버섯을 쓰러뜨렸다. 뿌리가 마르고, 새끼들이 닳기 시작했다.","We brought the Mother Cap down. The roots withered, and the children began to wear.",1)])],"옛 굴 서브퀘스트 둘")
book(R,"encounters",[
 {"id":"gw_mother","map":R,"zone":"mother_cap","source":"original","waves":[
  {"round":2,"min":"normal","caller":"mother_cap","sign":T("벽의 버섯 하나가 뿌리를 뽑는다","A mushroom on the wall is pulling up its roots"),"text":T("버섯 걸음이가 일어선다","A cap walker rises"),"foes":[{"monster":"cap_walker","cell":[319,21]}]},
 ]},
 {"id":"gw_warren","map":R,"zone":"warren","source":"original","waves":[{"round":3,"min":"hard","sign":T("아래 단의 버섯이 돌아선다","The mushrooms on the lower terrace turn"),"text":T("버섯 걸음이가 단을 오른다","A cap walker climbs the terrace"),"foes":[{"monster":"cap_walker","cell":[122,29]}]}]}],"옛 굴 조우 보탬 — 증원")
