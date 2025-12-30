randomize()
global.mp_grid = mp_grid_create(0, 0, room_width/16, room_height/16, 16, 16)

mp_grid_add_instances(global.mp_grid, obj_solid_block, true)
mp_grid_add_instances(global.mp_grid, obj_door, true)