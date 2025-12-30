is_open = true

dir = ""

room_x_size = 304 ; // Room size (world units)
room_y_size = 208
room_x = x div room_x_size;
room_y = y div room_y_size;


_w = 10
_h = 12;

grid_x = 0
 grid_y = 0


if !place_meeting(x-1,y, obj_solid_block)
{
	if !place_meeting(x+1,y, obj_solid_block)
	{
		if !place_meeting(x,y-1, obj_solid_block)
		{
			if !place_meeting(x+1,y, obj_solid_block)
			{
				
			}
		}
	}
}

/// obj_door Create


// Destroy object after placing tile

	




