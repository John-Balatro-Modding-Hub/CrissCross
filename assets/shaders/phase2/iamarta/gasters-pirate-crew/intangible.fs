extern number time;
extern number amt;
extern vec2 ratio;
extern vec2 dims;

vec4 effect(vec4 color, Image texture, vec2 texture_coords, vec2 screen_coords) {
    vec2 ratdims = ratio/dims;

    vec2 new_coords = (texture_coords * (ratio/dims)) / vec2(1, dims.x/dims.y);
    vec4 pixel = Texel(texture, texture_coords);

    float ls = cos(-1.5 * (new_coords.x + new_coords.y + time*7));
    float rs = cos(-1.5 * (new_coords.x - new_coords.y + time*3)) + sin(time*5)*2+amt;

    pixel.rgba *= vec4(0.91, 0.9, 1.1, 0.9);
    if (ls < rs - 0.5) {
        pixel.rgba *= vec4 (0.91, 0.9, 1.1, 0.5);
        if (ls < rs - 3) {
            pixel.rgba *= vec4 (0.91, 0.9, 1.1, 0.5);
            if (ls < rs - 5) {
                pixel.a = 0;
            }
        }
    }

    return pixel * color;
}