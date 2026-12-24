#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
    #define MY_HIGHP_OR_MEDIUMP highp
#else
    #define MY_HIGHP_OR_MEDIUMP mediump
#endif

extern float time;
extern float card_x;
extern float card_y;

vec4 YELLOW = vec4(1., 1., 0., 1.); 

float flicker(float x){
    float a = pow(sin(x),100.) + pow(sin(x),20.) - pow(sin(x),10.) + pow(sin(x),5.);
    return max(0., 1.-(fract(pow(a, 2.))-0.25*fract(x)));
}

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords )
{
	vec4 tex = Texel(texture, texture_coords);
	return vec4(tex.rgb * vec3(1. - 0.2 * min(flicker(time + card_x + card_y), 1.)) * YELLOW.xyz, tex.a);
}