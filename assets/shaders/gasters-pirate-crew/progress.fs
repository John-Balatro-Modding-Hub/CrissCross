#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
    #define MY_HIGHP_OR_MEDIUMP highp
#else
    #define MY_HIGHP_OR_MEDIUMP mediump
#endif

// extern MY_HIGHP_OR_MEDIUMP vec2 wdg_progress_bar;
// extern MY_HIGHP_OR_MEDIUMP vec4 uie_details;
// extern MY_HIGHP_OR_MEDIUMP number uie_scale;
// extern MY_HIGHP_OR_MEDIUMP number uie_rot;

extern float progress;
extern Image highlight;

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords )
{
	// float offset = 0;
	// if (uie_scale < 0.00001) {
	// 	offset += 0.0001;
	// }
	// if (uie_details.g < 0.00001) {
	// 	offset += 0.0001;
	// }
	// if (uie_rot < 0.00001) {
	// 	offset += 0.0001;
	// }
	// if (wdg_progress_bar.x == wdg_progress_bar.x * 2) {
	// 	offset += 0.0001;
	// }
	vec4 tex = Texel(texture, texture_coords);
	return texture_coords.x < progress ? Texel(highlight, texture_coords) : Texel(texture, texture_coords);
}