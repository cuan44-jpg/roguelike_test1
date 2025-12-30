function particle_create(_speed, _sprite, _direction = direction,  _object = obj_effect)
{	
	default_speed = _speed;
	sprite = _sprite;
	object = _object;
	dir = _direction
	
	
	if dust_delay == 0
	{
		repeat(3) 
		{
			var _a = instance_create_layer(x+irandom_range(5, -5), y+irandom_range(5, -5), "Instances", object);
			_a.sprite_index = sprite;
			_a.default_speed = default_speed;
			_a.direction = dir

			dust_delay = 10;
		}
	}
	return object;
}