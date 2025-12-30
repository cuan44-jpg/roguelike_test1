if _id == 0
{
	var damage = (raw_damage + modifiers)

	other.hp -= damage
	other.hit = true


	instance_change(obj_bullet_main_destroyed, true)
}