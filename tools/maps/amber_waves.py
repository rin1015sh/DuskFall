"""호박 평원 — 굳은 바다 같은 밀밭(2026-12-24). 맵 JSON을 직접 고친다(원본 = data/maps/amber_fields.json). 다시 돌려도 결과가 같다."""
from base import *
from math import sin
F='data/maps/amber_fields.json'; d=json.load(open(F)); a=d['art']; TAG='[밀바다]'
L0=[l for l in d['layers'] if not l.get('note_ko','').startswith(TAG)]
# ── 부서지다 굳은 밀 파도: 마루(높이 4)는 걷는 능선, 남쪽은 두 단 절벽 ──
WAVES=[("ridge_w",47,68,lambda x:49+2.2*sin((x-47)*.24),1.15),("ridge_e",75,90,lambda x:46-3.4*(x-75)/15+sin((x-75)*.5),1.25),
 ("low_w",28,39,lambda x:59+1.2*sin((x-28)*.4),.8),("mid",48,61,lambda x:57.5+1.6*sin((x-48)*.3+2),1.0),("mid_e",76,87,lambda x:56.5+1.3*sin((x-76)*.4+1),1.0),
 ("south",83,100,lambda x:89+1.8*sin((x-83)*.3),1.1),("mill",29,37,lambda x:84+.9*sin((x-29)*.5),.75)]
new=[]; mv=[]; busy=set()
for i,x0,x1,f,h in WAVES:
    y={x:round(f(x)) for x in range(x0,x1+1)}; x=x0
    while x<=x1:
        e=x
        while e<x1 and y[e+1]==y[x]: e+=1
        c=y[x]
        new+=[{"type":"region","note_ko":TAG+" 파도 등 "+i,"points":R(x-(x==x0),c-2,e+(e==x1),c),"height":3,"wobble":0,"material":"earth","floor":"ground_meadow","edge":"none"},
              {"type":"region","note_ko":TAG+" 파도 마루 "+i,"points":R(x,c-1,e,c),"height":4,"wobble":0,"material":"earth","floor":"ground_meadow","edge":"none"}]
        busy|={(u,v) for u in range(x-1,e+2) for v in range(c-3,c+2)}
        x=e+1
    pts=[[x0-1-.5-x0,y[x0]+1-y[x0]-.5]]+[[x-x0,y[x]-y[x0]+.5] for x in range(x0,x1+1)]+[[x1+1.5-x0,y[x1]-y[x0]+.5]]
    mv.append({"id":"wave_"+i,"kind":"custom","file":"field_mesh","fn":"wave","cell":[x0,y[x0]],"y":0.0,"pts":pts,"h":h,"seed":len(mv)+3})
# ── 가라앉은 밭고랑 길(빚 매복 북쪽을 어둑하게 지난다) ──
FUR=[[26,79],[36,80.5],[46,80],[56,81],[60,88],[61,98]]
new+=[{"type":"path","note_ko":TAG+" 깊은 밭고랑","points":FUR,"width":2.4,"height":1,"material":"earth","floor":"street_rutted","grade":False}]
FIELDS=[[[45,61],[63,60],[65,68],[43,68]],[[72,60],[89,59],[90,65],[70,66]],[[27,62],[40,61],[40,68],[28,68]],[[82,92],[101,92],[102,98],[84,98]],[[48,34],[56,35],[66,45],[50,45]],[[24,44],[38,44],[38,55],[34,55]]]
new=[{"type":"region","note_ko":TAG+" 갈린 밭","points":q,"wobble":1.4,"material":"earth","floor":"street_rutted","edge":"none"} for q in FIELDS]+new
# ── 굳은 강 밑 길 ──
MX,MY_,MW,MH=206,2,50,34
ROOMS=[[[2,4],[12,3],[14,9],[9,13],[3,11]],[[11,7],[20,9],[27,13],[26,18],[17,14],[10,11]],[[22,12],[32,11],[36,16],[34,23],[25,24],[21,18]],[[32,20],[40,22],[46,25],[46,30],[38,30],[31,24]],[[33,13],[38,7],[37,3],[45,3],[46,9],[42,11],[36,18]]]
CAVE=cave(d,TAG,'river_under',T("굳은 강 밑","Under the Still River"),[MX,MY_,MW,MH],ROOMS,160,140,dark=False)
m_=lambda x,y:[MX+x,MY_+y]
MP=[P("boat","wreck",*m_(28,15)),P("bones","ribcage",*m_(31,21)),P("crystal","red_small",*m_(24,20)),P("crystal","red_large",*m_(34,18)),P("crystal","red_small",*m_(18,11)),P("bucket","tipped",*m_(6,5)) if 'tipped' in kit.get('bucket',{}).get('variants',{}) else P("crate","broken",*m_(6,5)),
 P("sack","full",*m_(43,28)),P("barrel","intact",*m_(44,28)),P("crystal","red_large",*m_(40,5)),P("rubble","large",*m_(38,10)),P("bedroll","used",*m_(5,9)),P("reed_thorn","sparse",*m_(9,6)),P("reed_thorn","trampled",*m_(15,10))]
