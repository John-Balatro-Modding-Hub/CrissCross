#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
    #define MY_HIGHP_OR_MEDIUMP highp
#else
    #define MY_HIGHP_OR_MEDIUMP mediump
#endif

extern float time;
extern Image honeycomb;
extern vec2 ratio;
extern vec2 card_pos;
vec3 YELLOW_HONEY = vec3(202., 120., 18.)/255.; // same shit as the badge

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords )
{
	vec4 tex = Texel(texture, texture_coords);
	vec3 honey = Texel(honeycomb, mod(texture_coords*ratio*0.25 + card_pos * 0.015, 1.)).rgb;

	return vec4((tex.rgb + 0.4 * YELLOW_HONEY + 0.1 * (sin(time) + 1 / 2) * YELLOW_HONEY ) * min(0.5 + (vec3(1.) - honey) * (YELLOW_HONEY), 1.), tex.a);
}