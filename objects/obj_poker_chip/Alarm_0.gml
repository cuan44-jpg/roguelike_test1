if instance_exists(obj_player)
{
	if path_exists(path)
	{
			mp_hybrid_movement(obj_player, path, spd)
		    path_start(path, spd, path_action_stop, false);
			sprite_index = color[1]
		
			particle_create(0.025, spr_dust)
			
			
			if point_direction(x, y, obj_player.x, obj_player.y) > 270 or point_direction(x, y, obj_player.x, obj_player.y) < 90
			{
				image_xscale = 1
			}
			else
			{
				image_xscale = -1
			}
			
		
	}
	if dust_delay > 0 { dust_delay--}
}