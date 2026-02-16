class_name Actor
extends Node2D

@onready var grid: Grid = preload("res://resources/grid/default_grid.tres")

var current_position: Vector2 = Vector2.ZERO
var command_history: Array[Command]

func _ready() -> void:
	current_position = grid.world_to_grid(global_position)
	global_position = grid.grid_to_world(current_position)

func execute(command: Command) -> void:
	command.execute(self)
	command_history.append(command)
	if len(command_history) >= 10:
		command_history.pop_front()
	
func undo() -> void:
	if len(command_history) > 0:
		var command = command_history.pop_back()
		command.undo(self)
