shader_type canvas_item;

uniform sampler2D pattern : source_color, repeat_enable, filter_linear;
uniform float tile_size = 420.0;      // on-screen size of one tile, in pixels
uniform vec2 offset = vec2(0.0);      // slide the pattern if you want a different part

varying vec2 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
}

void fragment() {
	vec3 tex = texture(pattern, (world_pos + offset) / tile_size).rgb;
	COLOR = vec4(COLOR.rgb * tex, COLOR.a);
}
