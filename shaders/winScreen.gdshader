shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

uniform sampler2D textureWin;
uniform sampler2D textureLose;
void fragment() {
	
	if(distance(UV,vec2(0.5,0.5))<0.5)
	{
		if(UV.x<0.5)
		{
			COLOR = texture(textureWin,UV);
		}
		else
		{
			COLOR = vec4(1,0,0,1);
		}
	}
	else
	{
		COLOR = vec4(0,0,0,0);
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
