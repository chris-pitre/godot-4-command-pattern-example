class_name ExampleEnemyInputComponent
extends InputComponent

func _ready() -> void:
	var timer = Timer.new()
	timer.autostart = true
	add_child(timer)
	timer.timeout.connect(_do_move)

func _do_move() -> void:
	var rand_int = randi_range(0, 3)
	var command = MoveCommand.new()
	
	match rand_int:
		0:
			command.direction = Vector2.UP
		1:
			command.direction = Vector2.RIGHT
		2:
			command.direction = Vector2.DOWN
		3:
			command.direction = Vector2.LEFT
			
	actor.execute(command)
