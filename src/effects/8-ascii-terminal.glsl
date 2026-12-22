// The screen becomes terminal text, then is deleted line by line
float bit(float n, vec2 g) {                     // 3x5 pixel letter, g.x 0..2, g.y 0..4 from the top
    if (g.x < 0.0 || g.x > 2.0 || g.y < 0.0 || g.y > 4.0) return 0.0;
    return mod(floor(n / floor(exp2(14.0 - g.y * 3.0 - g.x) + 0.5)), 2.0); }

vec3 effect(vec2 u, vec2 c, float p) {
    vec2 N = vec2(36.0, 48.0), g = vec2(u.x, 1.0 - u.y) * N, i = floor(g), f = fract(g);
    vec3 s = scr((vec2(i.x, N.y - 1.0 - i.y) + 0.5) / N); float l = dot(s, vec3(0.3, 0.6, 0.1));
    float ch = l < 0.12 ? 0.0 : l < 0.25 ? 2.0 : l < 0.38 ? 1040.0 : l < 0.5 ? 448.0 : l < 0.62 ? 1488.0 : l < 0.75 ? 21845.0 : l < 0.88 ? 24445.0 : 31727.0;
    float on = bit(ch, floor(f * vec2(4.0, 6.0)));
    vec3 txt = on * mix(vec3(0.25, 1.0, 0.45) * (0.45 + 0.75 * l), s * 1.35, 1.0 - smoothstep(0.25, 0.5, p));
    float scan = smoothstep(0.0, 0.30, p) * 1.15, edge = (1.0 - u.y) - scan;
    vec3 col = mix(txt, scr(u), step(0.0, edge)) + exp(-abs(edge) * 60.0) * vec3(0.3, 1.0, 0.5) * smoothstep(0.0, 0.05, p) * step(p, 0.3);
    float left = (1.0 - smoothstep(0.42, 0.92, p)) * N.x * N.y, me = i.y * N.x + i.x;   // characters still there
    if (p > 0.42) { col *= step(me, left); col += step(abs(i.y - floor(left / N.x)), 0.5) * step(abs(i.x - floor(mod(left, N.x))), 1.0) * vec3(0.5, 1.0, 0.65); }
    return col;
}
