extern vec4 offset;
// extern float seed;
extern float amp;
extern vec2 size;

vec3 frost = vec3(0xb7,0xdd,0xe9)/255.;

// vec2 random(vec2 value){
// 	value = vec2( dot(value, vec2(127.1,311.7)+seed),
// 				  dot(value, vec2(269.5,183.3)+seed));
// 	return -1.0 + 2.0 * fract(sin(value) * 43758.5453123);
// }

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec4 tex = Texel(texture, texture_coords);

	float a = min(amp,4);
	// copying a lot of this from burnt lmao
	vec2 coord = vec2((texture_coords.x-offset.b/offset.r)*offset.r,(texture_coords.y-offset.a/offset.g)*offset.g);
	vec2 diff = size * 0.5 - abs(coord - size * 0.5);
	float dist = clamp(1.-min(diff.x, diff.y)/5./a,0,1);
	//dist = (1.-cos(clamp(dist,0,1)*3.1415926535))/2;
	//dist = dist > 0 ? dist + (random(coord).x*.1-.05) : 0; // too laggy :sob:
	vec3 c = mix(tex.rgb,frost,.3+a*.125);
	return vec4(mix(c,vec3(1),dist),tex.a);
}