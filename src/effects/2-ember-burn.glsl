// Burns away like paper, with glowing edges and sparks
vec3 effect(vec2 u, vec2 c, float p) {
    float n = fbm(c * 5.0 + 3.0) * 0.75 + u.y * 0.55;
    float d = n - p * 1.42 + 0.08;
    vec3 col = scr(u) * smoothstep(0.0, 0.16, d);
    float on = smoothstep(0.0, 0.10, p);
    col += on * exp(-abs(d) * 42.0) * vec3(1.0, 0.42, 0.06) * 1.5 + on * exp(-abs(d) * 130.0) * vec3(1.0, 0.85, 0.5);
    vec2 g = vec2(c.x, c.y - p * 0.9) * 26.0; vec2 h = hash2(floor(g));
    float sp = smoothstep(0.16, 0.0, length(fract(g) - 0.25 - h * 0.5)) * step(0.86, h.x) * smoothstep(-0.45, -0.02, d) * step(d, 0.0);
    return col + sp * vec3(1.0, 0.55, 0.15);
}
