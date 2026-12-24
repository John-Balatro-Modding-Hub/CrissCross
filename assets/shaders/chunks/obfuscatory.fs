extern float time;
extern float seed;

vec2 random(vec2 value){
 	value = vec2( dot(value, vec2(127.1,311.7)+seed),
 				  dot(value, vec2(269.5,183.3)+seed));
 	return -1.0 + 2.0 * fract(sin(value) * 43758.5453123);
}

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec4 tex = Texel(texture, texture_coords);

	if (tex.rgb == vec3(0.0)){
		float c = (random(texture_coords + vec2(time)).x + 1.0)*0.5;
		tex.rgb = mix(vec3(1.0), vec3(79.0, 99.0, 103.0)/255.0, c);
	}

	return vec4(tex.rgb,tex.a);
}