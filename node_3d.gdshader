shader_type spatial;
render_mode unshaded;
varying vec3 pos;
varying vec3 cam_pos;
varying float delta;
uniform vec3 campos;
uniform sampler2D cam : hint_screen_texture;
uniform sampler3D cam2;
uniform sampler2D test1:source_color,hint_default_transparent;
//varying 

vec3 to_proper_scale(vec3 vector) {
	return((vector + vec3(1,1,1))*(1.0/2.0));
}

void vertex() {
	// Called for every vertex the material is visible on.
	pos = VERTEX;
	cam_pos = (MODELVIEW_MATRIX * vec4(0,0,1.0,1.0)).xyz - NODE_POSITION_VIEW;
	delta=0.0;
	
	//VERTEX += vec3(0.0,1.0,0.0);
	//TEXTURE.
	
}

void fragment() {
	
	// Called for every pixel the material is visible on.
	//ALBEDO = to_proper_scale(pos);
	ALBEDO = vec3(1.0,1.0,1.0);
	
	//ALBEDO = textureLod(test1, vec2(VERTEX.x + 0.0, VERTEX.y), 0.0).rgb;
	ALBEDO = textureLod(test1, vec2(cos(delta)*SCREEN_UV.x + sin(delta)* SCREEN_UV.y, cos(delta)*SCREEN_UV.y- sin(delta)* SCREEN_UV.x), 0.0).rgb;
	ALBEDO = ALBEDO/1.0;
	
	//if (dot(CAMERA_DIRECTION_WORLD,(CAMERA_POSITION_WORLD-(INV_VIEW_MATRIX * vec4(VERTEX,1.0)).xyz)) > 0.0){
		//ALBEDO = vec3(1,1,1);
	//}
	//vec3 localpos = (INV_VIEW_MATRIX * vec4(VERTEX,1.0)).xyz;
	//localpos -= NODE_POSITION_WORLD
	
	//if( dot((  (MODEL_MATRIX * vec4(VERTEX,1.0)).xyz  -NODE_POSITION_VIEW), NODE_POSITION_VIEW)>0.0){
		////ALBEDO = vec3(1,1,1);
	//}
	if(pos.z * dot(cam_pos, NODE_POSITION_VIEW)<0.0){
		ALBEDO = vec3(1,1,1);
		ALPHA = 0.0;
	}
	
}



//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
