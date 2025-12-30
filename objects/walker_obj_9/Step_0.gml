// Get player's current grid position
if (instance_exists(obj_player))
{
    var grid_x = obj_player.x div room_x_size;
    var grid_y = obj_player.y div room_y_size;
    var in_door = obj_player.in_door;

    // Ensure grid_x, grid_y are within bounds
    if (grid_x >= 0 && grid_x < _w && grid_y >= 0 && grid_y < _h)
    {
        // If the player moves to a new room
        if (grid_x != player_last_room_x || grid_y != player_last_room_y)
        {
            // Only register the room if NOT inside a door
            if (!in_door)
            {
                player_last_room_x = grid_x;
                player_last_room_y = grid_y;

                if (global.visited_rooms[# grid_x, grid_y] == 0)
                {
                    global.visited_rooms[# grid_x, grid_y] = 1;
                }
            }
        }

        // Sync back to player (optional but fine)
        obj_player.grid_x = grid_x;
        obj_player.grid_y = grid_y;
        obj_player.player_last_room_x = player_last_room_x;
        obj_player.player_last_room_y = player_last_room_y;
    }
}
