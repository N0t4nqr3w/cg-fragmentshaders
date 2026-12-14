#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time;
// Output
out vec4 FragColor;

float hash(vec2 p){
    return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
}

void main() {
    // Color
    vec3 color = texture(image, model_uv).rgb;
    // Film Frame
    float frame = floor(time * 24.0);
    // Sepia Tone - gives that brown warm tone.
    vec3 sepia = vec3(
        dot(color, vec3(0.393, 0.769, 0.189)), 
        dot(color, vec3(0.349, 0.686, 0.168)), 
        dot(color, vec3(0.272, 0.534, 0.131)));

    // Fade Look - lowering the contrast to look like an aged film.
    sepia = min(sepia, vec3(1.0));
    sepia - mix(vec3(0.1, 0.08, 0.05), sepia, 0.85);

    // Vignette - dark edges towards the corners.
    vec2 center = model_uv * 2.0 - 1.0;
    float vignette = 1.0 - 0.45 * dot(center, center);
    sepia *= clamp(vignette, 0.0, 1.0);

    // Film Grain
    float fgrain = hash(model_uv * 800.0 + frame) - 0.5;
    sepia += fgrain * 0.12;
    // Brightness Flicker
    float flicker = 1.0 + (hash(vec2(frame, 1.0)) - 0.5) * 0.08;
    sepia *= flicker;
    // Scratches - a vertical line that is randomly placed at every few frames.
    float scratch_frame = floor(time * 6.0);
    float scratch_x = hash(vec2(scratch_frame, 7.0));
    float scratch_on = step(0.6, hash(vec2(scratch_frame, 3.0)));
    float scratch = scratch_on * (1.0 - smoothstep(0.0, 0.0015, abs(model_uv.x - scratch_x)));
    sepia = mix(sepia, vec3(0.9, 0.85, 0.75), scratch * 0.6);

    FragColor = vec4(clamp(sepia, 0.0, 1.0), 1.0);
}
