extends Node2D

"303fb5"

func _ready() -> void:
	$"PHASE 1/ANIMATED FLOOR/anime 1 cover".hide()
	$"PHASE 1/ANIMATED FLOOR/anime 1".hide()
	$"PHASE 1/ANIMATED FLOOR/anime 1".get_node("CollisionShape2D").set_deferred("disabled", true)
	
	$"PHASE 1/FLOOR/floor 3".hide()
	$"PHASE 1/FLOOR/floor 3".get_node("CollisionShape2D").set_deferred("disabled", true)


func _on_death_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	if body is CharacterBody2D:
		if body.has_method("die"):
			body.die()

func disable_collision(colliision: CollisionShape2D, choice: bool = true) -> void:
	if choice == true:
		colliision.set_deferred("disabled", true)
	else:
		colliision.set_deferred("disabled", false)

func tween_bodies_y(body, destination: Marker2D, speed: float) -> Tween:
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(
		body, "global_position:y",
		destination.global_position.y, speed
	)
	return tween
	
func tween_bodies_x(body, destination: Marker2D, speed: float) -> Tween:
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(
		body, "global_position:x",
		destination.global_position.x, speed
	)
	return tween
	
func _on_anime_1_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/anime 1 trig/CollisionShape2D")
	$"PHASE 1/ANIMATED FLOOR/anime 1".show()
	$"PHASE 1/ANIMATED FLOOR/anime 1".get_node("CollisionShape2D").set_deferred("disabled", false)
	
	
	var tween =tween_bodies_x(
		$"PHASE 1/ANIMATED FLOOR/anime 1",
		$"PHASE 1/MARKERS/anime 1 - 1", 3.0
	)
	
	await tween.finished
	$"PHASE 1/ANIMATED FLOOR/anime 1 cover".hide()
	$"PHASE 1/ANIMATED FLOOR/anime 1".get_node("CollisionShape2D").set_deferred("disabled", true)
