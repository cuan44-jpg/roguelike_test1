var player_on_top = collision_rectangle(x, y, x + 15, y + 15, obj_player, false, true)



if player_on_top 
{
	active = true
}

if active == true
{
	charge++
}
clamp(charge, 0, 80)