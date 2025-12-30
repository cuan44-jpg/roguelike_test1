if instance_exists(obj_player)
{
	if (global.visited_rooms[# room_x, room_y] == 1)
	{
		if path_exists(path)
		{
			mp_hybrid_movement(obj_player, path, spd)
			path_start(path, spd, path_action_stop, false);
			
			particle_create(0.025, spr_dust)
			   
		}
	}
}