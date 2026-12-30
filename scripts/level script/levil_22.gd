extends Node2D

"303fb5"
@onready var traps: Node2D = $"PHASE 1/TRAPS"


func _ready() -> void:
	$"PHASE 1/ANIMATED FLOOR/anime 1 cover".hide()
	$"PHASE 1/ANIMATED FLOOR/anime 1".hide()
	$"PHASE 1/ANIMATED FLOOR/anime 1".get_node("CollisionShape2D").set_deferred("disabled", true)
	
	$"PHASE 1/FLOOR/floor 3".hide()
	$"PHASE 1/FLOOR/floor 3".get_node("CollisionShape2D").set_deferred("disabled", true)
	
	$"PHASE 1/ANIMATED FLOOR/anime 2".hide()
	$"PHASE 1/ANIMATED FLOOR/anime 2".get_node("CollisionShape2D").set_deferred("disabled", true)

	$"PHASE 1/ANIMATED FLOOR/anime 3 cover".hide()
	
	$"PHASE 1/ANIMATED FLOOR/anime 5".hide()
	$"PHASE 1/ANIMATED FLOOR/anime 5/CollisionShape2D".set_deferred("disabled", true)
	$"PHASE 1/ANIMATED FLOOR/anime 5 cover".hide()
	
	$"PHASE 1/TRIGGERS/anime 4 trig/CollisionShape2D".set_deferred("disabled", true)
	$"PHASE 1/TRIGGERS/anime 5 trig/CollisionShape2D".set_deferred("disabled", true)
	$"PHASE 1/TRIGGERS/anime 6 trig/CollisionShape2D".set_deferred("disabled", true)
	
	
	traps.hide()
	for trap in traps.get_children():
		if trap is Area2D:
			trap.hide()
			trap.set_deferred("monitoring", false)
	
	$"PHASE 1/TRIGGERS/trap set up".set_deferred("monitoring", false)
	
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
		$"PHASE 1/MARKERS/anime 1", 3.0
	)
	
	await tween.finished
	$"PHASE 1/ANIMATED FLOOR/anime 1 cover".hide()
	$"PHASE 1/ANIMATED FLOOR/anime 1".get_node("CollisionShape2D").set_deferred("disabled", true)


func _on_floor_3_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"PHASE 1/FLOOR/floor 3".show()
	$"PHASE 1/FLOOR/floor 3".get_node("CollisionShape2D").set_deferred("disabled", false)
	
	$"PHASE 1/ANIMATED FLOOR/anime 2".show()
	$"PHASE 1/ANIMATED FLOOR/anime 2".get_node("CollisionShape2D").set_deferred("disabled", false)
	
	$"PHASE 1/FLOOR/floor 4".hide()
	$"PHASE 1/FLOOR/floor 4".get_node("CollisionShape2D").set_deferred("disabled", true)
	
	$"PHASE 1/TRIGGERS/trap set up".set_deferred("monitoring", true)
	
	disable_collision($"PHASE 1/TRIGGERS/anime 1 trig/CollisionShape2D")
	
	$"PHASE 1/ANIMATED FLOOR/anime 1".hide()
	disable_collision($"PHASE 1/ANIMATED FLOOR/anime 1/CollisionShape2D")
	
	$"PHASE 1/ANIMATED FLOOR/anime 1 cover".hide()
	
	
func _on_trap_set_up_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/trap set up/CollisionShape2D")
	
	traps.show()
	var all_traps = traps.get_children()
	var dangerous = all_traps.slice(0, 14)
	
	$"PHASE 1/TRAPS/trap16".show()
	$"spike sound".play()
	
	await get_tree().create_timer(1.0).timeout
	
	for trap in dangerous:
		trap.show()
		trap.set_deferred("monitoring", true)
		$"spike sound repeat".play()
		await get_tree().create_timer(0.12, false).timeout
		$"spike sound repeat".stop()
		

func _on_anime_2_fast_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/ANIMATED FLOOR/anime 2/anime 2 fast/CollisionShape2D")
	
	$"spike sound".play()
	tween_bodies_y(
		$"PHASE 1/ANIMATED FLOOR/anime 2",
		$"PHASE 1/MARKERS/anime 2", 3.5
	)
	
	$"PHASE 1/FLOOR/floor 3".hide()
	disable_collision($"PHASE 1/FLOOR/floor 3/CollisionShape2D")
	traps.hide()
	for trap in traps.get_children():
		if trap is Area2D:
			trap.hide()
			trap.set_deferred("monitoring", false)

	
