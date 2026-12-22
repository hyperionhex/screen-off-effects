// The screen swirls into a black hole with a burning ring
vec3 effect(vec2 u, vec2 c, float p) {
    float r = length(c), e = p * p, hole = 0.30 * smoothstep(0.0, 0.45, p) * (1.0 - smoothstep(0.62, 0.97, p));
    float a = atan(c.y, c.x) + e * 5.0 / (r * 2.2 + 0.25);
    float rr = r + e * 1.7 / (r * 2.0 + 0.35);
    vec2 q = vec2(cos(a), sin(a)) * rr;
    vec3 col = scr(q / vec2(1.0, ASP) + 0.5) * (1.0 - 0.35 * p);
    float d = r - hole; col *= smoothstep(0.0, 0.05, d);
    float swirl = 0.65 + 0.35 * sin(a * 3.0 + p * 20.0);
    float ring = exp(-abs(d) * 38.0) + 0.35 * exp(-max(d, 0.0) * 9.0) * step(0.0, d);
    float on = smoothstep(0.08, 0.35, p);
    return col + ring * swirl * on * mix(vec3(1.0, 0.45, 0.08), vec3(1.0, 0.9, 0.7), exp(-abs(d) * 70.0));
}
