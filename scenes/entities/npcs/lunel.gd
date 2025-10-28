extends Node2D

@onready var dialog_comp : DialogComponent = $Dialog

func interact() -> void:
	dialog_comp.run_dialog()

func _on_body_entered(body: Node2D) -> void:
	if not body is Player:
		return
	
	add_to_group(&"can_interact")

func _on_body_exited(body: Node2D) -> void:
	if not body is Player:
		return
	
	if not is_in_group(&"can_interact"):
		return
	
	remove_from_group(&"can_interact")
