import json
J=lambda v:json.dumps(v,ensure_ascii=False)
kit=json.load(open('assets/dungeon_kit/kit.json'))['assets']
def storey(st,ind):
    a=[]
    for k,v in st.items():
        if k in('rows','props'): a.append('%s "%s": [\n%s\n%s ]'%(ind,k,',\n'.join(ind+'  '+J(x) for x in v),ind))
        else: a.append('%s "%s": %s'%(ind,k,J(v)))
    return '{\n'+',\n'.join(a)+'\n'+ind+'}'
def house(h):
    a=[]
    for k,v in h.items():
        if k=='storeys': a.append('   "storeys": [\n'+',\n'.join('    '+storey(x,'    ') for x in v)+'\n   ]')
        elif k=='cellar': a.append('   "cellar": '+storey(v,'   '))
        else: a.append('   "%s": %s'%(k,J(v)))
    return '  {\n'+',\n'.join(a)+'\n  }'
def check(h):
    bad=[]
    sz=(len(h['storeys'][0]['rows']),len(h['storeys'][0]['rows'][0]))
    for s in h['storeys']+([h['cellar']] if 'cellar' in h else []):
        for i,r in enumerate(s['rows']): assert len(r)==sz[1],(h['id'],i,r,len(r))
        assert len(s['rows'])==sz[0]
        seen=set()
        for p in s['props']:
            assert p[0] in kit and p[1] in kit[p[0]]['variants'],(p,list(kit.get(p[0],{}).get('variants',{})))
            if s['rows'][p[3]][p[2]] in '#dUNO ': bad.append((h['id'],s.get('name',{}).get('ko'),p,s['rows'][p[3]][p[2]]))
        for k in('objects','examines','light_sources','spawns','figures'):  # 도면 안 칸이 바닥인가
            for o in s.get(k,[]):
                x,y=o['cell']
                if s['rows'][y][x] in '# O' and not(k=='examines'): bad.append((h['id'],s.get('name',{}).get('ko'),k,o['id'],o['cell'],s['rows'][y][x]))
    for b in bad: print('자리 고칠 것',b)
    assert not bad
def put(path,houses,drop_rects):
    s=open(path).read(); m=json.loads(s); dec=json.JSONDecoder()
    ids={h['id'] for h in houses}
    for h in houses: check(h)
    keep=[h for h in m.get('houses',[]) if h['id'] not in ids]+houses
    txt='"houses": [\n'+',\n'.join(house(h) for h in keep)+'\n ]'
    if '"houses": [' in s:
        i=s.index('"houses": ['); _,e=dec.raw_decode(s[i+10:]); s=s[:i]+txt+s[i+10+e:]
    else:
        s=s.rstrip(); assert s[-1]=='}'; s=s[:-1].rstrip()+',\n '+txt+'\n}\n'
    i=s.index('"buildings": [')+13; v,e=dec.raw_decode(s[i:])
    v=[b for b in v if b['rect'][:2] not in drop_rects]; s=s[:i]+J(v)+s[i+e:]
    json.loads(s); open(path,'w').write(s)
