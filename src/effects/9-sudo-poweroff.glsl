// The screen folds into a terminal that types "sudo poweroff" and dies
float bit(float n, vec2 g) {                     // 3x5 pixel letter, g.x 0..2, g.y 0..4 from the top
    if (g.x < 0.0 || g.x > 2.0 || g.y < 0.0 || g.y > 4.0) return 0.0;
    return mod(floor(n / floor(exp2(14.0 - g.y * 3.0 - g.x) + 0.5)), 2.0); }
float letter(float k) { float n = 0.0;
    if (k < 0.5) n = 17492.0;
    else if (k < 1.5) n = 0.0;
    else if (k < 2.5) n = 31183.0;
    else if (k < 3.5) n = 23407.0;
    else if (k < 4.5) n = 27502.0;
    else if (k < 5.5) n = 31599.0;
    else if (k < 6.5) n = 0.0;
    else if (k < 7.5) n = 31716.0;
    else if (k < 8.5) n = 31599.0;
    else if (k < 9.5) n = 23549.0;
    else if (k < 10.5) n = 31207.0;
    else if (k < 11.5) n = 27565.0;
    else if (k < 12.5) n = 31599.0;
    else if (k < 13.5) n = 31204.0;
    else if (k < 14.5) n = 31204.0;
    return n; }

vec3 effect(vec2 u, vec2 c, float p) {
    float shut = smoothstep(0.0, 0.36, p), hh = mix(1.112, 0.09, shut * shut);      // the picture squeezes to a bar
    vec3 col = vec3(0.0); float y = c.y / hh;
    if (abs(y) < 1.0) { float row = floor(u.y * 170.0); float j = (hash(vec2(row, floor(p * 20.0))) - 0.5) * 0.10 * shut;
        vec3 s = scr(vec2(u.x + j, y * 0.5 + 0.5)); float l = dot(s, vec3(0.3, 0.6, 0.1));
        col = mix(s, vec3(0.15, 1.0, 0.4) * l, shut) * (1.0 - smoothstep(0.30, 0.44, p)); }
    col += exp(-abs(abs(c.y) - hh) * 90.0) * vec3(0.2, 1.0, 0.45) * smoothstep(0.0, 0.06, p) * (1.0 - smoothstep(0.34, 0.5, p));
    float px = 0.0140, n = 15.0; vec2 q = vec2(c.x + (n + 1.0) * px * 2.0, 2.5 * px - c.y) / px;
    float k = floor(q.x / 4.0), typed = floor(smoothstep(0.24, 0.66, p) * 1.0 * (n + 1.0));
    float die = smoothstep(0.80, 0.96, p); vec2 cell = floor(vec2(mod(q.x, 4.0), q.y));
    if (q.y >= 0.0 && q.y < 5.0 && k >= 0.0 && k < n && k < typed) col += bit(letter(k), cell) * vec3(0.25, 1.0, 0.45) * step(die, hash(floor(q)) + 0.001);
    if (p > 0.24 && k == typed && q.y >= 0.0 && q.y < 5.0 && cell.x < 3.0) col += vec3(0.25, 1.0, 0.45) * (1.0 - die);
    float glow = exp(-abs(c.y) * 16.0) * smoothstep(0.25, 0.4, p) * (1.0 - die);
    return col + glow * vec3(0.0, 0.10, 0.04);
}
