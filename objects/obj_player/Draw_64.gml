var max_life = 3; // Maximum full hearts
var full_hearts = floor(hp); // Number of full hearts
var half_heart = (frac(hp) > 0); // Check if there's a half heart

for (var i = 0; i < max_life; i++) { 
    var x_pos = (i * 16) + 32; // Position hearts evenly

    if (i < full_hearts)
	{
        // Draw full heart
        draw_sprite_ext(spr_life, 0, x_pos, 15, -1, 1, 0, c_white, image_alpha);
        draw_sprite_ext(spr_life, 0, x_pos - 16, 15, 1, 1, 0, c_white, image_alpha);
    } 
    else if (i == full_hearts && half_heart)
	{
        // Draw half heart (only left half)
        draw_sprite_ext(spr_life, 0, x_pos, 15, -1, 1, 0, c_white, image_alpha);
    }
}

