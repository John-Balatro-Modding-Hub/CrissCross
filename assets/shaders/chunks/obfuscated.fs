extern float time;
extern float seed;
extern float level;
extern vec2 size;

vec2 random(vec2 value){
 	value = vec2( dot(value, vec2(127.1,311.7)+seed),
 				  dot(value, vec2(269.5,183.3)+seed));
 	return -1.0 + 2.0 * fract(sin(value) * 43758.5453123);
}

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec2 coords = texture_coords + random(vec2(time) + screen_coords)/size*(level * 0.2);
	vec4 tex = Texel(texture, coords);

	return vec4(tex.rgb,tex.a);
}