shader_type spatial;

render_mode depth_prepass_alpha;
render_mode cull_back;
render_mode unshaded;

uniform sampler2D Texture;

uniform float mouth_type = 1.0;
uniform float mouth_frame = 4.0;

// Size of every mouth
const float Mouth_size = 23.0;
//Atlass size
const vec2 Atlass_size = vec2(1024,1024);

void fragment() {
	float New_face_uv_x = (mouth_type*Mouth_size)/Atlass_size.x;
	float New_face_uv_y = (mouth_frame*Mouth_size)/Atlass_size.y;

	vec2 New_face_uv = UV+vec2(New_face_uv_x,New_face_uv_y);
	
	vec4 result = texture(Texture, New_face_uv);

    ALBEDO = result.rgb;
    ALPHA = result.a;
}
