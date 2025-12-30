if !place_meeting(x, y, obj_avoid)
{
	
	
	var dx = lengthdir_x(speed, direction)
	var dy = lengthdir_y(speed, direction)


	var hit_x = place_meeting(x + dx, y, obj_avoid);
	var hit_y = place_meeting(x, y + dy, obj_avoid)
	// Horizontal collision → reflect horizontally
	if (hit_x)
	{
		direction = 180 - direction;
		
	}

	// Vertical collision → reflect vertically
	if (hit_y)
	{
		direction = -direction;
		

	}
	
	if hit_x or hit_y speed -= 0.5
	
	x += lengthdir_x(0.1, direction);
	y += lengthdir_y(0.1, direction);

}
else
{
	
	speed=0
}


if speed >= 0
{
	speed-= 0.15
	detonated = false
	
	height-= 0.5
	
	if x - xstart > 0
	{
		rotation = (rotation - 1) 
		
	}
	else
	{
		rotation = (rotation + 1) 
	}
	
}
if speed < 0
{
	speed = 0	
}
if speed == 0 
{
	detonated = true
	if sprite_index != spr_explosion
	{
		sprite_index = spr_explosion
		contact_damage = 0.5

	}
	
	if image_yscale == 0 
	{
		instance_destroy()
	}
	if image_xscale or image_yscale > 0
	{
		image_xscale -= 0.07
		image_yscale -= 0.07
	}
	if image_xscale < 0
	{
		image_xscale = 0
	}
	if image_yscale < 0
	{
		image_yscale = 0
	}
	
	image_angle++
	
}

if detonated == true && image_yscale >= 0.93
{
	var _a = instance_create_layer(x+irandom_range(-15, 15), y+irandom_range(-15, 15), "Instances", obj_effect)
	_a.sprite_index = spr_explosion_2
	
	_a = instance_create_layer(x+irandom_range(-15, 15), y+irandom_range(-15, 15), "Instances", obj_effect)
	_a.sprite_index = spr_explosion_2
	
	_a = instance_create_layer(x+irandom_range(-15, 15), y+irandom_range(-15, 15), "Instances", obj_effect)
	_a.sprite_index = spr_explosion_2
}




