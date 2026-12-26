"""3/4 얼굴(화면 왼쪽을 봄). 살은 면으로 나눈다: 빛 받는 이마·볼·콧등·턱(밝은 덩어리) / 제 색 / 옆면·턱 밑(그늘). 경계는 또렷하게, 점묘·빗금 없음.
눈·코·입은 도트를 하나씩 찍는다(dots — 도트 좌표). 윤곽·면은 144x168 좌표."""
from ink import *
R=Ramp(SKIN)
# 남녀는 윤곽 자체가 다르다(contour): 남 = 턱 모서리가 각지고 턱 끝이 넓고 김, 여 = 볼에서 턱 끝까지 갸름하게 좁아지고 짧음
# jaw 턱 너비 더하기 · chin 턱 끝 너비 더하기 · l 턱 길이 · nose 코 크기 · neck 목 굵기 · brow 눈썹뼈 그늘
BUILDS={
 'm':dict(jaw=0,chin=0,l=1,nose=1.05,neck=4),'f':dict(jaw=0,chin=0,l=0,nose=.6,neck=-3,fem=True),
 'em':dict(jaw=-2,chin=-1.2,l=1,nose=.9,neck=1),'ef':dict(jaw=-.8,chin=-.6,l=0,nose=.5,neck=-3.5,fem=True),
 'sm':dict(jaw=.5,chin=0,l=-3,nose=1.4,neck=-1),'sf':dict(jaw=1.6,chin=.6,l=-2,nose=.85,neck=-4,fem=True),
 'dm':dict(jaw=3,chin=3.5,l=-2,nose=2.3,neck=8,brow=1),'df':dict(jaw=4,chin=2.4,l=-1,nose=1.4,neck=1,fem=True),
 'om':dict(jaw=3.5,chin=3.5,l=2,nose=1.7,neck=8,brow=1),'of':dict(jaw=4,chin=2.2,l=1,nose=1.0,neck=1,fem=True)}
def edge(p,m,c=(SKIN,0)):
    m=m>=.5; q=np.zeros_like(m); q[1:]|=~m[:-1]; q[:-1]|=~m[1:]; q[:,1:]|=~m[:,:-1]; q[:,:-1]|=~m[:,1:]; q[-1]=False; p.put(m&q,c)
def contour(b):
    """턱 끝은 입보다 앞(왼쪽)에 있거나 나란하다 — 턱이 물러나면 입이 튀어나와 보인다. 입 높이(y 96)는 살짝 들어간다."""
    j,c,l=b['jaw'],b['chin'],b['l']; top=[(100,50),(94,39),(80,31),(63,31),(52,37)]
    if b.get('fem'):
        return [(45,48),(42.6,56),(42.6,61.5),(44.2,67),(44.4,74),(45.4-j*.2,82),(47.8-j*.4,90),(50.4-c*.4,97.5+l*.4),(53.4-c*.7,103.6+l*.8),(58.2-c*.6,108.6+l),(64,110.4+l),(70.4+c*.6,109.2+l),(79.6+j*.6,104.6+l*.7),(89+j*.9,97.4+l*.4),(96.4+j*.8,88),(100.4+j*.3,77),(102,64)]+top
    return [(45,48),(42.2,56),(41.8,61.5),(43.4,67),(43,74),(44-j*.2,83),(46-j*.4,91),(47.4-c*.5,97.5+l*.4),(49.4-c*.7,104+l*.8),(54-c*.6,109.6+l),(61,112+l),(69+c*.6,112.2+l),(78+j*.4,109.6+l),(88+j*.8,104+l*.7),(95.6+j,97+l*.4),(99.6+j*.8,88),(101.4,77),(102,64)]+top
def patch(f,q,k,M=None):
    """면 하나: 다각형 안을 k단 올리거나 내린다"""
    f+=k*(shape(q)>=.5)
