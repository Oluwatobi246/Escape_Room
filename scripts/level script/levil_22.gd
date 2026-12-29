extends Node2D

"303fb5"

func _ready() -> void:
	pass


func _on_death_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	if body is CharacterBody2D:
		if body.has_method("die"):
			body.die()
