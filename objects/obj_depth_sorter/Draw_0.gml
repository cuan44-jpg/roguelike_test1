var _elements = layer_get_all_elements(target_layer);
var _count = array_length(_elements);

// Resize grid to fit instances
ds_grid_resize(ds_grid_depth, 2, _count);

// Populate grid
for (var i = 0; i < _count; i++) {
    var _id = _elements[i];
    ds_grid_depth[# 0, i] = _id;
    ds_grid_depth[# 1, i] = layer_instance_get_instance(_id).y;
}

// Sort grid by Y position
ds_grid_sort(ds_grid_depth, 1, true);

// Draw instances in order
for (var i = 0; i < _count; i++)
{
    var _id = ds_grid_depth[# 0, i];
    with (layer_instance_get_instance(_id))
	{
        draw_self();
    }
}
