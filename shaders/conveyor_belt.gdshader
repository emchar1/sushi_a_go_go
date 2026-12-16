shader_type spatial;

uniform float speed = 0.5;
uniform float frequency = 8.0;
uniform vec4 pattern_color : source_color = vec4(0.0, 1.0, 1.0, 1.0);
uniform vec4 background_color : source_color = vec4(0.1, 0.1, 0.1, 1.0);

void fragment() {
	vec2 uv = UV;
	
	// Scroll along the U axis
	uv.x -= TIME * speed;
	
	// Repeat the pattern
	float x = fract(uv.x * frequency);
	
	// Chevron shape
	float diagonal = abs(fract(uv.x * frequency + uv.y * 0.5) - 0.5);
	
	float chevron = step(diagonal, 0.15);
	
	ALBEDO = mix(background_color.rgb, pattern_color.rgb, chevron);
}