"""저녁의 집 — 안개 낀 낭떠러지 위의 흰 병원(2026-12-24). 맵 JSON을 직접 고치는 도구(원본 = data/maps/house_of_evening.json). 다시 돌려도 결과가 같다."""
from base import *
from isles import Sky
import math
F='data/maps/house_of_evening.json'; d=json.load(open(F)); a=d['art']; TAG='[절벽]'
L0=[l for l in d['layers'] if not l.get('note_ko','').startswith(TAG)]
def lay(n): return next(l for l in L0 if l.get('note_ko','').startswith(n))
# ── 허공 ── 남쪽 골과 동쪽 바다
s=Sky(160,140)
s.poly([(36,122.2),(60,121.2),(131,120.6),(131,60),(127,52),(125.8,-6),(170,-6),(170,121),(134,122),(128,127.4),(60,127.6),(44,126.5)  ],'v',4,0.8)
for y in range(118,129):
    for x in range(81,85): s.put(x,y,' ')
for y in range(54,122):
    for x in range(34,128): s.put(x,y,' ')
for x in range(0,160): s.put(x,0,' ')
for y in range(0,140): s.put(159,y,' ')
V={(x,y) for y in range(140) for x in range(160) if s.g[y][x]=='v'}
lay("호박 평원에서")['points']=[[158,128.5],[144,129],[128,131],[110,130],[96,130],[86,130],[83,128],[83,124],[82.5,119]]
lay("순례자 들 → 서쪽")['points']=[[60,131],[44,131],[30,126],[27,112],[26,96],[24,70],[22,44],[22,32]]
lay('수도원 고원').update(points=[[34,54],[128,54],[128,122],[33,122]],wobble=0)
c=lay("회랑 안뜰"); N=28; c['points']=[[round(83.5+13.2*math.cos(2*math.pi*i/N),2),round(97.5+13.2*math.sin(2*math.pi*i/N),2)] for i in range(N)]; c["height"]=4
def ragged(rows):
    """바다 쪽 허공의 네 턱을 바위 코로 깨고 안개 속에 바위기둥을 세운다(2026-12-28 — 사용자: 경계가 자로 잰 듯하다)"""
    from math import sin, hypot
    g=[list(r) for r in rows]
    wav=lambda t,a: 0.5+0.28*sin(t*0.21+a)+0.22*sin(t*0.53+a*2.7)
    for y in range(140):
        for x in range(122,160):
            if g[y][x]!='v' or y>121: continue
            n=1+11*wav(x,0.8)**1.5; e=158.6-6.5*wav(y,2.1)**1.4; so=120.5-5*wav(x*1.4,4.0)**1.6
            if y<n: g[y][x]='N'
            elif x>e: g[y][x]='E'
            elif y>so and x>132: g[y][x]=' '
    for cx,cy,r,k in [(143,31,2.6,'S'),(148,36,1.5,'E'),(139,58,1.7,'E'),(147,79,3.0,'S'),(142,84,1.6,'E'),(150,104,2.0,'E')]:
        for y in range(int(cy-r-1),int(cy+r+2)):
            for x in range(int(cx-r-1),int(cx+r+2)):
                if g[y][x]=='v' and hypot(x-cx,(y-cy)*1.1)<r+0.5*sin(x*2.3+y*1.7): g[y][x]=k
    return [''.join(r) for r in g]
ROCK={k:{"material":"stone","floor":"ground_rock","height":h,"clear":True,"flags":["impassable"]} for k,h in (("N",5),("E",3),("S",5))}
void={"type":"mask","note_ko":TAG+" 안개 낀 허공","rows":ragged(s.rows()),"legend":{"v":{"material":"stone","floor":"void","height":0,"flags":["impassable"]},**ROCK}}
terr=[{"type":"region","note_ko":TAG+" 절벽 정원(높이 6)","points":[[39,59],[61,59],[61,75],[39,75]],"height":6,"wobble":0,"material":"grass","floor":"ground_meadow","edge":"none"},
 {"type":"path","note_ko":TAG+" 절벽 정원 돌계단","points":[[50.5,84],[50.5,73],[50.5,62]],"width":3,"material":"stone","floor":"floor_flag"},
 {"type":"path","note_ko":TAG+" 정원 가로 길","points":[[40,80],[50,81],[50,89],[62,89]],"width":2,"material":"stone","floor":"floor_flag"}]
