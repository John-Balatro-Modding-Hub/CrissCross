// Adapted from https://github.com/cloudsbelow/auspicioushelper/blob/main/Effects/auspicioushelper/misc/dream.fx

extern float time;
extern vec2 cpos;

float hash(vec3 p) {
	return fract(sin(dot(p, vec3(12.9898, 78.233, 45.164))) * 43758.5453);
}
float hash(vec2 p, float o){
	return fract(sin(dot(vec3(p,o), vec3(12.9898, 78.233, 45.164))) * 43758.5453);
}

// Colour to check for to replace with the colours
vec3 mask_colour = vec3(91,155,170)/255.;

// For some reason I have to do this to index colours
vec3 getColour(int id) {
	vec3 colours[6];
	
	colours[0] = vec3(0.95,0.4,0.4);
	colours[1] = vec3(0.7,0.3,1);
	colours[2] = vec3(0.2,0.8,0.3);
	colours[3] = vec3(0,0.2,1);
	colours[4] = vec3(0.9,0.75,0);
	colours[5] = vec3(0.2,0.8,1);
	
	return colours[id];
}

vec3 dream(vec2 pos) {
	// The if statements limit scope of contained variables
	if(true){ // Big Stars
		vec2 hpos = floor(pos+cpos*0.65)/10;
		vec2 hcell = floor(hpos);
		vec2 hoffset = (hpos-hcell)*10;
		vec2 seed = floor(vec2(2+6*hash(hcell,0),2+6*hash(hcell,1)));
		vec2 del = hoffset-seed;
		float l1 = abs(del.x)+abs(del.y);
		float chash = hash(seed,2);
		float fchash = floor(chash*16);
		if(abs(l1-sin(time*10+chash*6.283*16/3)*0.75-0.5)<1 && fchash<3){
			return clamp(1-fchash,0.,1.)*getColour(0)+clamp(1-abs(fchash-1),0.,1.)*getColour(1)+clamp(fchash-1,0.,1.)*getColour(2);
	}}
	if(true){ // Medium Stars
		vec2 hpos = floor(pos+cpos*0.32)/7;
		vec2 hcell = floor(hpos);
		vec2 hoffset = (hpos-hcell)*7;
		vec2 seed = floor(vec2(1+5*hash(hcell,3),1+5*hash(hcell,4)));
		vec2 del = hoffset-seed;
		float l1 = abs(del.x)+abs(del.y);
		float chash = hash(seed,5);
		float fchash = floor(chash*25);
		if(l1<sin(time*10+chash*6.283*35/3)*0.75+1 && fchash<3){
			return clamp(1-fchash,0.,1.)*getColour(3)+clamp(1-abs(fchash-1),0.,1.)*getColour(5)+clamp(fchash-1,0.,1.)*getColour(4);
	}}
	if(true){ // Small Stars
		vec2 hpos = floor(pos+cpos*0.17);
		float fchash = floor(hash(hpos,6)*3);
		float item = max(max(hash(hpos,7),hash(hpos+vec2(100,100),8)),hash(hpos+vec2(200,300),9));
		if(item<0.15){
			return clamp(1-fchash,0.,1.)*getColour(0)+clamp(1-abs(fchash-1),0.,1.)*getColour(1)+clamp(fchash-1,0.,1.)*getColour(4);
	}}
	return vec3(0);
}


vec4 effect( vec4 colour, Image texture, vec2 texture_coords, vec2 screen_coords ) {
	vec4 col = Texel(texture,texture_coords);
	if (mask_colour != col.rgb || col.a==0.) {return col*colour;}
	col = vec4(dream(screen_coords),col.a);
	return col*colour;
}