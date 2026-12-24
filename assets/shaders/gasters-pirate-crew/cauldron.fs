extern vec4[3] colours;
extern float fac;
vec3 col1 = vec3(0x01,0x9c,0x94)/255.; // Dark Green
vec3 col2 = vec3(0x3d,0xdb,0x3a)/255.; // Mid Green
vec3 col3 = vec3(0xbc,0xfd,0x87)/255.; // Light Green

vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec4 tex = Texel(texture, texture_coords);
	
	vec3 c = tex.rgb == col1 ? mix(col1,colours[0].rgb,fac) : tex.rgb;
	c = tex.rgb == col2 ? mix(col2,colours[1].rgb,fac) : c;
	c = tex.rgb == col3 ? mix(col3,colours[2].rgb,fac) : c;
	return vec4(c,tex.a);
}
