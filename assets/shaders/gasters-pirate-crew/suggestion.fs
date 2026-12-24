extern float time;
extern float level;
extern vec2 ratio;
extern vec2 dims;
extern vec2 offset;
extern vec2 center;
extern bool domask;

vec3 pink = vec3(234, 87, 209)/255.;
vec3 pink2 = vec3(255, 199, 255)/255.;

#define PI 3.1415926535

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
    vec4 tex = Texel(texture, texture_coords);
    vec2 ratdims = ratio/dims;
    vec2 transformed = (texture_coords * ratdims - center - offset/dims) / vec2(1, dims.x/dims.y);
    
    float len = abs(length(transformed))*2;
    float angle = atan(transformed.x,transformed.y) / PI;
    vec2 polar = vec2(angle, len);

    float level_len = (len/(2-min(3,level)*0.333));
    bool spiral = mod(angle + len - time/(2-0.6*(level-1)), .5)>(.2);
    float fac = 1-(level/4);
    vec3 mask = mix(mix(pink,vec3(1),fac),vec3(1),spiral ? 0 : fac);
    mask = mix(vec3(1),mask,len);

    return tex.rgb==vec3(0)||!domask ? vec4(mix((domask ? vec3(1) : tex.rgb)*mask,mask,level*.15), tex.a) : tex;
}
