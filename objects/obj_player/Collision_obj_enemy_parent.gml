
if iframe ==  0
{
	if other.contact_damage != 0
	{
		hp -= other.contact_damage
		iframe = 90
		knockback = true
		knockback_direction = point_direction(other.x, other.y, x, y)
		
		
		audio_play_sound(snd_damage, 2, 0, 9)
	}
}

