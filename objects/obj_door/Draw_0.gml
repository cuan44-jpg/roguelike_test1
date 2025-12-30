draw_self()




if dir =="left"
{
	image_index = 3
}
if dir =="right"
{
image_index = 4
}
if dir =="up"
image_index = 1
if dir == "down"
{
	image_index = 2
}

if is_open == true
{
 image_index = 0
}

draw_set_font(Font1)

draw_text(x , y, dir)
draw_text(x , y+8, instance_number(obj_door))