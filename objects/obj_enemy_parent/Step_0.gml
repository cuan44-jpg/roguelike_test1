
if instance_exists(obj_player)
{
	sees_player = !collision_line(
		x, y,
		obj_player.x, obj_player.y,
		[obj_solid_block, obj_door],
		false, false
	);
	
	if (sees_player) alerted = true
}
