shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}


void fragment() {
	vec2 rect_position = vec2(300.0, 300.0);
	float size = 700.0;

	vec2 uv = (FRAGCOORD.xy - rect_position) / size;

	// Keep only pixels inside the square.
	if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
		discard;
	}

	COLOR = vec4(uv, 0.0, 1.0);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
