extern float time;
extern float level;
extern vec2 ratio;
extern vec2 dims;
extern vec2 offset;

float pingpong(float a){
    float anew = mod(a, 2.0);
    if (anew > 1.0) { anew = 2.0 - anew; }
    return anew;
}


vec3 rgb2hsv(vec4 c)
{
    vec4 K = vec4(0.0, -1.0 / 3.0, 2.0 / 3.0, -1.0);
    vec4 p = mix(vec4(c.bg, K.wz), vec4(c.gb, K.xy), step(c.b, c.g));
    vec4 q = mix(vec4(p.xyw, c.r), vec4(c.r, p.yzx), step(p.x, c.r));

    float d = q.x - min(q.w, q.y);
    float e = 1.0e-10;
    return vec3(abs(q.z + (q.w - q.y) / (6.0 * d + e)), d / (q.x + e), q.x);
}

vec3 hsv2rgb(vec3 c)
{
    vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
    vec3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
    return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}

vec4 lerp(vec4 a, vec4 b, float t) {
	return (b * t) + (a * (1 - t));
}


vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec4 col = Texel(texture, texture_coords);
    vec2 ratdims = ratio/dims;
    vec2 transformed = (texture_coords * ratdims - offset/dims) / vec2(1, dims.x/dims.y);

	vec3 hsv = rgb2hsv(col);
	hsv.b = hsv.b * (1 - (distance(transformed, vec2(0.5, 0.5)) * level / 10.0));
	//hsv.r = fract(hsv.r + (time * level / 6.0));
	//hsv = rgb2hsv(lerp(col, vec4(hsv2rgb(hsv), col.a), distance(transformed, vec2(0.5, 0.5)) * (level / 3.0)));
	if (abs(sin((time * (level + 1)) + (distance(transformed, vec2(0.5, 0.5)) * 15))) > 1 - (level * 0.05)) {
		//hsv.r = fract(hsv.r + (time * level / 6.0));
		hsv.g = hsv.g * ((3 + level) / 6.0);
		hsv.b = 1 - ((1 - hsv.b) / ((level * 0.2) + 1));
	}
	else {
		//hsv.g = 1 - ((1 - hsv.g) / ((level / 2.0) + 1));
		hsv.b = hsv.b * (0.8 + ((3 - level) * (0.1 / 3.0)));
	}
	vec3 new_col = hsv2rgb(hsv);
	return vec4(new_col, col.a);


	//vec4 col = Texel(texture,texture_coords);
	//vec3 hsv = rgb2hsv(vec3(col.r, col.g, col.b));
	//hsv.r = fract(hsv.r + time);
	//hsv.g = 0;
	//vec3 new_col = hsv2rgb(hsv);
	//return vec4(transformed.x, transformed.y, 0.00001 * time - level, col.a);
	//return vec4(col.r - (pingpong(time) * 0.5), col.g - (pingpong(time + (2.0/3.0)) * 0.5), col.b - (pingpong(time + (4.0/3.0)) * 0.5), col.a);
}