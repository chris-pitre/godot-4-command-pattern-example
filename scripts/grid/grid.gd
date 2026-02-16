class_name Grid
extends Resource

@export var tile_size: int = 32
@export var grid_size: Vector2 = Vector2(16, 16)

var _cell_center: Vector2 = Vector2(tile_size / 2, tile_size / 2)

func grid_to_world(grid_pos: Vector2) -> Vector2:
	return grid_pos * tile_size + _cell_center
	
func world_to_grid(world_pos: Vector2) -> Vector2:
	return (world_pos / tile_size).floor()
	
func in_bounds(grid_pos: Vector2) -> bool:
	return (
		grid_pos.x >= 0 and grid_pos.y >= 0 and
		grid_pos.x < grid_size.x and
		grid_pos.y < grid_size.y
	)
