extends Node2D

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
	$"PHASE 1/TRIGGERS/anime 7 trig/CollisionShape2D".set_deferred("disabled", true)
	$"PHASE 1/TRIGGERS/anime 8 trig/CollisionShape2D".set_deferred("disabled", true)
	
	$"PHASE 1/TRIGGERS/remove spike/CollisionShape2D".set_deferred("disabled", true)
	
	traps.hide()
	for trap in traps.get_children():
		if trap is Area2D:
			trap.hide()
			trap.set_deferred("monitoring", false)
	
	$"PHASE 1/TRIGGERS/trap set up".set_deferred("monitoring", false)
	
	$door.set_deferred("monitoring", false)
	$"PHASE 1/TRAPS/trap17".hide()
	$"PHASE 1/TRAPS/trap18".hide()
	
	disable_collision($"PHASE 1/TRIGGERS/remove spike/CollisionShape2D")
	disable_collision($"PHASE 1/TRIGGERS/anime 9 2/CollisionShape2D")
	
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
	
func tween_bodies_x(block, destination: Marker2D, speed: float) -> Tween:
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(
		block, "global_position:x",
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
	
	disable_collision($"PHASE 1/TRIGGERS/floor 3 trig/CollisionShape2D")
	
	$"PHASE 1/FLOOR/floor 3".show()
	$"PHASE 1/FLOOR/floor 3".get_node("CollisionShape2D").set_deferred("disabled", false)
	
	$"PHASE 1/ANIMATED FLOOR/anime 2".show()
	$"PHASE 1/ANIMATED FLOOR/anime 2".get_node("CollisionShape2D").set_deferred("disabled", false)
	
	$"PHASE 1/FLOOR/floor 4".hide()
	for i in $"PHASE 1/FLOOR/floor 4".get_children():
		if i is CollisionShape2D:
			i.set_deferred("disabled", true)
	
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
		$"PHASE 1/MARKERS/anime 2", 4.5
	)
	
	$"PHASE 1/FLOOR/floor 3".hide()
	disable_collision($"PHASE 1/FLOOR/floor 3/CollisionShape2D")
	traps.hide()
	for trap in traps.get_children():
		if trap is Area2D:
			trap.set_deferred("monitoring", false)

	
func _on_anime_3_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/anime 3 trig/CollisionShape2D")
	$"PHASE 1/TRIGGERS/anime 4 trig/CollisionShape2D".set_deferred("disabled", false)
	
	$"anime play".play()
	var tween = tween_bodies_x(
		$"PHASE 1/ANIMATED FLOOR/anime 3",
		$"PHASE 1/MARKERS/anime 3", 7.5
	)
	
	await tween.finished
	$"PHASE 1/ANIMATED FLOOR/anime 3".queue_free()
	$"PHASE 1/ANIMATED FLOOR/anime 3 cover".hide()
	

func _on_anime_4_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/anime 4 trig/CollisionShape2D")
	disable_collision($"PHASE 1/TRIGGERS/anime 5 trig/CollisionShape2D", false)
	
	$"anime play".play()
	tween_bodies_y(
		$"PHASE 1/ANIMATED FLOOR/anime 4",
		$"PHASE 1/MARKERS/anime 4", 4.5
	)

func _on_anime_5_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/anime 5 trig/CollisionShape2D")
	$"PHASE 1/ANIMATED FLOOR/anime 5".show()
	$"PHASE 1/ANIMATED FLOOR/anime 5/CollisionShape2D".set_deferred("disabled", false)
	$"PHASE 1/TRIGGERS/anime 6 trig/CollisionShape2D".set_deferred("disabled", false)
	$"PHASE 1/ANIMATED FLOOR/anime 5 cover".show()
	
	$"anime play".play()
	tween_bodies_x(
		$"PHASE 1/ANIMATED FLOOR/anime 5",
		$"PHASE 1/MARKERS/anime 5", 7.5
	)

	await get_tree().create_timer(1.0, false).timeout
	$"PHASE 1/ANIMATED FLOOR/anime 5 cover".show()

func _on_anime_6_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/anime 6 trig/CollisionShape2D")
	disable_collision($"PHASE 1/TRIGGERS/anime 7 trig/CollisionShape2D", false)
	
	$"anime play".play()
	tween_bodies_y(
		$"PHASE 1/ANIMATED FLOOR/anime 6",
		$"PHASE 1/MARKERS/anime 6", 5.5
	)