MO=[chest("river_chest",m_(26,21),15,{"gold":85,"potion_of_greater_healing":1}),crate("river_crate",m_(12,8),{"gold":14,"oil_flask":1})]
ML=[L("river_glow_%d"%k,*m_(x,y),2,4) for k,(x,y) in enumerate([(7,7),(18,12),(29,17),(39,25),(41,7)])]
ME=[ex("river_ceiling",m_(30,18),"int","nature",10,T("강의 배","The Belly of the River"),
  T("머리 위가 강이다. 물고기 그림자 하나가 지느러미를 편 채 걸려 있다. 손을 뻗으면 닿을 높이인데 손끝이 젖지 않는다. 물이 떨어질 순간을 아직 못 만났다.","The river is overhead. The shadow of a fish hangs in it with its fins spread. You could reach up and touch it, and your fingers would come away dry. The water hasn't yet arrived at the moment when it falls."),
  T("머리 위가 강이다. 물고기 그림자 하나가 지느러미를 편 채 걸려 있다.","The river is overhead. The shadow of a fish hangs in it with its fins spread.")),
 ex("river_bed_note",m_(5,8),"int","investigation",10,T("강바닥의 잠자리","A Bed on the Riverbed"),
  T("방앗간 일꾼의 잠자리다. 벽에 금이 열일곱 줄. 고요골 저장고까지 파 들어간 길이 그의 솜씨다. 마지막 줄 옆에 적었다. ‘거기 사람들은 배고프단 말을 안 한다. 이상하다.’","A mill hand slept here. Seventeen marks on the wall. The tunnel to the cellar at Stillvale is their work. Beside the last mark: 'People there never say they're hungry. Something's wrong.'"),
  T("방앗간 일꾼의 잠자리다. 벽에 금이 열일곱 줄.","A mill hand slept here. Seventeen marks on the wall."))]
Z=zones_of(d['houses'],160,140,d['floors']); at=lambda h,k,c:[Z[(h,k)][0]+c[0],Z[(h,k)][1]+c[1]]
MILL=[21,104]; CRAT=[124,47]
d['links']=[{"a":MILL,"b":m_(4,6),"kind":"cave","name":T("마른 강둑 구멍으로","Into the hole in the bank"),"name_b":T("강둑으로 올라가기","Up to the bank"),"art_a":"pit_trap.empty","art_b":"stairs_up.worn"},
 {"a":m_(44,26),"b":at('stillvale_low',-1,[4,4]),"kind":"stairs","name":T("고요골 저장고로","Into the cellar at Stillvale"),"name_b":T("자루 뒤 구멍으로","Into the hole behind the sacks")},
 {"a":CRAT,"b":m_(42,5),"kind":"cave","name":T("녹아내린 틈으로","Into the melted crack"),"name_b":T("해 구덩이로 올라가기","Up into the crater"),"art_a":"pit_trap.empty","art_b":"stairs_up.worn"}]
