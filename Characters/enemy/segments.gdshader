shader_type canvas_item;
// Parte el dibujo en franjas y las mueve de lado. Cuanta menos vida queda, más se rompe

uniform float breakage : hint_range(0.0, 1.0) = 0.0;

float random(float n) {
	return fract(sin(n * 12.9898) * 43758.5453);
}

void fragment() {
	float band = floor(UV.y / TEXTURE_PIXEL_SIZE.y / 4.0);   // franjas de 4 píxeles
	float moment = floor(TIME * 9.0);
	float moves = step(random(band + moment * 17.0), 0.08 + breakage * 0.45);
	float slip = floor((random(band * 7.0 + moment) - 0.5) * 12.0) * moves;
	COLOR = texture(TEXTURE, UV + vec2(slip * TEXTURE_PIXEL_SIZE.x, 0.0));
}
