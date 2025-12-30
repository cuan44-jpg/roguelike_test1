function projectile_shoot(_object, _direction, _id = 0, _speed = _object.speed, _x = x, _y = y)
{
	var p = instance_create_layer(_x, _y, "effects", _object)
	p.direction = _direction
	p.speed = _speed
	p.image_angle = direction
	p._id = _id
	
	 return p;
	 
	 
}
