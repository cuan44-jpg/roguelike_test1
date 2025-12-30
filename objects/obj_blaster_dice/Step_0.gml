event_inherited()
		
if instance_exists(obj_player)
{
	if sees_player
	{		
		alerted = true
		
		if distance_to_object(obj_player) > 48
		{
			if shooting_animation == 0
			{
				state = ENEMY_STATE.CHASING
			}
		}
		else
		{

				state = ENEMY_STATE.SHOOTING
			
		}
	}
	

			
}

if alerted = false
{
	state = ENEMY_STATE.IDLE;
}
if hp <= 0
{
	state = ENEMY_STATE.DEAD
}


switch (state)
{
	
	
	case ENEMY_STATE.IDLE:
	{
		sprite_index = spr_blaster_dice_without_bomb
	}
	break;
	
	
	case ENEMY_STATE.CHASING:
	{
		if instance_exists(obj_player)
		{
				

			
			
			if (global.visited_rooms[# room_x, room_y] == 1)
			{
				if ((alarm[0] == -1) && (shooting_cooldown == 0)) alarm[0] = 15;

				if dust_delay > 0 {dust_delay--}

			}
		}
		

	}
	break;
	
	
	case ENEMY_STATE.SHOOTING:
	{
		if sees_player
		{
			if instance_exists(obj_player)
			{
				if point_direction(x, y, obj_player.x, obj_player.y) > 270 or point_direction(x, y, obj_player.x, obj_player.y) < 90
				{
					image_xscale = 1
				}
				else
				{
					image_xscale = -1
				}
			
			
			
			
				if shooting_animation == 0 
				{
					if shot == false && shooting_cooldown == 0
					{
						shooting_animation = 22
						shot = true
					}
				}
				else
				{
					sprite_index = spr_blaster_dice_throwing
					shooting_animation--
				}
			
				if shot == true && shooting_animation == 0
				{
					path_end();
					shooting_cooldown = 48
					shot = false
					projectile_shoot(obj_blaster_dice_bomb, point_direction(x, y, obj_player.x, obj_player.y), 1, 4)
				}
			}
		}
		else
		{
			state = ENEMY_STATE.CHASING;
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
		sprite_index = spr_blaster_dice_dying

	}
	break;
}




if shooting_cooldown > 0
{
	shooting_cooldown--
	sprite_index = spr_blaster_dice_without_bomb
}


	
	
				
