@abstract
class_name Command
extends RefCounted

func execute(actor: Actor) -> void:
	push_error("execute() not implemented!")

func undo(actor: Actor) -> void:
	push_error("undo() not implemented!")
