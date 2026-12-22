// The screen turns to glowing dust and drifts away
vec3 effect(vec2 u, vec2 c, float p) {
    float G = 46.0; vec3 sum = vec3(0.0); vec2 g0 = c * G;
    float w0 = u.x * 0.45 + (1.0 - u.y) * 0.25 + fbm(c * 4.0) * 0.45;
    float solid = smoothstep(0.0, 0.05, w0 - p * 1.35 + 0.04);
    float tt = max(p * 1.35 - w0, 0.0);
    vec2 drift = vec2(-0.55, 0.42) * tt * 0.9 + (vec2(fbm(c * 3.0 + p), fbm(c * 3.0 + 9.0 - p)) - 0.5) * tt * 1.3;
    vec2 s = c + drift, g = s * G, i = floor(g); vec2 h = hash2(i);
    vec2 q = (i + 0.5) / G / vec2(1.0, ASP) + 0.5;
    float size = 0.62 * (1.0 - smoothstep(0.0, 0.55, tt)) ;
    float dot1 = smoothstep(size, size * 0.4, length(fract(g) - 0.5 - (h - 0.5) * 0.3)) * step(0.01, size);
    vec3 dust = scr(q) * 1.5 + 0.12 * vec3(0.7, 0.8, 1.0) * step(0.6, h.x);
    vec3 col = mix(dust * dot1 * (1.0 - smoothstep(0.3, 0.6, tt)), scr(u), solid);
    return col + smoothstep(0.05, 0.0, abs(w0 - p * 1.35 + 0.02)) * vec3(0.35, 0.5, 0.9) * smoothstep(0.0, 0.1, p) * 0.8;
}
