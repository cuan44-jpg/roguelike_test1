 // Function to place two doors between adjacent rooms
function place_doors_between_rooms_1(room1, room2) 
{
	
	var room_x_size = 304 ; // Room size (world units)
	var room_y_size = 208
    var x1 = room1[0], y1 = room1[1];
    var x2 = room2[0], y2 = room2[1];

    // Ensure both rooms are valid and connected
    if (global.dungeon[# x1, y1] != -1 && global.dungeon[# x2, y2] != -1) {
        // If the rooms are adjacent horizontally (left-right)
        if (y1 == y2) 
		{
			
            // Horizontal adjacency: Place two doors in the 128x48 gap
            if (x2 == x1 + 1) 
			{ // Right side of room1 to left side of room2
                var door_x1 = (x1 + 1) * (room_x_size); // Right side of room1
                var door_y1 = y1 * room_y_size + room_y_size div 2; // Center of the gap
				
				
                with(instance_create_layer(door_x1, door_y1-8, "Doors", obj_door))
				{
					dir ="left"
				}
				
				
				
                var door_x2 = (x1 + 1) * room_x_size + 24; // 48px offset for second door
                
            } 
			else if (x2 == x1 - 1) 
			{ // Left side of room1 to right side of room2
                var door_x1 = x1 * room_x_size; // Left side of room1
                var door_y1 = y1 * room_y_size + room_y_size div 2; // Center of the gap
				
                with(instance_create_layer(door_x1, door_y1+8, "Doors", obj_door))
				{
					dir ="left"
				}
				with(instance_create_layer(door_x1, door_y1-24, "Doors", obj_door))
				{
					dir ="left"
				}


                var door_x2 = x1 * room_x_size -16; // 48px offset for second door
				with(instance_create_layer(door_x2, door_y1-8, "Doors", obj_door))
				{
					dir ="right"
				}
				with(instance_create_layer(door_x2, door_y1- 24, "Doors", obj_door))
				{
					dir ="right"
				}
				with(instance_create_layer(door_x2, door_y1+ 8, "Doors", obj_door))
				{
					dir ="right"
				}
            }
        }
        // If the rooms are adjacent vertically (up-down)
        else if (x1 == x2) {
            // Vertical adjacency: Place two doors in the 48x128 gap
            if (y2 == y1 + 1)
			{ // Bottom of room1 to top of room2
                var door_x1 = x1 * room_x_size + room_x_size div 2; // Center of the gap
                var door_y1 = y1 * room_y_size + room_y_size; // Bottom of room1
				
                with(instance_create_layer(door_x1-8, door_y1, "Doors", obj_door))
				{
					dir ="up"
				}
				with(instance_create_layer(door_x1-24, door_y1, "Doors", obj_door))
				{
					dir ="up"
				}

           
                
            } 
			else if (y2 == y1 - 1) { // Top of room1 to bottom of room2
                var door_x1 = x1 * room_x_size + room_x_size div 2; // Center of the gap
                var door_y1 = y1 * room_y_size; // Top of room1
				
                with(instance_create_layer(door_x1+8, door_y1, "Doors", obj_door))
				{
					dir ="up"
				}
				

                var door_y2 = y1 * room_y_size -16; // 48px offset for second door
                with(instance_create_layer(door_x1+8, door_y2, "Doors", obj_door))
				{
					dir ="down"
				}
				with(instance_create_layer(door_x1-24, door_y2, "Doors", obj_door))
				{
					dir ="down"
				}
				with(instance_create_layer(door_x1-8, door_y2, "Doors", obj_door))
				{
					dir ="down"
				}
            }
        }
    }
}

// Generate the dungeon layout (Make sure this part does not call the function again)
