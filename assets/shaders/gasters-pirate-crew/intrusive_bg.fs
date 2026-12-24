extern float time;
extern float alpha;
extern Image img;
extern vec2 ratio;

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
    float frame = floor(mod(time/.06,60.));
    vec2 framepos = vec2(mod(frame,10.),floor(frame/10.)); // Atlas dims are 10x6
	vec4 tex = Texel(img, mod(texture_coords/ratio*32,1/vec2(10.,6.))+framepos/vec2(10.,6.));
	return vec4(tex.rgb,alpha);
}