#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Color
    vec2 text_coord = model_uv * 2.0 - 1.0;
    float theta = atan(text_coord.y, text_coord.x);
    float radius = pow(length(text_coord), 1.5);
    vec2 fisheye_coord = vec2(radius * cos(theta), radius * sin(theta));
    vec2 final_text_coord = 0.5 * (fisheye_coord + 1.0);
    FragColor = texture(image, final_text_coord);
}
