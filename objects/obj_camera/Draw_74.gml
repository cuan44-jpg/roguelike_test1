var base_w = 304;
var base_h = 208;

// Window size
var win_w = display_get_gui_width();
var win_h = display_get_gui_height();

// Integer scale only
var scale = min(
    floor(win_w / base_w),
    floor(win_h / base_h)
);

scale = max(scale, 1); // never 0

// Center the game
var draw_w = base_w * scale;
var draw_h = base_h * scale;

var draw_x = (win_w - draw_w) div 2;
var draw_y = (win_h - draw_h) div 2;

// Draw pixel-perfect

draw_surface_ext(
    application_surface,
    draw_x,
    draw_y,
    scale,
    scale,
    0,
    c_white,
    1
);
