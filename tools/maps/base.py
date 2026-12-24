import json,random,sys
sys.path.insert(0,__file__.rsplit('/',1)[0])
from mapdump import dump
from planlib import check,kit
from plan_shape import Plan
T=lambda ko,en:{"ko":ko,"en":en}
W="walk"
def L(i,x,y,b=2,d=4,**k): return {"id":i,"cell":[x,y],"bright":b,"dim":d,**k}
def ex(i,c,ab,sk,dc,name,ok,no=None,unlock=None,**k):
    e={"id":i,"cell":c,"ability":ab,"skill":sk,"dc":dc,"name":name,**k,"success":{"text":ok},"fail":{"text":no or ok}}
    if unlock: e["success"]["unlock"]=unlock
    return e
def crate(i,c,loot): return {"cell":c,"id":i,"material":"wood","hp":8,"ac":15,"blocks_movement":True,"art":"crate.intact","loot":loot}
def chest(i,c,dc,loot): return {"cell":c,"id":i,"material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.locked","art_open":"chest.open","lock":{"dc":dc,"key":"","locked":True},"loot":loot}
R=lambda x0,y0,x1,y1:[[x0,y0],[x1+1,y0],[x1+1,y1+1],[x0,y1+1]]
P=lambda i,v,x,y,**k:{"id":i,"v":v,"at":[x,y],**k}
def V(skin,hair,tunic,**k): return {"skin":skin,"hair":hair,"tunic":tunic,**k}
SKIN=["#d8b090","#c8a080","#b88860","#d0a888","#c09070","#a87850","#e0b898","#8a6040"]
HAIR=["#4a3020","#2e241c","#8a8074","#6a3a1e","#c8c0b0","#5a3a24","#a07040","#3a2a1e"]
FEST=["#a84038","#c88a3a","#3e5a7a","#5a7a4a","#7a4a6a","#d8d0c0","#8a5a3a","#2e6a6a","#b8564a","#6a5a9a"]
rnd=random.Random(7)
def person(**k): return V(rnd.choice(SKIN),rnd.choice(HAIR),rnd.choice(FEST),**k)
fig=lambda i,c,look,f,pose,**k:{"id":i,"cell":c,"look":look,"facing":f,"pose":pose,**k}
RUN=["walk",0.12]; RUN2=["walk",0.5]; REACH=["cast_point",0.3]; ST=["idle",0.0]
def torch(i,c,verb,off,on,dc,links,**lv):
    return {"id":i,"cell":c,"material":"metal","hp":20,"ac":19,"blocks_movement":True,"art":off,"lever":{"on":False,"once":True,**lv,"verb":verb,"check":{"ability":"dex","skill":"sleight_of_hand","dc":dc},"art_off":off,"art_on":on,"links":links}}
# 닫힌 집: 벽 네모(문 칸 하나 비움) + 겉모습 + 안은 통행 막음
class Town:
    def __init__(s): s.layers=[]; s.build=[]; s.flags=[]; s.n=0
    def closed(s,note,x0,y0,x1,y1,style,outer,roof,base=2,door=None,**k):
        s.n+=1; dx=door if door is not None else (x0+x1)//2
        s.layers.append({"type":"region","note_ko":note+" 터","points":R(x0,y0,x1,y1),"height":base,"wobble":0,"material":"stone","floor":"floor_flag","edge":"none"})
        s.layers.append({"type":"wall","note_ko":note,"points":[[dx+1,y1],[x1,y1],[x1,y0],[x0,y0],[x0,y1],[dx-1,y1]],"material":"stone"})
        s.layers.append({"type":"flags","note_ko":note+" 안(닫힘)","points":R(x0+1,y0+1,x1-1,y1-1),"flags":["impassable"]})
        s.flags.append({"cell":[dx,y1],"flags":["impassable"]})
        lv=base; o=[]
        for h in outer: o.append([lv,h]); lv+=int(h) if h==int(h) else h
        s.build.append({"note_ko":note,"rect":[x0,y0,x1,y1],"style":style,"house":"closed_%d"%s.n,"storey":0,"base":base,"outer":o,"closed":True,"lit":k.pop("lit",True),"roof":roof,**k})
def zones_of(houses,w,h,floors=()):
    """house_plans.gd expand와 같은 자리 계산: {(집 id, 층): [x, y]}"""
    out={}; x=max([w+44]+[f['rect'][0]+f['rect'][2]+13 for f in floors]); y=1; cw=0
    for a in houses:
        sz=(len(a['storeys'][0]['rows'][0]),len(a['storeys'][0]['rows']))
        ks=list(range(1,len(a['storeys'])))+([-1] if 'cellar' in a else [])
        for k in ks:
            if y+sz[1]+1>h: x+=cw+13; y=1; cw=0
            out[(a['id'],k)]=[x,y]; y+=sz[1]+13; cw=max(cw,sz[0])
    return out

def cave(d,tag,i,name,rect,rooms,w,h,height=2,floor="street_gravel",dark=True,rock=5):
    """본 지역 오른쪽에 굴 한 채를 떼어 놓는다(잿개울 거미 굴과 같은 방식): 바위 덩이 + 파낸 방(여러모꼴, 굴 안 좌표). rect = [x, y, 너비, 높이]. 겹쳐 돌려도 같다."""
    x0,y0,W_,H_=rect; pts=lambda q:[[x0+a_,y0+b_] for a_,b_ in q]; box=R(x0,y0,x0+W_-1,y0+H_-1)
    d['world_rect']=[0,0,w,h]; d['size']=[max(d['size'][0] if len(d.get('floors',[]))>1 else w,x0+W_+2),h]
    d['floors']=[f for f in d.get('floors',[]) if f['id']!=i]+[{"id":i,"rect":rect,"kind":"cave","name":name,**({"dark":True} if dark else {})}]
    a=d['art']; a['caves']=[c for c in a.get('caves',[]) if c!=rect]+[rect]
    o=[{"type":"flags","note_ko":tag+" 층 구역 띠(본 지역 밖)","points":[[w,0],[x0+W_+2,0],[x0+W_+2,h],[w,h]],"flags":["wall"]},
     {"type":"flags","note_ko":tag+" 굴 자리","points":box,"flags":["wall"],"remove":True},
     {"type":"region","note_ko":tag+" 굴 바위 덩이","points":box,"height":rock,"wobble":0,"edge":"none","material":"stone","floor":"ground_rock"},
     {"type":"flags","note_ko":tag+" 굴 바위","points":box,"flags":["impassable","blocks_sight"]}]
    for q in rooms:
        o+=[{"type":"region","note_ko":tag+" 굴 방","points":pts(q),"height":height,"wobble":0,"edge":"none","material":"stone","floor":floor},{"type":"flags","note_ko":tag+" 굴 방","points":pts(q),"flags":["impassable","blocks_sight"],"remove":True}]
    return o+([{"type":"light","note_ko":tag+" 굴 어둠","points":box,"light":"dark"}] if dark else [])

def cut(i,mp,on,steps,req=None,**k):
    """컷신 데이터(data/cutscenes/<id>.json) — 줄 하나 = 사전 하나"""
    d={"schema":"cutscene_v1","id":i,"map":mp,"on":on}
    if req: d["requires"]=req
    d.update(k); J=lambda v:json.dumps(v,ensure_ascii=False)
    t='{\n'+''.join(' "%s": %s,\n'%(a,J(b)) for a,b in d.items())+' "steps": [\n'+',\n'.join('  '+J(x) for x in steps)+'\n ],\n "source": "original"\n}\n'
    json.loads(t); open('data/cutscenes/%s.json'%i,'w').write(t)
