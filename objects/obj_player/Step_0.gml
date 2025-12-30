var _a = keyboard_check(ord("A")),
	_d = keyboard_check(ord("D")),
	_w = keyboard_check(ord("W")),
	_s = keyboard_check(ord("S"))
	
xmove = (_d - _a) 
ymove = (_s - _w) 
	
if xmove = -1
{
	sprite_index = spr_player_side_walking
	image_xscale = -1
}
else if xmove = 1
{
	sprite_index = spr_player_side_walking
	image_xscale = 1
}


if ymove = -1
{
	sprite_index = spr_player_up_walking
}
else if ymove = 1
{
	sprite_index = spr_player_down_walking
}

if xmove = 0 && ymove = 0
{
	image_index = 0
}






if knockback_timer == 0
{
	if !place_meeting(x + (xmove*xspeed), y, obj_solid_block) 
	{

		var door = instance_place(x + (xmove*xspeed), y, obj_door);
		if (door == noone || door.is_open == true) 
		{
			 x += xmove * yspeed
		}


	}

	if !place_meeting(x , y+ (ymove*yspeed), obj_solid_block)
	{
		var door = instance_place(x, y + (ymove*yspeed), obj_door);
		if (door == noone || door.is_open == true) 
		{
			 y += ymove * yspeed
		}

	}
}

if (xmove != 0) or (ymove != 0)
{
	if dust_delay == 0
	{
		repeat(3)
		{
			var _z = instance_create_layer(x+irandom_range(5, -5), y+irandom_range(5, -5), "Instances", obj_effect)
			_z.sprite_index = spr_dust
			_z.default_speed = 0.025
			_z.image_xscale = 0.7
			_z.image_yscale = 0.7
			
			dust_delay = 10
		}
				
	}
	if !audio_is_playing(snd_steps)
	{
		audio_play_sound(snd_steps, 1, 0, 2, 0, random_range(0.7, 1.2))
	}
	
}



if dust_delay > 0 {dust_delay--}





if keyboard_check(ord("R"))
{
	game_restart()
}

if iframe > 0
{
	iframe--
	var hit = true
	if hit == true
	{
		flash_alpha = 1
	}
}



if flash_alpha > 0
{
	flash_alpha -=0.1
}



if hp <= 0
{
	if instance_exists(obj_transition)
	{
		instance_destroy(obj_transition)
	}
	instance_create_layer(0, 0, "effects", obj_transition)
	instance_destroy()
}

if knockback == true
{
	if knockback_timer == 0
	{
		knockback_timer = 10
		if alarm[0] == -1 {alarm[0] = 10}
	}
}

if knockback_timer > 0 
{
	if !place_meeting(x + lengthdir_x(knockback_speed, knockback_direction), y + lengthdir_y(knockback_speed, knockback_direction), obj_solid_block)
	{
		var door = instance_place(x + lengthdir_x(knockback_speed, knockback_direction), y + lengthdir_y(knockback_speed, knockback_direction), obj_door);
		if (door == noone || door.is_open == true) 
		{
			if !place_meeting(x, y, obj_door)
			{
				
				knockback_x = lerp(0, lengthdir_x(120, knockback_direction), 0.015)
				knockback_y = lerp(0, lengthdir_y(120, knockback_direction), 0.015)
				x += knockback_x
				y += knockback_y
			}
		}
	}
	var shake_x = irandom_range(-5, 5),
	shake_y = irandom_range(-5, 5)
	
	
	view_xport = shake_x
	view_yport = shake_y
	
	knockback_timer--
}


if keyboard_check(ord("G"))
{
	hp = 15
}

in_door = collision_rectangle(
    bbox_left, bbox_top,
    bbox_right, bbox_bottom,
    obj_door,
    false,
    false
);
in_wall = collision_rectangle(
    bbox_left, bbox_top,
    bbox_right, bbox_bottom,
    obj_solid_block,
    false,
    false
);


if in_wall
{
	x =xprevious
	y = yprevious
}

