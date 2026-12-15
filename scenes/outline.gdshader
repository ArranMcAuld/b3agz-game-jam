shader_type spatial;
render_mode unshaded;

uniform vec4 outline_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform int outline_width : hint_range(1, 10) = 6;

// How far away the background must drop off to trigger the outline.
// 0.5 means the cave wall must be at least 0.5 meters behind the item.
uniform float depth_threshold = 0.001; 

uniform sampler2D DEPTH_TEXTURE : hint_depth_texture, filter_nearest;

void fragment() {
	// Hide the overlay by default so you can see your item underneath
	ALPHA = 0.0;
	
	// Get the depth of the current pixel and convert it to real-world meters
	float depth = texture(DEPTH_TEXTURE, SCREEN_UV).x;
	vec3 ndc = vec3(SCREEN_UV * 2.0 - 1.0, depth);
	vec4 view = INV_PROJECTION_MATRIX * vec4(ndc, 1.0);
	view.xyz /= view.w;
	float current_linear_depth = -view.z;
	
	vec2 pixel_size = 1.0 / VIEWPORT_SIZE;
	bool is_edge = false;
	
	// Scan neighboring pixels exactly like your original shader
	for (int y = -outline_width; y <= outline_width; y++) {
		for (int x = -outline_width; x <= outline_width; x++) {
			vec2 sample_uv = SCREEN_UV + vec2(float(x), float(y)) * pixel_size;
			
			// Get the depth of the neighboring pixel in real-world meters
			float neighbor_depth = texture(DEPTH_TEXTURE, sample_uv).x;
			vec3 neighbor_ndc = vec3(sample_uv * 2.0 - 1.0, neighbor_depth);
			vec4 neighbor_view = INV_PROJECTION_MATRIX * vec4(neighbor_ndc, 1.0);
			neighbor_view.xyz /= neighbor_view.w;
			float neighbor_linear_depth = -neighbor_view.z;
			
			// If the neighboring pixel is significantly deeper (the cave wall),
			// we have found the absolute silhouette edge of the 3D model!
			if (neighbor_linear_depth > current_linear_depth + depth_threshold) {
				is_edge = true;
			}
		}
	}
	
	if (is_edge) {
		ALBEDO = outline_color.rgb;
		ALPHA = 1.0;
	}
}