i=next(k for k,l in enumerate(L0) if l['type']=='wall'); W=next(k for k,l in enumerate(L0) if l.get('note_ko')=="정문 → 회랑 남쪽 입구")
sc=[l for l in L0 if l['type']=='scatter']
for l in sc:
    v=l.setdefault('avoid_floors',[]); 
    if 'void' not in v: v.append('void')
rest=[l for l in L0 if l['type']!='scatter']; i=next(k for k,l in enumerate(rest) if l['type']=='wall'); W=next(k for k,l in enumerate(rest) if l.get('note_ko')=="정문 → 회랑 남쪽 입구")
d['layers']=rest[:i]+terr[:1]+rest[i:W+1]+terr[1:]+[void]+rest[W+1:]+sc
# ── 연결 ──
Z=zones_of(d['houses'],160,140); at=lambda h,k,c:[Z[(h,k)][0]+c[0],Z[(h,k)][1]+c[1]]
d['links']=[{"a":[60,68],"b":[66,69],"kind":"ladder","name":T("창으로 예배당 이층에 넘어가기","Through the window to the chapel gallery"),"name_b":T("창으로 절벽 정원에 나가기","Out the window to the cliff garden"),"art_a":"ladder.wall","art_b":""},
 {"a":at('evening_chapel',-1,[1,10]),"b":[45,50],"kind":"stairs","name":T("묘실 벽 뒤 통로로 내려가기","Down the passage behind the tomb wall"),"name_b":T("묘실로 올라가기","Up to the tombs")},
 {"a":[106,72],"b":[120,52],"kind":"stairs","name":T("책장 뒤 계단으로 내려가기","Down the stair behind the bookcase"),"name_b":T("계단으로 원장 기록실에 오르기","Up the stair to the Abbess's records"),
  "bar":{"flag":"he_back_stair","end":"a","text":T("책장이 안에서 걸려 있다. 아래쪽에서 누가 자주 드나든 듯 바닥이 둥글게 닳았다.","The bookcase is latched from the other side. The floor is worn in an arc, as if someone often comes up from below.")}},
 {"a":at('evening_dormitory',0,[17,11]) if ('evening_dormitory',0) in Z else [120,99],"b":[112,129],"kind":"lift","name":T("빨래 바구니로 내려가기","Ride the laundry basket down"),"name_b":T("빨래 바구니로 올라가기","Ride the laundry basket up"),
  "bar":{"flag":"he_laundry_lift","end":"b","text":T("빈 바구니가 절벽 위에 매여 있다. 위에서 풀어 주어야 내려온다.","The empty basket is tied off at the cliff top. Someone up there has to let it down.")}}]
LK={tuple(l[k]) for l in d['links'] for k in 'ab'}
# ── 소품 ──
drop=lambda p:tuple(p['at']) in V or tuple(p['at']) in LK or 'city' in p or (81<=p['at'][0]<=84 and 119<=p['at'][1]<=129)
RING=[]
for k in range(32):
    t=2*math.pi*(k+.5)/32; x=int(83.5+14.6*math.cos(t)); y=int(97.5+14.6*math.sin(t))
    if abs(x-83)<=2 or abs(y-97)<=2 or [x,y] in RING: continue
    RING.append([x,y])
old=[tuple(p['at']) for p in a['props'] if drop(p) or (p['id'] in('pillar_white','planter') and 62<=p['at'][0]<=103 and 77<=p['at'][1]<=113)]
a['props']=[p for p in a['props'] if not drop(p) and tuple(p['at']) not in old and p.get('note')!='cliff']
occ={tuple(q['cell']) for q in d['spawns']+d['objects']}|LK
FL=[]
for r,n in((5.2,14),(8.6,24)):
    for k in range(n):
        t=2*math.pi*k/n; x=int(83.5+r*math.cos(t)); y=int(97.5+r*math.sin(t))
        if abs(x-83)>1 and abs(y-97)>1 and [x,y] not in FL and (x,y) not in occ|{tuple(p['at']) for p in a['props']}: FL.append([x,y])
