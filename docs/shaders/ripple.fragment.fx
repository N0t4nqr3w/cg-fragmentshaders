#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time;
// Output
out vec4 FragColor;

void main() {
    // Color
    vec2 text_coord = model_uv * 2.0 - 1.0;
    float radius = length(text_coord);
    vec2 coord_offset = text_coord * (sin(radius * 30.0 - time * 5.0) + 0.5) / 60.0;
    vec2 final_text_coord = model_uv + coord_offset;
    FragColor = texture(image, final_text_coord);
}
