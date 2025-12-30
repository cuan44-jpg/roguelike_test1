event_inherited()

switch (state)
{
	case ENEMY_STATE.IDLE:
	{
		if alerted == false
		{
			
		}
		else 
		{
			state = ENEMY_STATE.CHASING;
		}
	}
	break;
	
	
	case ENEMY_STATE.CHASING:
	{
		
		if instance_exists(obj_player)
		{
			 if (alarm[0] == -1) alarm[0] = 15;
	 
			if point_direction(x, y, obj_player.x, obj_player.y) > 270 or point_direction(x, y, obj_player.x, obj_player.y) < 90
			{
	
				image_xscale = 1
			}
			else
			{
				image_xscale = -1
			}
	
			if dust_delay > 0 {dust_delay--}
		}
	}
	break;
	
	case ENEMY_STATE.DEAD:
	{
		if path_exists(path)
		{
			path_delete(path)
		}
	
		instance_change(obj_enemy_dying, false)
		sprite_index = spr_chip_stack_dying
	}
	break;
}

if hp <= 0
{
	state = ENEMY_STATE.DEAD
}


