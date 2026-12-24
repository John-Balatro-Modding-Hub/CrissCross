#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
    #define MY_HIGHP_OR_MEDIUMP highp
#else
    #define MY_HIGHP_OR_MEDIUMP mediump
#endif

extern float green;
vec4 GREEN = vec4(75, 194, 146, 255)/255.; // oof owie my eyes why were these converted to fractions

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords )
{
	vec4 tex = Texel(texture, texture_coords);
	return abs(texture_coords.x - 0.5) * 2 < green ? GREEN : tex;
}