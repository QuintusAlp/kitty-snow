#language slang 2026
// Animated snowflakes falling behind the terminal text.
// SPDX-License-Identifier: MIT
// The settings below can be overridden from snow.pipeline.

import kitty_custom_shader_types;

static const float SNOW_OPACITY = 0.18f;  // flake visibility (0 to 1)
static const float SNOW_DENSITY = 0.45f;  // share of grid cells holding a flake (0 to 1)
static const float SNOW_SPEED = 1.0f;     // fall speed
static const float SNOW_SIZE = 1.0f;      // flake size
static const float3 SNOW_COLOR = float3(0.85f, 0.92f, 1.0f);
static const int LAYERS = 5;              // depth layers

float hash(float2 p, float seed) {
    float3 q = frac(float3(p.x, p.y, p.x) * 0.1031f + seed * 0.137f);
    q += dot(q, q.yzx + 33.33f);
    return frac((q.x + q.y) * q.z);
}

// Six-armed crystal; p and r are in pixels
float crystal(float2 p, float r, float angle) {
    float len = length(p);
    if (len > r * 1.2f) return 0.0f;
    float sector = 1.04719755f;
    float a = atan2(p.y, p.x) + angle;
    a = abs(a - sector * floor(a / sector + 0.5f));
    float2 q = len * float2(cos(a), sin(a));
    float dist = length(q - float2(clamp(q.x, 0.0f, r), 0.0f));
    // two pairs of barbs, at 60 degrees from the arm
    float2 dir = float2(0.5f, 0.8660254f);
    for (int i = 0; i < 2; i++) {
        float2 b = q - float2(r * (0.42f + 0.28f * float(i)), 0.0f);
        float l = r * (0.30f - 0.08f * float(i));
        dist = min(dist, length(b - dir * clamp(dot(b, dir), 0.0f, l)));
    }
    float w = max(0.55f, r * 0.055f);
    return 1.0f - smoothstep(w, w + 1.0f, dist);
}

public float4
fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    float2 px = t.pos * float2(d.viewport_size_pixels);
    float time = d.wrapped_time(3600);
    float snow = 0.0f;

    for (int i = 0; i < LAYERS; i++) {
        float n = float(i);
        float depth = (n + 1.0f) / float(LAYERS);  // 1 = foreground
        float cell = lerp(45.0f, 150.0f, depth);
        float2 p = px;
        p.y += time * SNOW_SPEED * lerp(14.0f, 48.0f, depth);
        p.x += sin(time * 0.15f + n * 1.7f) * 25.0f * depth + n * 37.0f;
        float2 id = floor(p / cell);
        if (hash(id, n + 1.0f) > SNOW_DENSITY) continue;

        float rnd = hash(id, n + 11.0f);
        float r = lerp(1.2f, 11.0f, depth * depth) * lerp(0.7f, 1.2f, rnd) * SNOW_SIZE;
        // Keep each flake inside its cell so it is never clipped
        float sway = cell * 0.08f;
        float room = max(0.0f, cell * 0.5f - r * 1.2f - sway - 1.0f);
        float2 c = (float2(hash(id, n + 21.0f), hash(id, n + 31.0f)) * 2.0f - 1.0f) * room;
        c.x += sin(time * lerp(0.5f, 1.1f, rnd) + rnd * 6.28f) * sway;
        float2 q = p - (id + 0.5f) * cell - c;

        float flake = r < 4.0f
            ? 1.0f - smoothstep(r * 0.3f, r + 0.8f, length(q))
            : crystal(q, r, rnd * 6.28f + time * (rnd - 0.5f) * 0.6f);
        snow = max(snow, flake * lerp(0.45f, 1.0f, depth));
    }

    // Only draw where the terminal shows its background, so text stays intact
    float3 shown = color.a > 0.001f ? color.rgb / color.a : d.active_window_background.rgb;
    float3 diff = abs(sqrt(saturate(shown)) - sqrt(saturate(d.active_window_background.rgb)));
    float is_bg = 1.0f - smoothstep(0.015f, 0.08f, max(diff.x, max(diff.y, diff.z)));

    float s = saturate(snow * SNOW_OPACITY * is_bg);
    return float4(lerp(color.rgb, SNOW_COLOR, s), lerp(color.a, 1.0f, s));
}
