shader_type spatial;

render_mode cull_disabled;
render_mode unshaded;

uniform sampler2D Perlin_noise_texture;
uniform vec3 Color;
uniform float transparency;
uniform float Animation_speed;

uniform float fade_distance;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 animated_uv = UV+ vec2(TIME*(Animation_speed/2.0),TIME*Animation_speed);
	
	vec4 color = texture(Perlin_noise_texture, animated_uv);
	vec4 result = texture(Perlin_noise_texture, animated_uv*-1.0);
	
	float fade = DEPTH*fade_distance;
	
    ALBEDO = color.rgb*Color/result.rgb;
    ALPHA = color.r*transparency*fade;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
