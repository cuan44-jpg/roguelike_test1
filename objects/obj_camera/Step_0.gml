
if instance_exists(obj_player)
{
	// Player room index (same logic you already use)
	var grid_x = obj_player.grid_x;
	var grid_y = obj_player.grid_y;

	// Target camera position = top-left of the room
	var target_x = grid_x * room_px_w;
	var target_y = grid_y * room_px_h;

	// Current camera position
	var cam_x = camera_get_view_x(camera_id);
	var cam_y = camera_get_view_y(camera_id);

	// Smooth movement
	cam_x = lerp(cam_x, target_x, camera_smooth);
	cam_y = lerp(cam_y, target_y, camera_smooth);

	// Snap when very close (prevents subpixel drift)
	if (abs(cam_x - target_x) < 0.5) cam_x = target_x;
	if (abs(cam_y - target_y) < 0.5) cam_y = target_y;

	// Apply
	camera_set_view_pos(camera_id, cam_x, cam_y);
	x = cam_x
	y = cam_y


}

