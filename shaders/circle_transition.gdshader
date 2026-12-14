shader_type canvas_item;
// Circle ("iris") transition.
// progress 0 = fully open (invisible), 1 = screen fully covered.

uniform float progress : hint_range(0.0, 1.0) = 0.0;
uniform vec4 color : source_color = vec4(0.16, 0.12, 0.15, 1.0);
uniform vec4 ring_color : source_color = vec4(0.95, 0.80, 0.52, 1.0);
uniform float ring_width = 8.0;          // pixels, 0 = no ring
uniform vec2 center = vec2(0.5, 0.5);    // where the circle closes to (0-1 screen space)
uniform float softness = 1.5;            // edge anti-aliasing, pixels

void fragment() {
	vec2 screen_size = 1.0 / SCREEN_PIXEL_SIZE;
	vec2 px = SCREEN_UV * screen_size;
	vec2 c = center * screen_size;

	// Radius that just reaches the farthest corner, so progress 0 is fully open.
	float max_r = length(max(c, screen_size - c)) + ring_width + softness;
	float radius = mix(max_r, -ring_width - softness, progress);
	float d = distance(px, c);

	float cover = smoothstep(radius - softness, radius + softness, d);
	float ring = cover * (1.0 - smoothstep(radius + ring_width - softness, radius + ring_width + softness, d));

	COLOR = vec4(mix(color.rgb, ring_color.rgb, ring), color.a * cover);
}
