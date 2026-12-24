import json,re
def shift_map(d,dx,dy,dh=0):
    c=lambda q:[q[0]+dx,q[1]+dy]
    for k in ['spawns','figures','waypoints','transitions','objects','examines','flags','traps','light_sources','secrets','movers']:
        for o in d.get(k,[]): o['cell']=c(o['cell'])
    for z in d.get('zones',[]):
        if 'points' in z: z['points']=[c(p) for p in z['points']]
        if 'rect' in z: z['rect']=c(z['rect'][:2])+z['rect'][2:]
    for l in d.get('layers',[]):
        if 'points' in l: l['points']=[c(p) for p in l['points']]
        if 'height' in l: l['height']+=dh
        if 'at' in l: l['at']=c(l['at'])
    a=d['art']
    for p in a.get('props',[]): p['at']=c(p['at'])
    if 'still' in a.get('water',{}): a['water']['still']=c(a['water']['still'])
    a['clean_walls']=[[r[0]+dx,r[1]+dy,r[2]+dx,r[3]+dy] for r in a.get('clean_walls',[])]
    a['ruin_stairs']=[[r[0]+dx,r[1]+dy,r[2]] for r in a.get('ruin_stairs',[])]
    a['ruin_block']=[c(r) for r in a.get('ruin_block',[])]
    for b in a.get('ruin_build',[]):
        for k in b:
            if k in('x','x0','x1','cx'): b[k]=round(b[k]+dx,3)
            if k in('z','z0','z1','zc'): b[k]=round(b[k]+dy,3)
            if k in('y','y0','y1','spring','top','bot','deck'): b[k]=round(b[k]+dh,3)
    for m in a.get('moods',[]):
        if 'rect' in m: m['rect']=c(m['rect'][:2])+m['rect'][2:]
    return d
