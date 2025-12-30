event_inherited();

// Global death check
if (hp <= 0 && state != ENEMY_STATE.DEAD)
{
    state = ENEMY_STATE.DEAD;
}

switch (state)
{
	
    case ENEMY_STATE.IDLE:
    {
        var sees_player = !collision_line
		(
            x, y,
            obj_player.x, obj_player.y,
            [obj_solid_block, obj_door],
            false, false
        );

        if (sees_player)
        {
            state = ENEMY_STATE.CHASING;
        }
        else
        {
            sprite_index = idle_animation;
        }
    }
    break;



    case ENEMY_STATE.CHASING:
    {
        if (global.visited_rooms[# room_x, room_y] == 1)
        {
            if (alarm[0] == -1) alarm[0] = 7;
        }

        if (dust_delay > 0)
            dust_delay--;
    }
    break;


    case ENEMY_STATE.DEAD:
    {
        if (path_exists(path)) path_delete(path);

        instance_change(obj_enemy_dying, true);
    }
    break;
	
}
