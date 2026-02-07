shader_type spatial;
render_mode unshaded;

uniform sampler2D sprite_texture : source_color, filter_nearest;

const int pixel_size = 4; //resolution must be divisible by pixel_size

void fragment() {
	//vec4 color = texture(sprite_texture, UV);
	//ALBEDO = color.rgb;
	//ALPHA = color.a;
	
	float x = float(int(UV.x) % pixel_size);
	float y = float(int(UV.y) % pixel_size);

	x = UV.x + floor(float(pixel_size) / 2.0) - x;
	y = UV.y + floor(float(pixel_size) / 2.0) - y;

	vec4 color = texture(sprite_texture, vec2(x, y));
	ALBEDO = color.rgb;
	ALPHA = color.a;
}