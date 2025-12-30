// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function wave()
{

		
		wave_frequency = 0.3
	
		var vx = lengthdir_x(speed, basic_direction);
		var vy = lengthdir_y(speed, basic_direction);

		// Perpendicular direction (90 degrees rotated)
		var perp_dir = basic_direction + 90;

			// Sinusoidal offset relative to original path
		var offset = cos(wave_phase) * 24;
		var ox = lengthdir_x(offset, perp_dir);
		var oy = lengthdir_y(offset, perp_dir);

			// Move
		x += vx + ox;
		y += vy + oy;

			// Advance wave phase
		wave_phase += wave_frequency;
		
		
}