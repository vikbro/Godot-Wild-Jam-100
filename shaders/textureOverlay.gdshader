shader_type canvas_item;

uniform sampler2D centerTexture;
uniform vec4 colorToChange;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	if(COLOR.z == colorToChange.z/255.)
	{
		COLOR = texture(centerTexture,UV);
	}
	// Called for every pixel the material is visible on.
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
