draw_self()

if keyboard_check(ord("P"))
{
	mp_grid_draw(global.mp_grid)
}
if iframe > 0
{
	flash_alpha = sine_between(current_time/300, 1, 0, 1)
	shader_set(shader_flash)
	
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, flash_color, flash_alpha)

	shader_reset()
}






