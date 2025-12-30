///@function mp_hybrid_movement(_goal, _path);
///@param {object_index} _goal	The goal object
///@param {path_index} _path	The path that will be used to get to the goal
///@param {real} _speed	The speed pf the movement
function mp_hybrid_movement(_goal, _path, _speed)
{
	path = _path
	goal = _goal
	spd = _speed
	
     //Check that valid path exists to player 
        if (mp_grid_path(global.mp_grid, path, x, y, goal.x, goal.y, false))
        {
			if (!collision_rectangle(bbox_left+16, bbox_top+16, bbox_right+16, bbox_bottom+16, obj_avoid, false, true))
	        {
            //Check for wall collisions
		            if (!collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, obj_avoid, false, true))
		            {
	            
			                //Check for line of sight. If there is LOS potential_step, if not potential_path
			                if (collision_line(x, y, goal.x, goal.y, obj_avoid, false, true))
			                {
			                    //Get the next path point for use with mp_potential functions
               
			                    nextPathPoint = 1; //Always the next available point ie. 1.
			                    var nextPathX = path_get_point_x(path, nextPathPoint);
			                    var nextPathY = path_get_point_y(path, nextPathPoint);
                   
			                    //Start the path, avoiding walls 
			                    if (mp_potential_path(path, nextPathX, nextPathY, spd, 5, false))
			                    {
			                        path_start(path, spd, path_action_stop, false);
			                    }
			                }
			                else
			                {
			                    mp_potential_step(goal.x, goal.y, spd, false);
			                }
				

		            }
					else move_bounce_solid(false)
				}
				else
				{
					path_start(path, spd, path_action_stop, false)
				}
        }
		
}