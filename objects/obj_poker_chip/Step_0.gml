event_inherited()

switch (state)
{
	case ENEMY_STATE.IDLE:
	{
			path_end()
			path_clear_points(path)
			sprite_index = color[0] 
	}
	break; 
	
	case ENEMY_STATE.CHASING:
	{
		sprite_index = color[1]

		if (global.visited_rooms[# room_x, room_y] == 1)
		{
			if ((alarm[0] == -1) && movement_cooldown == 0)
				alarm[0] = 7;
		}

		// DASH TRIGGER
		if (sees_player)
		{
			if (distance_to_object(obj_player) < 48)
			{
				if (!collision_line(
					x, y,
					obj_player.x, obj_player.y,
					obj_avoid,
					false, true
				))
				{
					if (movement_cooldown == 0)
					{
						dash_dir = point_direction(x, y, obj_player.x, obj_player.y);
						dash_timer = dash_time;
						state = ENEMY_STATE.DASHING;
					}
				}
			}
		}
	}
	break;
	
	case ENEMY_STATE.DASHING:
	{
		
		if (dash_timer > 0)
		{
		    var dx = lengthdir_x(dash_spd, dash_dir);
		    var dy = lengthdir_y(dash_spd, dash_dir);

		    var hit_x = place_meeting(x + dx, y, obj_avoid);
		    var hit_y = place_meeting(x, y + dy, obj_avoid);

		    // Horizontal collision → reflect horizontally
		    if (hit_x)
		    {
		        dash_dir = 180 - dash_dir;
		        dash_bounces++;




				
		    }
		    else
		    {
		        x += dx;
		    }

		    // Vertical collision → reflect vertically
		    if (hit_y)
		    {
		        dash_dir = -dash_dir;
		        dash_bounces++;


		    }
		    else
		    {
		        y += dy;
		    }

		    dash_timer--;

		    // Stop dash if too many bounces
		    if (dash_bounces >= max_dash_bounces)
		    {
		        dash_timer = 0;
		        dash_bounces = 0;
		    }
		}

		
		
		// stop any path movement
		path_end();
		

		sprite_index = color[2];


		dash_timer--;

		if (dash_timer <= 0)
		{
			movement_cooldown = 60;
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
		sprite_index = color[3]
	}

}

if instance_exists(obj_player)
{
	// DO NOT override active dash
	if (state != ENEMY_STATE.DASHING)
	{
		if sees_player
		{
			alerted = true;

			if distance_to_object(obj_player) > 48
				state = ENEMY_STATE.CHASING;
			else if sees_player && movement_cooldown == 0
				state = ENEMY_STATE.DASHING;
		}
	}
}

if (alerted == false && state != ENEMY_STATE.DASHING)
{
	state = ENEMY_STATE.IDLE;
}


if (movement_cooldown > 0)
{
	movement_cooldown--;
	sprite_index = color[0];
}

if hp <= 0
{
	state = ENEMY_STATE.DEAD
}

if dust_delay > 0 {dust_delay--}



