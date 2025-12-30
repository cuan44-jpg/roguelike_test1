if instance_exists(obj_player)
{
	if path_exists(path) && shooting_cooldown == 0
	{
		mp_hybrid_movement(obj_player, path, spd)
		path_start(path, spd, path_action_stop, false)
		sprite_index = spr_blaster_dice_walking
		particle_create(0.025, spr_dust)
			
	}
	
}