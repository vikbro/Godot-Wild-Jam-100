shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

uniform vec4 colors[100];
uniform float weights[100];
uniform int numberOfSegments;

void fragment() {
	float total = 0.0;
	for(int i = 0; i<numberOfSegments; i++)
	{
		total += weights[i];
	}
	
	if(COLOR == vec4(0,0,0,1))
	{
		vec2 center = vec2(0.5,0.5);
		vec2 directionVector = UV-center;
		float angle = atan(directionVector.y, directionVector.x);
		angle += PI;
		
		float currentCount = 0.0;
		for(int i = 0; i<numberOfSegments; i++)
		{
			currentCount+= weights[i];
			if(angle/(2.0*PI) <= currentCount/total)
			{
				COLOR = colors[i];
				break;
			}
		}
		if(angle+PI < 0.0)
		{
			COLOR=vec4(1,1,1,1);
		}
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
