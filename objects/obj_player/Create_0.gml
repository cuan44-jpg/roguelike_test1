xspeed = 2
yspeed = 2
xmove = 0
ymove = 0

knockback = false
knockback_direction = 0
knockback_speed = 0.5
knockback_timer = 0
knockback_x = 0
knockback_y = 0

grid_x = 0
grid_y = 0
in_door = false;
in_wall = false

dust_delay = 0

hp = 3
iframe = 0
flash_color = c_white
flash_alpha = 0

if !instance_exists(obj_camera)
{
	instance_create_layer(x, y, "effects", obj_camera)
}

if !instance_exists(obj_gun_main)
{
	instance_create_layer(0, 0, "Player", obj_gun_main)
}



