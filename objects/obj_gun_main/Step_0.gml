if instance_exists(obj_player)
{


	direction = point_direction(obj_player.x, obj_player.y, mouse_x, mouse_y);



	image_angle = direction;

	if (image_angle > 90 && image_angle < 270)
	{
	    yscl = -1;
	}
	else
	{
	    yscl = 1;
	}


	x = obj_player.x + lengthdir_x(8, direction);
	y = obj_player.y + lengthdir_y(8, direction);

	if mouse_check_button(mb_left) && cooldown == 0 && ammo > 0
	{
		sprite_index = spr_gun_main_1
		curvespd = 0.075
		curvepos = 0
		if !place_meeting(x, y, obj_enemy_parent)
		{
			var a = projectile_shoot(obj_bullet_main, direction, 0, 8, x + lengthdir_x(16, direction), y+ lengthdir_y(16 , direction))
			a.raw_damage = damage
		}
		else
		{
			var a = projectile_shoot(obj_bullet_main, direction, 0, 8, obj_player.x, obj_player.y)
			a.raw_damage = damage
		}
	
		cooldown = 15
		ammo--
	}

	if mouse_check_button(mb_left) && cooldown == 0 && ammo == 0
	{
		sprite_index = spr_gun_main_2
	}



	if cooldown > 0
	{
		cooldown--
	}

	curvepos += curvespd

	var curveStruct = animcurve_get(armaanim);

	var channel = animcurve_get_channel(armaanim, "angle");
	var angvalue = animcurve_channel_evaluate(channel, curvepos)
	_imagangle = image_angle - (angvalue*sign(yscl))

	channel = animcurve_get_channel(curveStruct, "x");
	var xvalue = animcurve_channel_evaluate (channel, curvepos);
	_x = x - lengthdir_x(xvalue, _imagangle);

	x = ((obj_player.x ) + lengthdir_x(8, direction)) + (_x*+0.01)
	y = (obj_player.y ) + lengthdir_y(8, direction)

	if curvepos >=1
	{
	curvespd = 0
	curvepos = 0
	}

}
else
{
	instance_destroy()
}