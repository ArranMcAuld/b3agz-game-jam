shader_type spatial;
render_mode unshaded, cull_disabled, depth_test_disabled;

uniform vec4 bg_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform vec4 border_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform float corner_radius : hint_range(0.0, 0.5) = 0.15;
uniform float border_thickness : hint_range(0.0, 0.5) = 0.04;
uniform float aspect_ratio = 2.0; 

void vertex() {
	vec3 cam_right = normalize(vec3(INV_VIEW_MATRIX[0].x, 0.0, INV_VIEW_MATRIX[0].z));
	vec3 up = vec3(0.0, 1.0, 0.0);
	vec3 cam_forward = cross(cam_right, up);
	
	vec3 scale = vec3(
		length(MODEL_MATRIX[0].xyz),
		length(MODEL_MATRIX[1].xyz),
		length(MODEL_MATRIX[2].xyz)
	);
	
	mat4 billboard_matrix = mat4(
		vec4(cam_right * scale.x, 0.0),
		vec4(up * scale.y, 0.0),
		vec4(cam_forward * scale.z, 0.0),
		MODEL_MATRIX[3]
	);
	
	MODELVIEW_MATRIX = VIEW_MATRIX * billboard_matrix;
	NORMAL = vec3(0.0, 0.0, 1.0);
}

float rounded_box_sdf(vec2 p, vec2 b, float r) {
	vec2 q = abs(p) - b + r;
	return length(max(q, 0.0)) + min(max(q.x, q.y), 0.0) - r;
}

void fragment() {
	vec2 uv = (UV - 0.5) * 2.0;
	uv.x *= aspect_ratio;
	
	vec2 half_size = vec2(aspect_ratio, 1.0);
	float dist = rounded_box_sdf(uv, half_size, corner_radius);
	
	float aa = fwidth(dist);
	
	float outer_mask = 1.0 - smoothstep(-aa, aa, dist);
	float inner_mask = 1.0 - smoothstep(-border_thickness - aa, -border_thickness + aa, dist);
	
	vec4 final_color = mix(border_color, bg_color, inner_mask);
	
	ALBEDO = final_color.rgb;
	ALPHA = final_color.a * outer_mask;
}
