class_name PlayerInputComponent
extends InputComponent

func _process(delta: float) -> void:
	var direction = Vector2.ZERO

	if Input.is_action_just_pressed("move_right"):
		direction = Vector2(1, 0)
	elif Input.is_action_just_pressed("move_left"):
		direction = Vector2(-1, 0)
	elif Input.is_action_just_pressed("move_down"):
		direction = Vector2(0, 1)
	elif Input.is_action_just_pressed("move_up"):
		direction = Vector2(0, -1)

	if direction != Vector2.ZERO:
		var command = MoveCommand.new()
		command.direction = direction
		actor.execute(command)

	if Input.is_action_just_pressed("undo"):
		actor.undo()
