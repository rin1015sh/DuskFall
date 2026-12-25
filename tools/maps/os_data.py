import os
import json
T=lambda ko,en:{"ko":ko,"en":en}
w=json.load(open('data/monsters/wight.json'))
w.update(id='bell_keeper',name=T('종 지기','Bell Keeper'),cr=5,xp=1800,level=8,xp_category='miniboss',proficiency_bonus=3,ac=15,hp=112,source='original')
w['abilities'].update(str=18,con=17); w['saves']={'str':4,'dex':2,'con':6,'int':0,'wis':4,'cha':2}
D=lambda d,t,**k:{'type':'damage','dice':d,'damage_type':t,**k}
w['actions']=[
 {'id':'clapper_swing','name':T('종추 휘두르기','Clapper Swing'),'type':'attack','kind':'melee','bonus':7,'reach_tiles':1,'damage':[{'dice':'2d8+4','damage_type':'bludgeoning'},{'dice':'1d8','damage_type':'necrotic'}]},
 {'id':'life_drain','name':T('생명 흡수','Life Drain'),'type':'save','ability':'con','dc':14,'range_tiles':1,'targets':1,'fail':[D('2d8+4','necrotic',reduce_hp_max=True)],'replaces_attack':True},
 {'id':'tilted_toll','name':T('기울어진 종소리','Tilted Toll'),'type':'save','ability':'con','dc':14,'range_tiles':3,'recharge':'5-6','area':{'shape':'sphere','radius_tiles':3},'fail':[D('6d8','thunder')],'success':[D('6d8','thunder',scale=.5)]}]
w['multiattack']={'count':2,'actions':['clapper_swing','life_drain']}
w['skills']={'perception':4}
w['weight_kg']=95
w['art']={'image':'res://assets/actors/monsters/bone_knight.webp','doll':{'skin':'#6e6a5c','hair':'#b8b0a0','hair_style':'hair_long','eye_color':'#ffb040','eye_doll':{'white':False},'tunic':'#4a3a2c','armor':'chain_mail','weapon':'maul','cloak':'cloak_of_protection','cloak_color':'#6b5732','outfit_parts':['stole'],'accent':'#c8a868','accent2':'#d0a040','anatomy':{'skull':'gaunt','stance':{'splay':4,'neck':6}}}}
w['notes_ko']='자체 몬스터(황혼낙하 — 올루네 사원 종탑). 종 일곱 가운데 하나를 쳐서 깨운 존재. 바탕 SRD 와이트(CR 3)를 힘 18·HP 112로 키우고 종추(큰망치)와 재충전 종소리(천둥 6d8)를 더함 — 7~8레벨 4인 선택 전투용(사용자 확인 2026-12-24). 햇빛 민감은 와이트 그대로.'
json.dump(w,open('data/monsters/bell_keeper.json','w'),ensure_ascii=False,indent=2); open('data/monsters/bell_keeper.json','a').write('\n')
# 아이템
p='data/content/items.json'; s=open(p).read()
if 'olunes_little_bell' not in s:
    it={"id":"olunes_little_bell","name":T("올루네의 작은 종","Olune's Little Bell"),"category":"magic","rarity":"rare","weight_kg":0.1,"price_gp":160,"material":"metal","slot":"amulet",
     "equip":{"modifiers":[{"type":"modify","stat":"saving_throw_flat","ability":"wis","add":1}],"spells":[{"id":"sanctuary","recharge":"long","uses":1},{"id":"prayer_of_healing","recharge":"long","uses":1}]},
     "notes_ko":"지혜 내성 +1. 성역(1레벨)·치유의 기도(2레벨)를 긴 휴식마다 1회씩. 값은 같은 희귀도 목걸이(치유의 말 목걸이 160gp) 기준. 올루네 사원 종탑의 보상.","source":"original","icon":"amber_amulet"}
    i=s.rindex('\n  ]'); s=s[:i]+',\n'+'\n'.join('    '+l for l in json.dumps(it,ensure_ascii=False,indent=2).split('\n'))+s[i:]
    json.loads(s); open(p,'w').write(s)