a['props']+=[P("flowers","white",x,y,note="cliff") for x,y in FL]
# 침상: 선 사람들 옆자리마다
used={tuple(p['at']) for p in a['props']}|occ|{tuple(e['cell']) for e in d['examines']}
COT=[]
for y in(11,14,19,22,25,28,33,36,40,43,48,51):
    for x in list(range(47,73,3))+list(range(95,120,3)):
        if (x,y) not in used and all((x+i,y+j) not in LK for i in(-1,0,1) for j in(-1,0,1)): COT.append([x,y])
ring=[[int(83.5+14.2*math.cos(2*math.pi*(k+.5)/24)),int(97.5+14.2*math.sin(2*math.pi*(k+.5)/24))] for k in range(24)]
ring=[c for c in ring if tuple(c) not in occ]
BLK=COT+ring
keep=[f for f in d['flags'] if tuple(f['cell']) not in {tuple(c) for c in BLK} and f.get('note')!='cliff']
d['flags']=[f for f in d.get('flags',[]) if tuple(f['cell']) not in old and tuple(f['cell']) not in LK and not (tuple(f['cell']) in {tuple(c) for c in BLK} and f['flags']==["impassable"])]+[{"cell":c,"flags":["impassable"]} for c in BLK]
MY=('ring_arcade','cots','balustrade','arches')
a['ruin_build']=[r for r in a['ruin_build'] if r['kind'] not in MY and (int(r.get('x',0)),int(r.get('z',0))) not in V]+[
 {"kind":"ring_arcade","x":83.5,"z":97.5,"y":4,"r":14.2,"n":24,"h":2.5},{"kind":"cots","cells":COT,"y":2},
 {"kind":"balustrade","x":81.1,"z0":121.8,"z1":128.6,"y":3.0,"y1":1.0},{"kind":"balustrade","x":84.9,"z0":121.8,"z1":128.6,"y":3.0,"y1":1.0}]
a['void']={"hi":"#cfd8dc","mid":"#8fa3b4","lo":"#41566e","drift":0.15,"cliff":9.0,"mist":[-2.4,-4.4,-6.6],"mist_col":"#c4d0d8"}
a['limewash']={k:[0.93,0.92,0.88,0.72] for k in('masonry','block_top','ashlar')}; a['limewash']['plaster']=[1.12,1.1,1.04,0.62]
d['flag_effects']=[f for f in d['flag_effects'] if f['flag']!='house_kept_freed']+[{"flag":"house_kept_freed","effects":[{"type":"link","link":{"light":"evening_lamp","do":"off"}}]}]
a['moods']=[{"rect":[38,58,24,61],"exposure":1.0,"tint":[0.96,1.0,1.06],"shadow":[0.88,0.94,1.08]},{"rect":[62,77,42,42],"exposure":1.04,"tint":[1.06,1.02,0.96],"shadow":[0.92,0.92,1.04]},
 {"rect":[43,9,79,45],"exposure":0.86,"tint":[0.9,0.94,1.1],"shadow":[0.72,0.78,1.12]},{"rect":[76,9,13,45],"when":["!evening_lamp_broken","!house_kept_freed"],"exposure":0.98,"tint":[1.18,0.92,0.76],"shadow":[0.96,0.76,0.86]},
 {"rect":[43,9,79,45],"when":["house_kept_freed"],"exposure":1.0,"tint":[1.12,1.02,0.86],"shadow":[0.96,0.9,0.92]}]
