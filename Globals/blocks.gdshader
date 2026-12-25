shader_type canvas_item;
// La pantalla se tapa a bloques. A cada uno le toca en un momento, y al salir brilla

uniform float covered : hint_range(0.0, 1.0) = 0.0;
uniform vec2 blocks = vec2(48.0, 27.0);
uniform vec4 cyan : source_color = vec4(0.176, 1.0, 0.945, 1.0);
uniform vec4 pink : source_color = vec4(1.0, 0.35, 0.95, 1.0);

float chance(vec2 block) {
	return fract(sin(dot(block, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec2 block = floor(UV * blocks);
	float turn = 0.7 * chance(block) + 0.3 * block.x / blocks.x;
	float since = covered * 1.12 - turn;
	if (since <= 0.0) {
		COLOR.a = 0.0;
	} else if (since < 0.12) {
		COLOR = mix(cyan, pink, step(0.75, chance(block + 7.0)));
	}
}
