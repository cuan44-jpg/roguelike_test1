if place_meeting(x, y, obj_solid_block)
{
	if keyboard_check(ord("F"))
	{

		instance_destroy(obj_solid_block)
		
	}
	instance_change(obj_bullet_main_destroyed, true)
}

var damage = (raw_damage + modifiers)