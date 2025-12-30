
if other.iframe ==  0
{
	if contact_damage != 0
	{
		other.hp -= contact_damage
		other.iframe = 60
		other.knockback = true
		other.knockback_direction = point_direction(x, y, other.x, other.y)

		audio_play_sound(snd_damage, 2, 0, 9)
	}
}
