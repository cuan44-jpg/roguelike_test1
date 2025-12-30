
function place_ground(world_x, world_y, _layer, has_common_option = false)
{
				var tilemap_id = layer_tilemap_get_id(_layer);
				
				var tile_index = 0
				var x_offset = -16
				var y_offset = -16
				var _has_common_option = has_common_option

				
			
				if _has_common_option == true
				{
					_common_option = 1
				}
				else
				{
					_common_option = irandom_range(1, 16)
				}
					
					tile_index= choose(_common_option, _common_option, _common_option, irandom_range(1, 16))
					
					x_offset += 16
					tilemap_set_at_pixel(tilemap_id, tile_index, world_x + x_offset, world_y)
				
				
				
				
				
				// Change this to match a valid tile index from your tileset
				tilemap_set_at_pixel(tilemap_id, tile_index, world_x, world_y);
				
				
				
				var tile_size = 16; // Change to your tileset tile size
				var x_pos = world_x * tile_size;
				var y_pos = world_y * tile_size;
				tilemap_set_at_pixel(tilemap_id, x_pos, y_pos, tile_index);
}
				