shader_type spatial;

render_mode depth_prepass_alpha;
render_mode cull_back;
render_mode unshaded;

uniform sampler2D Texture;

void fragment() {
	vec4 result = texture(Texture, UV);

    ALBEDO = result.rgb;
    ALPHA = result.a;
}
