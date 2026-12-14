shader_type canvas_item;
// Bends whatever this node draws into an arc (used on the title RichTextLabel).
// Each vertex is pushed down by how far it is from the middle, so letters
// further out sit lower and tilt with the curve.

uniform float radius = 700.0;    // bigger = flatter arc
uniform float center_x = 600.0;  // half of the label's width

void vertex() {
	float dx = VERTEX.x - center_x;
	VERTEX.y += dx * dx / (2.0 * radius);
}
