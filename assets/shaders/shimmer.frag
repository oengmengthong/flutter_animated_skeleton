#version 320 es

precision mediump float;

layout(location = 0) out vec4 fragColor;
layout(location = 0) uniform float u_time;
layout(location = 1) uniform vec4 u_baseColor;
layout(location = 2) uniform vec4 u_highlightColor;
layout(location = 3) uniform int u_direction; // 0 for horizontal, 1 for vertical
layout(location = 4) uniform vec2 u_resolution;

void main() {
    vec2 uv = gl_FragCoord.xy / u_resolution;
    
    float t = u_time;
    float coord = u_direction == 1 ? uv.y : uv.x;
    
    // Create a smooth shimmer band
    float bandWidth = 0.15;
    float band = smoothstep(t - bandWidth, t, coord) - smoothstep(t, t + bandWidth, coord);
    
    // Mix base and highlight colors based on the band
    vec4 color = mix(u_baseColor, u_highlightColor, band);
    
    fragColor = color;
}