def neck(b):
    p=Pic(); n=b['neck']; r=R; OFF[1]=-7
    nk=[(66-n*.4,102),(64-n*.7,114),(61-n,125),(57-n,132),(58,150),(70,166),(92,166),(106,150),(110+n*.6,132),(106+n,126),(101+n,116),(100+n*.9,100),(99+n*.5,84),(80,90)]
    m=shape(nk); f=np.full((H,W),3.0)
    patch(f,[(58-n,98),(62-n,124),(70,130),(84,128),(98,120),(114+n,112),(114+n,80),(80,86)],-1.)      # 턱이 드리운 그늘
    patch(f,[(94,92),(91,112),(96,128),(114,142),(132,140),(114,120),(110,88)],-1.)                     # 뒤쪽 면
    patch(f,[(62,136),(74,140),(74,148),(62,146)],1.)
    p.tone(m,np.clip(f,1,5),r); M=m>=.5
    p.put(thin([(94,110),(87,122),(79,133)])&M,r[1]); p.put(thin([(62,134),(70,134),(76,137)])&M,r[1]); p.put(thin([(82,137),(94,133),(108,134)])&M,r[1])
    for q in ([(66-n*.4,108),(64-n*.7,117),(61-n,126),(57-n,132)],[(100+n*.9,100),(101+n,115),(106+n,126),(110+n*.6,132)]): p.put(thin(q),r[0])
    OFF[1]=0; return p
def skull():
    """민머리 뼈대(머리카락 밑에 늘 깔린다)"""
    p=Pic(); m=shape([(44,54),(45,40),(52,28),(66,20),(84,18),(101,23),(112,36),(115,52),(112,70),(104,84),(92,84),(80,60)]); f=np.full((H,W),3.0)
    patch(f,[(96,16),(100,34),(99,56),(96,90),(125,90),(125,16)],-1.); patch(f,[(108,30),(110,50),(104,90),(125,90),(125,30)],-1.)
    patch(f,[(54,34),(62,26),(76,23),(84,27),(78,33),(64,38)],1.); patch(f,[(60,30),(68,26),(74,27),(66,32)],1.)
    p.tone(m,f,R); edge(p,m); return p
def ear(kind):
    p=Pic(); r=R
    if kind in('point','big'):
        if kind=='big': o=[(97,74),(102,62),(112,58),(126,56),(143,48),(137,62),(123,76),(110,84),(102,88),(97,84)]; inn=[(104,74),(113,67),(126,62),(136,56),(124,70),(112,79),(105,81)]; hi=[(101,68),(110,61),(126,59),(140,51)]
        else: o=[(97,74),(100,64),(107,58),(117,49),(130,37),(127,55),(119,69),(110,80),(103,86),(97,83)]; inn=[(103,74),(109,65),(118,55),(125,46),(120,61),(112,73),(105,80)]; hi=[(101,67),(108,60),(118,51),(127,41)]
        m=shape(o); f=np.full((H,W),3.0); patch(f,inn,-1.); patch(f,[(103,80),(108,70),(116,62),(112,73),(106,81)],-1.); p.tone(m,f,r); p.put(thin(hi)&(m>=.5),r[4]); edge(p,m); return p
    m=shape([(97,70),(99,62),(105,60),(111,63),(111,72),(107,81),(102,87),(98,85)]); f=np.full((H,W),3.); patch(f,[(102,68),(106,65),(108,69),(106,76),(102,80)],-2.); p.tone(m,f,r); p.put(thin([(101,64),(106,62)]),r[4]); edge(p,m); return p
def ear_far():
    p=Pic(); m=shape([(46,72),(40,62),(28,56),(12,51),(19,64),(32,76),(44,84)]); f=np.full((H,W),3.0); patch(f,[(42,74),(34,65),(20,56),(27,67),(38,78)],-1.); p.tone(m,f,R); edge(p,m); return p
