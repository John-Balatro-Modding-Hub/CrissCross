extern float time;
extern Image img;
extern vec2 ratio;

// This is what actually changes the look of card
vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	float frame = floor(mod(time/.2,5.))/5.;
	vec2 coord = vec2(texture_coords*ratio);
	coord = vec2(coord.x + sin(time+coord.y*20)/158.,coord.y);
	vec3 mask = Texel(img,mod(coord,vec2(1/5.,1))+vec2(frame,0)).rgb;
	vec4 tex = Texel(texture, texture_coords);
	return vec4(tex.rgb*mask,tex.a);
}