func _on_anime_7_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/anime 7 trig/CollisionShape2D")
	
	$"anime play".play()
	tween_bodies_y(
		$"PHASE 1/ANIMATED FLOOR/anime 7",
		$"PHASE 1/MARKERS/anime 7", 7.5
	)
	
	await get_tree().create_timer(2.0, false).timeout
	disable_collision($"PHASE 1/TRIGGERS/anime 8 trig/CollisionShape2D", false)
	
	await get_tree().create_timer(1.0, false).timeout
	$"PHASE 1/ANIMATED FLOOR/anime 7/ColorRect".hide()
	disable_collision($"PHASE 1/ANIMATED FLOOR/anime 7/CollisionShape2D")
	
	await  get_tree().create_timer(1.5, false).timeout
	$"PHASE 1/ANIMATED FLOOR/anime 7/ColorRect2".hide()
	disable_collision($"PHASE 1/ANIMATED FLOOR/anime 7/CollisionShape2D2")


func _on_anime_8_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/anime 8 trig/CollisionShape2D")
	disable_collision($"PHASE 1/FLOOR/floor 2/CollisionShape2D2")
	
	$"anime play".play()
	var tween_1 = tween_bodies_x(
		$"PHASE 1/ANIMATED FLOOR/anime 8",
		$"PHASE 1/MARKERS/anime 8 first", 7.5
	)
	
	await tween_1.finished
	
	$"anime play".play()
	var tween_2 = tween_bodies_y(
		$"PHASE 1/ANIMATED FLOOR/anime 8",
		$"PHASE 1/MARKERS/anime 8 second", 2.5
	)

	await tween_2.finished
	
	$"anime play".play()
	tween_bodies_x(
		$"PHASE 1/ANIMATED FLOOR/anime 8",
		$"PHASE 1/MARKERS/anime 8 third", 9.0
	)

func _on_show_traps_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/show traps/CollisionShape2D")
	$door.hide()
	traps.show()
	var all_traps = traps.get_children()
	var off_traps = all_traps.slice(0,16)
	var dangerous = all_traps.slice(16, 18)
	for i in off_traps:
		i.hide()
		
	dangerous[0].show()
	dangerous[0].set_deferred("monitoring", true)
	dangerous[1].show()
	dangerous[1].set_deferred("monitoring", true)

var anime_9_move = null
func _on_anime_9_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/anime 9 1/CollisionShape2D")
	disable_collision($"PHASE 1/TRIGGERS/remove spike/CollisionShape2D", false)
	$"PHASE 1/ANIMATED FLOOR/anime 5 cover".hide()
	
	await get_tree().create_timer(0.5, false).timeout
	
	$"anime play".play()
	anime_9_move = tween_bodies_x(
		$"PHASE 1/ANIMATED FLOOR/anime 9",
		$"PHASE 1/MARKERS/anime 9", 1.5
	)
	
	await anime_9_move.finished
	
func _on_remove_spike_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"PHASE 1/TRIGGERS/remove spike/CollisionShape2D")
	disable_collision($"PHASE 1/TRIGGERS/anime 9 2/CollisionShape2D", false)
	disable_collision($"PHASE 1/TRIGGERS/show traps/CollisionShape2D")
	
	$door.show()
	$door.set_deferred("monitoring", true)
	traps.hide()
	var all_traps = traps.get_children()
	var off_traps = all_traps.slice(0,16)
	var dangerous = all_traps.slice(16, 18)
	for i in off_traps:
		i.hide()
		
	dangerous[0].hide()
	dangerous[0].set_deferred("monitoring", false)
	dangerous[1].hide()
	dangerous[1].set_deferred("monitoring", false)
	
	$door.set_deferred("monitoring", true)
	$"PHASE 1/TRAPS/trap17".hide()
	$"PHASE 1/TRAPS/trap18".hide()
	

func _on_anime_9_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
		
	disable_collision($"PHASE 1/TRIGGERS/anime 9 2/CollisionShape2D")
	
	$"anime play".play()
	tween_bodies_y(
		$"PHASE 1/ANIMATED FLOOR/anime 9",
		$"PHASE 1/MARKERS/anime 9 second", 7.5
	)
