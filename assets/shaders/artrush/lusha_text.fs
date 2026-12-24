// mostly ripped from bos :p
// thanks ruby :3

#if defined(VERTEX) || __VERSION__ > 100 || defined(GL_FRAGMENT_PRECISION_HIGH)
	#define MY_HIGHP_OR_MEDIUMP highp
#else
	#define MY_HIGHP_OR_MEDIUMP mediump
#endif

extern MY_HIGHP_OR_MEDIUMP vec2 lusha_text;
extern float real_time;

#define PI 3.14159265358979323846

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords )
{
	vec2 uv = screen_coords / love_ScreenSize.xy;
    if(uv.x > uv.x*2){
        uv.x = real_time * lusha_text.x;
    }

    float band = floor(mod(
        floor(mod(uv.y * 58. + real_time * 0.2, 2)) +
        floor(mod(uv.x * 58. * love_ScreenSize.x / love_ScreenSize.y + real_time * 0.2, 2)),
        2
    ));

    vec4 col = vec4(221./255., 218./255., 197./255., 1) * band + vec4(211./255., 193./255., 154./255., 1) * (1-band);
    col.a = Texel(texture, texture_coords).a;
    return col;
}

extern MY_HIGHP_OR_MEDIUMP vec2 mouse_screen_pos;
extern MY_HIGHP_OR_MEDIUMP float hovering;
extern MY_HIGHP_OR_MEDIUMP float screen_scale;

#ifdef VERTEX
vec4 position( mat4 transform_projection, vec4 vertex_position )
{
    if (hovering <= 0.){
        return transform_projection * vertex_position;
    }
    float mid_dist = length(vertex_position.xy - 0.5*love_ScreenSize.xy)/length(love_ScreenSize.xy);
    vec2 mouse_offset = (vertex_position.xy - mouse_screen_pos.xy)/screen_scale;
    float scale = 0.2*(-0.03 - 0.3*max(0., 0.3-mid_dist))
                *hovering*(length(mouse_offset)*length(mouse_offset))/(2. -mid_dist);

    return transform_projection * vertex_position + vec4(0,0,0,scale);
}
#endif