d['zones']=[z for z in d['zones'] if z['id'] not in('river_under','wave_ridge')]+[{"id":"river_under","points":R(MX,MY_,MX+MW-1,MY_+MH-1)}]
d['discoveries']=[x for x in d['discoveries'] if x['zone']!='river_under']+[{"zone":"river_under","size":"small","name":T("굳은 강 밑","Under the Still River")}]
MID={o['id'] for o in MO+ME}|{l['id'] for l in ML}
# ── 뒤집힌 배 야영지 · 떨어진 해 ──
SUN=(113,45)
HULLS=[("a",73,8,6.4,2.8,2.0,1),("b",90,9,6.0,2.6,1.9,0),("c",68,20,5.6,2.6,1.8,1),("d",96,18,5.6,2.6,1.8,0)]
BIG=(81,4,12.0,4.0,3.0)
def rect(x,y,l,w): return {(u,v) for u in range(round(x-l/2+.5),round(x+l/2+.5)) for v in range(round(y-w/2+.5),round(y+w/2+.5))}
hb=set().union(*[rect(x,y,l,w) for _,x,y,l,w,_h,_l in HULLS]); big=rect(BIG[0],BIG[1],BIG[2],BIG[3]); hb|=big
sun={(x,y) for x in range(SUN[0]-2,SUN[0]+3) for y in range(SUN[1]-1,SUN[1]+2)}
for i,x,y,l,w,h,s in HULLS: mv.append({"id":"boat_"+i,"kind":"custom","file":"field_mesh","fn":"hull","cell":[x,y],"y":0.0,"len":l,"w":w,"h":h,"seed":x,"lit":bool(s)})
mv+=[{"id":"boat_big","kind":"custom","file":"field_mesh","fn":"hull","cell":[BIG[0],BIG[1]],"y":0.0,"len":BIG[2],"w":BIG[3],"h":BIG[4],"seed":5,"lit":True},
 {"id":"fallen_sun","kind":"custom","file":"field_mesh","fn":"sunfall","cell":list(SUN),"y":0.0,"r":2.3,"seed":9},
 {"id":"sun_pillar","kind":"shaft","cell":[SUN[0],SUN[1]],"y":1.4,"top":18.0,"w0":3.4,"w1":1.6,"col":[1.0,0.74,0.34,0.3]},
 {"id":"birds_a","kind":"custom","file":"field_mesh","fn":"flock","cell":[62,66],"y":0.0,"n":38,"w":11.0,"h":3.4,"seed":4},
 {"id":"birds_b","kind":"custom","file":"field_mesh","fn":"flock","cell":[33,74],"y":0.0,"n":26,"w":8.0,"h":3.0,"seed":8}]
mv+=[{"kind":"shaft","cell":m_(x,y),"y":0.0,"top":6.0,"lean":1.2,"w0":.8,"w1":2.2,"col":[1.0,0.72,0.36,0.2]} for x,y in((7,7),(29,17),(39,25))]
d['movers']=mv
# ── 층 순서: 파도는 길보다 먼저, 흩뿌리는 것은 굴 뒤 ──
i=next(k for k,l in enumerate(L0) if l['type']=='path')
for l in L0:
    if l['type']=='scatter': l['avoid_floors']=sorted(set(l.get('avoid_floors',[]))|{'street_gravel'})
CLR=[{"type":"flags","note_ko":TAG+" 굴 입구 치움","points":R(c[0]-1,c[1]-1,c[0]+1,c[1]+1),"flags":["impassable"],"remove":True} for c in(MILL,CRAT)]
d['layers']=L0[:i]+new+[l for l in L0[i:] if l['type']!='scatter']+CAVE+[l for l in L0[i:] if l['type']=='scatter']+CLR
# ── 소품·물체 ──
d['objects']=[o for o in d['objects'] if o['id'] not in MID]+MO
d['light_sources']=[o for o in d['light_sources'] if o['id'] not in MID|{'sun_core'}]+ML+[L('sun_core',SUN[0],SUN[1],1,1)]
CAMP=ex("camp_boats",[80,9],"int","history",10,T("언덕 위의 배","Boats on a Hill"),
 T("강배 다섯 척이다. 물이 멈춘 날 강에 박혀 있던 것을 재망토가 언덕까지 끌어 올렸다. 뱃전에 옛 이름이 남아 있다. ‘내일’, ‘모레’, ‘다음 봄’.","Five river boats. They were stuck fast the day the water stopped, and the Ashcloaks dragged them up here. The old names are still on the bows: Tomorrow. The Day After. Next Spring."),
 T("강배 다섯 척이다. 물이 멈춘 날 강에 박혀 있던 것을 재망토가 언덕까지 끌어 올렸다.","Five river boats. They were stuck fast the day the water stopped, and the Ashcloaks dragged them up here."))
WAVE=ex("wave_look",[58,53],"int","nature",12,T("멈춘 파도","The Wave That Stopped"),
 T("바람이 밀밭을 눕히던 그대로 굳었다. 이삭 하나를 꺾으면 유리처럼 부러지고, 부러진 자리에서 십오 년 전 여름 냄새가 난다.","The wind was laying the wheat flat, and it set that way. Snap off an ear and it breaks like glass. The break smells of summer, fifteen years ago."),
 T("바람이 밀밭을 눕히던 그대로 굳었다.","The wind was laying the wheat flat, and it set that way."))
