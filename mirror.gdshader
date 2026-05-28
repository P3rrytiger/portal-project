shader_type canvas_item;
uniform sampler2D cam : hint_screen_texture;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	// Called for every pixel the material is visible on.
	//COLOR = vec4(1.0,0.5,0.5,1.0);
	vec3 thing = textureLod(cam, SCREEN_UV, 0.0).rgb;
	COLOR = vec4(thing, 1.0);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