# 대화 — 한 번 쓴 뒤로는 JSON이 원본이다(2026-12-25, 고칠 때는 tools/story/revise.py)
if os.path.exists('data/dialogues/cloister_song.json'): raise SystemExit('대화는 그대로 둠(JSON이 원본)')
def dlg(d): open('data/dialogues/%s.json'%d['id'],'w').write(json.dumps(d,ensure_ascii=False,indent=2)+'\n')
o=lambda ko,en,goto=None,**k:{"text":T(ko,en),**({"goto":goto} if goto else {}),**k}
ck=lambda sk,ab,dc,ok,no:{"check":{"ability":ab,"skill":sk,"dc":dc},"success":ok,"fail":no}
dlg({"schema":"dialogue_v1","id":"cloister_song","note_ko":"[2-14] 올루네 사원 회랑 문턱. 저녁 예배 줄을 선 채 일어선 사제들(호박 망령 6) — 브루나와 장례 노래를 부르면 전투 없이 눕는다(os_priests_rest). 종교 DC 15, 1막에서 같이 부른 적이 있으면(bruna_song_sung) 12.",
 "on_enter":{"map":"olune_sanctum","zone":"cloister_gate","npc":"bruna","requires":["bruna_in_party","!os_priests_rest"],"priority":5},
 "speaker":T("브루나 오스케","Bruna Oske"),"attitude":"friendly","start":"greet","source":"original","nodes":[
 {"id":"greet","text":T("(회랑 안뜰. 사제복을 입은 것들이 지성소를 향해 줄지어 서 있다. 저녁 예배 줄 그대로다. 브루나가 문턱에서 멈춘다.) …정원 무덤이 왜 비었나 했더니. 다들 여기 와 있었네. 예배 끝내 줄 사람을 기다리느라.","(The cloister court. Things in priests' robes stand in rows, facing the sanctum, exactly as they stood for evening prayer. Bruna stops at the threshold.) ...I wondered why the graves in the garden were empty. They all came here. Waiting for someone to end the service."),
  "options":[o("[종교] 둘이 부르면 장례라면서요. 같이 불러요.","[Religion] Sung by two, it's a funeral. You said so. Sing with me.",requires=["bruna_song_sung"],**ck("religion","int",12,"song","off")),
   o("[종교] 장례 노래를 불러요. 나도 따라 부를게요.","[Religion] Sing them the funeral song. I'll follow you.",requires=["!bruna_song_sung"],**ck("religion","int",15,"song","off")),
   o("노래로 될 일이 아니에요. 무기 들어요.","A song won't do it. Weapons up.","fight")]},
 {"id":"song","text":T("(두 목소리가 회랑 기둥 사이를 돈다. 줄 맨 앞의 하나가 고개를 숙인다. 그 옆이, 그 뒤가 숙인다. 호박빛이 하나씩 꺼지고 사제들이 제자리에 천천히 눕는다.) …하루 닫습니다. 고생들 하셨어요. 15년 동안.","(Two voices circle among the cloister pillars. At the head of the row, one of them bows. Then the one beside it, then the ones behind. One by one the amber lights go out, and the priests lie down slowly where they stood.) ...The day is closed. You've worked hard, all of you. Fifteen years of it."),
  "effects":[{"type":"pacify","faction":"os_cloister"},{"type":"set_flag","flag":"os_priests_rest"}],"end":True},
 {"id":"off","text":T("(노래가 둘째 줄에서 어긋난다. 고개들이 한꺼번에 이쪽으로 돌아온다. 호박빛 눈이다.) …괜찮아요. 우리가 틀린 게 아니에요. 너무 오래 기다린 거지. 종! 안뜰에 떨어진 종을 세워요, 종소리는 알아들을 거예요!","(The song slips on the second line. Every head turns at once. Amber eyes.) ...It's all right. We weren't wrong. They've just waited too long. The bells! Right the fallen bells in the court, they'll still know a bell!"),"end":True},
 {"id":"fight","text":T("(고개를 끄덕인다) 그럼 빨리 끝내 줍시다. 안뜰에 떨어진 종이 셋 있네요. 바로 세우면 울릴 거예요. 그 소리는 저 사람들도 알아들어요.","(He nods.) Then let's make it quick for them. There are three fallen bells in the court. Set one upright and it'll ring. That's a sound they still know."),"end":True}]})
