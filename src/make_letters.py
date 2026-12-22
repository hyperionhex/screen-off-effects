# reads the drawn letters and writes the Matrix effect with them built in
import sys,zlib,struct
d=open(sys.argv[1],'rb').read(); o=8; z=b''
while o<len(d):
    n,t=struct.unpack('>I4s',d[o:o+8]); b=d[o+8:o+8+n]; o+=12+n
    if t==b'IHDR': w,h,bd,ct=struct.unpack('>IIBB',b[:10])
    if t==b'IDAT': z+=b
bpp={2:3,6:4,0:1}[ct]; raw=zlib.decompress(z); R=[]; prev=bytearray(w*bpp); p=0
for y in range(h):
    f=raw[p]; l=bytearray(raw[p+1:p+1+w*bpp]); p+=1+w*bpp
    for i in range(len(l)):
        a=l[i-bpp] if i>=bpp else 0; b=prev[i]; c=prev[i-bpp] if i>=bpp else 0
        if f==1: l[i]=(l[i]+a)&255
        elif f==2: l[i]=(l[i]+b)&255
        elif f==3: l[i]=(l[i]+(a+b)//2)&255
        elif f==4:
            q=a+b-c; pa,pb,pc=abs(q-a),abs(q-b),abs(q-c); l[i]=(l[i]+(a if pa<=pb and pa<=pc else b if pb<=pc else c))&255
    R.append(l); prev=l
G=[]
for g in range(48):
    X,Y=g%10*64,g//10*96; rows=[]
    for r in range(12): rows.append([int(sum(R[Y+r*8+a][(X+q*8+b)*bpp] for a in range(8) for b in range(8))/64>255*.40) for q in range(8)])
    G.append(rows)
for s in range(0,16,8):
    for r in range(12): print('  '.join(''.join('#' if v else '.' for v in G[g][r]) for g in range(s,s+8)))
    print()
V=[['%d.0'%int(''.join(str(v) for row in g[k*3:k*3+3] for v in row),2) for k in range(4)] for g in G]
def tree(a,b,ind='    '):
    if b-a==1: return f'{ind}return vec4({",".join(V[a])});\n'
    m=(a+b)//2; return f'{ind}if (k < {m-.5}) {{\n{tree(a,m,ind+" ")}{ind}}} else {{\n{tree(m,b,ind+" ")}{ind}}}\n'
src='''// Green letters rain down and eat the screen
vec4 glyph(float k) {                 // 48 letters, 8x12 dots each, 3 rows per number
'''+tree(0,48)+'''    return vec4(0.0);
}
float dotAt(vec4 g, vec2 q) {
    if (q.x < 0.0 || q.x > 7.0 || q.y < 0.0 || q.y > 11.0) return 0.0;
    float b = floor(q.y / 3.0), n = b < 0.5 ? g.x : b < 1.5 ? g.y : b < 2.5 ? g.z : g.w;
    return mod(floor(n / floor(exp2(23.0 - (q.y - b * 3.0) * 8.0 - q.x) + 0.5)), 2.0);
}
vec3 effect(vec2 u, vec2 c, float p) {
    vec2 N = vec2(42.0, 60.0), g = vec2(u.x, 1.0 - u.y) * N, i = floor(g), f = fract(g);
    float h = hash(vec2(i.x, 3.0)), sp = 1.0 + 0.35 * hash(vec2(i.x, 8.0));
    float head = (p * 1.36 * sp - h * 0.30) * N.y, d = head - i.y;       // rows behind the falling head
    if (d < 0.0) return scr(u) * (1.0 - 0.25 * smoothstep(-10.0, 0.0, d));
    vec4 G = glyph(floor(hash(i + 31.0 * floor(p * 7.0) * step(0.75, hash(i + 2.0))) * 47.99));
    vec2 q = f * vec2(9.0, 13.0) - 1.0, a = floor(q), m = fract(q);      // smooth the dots into strokes
    float on = mix(mix(dotAt(G, a), dotAt(G, a + vec2(1, 0)), m.x), mix(dotAt(G, a + vec2(0, 1)), dotAt(G, a + 1.0), m.x), m.y);
    float ink = smoothstep(0.32, 0.62, on), gap = step(0.10, hash(i + 5.0));
    float l = dot(scr((vec2(i.x, N.y - 1.0 - i.y) + 0.5) / N), vec3(0.3, 0.6, 0.1));
    float tail = exp(-d * 0.040) * (1.0 - smoothstep(0.72, 0.97, p));
    float lane = 0.40 + 0.75 * hash(vec2(i.x, 12.0));                    // some columns bright, some dim
    vec3 col = mix(vec3(0.05, 0.85, 0.28), vec3(0.25, 1.0, 0.62), step(0.8, hash(vec2(i.x, 21.0)))) * (ink + 0.22 * on) * gap * lane * (0.85 + 0.6 * l) * tail * 1.25;
    col += vec3(0.0, 0.07, 0.02) * tail * lane;
    return col + step(d, 1.4) * ink * vec3(0.75, 1.0, 0.85);
}
'''
open('effects/7-matrix-rain.glsl','w').write(src)