def head(b):
    p=Pic(); r=R; l=b['l']; fem=b.get('fem'); j=b['jaw']; m=shape(contour(b)); M=m>=.5; f=np.full((H,W),3.0)
    # 옆면(관자놀이 → 볼 뒤 → 턱선)과 턱 밑
    if fem:
        patch(f,[(98,36),(93,52),(95,66),(93,78),(86,88),(78,97+l*.6),(70,103+l),(62,106.5+l),(64,116+l),(112,116),(116,36)],-1.)
        patch(f,[(103,60),(100,76),(95+j,86),(88+j,94+l*.4),(78,102+l*.7),(69,107+l),(66,116+l),(116,116),(116,60)],-1.)
    else:
        patch(f,[(98,36),(91,50),(93,64),(89,78),(82,88),(79,98+l*.6),(72,106+l),(61,109+l),(63,118+l),(114,118),(116,36)],-1.)
        patch(f,[(103,60),(98,78),(94+j,90),(86+j,99+l*.4),(77,106+l*.7),(69,110+l),(66,118+l),(116,118),(116,60)],-1.)
    # 빛 받는 면
    patch(f,[(52,46),(58,39),(72,37),(79,42),(77,50),(66,53),(56,53)],1.)                                 # 이마
    if fem: patch(f,[(70,77),(76,76.5),(83,79),(80,85),(74,87),(69,83)],1.)                              # 볼
    else: patch(f,[(70,77.5),(77,77),(83,79),(79,83),(72,83)],1.)
    patch(f,[(45,78),(49,77),(51.5,81),(49,86),(46,84)],1.)
    patch(f,[(55,104.5+l),(63,103+l),(66,105.5+l),(61,108+l),(56,107.5+l)],1.)                            # 턱 끝
    # 눈구멍·코 옆면
    patch(f,[(62,60),(68,61),(69,67),(66,70),(64.5,76),(66,82),(63,83),(61,74)],-1.)
    patch(f,[(68,63),(86,61),(88,65),(70,66.5)],-1.); patch(f,[(45,62),(57,63),(57,67),(46,66)],-1.)
    if b.get('brow'): patch(f,[(44,59),(56,59.5),(66,61),(88,57),(90,62),(68,64),(45,63)],-1.)
    p.tone(m,np.clip(f,1,5),r)
    # 이마 위쪽은 머리뼈와 이어지게 먹선을 넣지 않는다
    q=np.zeros_like(M); q[1:]|=~M[:-1]; q[:-1]|=~M[1:]; q[:,1:]|=~M[:,:-1]; q[:,:-1]|=~M[:,1:]
    p.put(M&q&((PY>52)&((PX<70)|(PY>84))),r[0]); nose(p,b['nose'],fem); return p
K1={'#':(FIX,0),'w':(FIX,2),'s':(FIX,3),'W':(FIX,1),'0':(EYE,0),'1':(EYE,1),'2':(EYE,2),'3':(EYE,3),'a':(SKIN,0),'b':(SKIN,1),'c':(SKIN,2),'d':(SKIN,3),'e':(SKIN,4),'f':(SKIN,5),'U':(LIP,0),'L':(LIP,1),'H':(LIP,2),'p':(LIP,3),'i':(FIX,4),'t':(FIX,5),'g':(FIX,6)}
def nose(p,k,fem=False):
    """콧등 빛 한 줄 → 코끝 밝은 덩이 → 콧구멍 그늘. 큰 코(k 1.3↑)는 넓고 낮다. 여성은 코끝을 내리고 입을 올려(mouth) 인중을 3도트로 — 길면 얼굴이 늘어져 보인다(2026-12-26)"""
    if k<.8: q=["...e..","...e..","...e..","...e..","..ee..","..ee..",".cffe.",".cfee.","..ebbc","...cc."]; x,y=36,49
    elif k<1.3: q=["...ee..","...ee..","..eee..","..eee..",".cfeec.",".cffeec",".ceeebc","..bbab.","...cc.."]; x,y=35,49+(1 if fem else 0)
    else: q=["...eee..","...eee..","..eeee..",".cfeeec.","cffeeeec","cfeeeebc","ceeeebbc",".bbabab.","..cccc.."]; x,y=34,50
    dots(p,x,y,q,K1)
# 눈: lid 윗눈꺼풀 내려옴 · low 아래 올라옴 · lash 속눈썹 · tilt 눈꼬리 올림(도트) · big 눈동자 크기
EYES={'eye_round':dict(),'eye_almond':dict(tilt=1,lash=1),'eye_narrow':dict(lid=1,big=-1),'eye_sleepy':dict(lid=1,tilt=-1,bag=1),
 'eye_sharp':dict(lid=1,tilt=1,lash=1),'eye_wide':dict(lid=-1),'eye_lashes':dict(tilt=1,lash=3),'eye_fierce':dict(lid=1,tilt=1,heavy=1)}
