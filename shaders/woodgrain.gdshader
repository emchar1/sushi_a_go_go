shader_type spatial;

uniform vec4 wood_light : source_color = vec4(0.55, 0.32, 0.16, 1.0);
uniform vec4 wood_dark : source_color = vec4(0.25, 0.12, 0.055, 1.0);

uniform float grain_scale = 4.0;
uniform float grain_distortion = 0.15;
uniform float grain_contrast = 0.65;
uniform float grain_speed = 0.0;

varying vec3 local_pos;

void vertex() {
	local_pos = VERTEX;
}

void fragment() {
	vec2 uv = local_pos.xy;
	float distortion = sin(uv.y * 3.0 + sin(uv.y * 7.0)) * grain_distortion;
	float grain = sin((uv.x + distortion) * grain_scale * 6.28318);
	
	grain = smoothstep(-grain_contrast, grain_contrast, grain);
	
	vec3 wood = mix(wood_dark.rgb, wood_light.rgb, grain);
	
	ALBEDO = wood;
	ROUGHNESS = 0.85;
}
