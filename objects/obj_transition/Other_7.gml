
if !instance_exists(obj_player)
{
	alarm[0] = 60
	image_index = 10
	image_speed = 0
}
else
{
	image_speed = -1
	if alarm[1] == -1
	{
		alarm[1] = 30
	}
}