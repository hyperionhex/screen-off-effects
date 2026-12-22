// The screen cracks like glass and the pieces fall away
vec3 effect(vec2 u, vec2 c, float p) {
    float fall = smoothstep(0.16, 1.0, p); vec3 col = vec3(0.0);
    for (int k = 0; k < 3; k++) {                 // three layers of pieces, nearest last
        float fk = float(k); vec2 g = c * 5.0, cell, best; float m1 = 9.0, m2 = 9.0;
        float sp = 0.7 + 0.5 * fk; vec2 off = vec2(c.x * 0.35 * sp * fall, -fall * fall * 2.1 * sp);
        vec2 s = c - off; g = s * 5.0; vec2 b = floor(g);
        for (int y = -1; y <= 1; y++) for (int x = -1; x <= 1; x++) {
            vec2 i = b + vec2(float(x), float(y)); float l = length(i + 0.15 + 0.7 * hash2(i) - g);
            if (l < m1) { m2 = m1; m1 = l; best = i; } else if (l < m2) m2 = l; }
        float id = hash(best + 3.3); if (floor(id * 3.0) != fk) continue;
        vec2 o = (best + 0.5) / 5.0; float an = (id - 0.5) * fall * 1.6; vec2 w = s - o;
        w = mat2(cos(an), -sin(an), sin(an), cos(an)) * w;
        vec3 t = scr((o + w) / vec2(1.0, ASP) + 0.5);
        float edge = smoothstep(0.07, 0.0, m2 - m1) * smoothstep(0.0, 0.1, p);
        vec2 q = s / vec2(1.0, ASP) + 0.5; if (q.x < 0.0 || q.x > 1.0 || q.y < 0.0 || q.y > 1.0) continue;
        col = t * (1.0 - 0.55 * fall * hash(best)) + edge * vec3(0.55, 0.75, 0.9);
    }
    return col * (1.0 - smoothstep(0.7, 1.0, p));
}
