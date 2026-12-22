// Digital breakdown: torn slices, split colours, then blocks drop out
vec3 effect(vec2 u, vec2 c, float p) {
    float t = floor(p * 14.0), amt = smoothstep(0.0, 0.5, p);
    float row = floor(u.y * 34.0), big = floor(u.y * 9.0 + t * 0.37);
    float sh = (hash(vec2(row, t)) - 0.5) * step(0.55, hash(vec2(row, t + 9.0))) * 0.30 + (hash(vec2(big, t + 4.0)) - 0.5) * 0.18;
    vec2 q = vec2(u.x + sh * amt, u.y); float s = 0.012 + 0.05 * amt * hash(vec2(t, 2.0));
    vec3 col = vec3(scr(q + vec2(s, 0)).r, scr(q).g, scr(q - vec2(s, 0)).b);
    vec2 b = floor(vec2(u.x * 9.0, u.y * 40.0)); float gone = hash(b + 7.0);
    float cut = smoothstep(0.22, 0.95, p);
    float edge = step(cut, gone + 0.07) - step(cut, gone);
    col *= step(cut, gone); col *= 0.86 + 0.14 * sin(u.y * 900.0);
    return col + edge * step(0.02, cut) * mix(vec3(0.0, 1.0, 0.9), vec3(1.0, 0.1, 0.6), step(0.5, hash(b)));
}
