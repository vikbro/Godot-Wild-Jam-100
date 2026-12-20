shader_type canvas_item;

uniform float angleToHighlight;
uniform bool toHighlight;

uniform vec2 rect_size = vec2(300.0, 300.0); // match the node's size
uniform bool use_my_uv = true;

varying vec2 my_uv;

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

uniform vec2 screenSize;

uniform sampler2D texture1;
uniform sampler2D texture2;
uniform sampler2D texture3;
uniform sampler2D texture4;
uniform sampler2D texture5;

uniform vec4 colors[100];
uniform float weights[100];
uniform int numberOfSegments;

vec4 GetTexturePixel(int index)
{
	vec2 myUV = my_uv;
	
	vec4 color;
	//vec2 myUV = fragCoords.xy / vec2(textureSize(texture1, 0));
	
	int normalIndex = index%4;
	switch(normalIndex)
	{
		case 0:
			color = texture(texture1, myUV);
			break;
		case 1:
			color = texture(texture2, myUV);
			break;
		case 2:
			color = texture(texture3, myUV);
			break;
		case 3:
			color = texture(texture4, myUV);
			break;
		case 4:
			color = texture(texture5, myUV);
			break;
	}
	return color;
}

bool isOnTheEdge(float angle, float currentCount, float distance_)
{
	float difference = angle-currentCount;
	difference = abs(difference);
	
	return difference<(0.001)/distance_;
}

int findIndex(float total)
{
	float current = 0.0;
	for(int i = 0; i<numberOfSegments; i++)
	{
		current += weights[i];
		
		if(current/total > angleToHighlight/(2.0*PI))
		{
			return i;
		}
	}
	return numberOfSegments-1;
}

void fragment() {
	float total = 0.0;
	for(int i = 0; i<numberOfSegments; i++)
	{
		total += weights[i];
	}
	
	int highlightIndex = 0;
	if(toHighlight)
	{
		highlightIndex = findIndex(total);
	}
	
	vec2 center = vec2(0.5,0.5);
	
	if(distance(center,UV)<0.5)
	{
		vec2 directionVector = UV-center;
		float angle = atan(directionVector.y, directionVector.x);
		angle += PI;
		
		float currentCount = 0.0;
		for(int i = 0; i<numberOfSegments; i++)
		{
			currentCount+= weights[i];
			if(isOnTheEdge(angle/(2.0*PI),currentCount/total, length(directionVector)))
			{
				COLOR = vec4(0,0,0,1);
				break;
			}
			if(angle/(2.0*PI) <= currentCount/total)
			{
				COLOR = GetTexturePixel(i);
				//COLOR = (COLOR + colors[i]*0.6)/2.0;
				COLOR += vec4(0,0,0,1);
				if(toHighlight&&i == highlightIndex)
				{
					COLOR = (vec4(1,1,1,1)+COLOR)/2.;
				}
				break;
			}
		}
		if(angle+PI < 0.0)
		{
			COLOR=vec4(1,1,1,1);
		}
	}
	else
	{
		COLOR=vec4(0,0,0,0);
	}
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
