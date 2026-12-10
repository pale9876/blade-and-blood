shader_type canvas_item;

uniform sampler2D second_tex : source_color;
uniform vec4 tint : source_color = vec4(1.0);

void fragment() {
	vec4 tex_a = texture(TEXTURE, UV);
	vec4 tex_b = texture(second_tex, UV);
	COLOR.rgb = tex_a.rgb * tex_b.rgb * tint.rgb;
	COLOR.a = tex_a.a * tex_b.a * tint.a;
}