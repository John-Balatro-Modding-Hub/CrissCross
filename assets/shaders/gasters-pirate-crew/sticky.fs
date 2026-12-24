extern float seed;
extern vec2 size;
extern vec4 offset;

vec3 gcol = vec3(0xff,0xe5,0xc2)/255.; // hey guys, i think i found a glue

vec2 random(vec2 value){
	value = vec2( dot(value, vec2(127.1,311.7)+seed*50), // seed is exaggerated bc otherwise things look too similar
				  dot(value, vec2(269.5,183.3)+seed*50));
	return -1.0 + 2.0 * fract(sin(value) * 43758.5453123);
}

float seamless_noise(vec2 uv, vec2 _period) {
	uv = uv * 40.;
	vec2 cellsMinimum = floor(uv);
	vec2 cellsMaximum = ceil(uv);
	vec2 uv_fract = fract(uv);
	
	cellsMinimum = mod(cellsMinimum, _period);
	cellsMaximum = mod(cellsMaximum, _period);
	
	vec2 blur = smoothstep(0.0, 1.0, uv_fract);
	
	vec2 lowerLeftDirection = random(vec2(cellsMinimum.x, cellsMinimum.y));
	vec2 lowerRightDirection = random(vec2(cellsMaximum.x, cellsMinimum.y));
	vec2 upperLeftDirection = random(vec2(cellsMinimum.x, cellsMaximum.y));
	vec2 upperRightDirection = random(vec2(cellsMaximum.x, cellsMaximum.y));
	
	vec2 fraction = fract(uv);
	
	return mix( mix( dot( lowerLeftDirection, fraction - vec2(0, 0) ),
					 dot( lowerRightDirection, fraction - vec2(1, 0) ), blur.x),
				mix( dot( upperLeftDirection, fraction - vec2(0, 1) ),
					 dot( upperRightDirection, fraction - vec2(1, 1) ), blur.x), blur.y) * 0.8 + 0.5;
}

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec2 coord = vec2((texture_coords.x-offset.b/offset.r)*offset.r,(texture_coords.y-offset.a/offset.g)*offset.g);
	vec4 tex = Texel(texture,texture_coords);
	
	float noise = seamless_noise(coord/600.,vec2(40.,0.));
	float glue = clamp(noise-(coord/size).y/.7,0.,1.);
	
	vec3 c = glue>0 ? mix(tex.rgb,gcol,mix(1,0,noise/2)) * gcol: tex.rgb;
	return vec4(c,tex.a);
}