dlg({"schema":"dialogue_v1","id":"serei_olune","note_ko":"[2-14] 지성소 문 앞의 세레이 담(serei_met_bruna·!dead_serei) — 브루나의 거울. 들어가지 못한다. 여신이 끝난 뒤에는 한마디가 달라진다.",
 "speaker":T("원장 세레이 담","Abbess Serei Dahm"),"attitude":"friendly","start":"greet","source":"original",
 "starts":[{"requires":["bruna_mantle_taken"],"node":"after_mantle"},{"requires":["bruna_goddess_released|olune_released"],"node":"after_rest"},{"requires":["bruna_voice_embraced|olune_given_to_king"],"node":"after_given"}],"nodes":[
 {"id":"greet","text":T("(원장이 지성소 문 앞에 서 있다. 손은 문고리 위에 있는데 밀지 않는다.) 잠깐 들렀어요. 금방 본원으로 돌아가야 해요. …스무 해를 닦은 종인데, 저렇게 기울어 있는 걸 보니 손이 근질거리네요.","(The abbess stands at the sanctum door, a hand on the latch. She doesn't push.) I only stopped by. I'm needed back at the House. ...Twenty years I polished those bells. Seeing them tilted like that makes my hands itch."),
  "options":[o("[브루나] 원장님도 그 목소리를 들었죠.","[Bruna] You heard that voice too.","bruna",requires=["bruna_in_party"]),
   o("왜 안 들어가요?","Why don't you go in?","door"),o("먼저 들어갈게요.","We'll go in first.","leave")]},
 {"id":"bruna","text":T("나도 들었어, 브루나. 그 목소리. 다정했지? 우리 여신은 15년 동안 한마디도 안 했는데. (웃는다. 눈은 문에서 떨어지지 않는다)","I heard it too, Bruna. That voice. It was kind, wasn't it? Our goddess hasn't said a word in fifteen years. (She smiles. Her eyes don't leave the door.)"),
  "options":[o("왜 안 들어가요?","Why don't you go in?","door"),o("…","...","leave")]},
 {"id":"door","text":T("대답할까 봐요. (한참 뒤에) 안 할까 봐 무서웠던 시절은 지났어요. 지금은 대답할까 봐 무서워요. 그럼 내가 그 사람들을 왜 세워 뒀는지 말해야 하잖아요.","In case she answers. (A long pause.) I used to be afraid she wouldn't. Now I'm afraid she will. Then I'd have to tell her why I've kept all those people standing."),
  "options":[o("먼저 들어갈게요.","We'll go in first.","leave")]},
 {"id":"leave","text":T("그래요. …안부 전해 주세요. 종 닦던 세레이라고 하면 아실 거예요.","Yes. ...Give her my regards. Tell her it's Serei, who polished the bells. She'll know."),"end":True},
 {"id":"after_rest","text":T("(손이 문고리에서 떨어져 있다.) 방금 울렸죠. 한 번. 스무 해를 닦았는데 처음 듣는 소리 같네요. …가 봐야겠어요. 우리 사람들이 깨어 있을 때 보고 싶어졌어요.","(Her hand has left the latch.) It rang just now, didn't it? Once. Twenty years I polished it, and it sounded like the first time. ...I should go. I find I want to see my people awake."),"end":True},
 {"id":"after_mantle","text":T("(브루나의 손등을 오래 본다.) 따뜻하네요, 형제님. 대답해 주는 쪽이 됐군요. …그 자리, 나는 못 앉았을 거예요. 나라면 아무도 못 보냈을 테니까.","(She looks at the back of Bruna's hand for a long time.) It's warm, brother. You've become the one who answers. ...I couldn't have sat there. I'd never have let a single one of them go."),"end":True},
 {"id":"after_given","text":T("(눈을 감고 귀를 기울인다.) 들리세요? 이제 어디서나 들려요. 크고, 다정하고. (손이 떨린다) …그런데 왜 종소리가 듣고 싶을까요.","(She closes her eyes, listening.) Do you hear it? It's everywhere now. Loud, and kind. (Her hands shake.) ...So why do I want to hear a bell?"),"end":True}]})
# 올루네: 들어서면 열린다(생물이 아니라 누운 모습 figures)
p='data/dialogues/olune_last.json'; d=json.load(open(p))
NOT=["!bruna_goddess_released","!bruna_mantle_taken","!bruna_voice_embraced","!olune_released","!olune_given_to_king"]
new={}
for k,v in d.items():
    if k in('on_enter','speaker_figure'): continue
    new[k]=v
    if k=='note_ko': new['on_enter']={"map":"olune_sanctum","zone":"sanctum_heart","requires":NOT,"priority":9,"once":False}
    if k=='speaker': new['speaker_figure']='olune'
raw=open(p).read(); ind=2
open(p,'w').write(json.dumps(new,ensure_ascii=False,indent=2)+'\n')
