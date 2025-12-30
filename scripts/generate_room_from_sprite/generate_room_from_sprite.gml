function generate_room_from_sprite(_sprite, _x, _y) {
    var w = sprite_get_width(_sprite);
    var h = sprite_get_height(_sprite);
	

	room_x_size = w * 16 ; // Room size (world units)
	room_y_size = h * 16
	var room_grid_x = _x div room_x_size;
	var room_grid_y = _y div room_y_size;

    // Create a ds_grid to store the room layout
    var grid = ds_grid_create(w, h);

    // Create a surface to read the sprite once
    var surf = surface_create(w, h);
    if (!surface_exists(surf)) return; // Safety check

    // Draw the sprite to the surface
    surface_set_target(surf);
    draw_clear_alpha(c_black, 0);
    draw_sprite(_sprite, 0, 0, 0);
    surface_reset_target();

    // Optimize by skipping empty pixels
    for (var xx = 0; xx < w; xx++) {
        for (var yy = 0; yy < h; yy++) {
            var color = surface_getpixel(surf, xx, yy) & $FFFFFF; // Remove alpha
			
            // Store color in the grid (avoids future slow reads)
            grid[# xx, yy] = color;
        }
    }
	

    // Remove surface to free memory
    surface_free(surf);

	


    // Now create instances in a separate loop (less overhead)
    for (var xx = 0; xx < w; xx++) {
        for (var yy = 0; yy < h; yy++) {
            var color = grid[# xx, yy];
            var world_x = _x + xx * 16;
            var world_y = _y + yy * 16;
			
            var world_x2 = _x + xx * 16;
            var world_y2 = _y + yy * 16;
			
			
			
			var is_spawn_room = false;

           switch (color) {
                case $000000: // Wall
                var wall = instance_create_layer(world_x, world_y, "Instances", obj_solid_block);
                
                // Check surroundings for floor or different rooms
                var is_floor_up    = (yy > 0)     && (grid[# xx, yy - 1] != $000000);
                var is_floor_down  = (yy < h - 1) && (grid[# xx, yy + 1] != $000000);
                var is_floor_left  = (xx > 0)     && (grid[# xx - 1, yy] != $000000);
                var is_floor_right = (xx < w - 1) && (grid[# xx + 1, yy] != $000000);

                var is_wall_up    = (yy > 0)     && (grid[# xx, yy - 1] == $000000);
                var is_wall_down  = (yy < h - 1) && (grid[# xx, yy + 1] == $000000);
                var is_wall_left  = (xx > 0)     && (grid[# xx - 1, yy] == $000000);
                var is_wall_right = (xx < w - 1) && (grid[# xx + 1, yy] == $000000);

				var is_floor_upleft  = (xx > 0 && yy > 0) && (grid[# xx-1, yy-1] != $000000);
				var is_floor_upright = (xx < w-1 && yy > 0) && (grid[# xx+1, yy-1] != $000000);
				var is_floor_downleft  = (xx > 0 && yy < h-1) && (grid[# xx-1, yy+1] != $000000);
				var is_floor_downright = (xx < w-1 && yy < h-1) && (grid[# xx+1, yy+1] != $000000);

			
                // Detect shared walls (where two rooms meet)
                var is_shared_horizontal = is_wall_left && is_wall_right && !is_floor_up && !is_floor_down;
                var is_shared_vertical = is_wall_up && is_wall_down && !is_floor_left && !is_floor_right;
	
				// Inside corners (wall-wall + diagonal floor)
				var inside_ul = is_wall_up && is_wall_left && is_floor_upleft;
				var inside_ur = is_wall_up && is_wall_right && is_floor_upright;
				var inside_dl = is_wall_down && is_wall_left && is_floor_downleft;
				var inside_dr = is_wall_down && is_wall_right && is_floor_downright;


				var surrounded =
					    is_wall_up &&
					    is_wall_down &&
					    is_wall_left &&
					    is_wall_right;

					
				var not_surrounded = 
				 !is_wall_up &&
				 !is_wall_down &&
				 !is_wall_left &&
				 !is_wall_right 
				 
				 if (not_surrounded) 
				{
					    wall.dir = "none";
				}


				if (surrounded) {
				    wall.dir = 0;
				}


				// 3. Inside corners

				else if (is_floor_up && is_floor_left) && !not_surrounded
				{
                    wall.dir = 3
                }
				else if (is_floor_up && is_floor_right) && !not_surrounded
				{
                   wall.dir = 4
				}
                 else if (is_floor_down && is_floor_left) && !not_surrounded
				{
                    wall.dir = 5
                } 
				else if (is_floor_down && is_floor_right) && !not_surrounded
				{
                    wall.dir = 6
                // Then check edges
                }
				
				else if (inside_ul) && !not_surrounded
				{
				    wall.dir = 7;
				}
				else if (inside_ur) && !not_surrounded
				{
				    wall.dir = 8;
				}
				else if (inside_dl) && !not_surrounded
				{
				    wall.dir = 9;
				}
				else if (inside_dr) && !not_surrounded
				{
				    wall.dir = 10;
				}
				else if (is_floor_up) && !not_surrounded
				{
                    
					wall.dir = "down"
                } 
				else if (is_floor_down) && !not_surrounded
				{
                    
					wall.dir = "up"
                }
				else if (is_floor_left) && !not_surrounded
				{
                    
					wall.dir = "right"
                }
				else if (is_floor_right) && !not_surrounded
				{
                    
					wall.dir = "left"
				}
				
				if is_floor_down && is_floor_up && is_wall_left && is_wall_right && !not_surrounded
				{
					wall.dir = 11
				}
				if is_floor_down && is_floor_up && is_wall_left && is_floor_right && !not_surrounded
				{
					wall.dir = 12
				}
				if is_floor_down && is_floor_up && is_floor_left && !not_surrounded && !not_surrounded
				{
					wall.dir = 13
				}
				
				if is_floor_right && is_floor_left && is_floor_up && is_wall_down && !not_surrounded
				{
					wall.dir = 14
				}
				if is_floor_right && is_floor_left && is_wall_up && !not_surrounded
				{
					wall.dir = 15
				}
				if is_floor_right && is_floor_left && is_floor_down && !not_surrounded
				{
					wall.dir = 16
				}
				
				
                
				place_ground(world_x, world_y, "tiles")
                break;
					
					
                case $FFFFFF: // White - Floor
               
					place_ground(world_x, world_y, "tiles")
					
                    break;
					
	                case $0000FF: // red - Enemy Spawn 
				
				    var TILE = GRID_SIZE; // or 16 if hardcoded

				    var spawn_x = (world_x div TILE) * TILE + TILE * 0.5;
				    var spawn_y = (world_y div TILE) * TILE + TILE * 0.5;

				    var e = instance_create_layer(spawn_x, spawn_y, "Enemies", ENEMIES[irandom_range(0, array_length(ENEMIES)-1)]);

				    global.room_enemy_count[# room_grid_x, room_grid_y] += 1;
				    e.room_x = room_grid_x;
				    e.room_y = room_grid_y;

				    place_ground(world_x, world_y, "tiles");
		

					
				    break;

					
                case $FF0000: // Blue - door
                    instance_create_layer(world_x, world_y, "Instances", obj_door);
					place_ground(world_x, world_y, "tiles")
                    break;
					
                case $00FFFF: // yellow - Treasure
                    instance_create_layer(world_x, world_y, "Instances", obj_solid_block);
					place_ground(world_x, world_y, "tiles")
                    break;
					
					
                case $00FF00: // Green - Player Spawn
				
                    if (is_spawn_room) == false{
                        instance_create_layer(world_x, world_y, "Player", obj_player);
                        is_spawn_room = true; // Only one spawn room
                    }
					place_ground(world_x, world_y, "tiles")
                    break;
                case $FF00FF: // Purple - Boss Room
                    var b = instance_create_layer(world_x, world_y, "Instances", ENEMIES[irandom_range(0, array_length(ENEMIES)-1)])
					
					global.room_enemy_count[# room_grid_x, room_grid_y] += 1; // Count this enemy
				    b.room_x = room_grid_x; 
				    b.room_y = room_grid_y;
					
					place_ground(world_x, world_y, "tiles")
                    break;
                case $000038: // brown - rocks
				
                    var r = instance_create_layer(world_x, world_y, "Instances", obj_solid_block);
					
					place_ground(world_x, world_y, "tiles")
                    break;
					
                case $9534CC: // brown - rocks
				
                    var s = instance_create_layer(world_x, world_y, "Floor", obj_spikes);
					
					place_ground(world_x, world_y, "tiles")
                    break;

                default:
				place_ground(world_x, world_y, "tiles")
                    break;
            }
        }
    }

    // Cleanup
    ds_grid_destroy(grid);
}