ROW=[(59,y,'w%d'%i) for i,y in enumerate((50,42,35,27,21,13))]+[(107,y,'e%d'%i) for i,y in enumerate((50,42,35,27,21,13))]
d['movers']=[{"id":"wake_"+n,"kind":"shaft","cell":[x,y],"y":0.0,"top":4.0,"lean":0.0,"w0":29.0,"w1":31.0,"col":[1.0,0.74,0.4,0.24],"when":["house_kept_freed"]} for x,y,n in ROW]
open(F,'w').write(dump(d)+'\n')
cut("evening_arrive","house_of_evening",{"arrive":True},[
 {"cam":[150,128],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.4},
 {"fade":0,"fade_sec":1.2,"cam":[122,130],"sec":2.8,"text":T("길 끝에서 땅이 끊긴다. 골짜기에는 안개가 차 있고, 흐르는 소리는 없다.","The land ends where the road does. Mist fills the gorge, and nothing in it makes a sound.")},
 {"cam":[83,124],"zoom":0.5,"sec":3.6,"text":T("벼랑 위에 흰 집이 서 있다. 문 앞에 사람들이 줄을 섰다. 아무도 재촉하지 않는다.","A white house stands on the cliff. People wait in line before its door. No one is in a hurry.")},
 {"cam":[83,97],"zoom":0.5,"sec":3.8,"title":T("저녁의 집","The House of Evening"),"sub":T("아프지 않은 곳","Where Nothing Hurts")},
 {"cam":"party","zoom":1.0,"sec":1.6}])
cut("evening_shelter","house_of_evening",{"zone":"shelter"},[
 {"cam":[82,31],"zoom":1.5,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.3},
 {"fade":0,"fade_sec":1.0,"wait":1.6,"text":T("등불이 하나 있다.","There is a single lamp.")},
 {"cam":[82,33],"zoom":1.0,"sec":2.4},
 {"cam":[82,35],"zoom":0.5,"sec":3.2,"sfx":"amb_dread","text":T("침상이 있다. 그 옆에 사람이 서 있다. 그 옆에도. 그 너머에도.","There is a bed, and someone standing beside it. And another beside that. And beyond them, more.")},
 {"cam":[60,40],"zoom":0.5,"sec":3.0},
 {"cam":[59,14],"zoom":0.5,"sec":3.6,"title":T("쉼터","The Sanctuary"),"sub":T("안쪽 줄일수록 몸이 비쳐 보인다","The deeper the row, the more the light shows through")},
 {"cam":"party","zoom":1.0,"sec":1.4}],["!house_kept_freed","!evening_lamp_broken"])
S=[{"cam":[82,31],"zoom":1.0,"cut":True,"light":{"exposure":0.5,"tint":[0.7,0.8,1.2]},"light_sec":0.8,"wait":1.4,"mover":{"wake_"+n:{"show":False} for _,_,n in ROW},"sfx":"amb_dread","text":T("저녁 등불이 꺼진다. 처음으로 이곳이 어두워진다.","The evening lamp goes out. For the first time, it is dark in here.")}]
TX={0:T("맨 바깥 줄에서 누가 숨을 들이쉰다.","In the outermost row, someone draws a breath."),2:T("그다음 줄이 기침을 한다. 손이 움직이고, 무릎이 꺾인다.","The next row coughs. Hands move. Knees give way."),4:T("가장 안쪽 줄은 오래 걸린다. 그래도 온다.","The innermost rows take a long time. But they come.")}
for i in range(6):
    s_={"cam":[82,(44,40,33,29,22,16)[i]],"zoom":0.5,"sec":1.3,"wait":1.0 if i in TX else 0.2,"mover":{"wake_w%d"%i:{"show":True},"wake_e%d"%i:{"show":True}},"sfx":"step_stone","light":{"exposure":round(0.55+0.08*i,2),"tint":[round(0.75+0.07*i,2),round(0.84+0.03*i,2),round(1.18-0.06*i,2)]}}
    if i in TX: s_["text"]=TX[i]
    S.append(s_)
S.append({"cam":"party","zoom":1.0,"sec":1.6,"title":T("깨어난 저녁","The Evening Wakes")})
cut("evening_wake","house_of_evening",{"flags":True},S,["house_kept_freed"])
print(len(COT),len(ring))
