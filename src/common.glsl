#extension GL_OES_EGL_image_external : require
precision highp float;
uniform samplerExternalOES texUnit;
uniform highp mat4 tex_matrix;
uniform float opacity;   
uniform float gamma;
varying highp vec2 UV;
const float ASP = 2.2222;
vec3 scr(vec2 q) {
    if (q.x < 0.0 || q.y < 0.0 || q.x > 1.0 || q.y > 1.0) return vec3(0.0);
    vec4 t = tex_matrix * vec4(q, 1.0, 1.0);
    return texture2D(texUnit, t.st / t.q).rgb;
}
float hash(vec2 v) { vec3 a = fract(vec3(v.xyx) * 0.1031); a += dot(a, a.yzx + 33.33); return fract((a.x + a.y) * a.z); }
vec2 hash2(vec2 v) { return vec2(hash(v), hash(v + 17.7)); }
float noise(vec2 v) { vec2 i = floor(v), f = fract(v); f = f * f * (3.0 - 2.0 * f);
    return mix(mix(hash(i), hash(i + vec2(1, 0)), f.x), mix(hash(i + vec2(0, 1)), hash(i + vec2(1, 1)), f.x), f.y); }
float fbm(vec2 v) { return noise(v) * 0.55 + noise(v * 2.1 + 5.2) * 0.3 + noise(v * 4.3 + 1.7) * 0.15; }
vec3 effect(vec2 u, vec2 c, float p);
void main() {
    // Some ROMs send opacity = 1 - p*p plus a gamma value; others send 1 - p and no gamma (it stays 0)
    float p = clamp(1.0 - opacity, 0.0, 1.0); if (gamma > 0.0) p = sqrt(p);
    p = acos(1.0 - 2.0 * p) / 3.14159265;        // undo Android's speed-up in the middle: even speed
    vec2 c = (UV - 0.5) * vec2(1.0, ASP);        // centred, square units
    vec3 col = p < 0.004 ? scr(UV) : effect(UV, c, p);
    gl_FragColor = vec4(clamp(col, 0.0, 1.0) * (1.0 - smoothstep(0.93, 1.0, p)), 1.0);
}
