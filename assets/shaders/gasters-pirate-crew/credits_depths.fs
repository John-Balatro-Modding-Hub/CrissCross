extern float time;
extern Image depths_texture;

vec2 ratio = vec2(320,240)/256.;
vec3 black = vec3(79,99,103)/255.;

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec3 mask = Texel(depths_texture, mod(texture_coords*ratio + vec2(1,.7)*time/40, 1)).rgb*.4;
	vec4 tex = Texel(texture, texture_coords);
	vec3 grey = vec3(tex.r+tex.g+tex.b)/4;
	return vec4(mix(mask,tex.rgb,tex.a),1);
}
