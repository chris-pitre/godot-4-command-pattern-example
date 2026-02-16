class_name MoveCommand
extends Command

var direction: Vector2 = Vector2.UP

func execute(actor: Actor) -> void:
	var grid = actor.grid
	var new_grid_pos = actor.current_position + direction

	if grid.in_bounds(new_grid_pos):
		actor.current_position = new_grid_pos
		var target_world = grid.grid_to_world(new_grid_pos)
		actor.global_position = target_world

func undo(actor: Actor) -> void:
	var grid = actor.grid
	var new_grid_pos = actor.current_position - direction

	if grid.in_bounds(new_grid_pos):
		actor.current_position = new_grid_pos
		var target_world = grid.grid_to_world(new_grid_pos)
		actor.global_position = target_world
