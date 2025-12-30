
draw_self()
if instance_exists(obj_player)
{
	var player_on_top = collision_rectangle(x, y, x + 15, y + 15, obj_player, false, true)


	draw_set_font(Font1)
	draw_text(x, y- 16, charge)

	if charge == 80 && animation_timer == 0
	{
	
		if player_on_top
		{
			if player_on_top.iframe == 0
			{

				if event_perform(ev_animation_end, 0)
				 {
					player_on_top.hp -= damage
					player_on_top.iframe = 60
					player_on_top.knockback = true
					player_on_top.knockback_direction = point_direction(x, y, player_on_top.x, player_on_top.y)
					audio_play_sound(snd_damage, 2, 0, 9)
					flash_alpha = 0

					
				
				 }
			}
		}
		animation_timer = 15
		charge = 0
		active = false
	}

	if animation_timer > 0
	{
	
		draw_sprite_ext(spr_spikes, image_index, x + 8, y + 5, image_xscale, image_yscale, image_angle, image_blend, image_alpha)
		draw_sprite_ext(spr_spikes, image_index, x + 8, y + 9, image_xscale, image_yscale, image_angle, image_blend, image_alpha)
		draw_sprite_ext(spr_spikes, image_index, x + 8, y + 13, image_xscale, image_yscale, image_angle, image_blend, image_alpha)
		animation_timer--
		
	}
}

