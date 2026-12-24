extern float time;
extern Image depths_texture;
extern vec2 ratio;

vec3 black = vec3(79,99,103)/255.;

// This is what actually changes the look of card
vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec3 mask = Texel(depths_texture, mod(texture_coords*ratio + vec2(1,.7)*time/40, 1)).rgb;
	vec4 tex = Texel(texture, texture_coords);
	vec3 grey = vec3(tex.r+tex.g+tex.b)/4;
	vec4 outline = (Texel(depths_texture, mod(-texture_coords*ratio + vec2(1,.7)*time/40, 1))+1)/2;
	tex = tex.rgb==black ? outline: vec4(mix(grey, mask, 0.5)/4.*3.,tex.a*.8);
	return tex;
}
