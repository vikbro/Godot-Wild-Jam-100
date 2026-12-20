shader_type canvas_item;

varying vec2 my_uv;
uniform vec2 rect_size = vec2(300.0, 300.0); // match the node's size

vec2 GetMyUV(vec2 uv, mat4 model_matrix) {
	vec2 x_axis = model_matrix[0].xy;
	vec2 y_axis = model_matrix[1].xy;

	mat2 rotation = mat2(normalize(x_axis), normalize(y_axis));
	vec2 size = rect_size * vec2(length(x_axis), length(y_axis));

	// Offset from the center, rotated the same way as the node.
	vec2 offset = rotation * ((uv - 0.5) * size);

	return offset / size + 0.5;
}

void vertex() {
	my_uv = GetMyUV(UV, MODEL_MATRIX);
}

uniform sampler2D textureWin;
uniform sampler2D textureLose;
void fragment() {
	
	if(distance(my_uv,vec2(0.5,0.5))<0.5)
	{
		if(UV.x<0.5)
		{
			COLOR = texture(textureWin,UV);
		}
		else
		{
			COLOR = texture(textureLose,UV);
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
