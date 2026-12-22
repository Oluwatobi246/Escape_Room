extends Node2D

"940a00"

func disable_collision(colliision: CollisionShape2D, choice: bool) -> void:
	if choice == true:
		colliision.set_deferred("disabled", true)
	else:
		colliision.set_deferred("disabled", false)
		
func _on_button_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/button 1/CollisionShape2D", true
	)