STATES={'open':{},'half':dict(lid=1),'wide':dict(lid=-1,wide=1),'squint':dict(lid=1,low=1),'side':dict(gaze=1),'shut':dict(shut=1),'wince':dict(shut=2)}
def eyes(st,state):
    p=Pic(); s=EYES[st]; z=STATES[state]; tl=s.get('tilt',0); lash=s.get('lash',0)
    def px(x,y,c): dots(p,x,y,[c],K1)
    # (왼쪽 끝 x, 너비, 눈동자 왼쪽 x, 눈동자 너비, 기준 y) — 가까운 눈·먼 눈
    for near,x0,w,ix,iw,y0 in ((1,45,12,47,5,44),(0,31,8,32,4,44)):
        lift=lambda i: (tl if (i>=w-3 if near else i<=1) else 0)  # 눈꼬리 쪽만 올리고 내린다
        if z.get('shut'):
            k=1 if z['shut']==1 else -1; mid=w//2
            for i in range(w):
                d=0 if i in(0,w-1) else (1 if i in(1,w-2) else 2); y=y0+2+(d if k>0 else 2-d)-(lift(i) if k>0 else 0); px(x0+i,y,'#')
                if 1<i<w-2: px(x0+i,y+k,'#' if k<0 and i%2 else 'c'); px(x0+i,y0,'c')
            if lash and k>0:
                for i in (w-3,w-5): px(x0+i,y0+5,'#')
            continue
        lid=max(-1,min(2,s.get('lid',0)+z.get('lid',0))); low=min(1,s.get('low',0)+z.get('low',0)); g=z.get('gaze',0)*(1 if near else 1)
        top=[2]+[1]*(w-3)+[2,2] if near else [2]+[1]*(w-2)+[2]
        bot=[2,3]+[4]*(w-5)+[4,3,2] if near else [2,3]+[4]*(w-4)+[3,2]
        I0,I1=ix-g,ix-g+iw+min(0,s.get('big',0) if near else 0)
        for i in range(w):
            x=x0+i; t=top[i]-1+max(0,lid)*(1 if 0<i<w-1 else 0)-(1 if lid<0 and 1<i<w-2 else 0)-lift(i); bt=bot[i]-low-lift(i)
            for y in range(t+1,bt+1):
                c='w'
                if y==t+1: c='s'
                if I0<=x<I1:
                    u=x-I0; n=I1-I0; ry=y-(0 if lid<0 else 1)
                    edgex=u in(0,n-1); c='1'
                    if ry<=0: c='0'
                    if edgex: c='0'
                    if y==bt and not edgex: c='2'
                    elif y==bt-1 and u==n-2: c='2'
                    if y==bt and edgex and iw>4: c='w'
                    if u in((1,2) if n>4 else (1,)) and y in(1,2,3): c='#'
                    if u==n-2 and y==3: c='3'
                    if u==1 and y==max(t+1,1): c='W'
                px(x,y0+y,c)
            # 윗눈꺼풀: 굵은 먹 두 줄(가운데), 끝은 한 줄
            px(x,y0+t,'#')
            if 0<i<w-1 or (near and i==w-1): px(x,y0+t-1,'#' if (1<i<w-1 or s.get('heavy')) else 'b')
            if 1<i<w-2: px(x,y0+bt+1,'b' if (near and i>3) or (not near and i<4) else 'c')
            if 2<i<w-2: px(x,y0+t-3,'b' if s.get('bag') or st=='eye_sleepy' else 'c')
        if near: px(x0,y0+2,'#'); px(x0+w,y0+1-tl,'#' if lash else 'b')
        else: px(x0+w-1,y0+3,'p')
        if lash and near: px(x0+w,y0-tl,'#'); px(x0+w+1,y0-1-tl,'#')
        if lash and not near: px(x0-1,y0-tl,'#')
        if lash>1:
            for i in ((4,7,9) if near else (2,4)): px(x0+i,y0-1-lift(i),'#')
        if s.get('bag') and near: dots(p,x0+3,y0+6,['ccccc'],K1)
    return p
def glow_eyes():
    """빛나는 눈(흰자·눈동자 없음)"""
    p=Pic(); k=dict(K1); k['#']=(SKIN,0)
    dots(p,44,43,["..########..",".##########.","##2333322###","#.23WW332##.",".##22222##..","..#######..."],k); dots(p,31,43,[".######.","########","#233322#","#23W32##","##222##.",".####..."],k); return p
