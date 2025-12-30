	draw_self()


if dir =="left"
{
	image_index = 4
}
if dir =="right"
{
image_index = 3
}
if dir =="up"
{
image_index = 1
}
if dir == "down"
{
	image_index = 2
}
if dir == "none"
{
	image_index = 19
}
if dir == 5 
{
	image_index = 5
}
if dir == 6
{
	image_index = 6
}
if dir == 3
{
	image_index = 7
}
if dir == 4
{
	image_index = 8
}
if dir == 7
{
	image_index = 9
}
if dir == 8
{
	image_index = 10
}
if dir == 9
{
	image_index = 11
}
if dir == 10
{
	image_index = 12
}


if dir == 11
{
	image_index = 13
}
if dir == 12
{
	image_index = 18
}
if dir == 13
{
	image_index = 17
}
if dir == 14
{
	image_index = 15
}
if dir == 15
{
	image_index = 14
}
if dir == 16
{
	image_index = 16
}




if dir == 0
{
	if !place_meeting(x + 16, y+16, obj_solid_block)
	{
		image_index = 12

	}
	if !place_meeting(x + 16, y-16, obj_solid_block)
	{
		image_index = 10
	}
	if !place_meeting(x - 16, y-16, obj_solid_block)
	{
		image_index = 9
	}
	if !place_meeting(x - 16, y+16, obj_solid_block)
	{
		image_index = 11
	}
	
}



