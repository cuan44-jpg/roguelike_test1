// Tile and room dimensions
tile_size = 16;

room_tiles_w = 19;
room_tiles_h = 13;

// Room size in pixels
room_px_w = room_tiles_w * tile_size; // 304
room_px_h = room_tiles_h * tile_size; // 208

// Camera view size (should match room size)
view_w = room_px_w;
view_h = room_px_h;

// Smooth factor
camera_smooth = 0.15;

camera_id = camera_create_view(
    0, 0,
    view_w, view_h,
    0,
    noone,
    -1, -1, -1, -1
);

view_set_camera(0, camera_id);


surface_resize(application_surface, 304, 208);
