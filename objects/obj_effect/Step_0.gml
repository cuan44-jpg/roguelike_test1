image_xscale -= default_speed
image_yscale -= default_speed

if image_yscale < 0 
{
	instance_destroy()
}