// A neon ring closes in, bending the screen around it
vec3 effect(vec2 u, vec2 c, float p) {
    float r = length(c), R = 1.32 * (1.0 - smoothstep(0.0, 0.94, p)), a = atan(c.y, c.x);
    float d = r - R + 0.018 * sin(a * 6.0 + p * 14.0) * smoothstep(0.0, 0.2, R);
    float bend = exp(-abs(d) * 9.0) * 0.10; vec2 n = c / max(r, 0.001);
    vec2 k = vec2(1.0, ASP);
    vec3 col = vec3(scr((c + n * bend) / k + 0.5).r, scr((c + n * bend * 1.35) / k + 0.5).g, scr((c + n * bend * 1.8) / k + 0.5).b);
    col *= smoothstep(0.012, -0.012, d);
    vec3 neon = 0.5 + 0.5 * cos(a + p * 7.0 + vec3(0.0, 2.1, 4.2)); neon = mix(neon, vec3(0.45, 0.2, 1.0), 0.35);
    return col + neon * (exp(-abs(d) * 26.0) * 1.25 + exp(-abs(d) * 7.0) * 0.30) + exp(-abs(d) * 110.0);
}