BROWS=[(0,0),(-1,0),(1,-1),(1,0),(2,-1),(-2,1),(-1,1),(2,0),(-2,0),(-2,-2)]
def brows(bi,bo,fem,fierce):
    """눈썹: 눈 가까이 굵게. bi 안쪽 내림, bo 바깥 내림"""
    p=Pic(); bi=bi*1.3+(-1.4 if fem else 0.)+(1.6 if fierce else 0); bo=bo*1.3-(1 if fierce else 0)-(1 if fem else 0); w=1.7 if fem else 3.6
    for q in ([(67,59.4+bi),(72,57.9+bi*.6),(80,56+bo*.4),(89,58.8+bo)],[(57.4,59.2+bi),(54,58+bi*.6),(49.4,56.8+bo*.4),(44.6,59+bo)]):
        m=stroke_cov(q,w,.9,w*1.05)>=.45; p.put(m,(BROW,1)); p.put(m&~np.roll(m,1,0)&(np.abs(PX-(77 if q[0][0]>60 else 51))<5),(BROW,2 if not fem else 1))
    return p
# 입: 도트로 찍는다(왼쪽 = 먼 쪽). 얇고 작게, 바깥 윤곽에서 띄운다
MOUTHS={
 'calm':(["...UU.UU...",".bbbbbbbbb.","...LLLL....","....ccc...."],["...UU.UU..",".bbUbbUbb.","..LHLLL...","...LLL....","....cc...."]),
 'flat':(["bbbbbbbbbbb","...LLLL....","....ccc...."],["...UUUU...","bbbbbbbbbb","...LLLL...","....cc...."]),
 'smile':(["b.........b",".bbUUUUUbb.","...LLLLL...","....ccc...."],["b..UU.UU.b",".bbbUUbbb.","..LHLLLL..","...LLL....","....cc...."]),
 'smirk':(["..........b","...UUUUbbb.","bbbbbbb....","...LLL.....","....ccc...."],[".........b","..UU.UUbb.",".bbbbbb...","..LHLL....","....cc...."]),
 'frown':(["...UUUUU...",".bbbbbbbbb.","b..LLLL...b","...cccc...."],["...UU.UU..",".bbbbbbbb.","b.LLLLL..b","...LLL....","....cc...."]),
 'grin':(["bbbbbbbbbbb",".btttgtttb.",".bbtttttbb.","...bbbbb...","....ccc...."],["bUUUUUUUUb",".btttgttb.","..bttttb..","..LLLLL...","....cc...."]),
 'snarl':(["..bbUUbbb..",".btttgtttb.","bttgtttgttb","bbbbbbbbbbb","...cccc...."],["..bUUUbb..",".bttgttgb.","bbtttttbbb","..LLLLL...","....cc...."]),
 'clench':(["bbbbbbbbbbb","btgttgttgtb",".bbbbbbbbb.","....ccc...."],["bbUUUUUUbb","btgttgttgb",".bbLLLLbb.","....cc...."]),
 'open':(["..bbbbbb...",".bttttttb..",".biiiiiib..",".biiiiiib..","..bLLLLb...","...cccc...."],["..UUUUUU..",".bttttttb.",".biiiiiib.",".biiiiiib.","..LLLLLL..","...cccc..."])}
def mouth(k,fem,big=0.):
    p=Pic(); q=MOUTHS[k][1 if fem else 0]; y={'snarl':62,'smirk':62,'open':62}.get(k,63)-(1 if fem else 0)
    if big: q=[row[0]*2+row[1:-1]+row[-1]*2 for row in q]
    dots(p,36-(2 if big else 0)+(1 if fem else 0),y,q,K1); return p
def tusks():
    p=Pic(); k={'#':(SKIN,0),'t':(FIX,5),'g':(FIX,6)}
    dots(p,34,58,[".#..","#t#.","#t#.","#tt#","#tg#","#gg#"],k); dots(p,45,57,["..#..",".#t#.",".#t#.","#ttg#","#ttg#","#tgg#","#ggg#"],k); return p
