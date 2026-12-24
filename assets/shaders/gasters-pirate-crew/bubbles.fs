extern float time;
extern float seed;
extern float level;
extern Image bubbles;
extern vec2 ratio;
extern vec2 adims;

vec3 col = vec3(0x99,0xe5,0x50)/255.; // G.C.GREEN

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec2 coords = texture_coords + vec2(sin(texture_coords.y*adims.y/9+time*level)/adims.x,sin(texture_coords.x*adims.x/13+time*1.6*level)/adims.x);
	vec4 tex = Texel(texture, coords);
	

	vec2 scale = coords*ratio;
	float mask = Texel(bubbles, mod(scale+vec2(sin(scale.y*40)/200+seed,time/10),1)).r;
	return vec4(mix(mix(tex.rgb,tex.rgb*col,level/3),col*.8,mix(0,0.8,mask)),tex.a);

	return tex;
}
