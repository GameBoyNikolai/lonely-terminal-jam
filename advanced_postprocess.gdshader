shader_type spatial;
render_mode unshaded;

uniform sampler2D SCREEN_TEXTURE : hint_screen_texture, filter_linear_mipmap;
uniform sampler2D DEPTH_TEXTURE : hint_depth_texture, filter_linear_mipmap;

const int pixel_size = 6; //resolution must be divisible by pixel_size

void vertex() {
	POSITION = vec4(VERTEX, 1.0);
}

float get_depth(vec2 screen_uv, sampler2D depth_texture, mat4 inv_projection_matrix){
//	Credit: https://godotshaders.com/shader/depth-modulated-pixel-outline-in-screen-space/
	float raw_depth = texture(depth_texture, screen_uv)[0];
	vec3 normalized_device_coordinates = vec3(screen_uv * 2.0 - 1.0, raw_depth);
    vec4 view_space = inv_projection_matrix * vec4(normalized_device_coordinates, 1.0);	
	view_space.xyz /= view_space.w;	
	return -view_space.z;
}

void fragment() {
	float depth = get_depth(vec2(FRAGCOORD.x, FRAGCOORD.y) / VIEWPORT_SIZE, DEPTH_TEXTURE, INV_PROJECTION_MATRIX);
	
	int new_pixel_size = clamp(int(mix(4.0, 2.0, smoothstep(0, 1, depth / 15.0))), 2, 4) * 2;
	//new_pixel_size = 4;
	
	float x = float(int(FRAGCOORD.x) % new_pixel_size);
	float y = float(int(FRAGCOORD.y) % new_pixel_size);

	x = FRAGCOORD.x + floor(float(new_pixel_size) / 2.0) - x;
	y = FRAGCOORD.y + floor(float(new_pixel_size) / 2.0) - y;

	ALBEDO = texture(SCREEN_TEXTURE, vec2(x, y) / VIEWPORT_SIZE).xyz;
}
