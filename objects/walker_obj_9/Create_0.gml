randomize();

player_last_room_x = -1;
player_last_room_y = -1;

in_door = false


_w = 10
_h = 12; // Dungeon grid size
global.dungeon = ds_grid_create(_w, _h);


global.grid_w = room_width div GRID_SIZE;
global.grid_h = room_height div GRID_SIZE;

global.room_enemy_count = ds_grid_create(_w, _h);
ds_grid_set_region(global.room_enemy_count, 0, 0, _w - 1, _h - 1, 0)


// Create the global pathfinding grid once
global.path_grid = mp_grid_create(0, 0, global.grid_w, global.grid_h, GRID_SIZE, GRID_SIZE);


steps = irandom_range(5, 8); // Number of rooms to generate
room_x_size = 304 ; // Room size (world units)
room_y_size = 208

global.visited_rooms = ds_grid_create(_w, _h);
ds_grid_set_region(global.visited_rooms, 0, 0, _w - 1, _h - 1, 0); // 0 = Not visited


 // Set all values to 0


// Initialize grid with empty spaces
ds_grid_set_region(global.dungeon, 0, 0, _w-1, _h-1, -1);

var start_x = _w div 2, start_y = _h div 2; // Start in the center
global.dungeon[# start_x, start_y] = sprite_room_spawn; // Place the starting room

room_list = [[start_x, start_y]]; // List of placed rooms (used for growing)
var directions = [[-1, 0], [1, 0], [0, -1], [0, 1]]; // Left, Right, Up, Down
var borders = [[start_x, start_y]]; // Tracks the outer edges of rooms

// Generate the dungeon layout
while (array_length(room_list) < steps) {
    var border_index = irandom(array_length(borders) - 1);
    var border = borders[border_index];

    directions = array_shuffle(directions);
    
    for (var i = 0; i < array_length(directions); i++) {
        var nx = border[0] + directions[i][0];
        var ny = border[1] + directions[i][1];

        if (nx >= 0 && nx < _w && ny >= 0 && ny < _h && global.dungeon[# nx, ny] == -1) {
			
            global.dungeon[# nx, ny] = choose
			(
			sprite_room_basic, 
			sprite_room_basic_2, 
			sprite_room_layout_1, 
			sprite_room_layout_2, 
			sprite_room_layout_3, 
			sprite_room_layout_4, 
			sprite_room_layout_5, 
			sprite_room_layout_6, 
			sprite_room_layout_7, 
			sprite_room_slither,
			
			
			)
			
            array_push(room_list, [nx, ny]);
            array_push(borders, [nx, ny]);


            break;
        }
    }
}

// Find the farthest rooms for the boss room
var farthest_distance = 0;
var boss_room = room_list[0];

for (var i = 0; i < array_length(room_list); i++) {
    var rooms = room_list[i];
    var dist = abs(rooms[0] - start_x) + abs(rooms[1] - start_y);
    
    if (dist > farthest_distance) {
        farthest_distance = dist;
        boss_room = rooms;
    }
}

global.dungeon[# boss_room[0], boss_room[1]] = sprite_room_boss;

// Find another far room for the treasure room (not the same as the boss)
var treasure_room = room_list[0];
farthest_distance = 0;

for (var i = 0; i < array_length(room_list); i++) {
    var rooms = room_list[i];
    var dist = abs(rooms[0] - start_x) + abs(rooms[1] - start_y);

    if (dist > farthest_distance && rooms != boss_room) {
        farthest_distance = dist;
        treasure_room = rooms;
    }
}

global.dungeon[# treasure_room[0], treasure_room[1]] = sprite_room_treasure;

// Place rooms in the world and generate doors
for (var xx = 0; xx < _w; xx++)
{
    for (var yy = 0; yy < _h; yy++)
	{
        var room_sprite = global.dungeon[# xx, yy];
        if (room_sprite != -1) {
			room_x_size = sprite_get_width(room_sprite) * GRID_SIZE
			room_y_size = sprite_get_height(room_sprite) * GRID_SIZE
            var world_x = xx * room_x_size;
            var world_y = yy * room_y_size;
			if world_x < room_width &&  world_y < room_height
			{
				generate_room_from_sprite(room_sprite, world_x, world_y);
			}
			

			
			
			
			
            // Check for adjacent rooms and place doors only if the adjacent room exists

        if (global.dungeon[# xx, yy] == -1) continue;



            if (xx > 0 && global.dungeon[# xx - 1, yy] != -1) 
			{
                place_doors_between_rooms([xx, yy], [xx - 1, yy]) // Left
            }
            if (xx < _w - 1 && global.dungeon[# xx + 1, yy] != -1) {
                place_doors_between_rooms([xx, yy], [xx + 1, yy]); // Right
            }
            if (yy > 0 && global.dungeon[# xx, yy - 1] != -1) {
                place_doors_between_rooms([xx, yy], [xx, yy - 1]); // Up
            }
            if (yy < _h - 1 && global.dungeon[# xx, yy + 1] != -1) {
                place_doors_between_rooms([xx, yy], [xx, yy + 1]); // Down
            }


		

        }
    }
}




