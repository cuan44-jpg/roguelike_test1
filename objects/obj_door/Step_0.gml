



if (global.room_enemy_count[# room_x, room_y] == 0) 
{
	if global.visited_rooms[# room_x, room_y] == 1
	{
		is_open = true
	}
    
}
if (global.room_enemy_count[# room_x, room_y] > 0) 
{
	if global.visited_rooms[# room_x, room_y] == 0
	{
		is_open = true
	}
	
}

if (global.room_enemy_count[# room_x, room_y] > 0) 
{
	if global.visited_rooms[# room_x, room_y] == 1
	{
		is_open = false
	}
}

if (global.room_enemy_count[# room_x, room_y] == 0) 
{
	if global.visited_rooms[# room_x, room_y] == 0
	{
		is_open = true
	}
    
}
if instance_exists(obj_player)
{
grid_x = obj_player.x div room_x_size;
grid_y = obj_player.y div room_y_size;

var grid_size = 16; // Your grid size (make sure it matches your tile size)

	if place_meeting(x, y, obj_player) && is_open == false// Check if player is inside this door
	{

    // Check the right door
		if global.visited_rooms[# room_x, room_y] == 0
		{
		    if (place_meeting(x + grid_size, y, obj_door))
		    {
		        var door = instance_place(x + grid_size, y, obj_door);
		        if (door != noone && !door.is_open)
		        {
		            door.is_open = true;
		        }
		    }

		    // Check the left door
		    if (place_meeting(x - grid_size, y, obj_door))
		    {
		        var door = instance_place(x - grid_size, y, obj_door);
		        if (door != noone && !door.is_open)
		        {
		            door.is_open = true;
            
		        }
		    }
	
	
			// Check the ledt door
		    if (place_meeting(x + grid_size, y, obj_door))
		    {
		        var door = instance_place(x + grid_size, y, obj_door);
		        if (door != noone && !door.is_open)
		        {
		            door.is_open = true;
            
		        }
		    }

		    // Check the bottom door (DOWN is +Y)
		    if (place_meeting(x, y + grid_size, obj_door))
		    {
		        var door = instance_place(x, y + grid_size, obj_door);
		        if (door != noone && !door.is_open)
		        {
		            door.is_open = true;
          
		        }
		    }

		    // Check the top door (UP is -Y)
		    if (place_meeting(x, y - grid_size, obj_door))
		    {
		        var door = instance_place(x, y - grid_size, obj_door);
		        if (door != noone && !door.is_open)
		        {
		            door.is_open = true;
            
		        }
		    }

		    // Open the current door
		    is_open = true;

		}
	}


}

if place_meeting(x, y, obj_door)
{
	x+=16
	y+=16
	other.x+=26
	other.y+=26
	
}