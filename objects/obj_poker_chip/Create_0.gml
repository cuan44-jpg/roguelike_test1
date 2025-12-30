event_inherited()
max_hp = 15;
hp = 15;
contact_damage = 0.5


spd = 1.5;
dash_spd = 2; 
dash_time = 60; 
dash_timer = 0;
dash_dir = 0
dashed = false
movement_cooldown = 0
dust_delay = 0
dash_bounces = 0;
max_dash_bounces = 2;


path = path_add();
red = [spr_poker_chip_red, spr_poker_chip_red_walking, spr_poker_chip_red_thrown, spr_poker_chip_red_dying]
green = [spr_poker_chip_green, spr_poker_chip_green_walking, spr_poker_chip_green_thrown, spr_poker_chip_green_dying]
blue = [spr_poker_chip_blue, spr_poker_chip_blue_walking, spr_poker_chip_blue_thrown, spr_poker_chip_blue_dying]
color = choose(red, green, blue)

sees_player = 0