d['examines']=[e for e in d['examines'] if e['id'] not in MID|{'camp_boats','wave_look'}]+ME+[CAMP,WAVE]
lk={tuple(l[k]) for l in d['links'] for k in 'ab'}
fur={(x,y) for p,q in zip(FUR,FUR[1:]) for t in range(21) for x in range(int(p[0]+(q[0]-p[0])*t/20)-1,int(p[0]+(q[0]-p[0])*t/20)+2) for y in range(int(p[1]+(q[1]-p[1])*t/20)-1,int(p[1]+(q[1]-p[1])*t/20)+2)}
near={(x+u,y+v) for x,y in hb for u in(-1,0,1) for v in(0,1)}
keep={tuple(e['cell']) for e in d['examines']}|{tuple(o['cell']) for o in d['objects']}
own={(p['id'],p['v'],tuple(p['at'])) for p in MP}
bad=lambda p:(tuple(p['at']) in (busy|sun|lk|fur|near)) or (p['id']=='tent' and 56<=p['at'][0]<=104 and p['at'][1]<30 and tuple(p['at'])!=(78,10)) or p['at'][0]>=160
gone={tuple(p['at']) for p in a['props'] if bad(p)}
a['props']=[p for p in a['props'] if not bad(p)]+MP
a['ruin_build']=[r for r in a['ruin_build'] if (int(r.get('x',0)),int(r.get('z',0))) not in busy|fur|near|sun]
nb={tuple(p['at']) for p in MP}|hb|sun
d['flags']=[f for f in d['flags'] if tuple(f['cell']) not in gone|nb|busy and f['cell'][0]<160]+[{"cell":list(c),"flags":["impassable"]} for c in sorted(nb-lk)]
# ── 빛깔: 금빛 밀밭, 구덩이는 녹은 유리 ──
a['meadow_look']='wheat'; a.pop('meadow',None); a['ruin_floor']={**a.get('ruin_floor',{}),'street_rutted':'furrow'}; a['limewash']={"grass":[1.0,0.7,0.26,0.62],"grass_dry":[1.0,0.72,0.3,0.45],"moss":[0.92,0.62,0.24,0.6],"furrow":[0.8,0.52,0.22,0.35],"dirt":[0.34,0.24,0.2,0.0]}
a['surface_tint']={"ice":[1.0,0.62,0.24]}
a['moods']=[{"rect":[90,24,44,42],"exposure":1.02,"tint":[1.18,0.98,0.74],"shadow":[0.92,0.7,0.66]},{"rect":[104,86,55,52],"exposure":0.94,"tint":[1.06,0.9,0.84],"shadow":[0.72,0.64,0.86]},{"rect":[56,1,50,31],"exposure":0.95,"tint":[1.0,0.93,0.86],"shadow":[0.8,0.78,0.88]},{"rect":[58,98,46,32],"exposure":1.04,"tint":[1.08,1.0,0.82],"shadow":[1.0,0.88,0.8]}]
open(F,'w').write(dump(d)+'\n')
cut("fields_arrive","amber_fields",{"arrive":True},[
 {"cam":[8,71],"zoom":1.5,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.6,"sfx":"far_bell","text":T("벽을 지나는 동안에는 온갖 소리가 났다. 바람, 종, 누가 부르는 소리.","Inside the wall there was every kind of sound. Wind. Bells. Someone calling.")},
 {"fade":0,"fade_sec":0.5,"hush":True,"cam":[9,71],"zoom":1.5,"sec":1.2,"wait":1.8,"light":{"exposure":1.1,"tint":[1.2,1.0,0.74]},"light_sec":0.1},
 {"cam":[32,72],"zoom":0.5,"sec":4.2,"wait":0.8,"text":T("그리고 뚝 끊겼다.","Then it stopped.")},
 {"cam":[60,60],"zoom":0.5,"sec":4.6,"title":T("호박 평원","The Amber Fields"),"sub":T("바람이 멈춘 자리에 파도가 섰다","Where the Wind Stopped, the Waves Stand")},
 {"cam":[111,46],"zoom":0.5,"sec":5.0,"text":T("떨어진 해가 아직 타고 있다. 십오 년째.","The sun that fell is still burning. Fifteen years on.")},
 {"cam":"party","zoom":1.0,"cut":True,"fade":0,"hush":False}])
cut("fields_crater","amber_fields",{"zone":"crater"},[
 {"cam":"party","zoom":1.0,"cut":True,"light":{"exposure":1.08,"tint":[1.25,0.98,0.66]},"light_sec":0.6,"wait":0.5},
 {"cam":[113,47],"zoom":0.5,"sec":3.2,"sfx":"fire","text":T("흙이 유리가 됐다. 밟을 때마다 발밑에서 저녁이 비친다.","The soil has turned to glass. Every step shows you the evening, underfoot.")},
 {"cam":[113,45],"zoom":1.0,"sec":2.6,"title":T("떨어진 해 구덩이","The Crater of the Fallen Sun")},
 {"cam":[112,48],"zoom":1.0,"sec":2.0,"sfx":"dark","shake":0.15,"text":T("그림자들은 해를 등지고 서 있다. 우리 쪽을 보고.","The shadows stand with their backs to the sun. They are facing us.")},
 {"cam":"party","zoom":1.0,"sec":1.2}])
print(Z)
