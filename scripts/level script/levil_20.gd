extends Node2D

@onready var player: Player = $player

var gate_count: int = 0
"9c0008"
func _ready() -> void:
	$CanvasLayer/MobileButtons/up.visible = false
	$CanvasLayer/MobileButtons/up.set_process_input(false)
	player.can_jump = false
	
	$"TRAPS/trap 1".hide()
	$"Gate portal".hide()
	$"Gate portal/gate portal 1".set_deferred("monitoring", false)
	$"Gate portal2".hide()
	$"TRAPS/trap 2".hide()
	
	
func _on_death_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	if body.has_method("die"):
		body.die()
		
func _on_gate_door_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/gate door 1/CollisionShape2D".set_deferred("disabled", true)
	
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect2", "global_position:y",
		$"MARKERS/gate door 2".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_gate_door_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/gate door 2/CollisionShape2D".set_deferred("disabled", true)
	
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect4", "global_position:y",
		$"MARKERS/gate door 4".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_gate_door_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/gate door 3/CollisionShape2D".set_deferred("disabled", true)
	
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect", "global_position:y",
		$"MARKERS/gate door 1".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_gate_door_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/gate door 4/CollisionShape2D".set_deferred("disabled", true)
	
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect3", "global_position:y",
		$"MARKERS/gate door 3".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_gate_door_5_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/gate door 5/CollisionShape2D".set_deferred("disabled", true)
	
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect5", "global_position:y",
		$"MARKERS/gate door 5".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_trap_1_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 1 trig/CollisionShape2D".set_deferred("disabled", true)
	
	$"TRAPS/trap 1".show()

func _on_trap_7_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 7 trig/CollisionShape2D".set_deferred("disabled", true)
	
	if gate_count != 5:
		$"TRAPS/trap 2".show()
	else:
		for i in $"TRAPS/trap 2".get_children():
			if i is Area2D:
				i.set_deferred("monitoring", false)


func _on_saw_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/saw 1/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_parallel(true)
	tween.tween_property(
		$"TRAPS/saw 1/saw", "global_position:y",
		$"MARKERS/saw 1".global_position.y, 0.08
	)
	
	tween.tween_property(
		$"TRAPS/saw 1/saw2", "global_position:y",
		$"MARKERS/saw 2".global_position.y, 0.08
	)
	
	tween.tween_property(
		$"TRAPS/saw 1/merge", "global_position:y",
		$"MARKERS/merge 1".global_position.y, 3.0
	)
	
	await tween.finished
	$"TRAPS/saw 1".queue_free()


func _on_saw_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/saw 2/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_parallel(true)
	tween.tween_property(
		$"TRAPS/saw 2/saw", "global_position:y",
		$"MARKERS/saw 3".global_position.y, 0.08
	)
	tween.tween_property(
		$"TRAPS/saw 2/saw2", "global_position:y",
		$"MARKERS/saw 4".global_position.y, 0.08
	)
	
	tween.tween_property(
		$"TRAPS/saw 2/merge", "global_position:y",
		$"MARKERS/merge 1".global_position.y, 3.0
	)
	
	await tween.finished
	$"TRAPS/saw 2".queue_free()

var saw_3 = create_tween().set_parallel(true)
func _on_saw_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/saw 3/CollisionShape2D".set_deferred("disabled", true)
	
	saw_3.tween_property(
		$"TRAPS/saw 3/saw", "global_position:y",
		$"MARKERS/saw 5".global_position.y, 0.08
	)
	saw_3.tween_property(
		$"TRAPS/saw 3/saw2", "global_position:y",
		$"MARKERS/saw 6".global_position.y, 0.08
	)
	
	saw_3.tween_property(
		$"TRAPS/saw 3/merge", "global_position:y",
		$"MARKERS/merge 1".global_position.y, 6.0
	)
	
	await saw_3.finished
	$"TRAPS/saw 3".queue_free()

var saw_4 = create_tween().set_parallel(true)
func _on_saw_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/saw 4/CollisionShape2D".set_deferred("disabled", true)
	
	saw_4.tween_property(
		$"TRAPS/saw 4/saw", "global_position:y",
		$"MARKERS/saw 7".global_position.y, 0.08
	)
	saw_4.tween_property(
		$"TRAPS/saw 4/saw2", "global_position:y",
		$"MARKERS/saw 8".global_position.y, 0.08
	)
	
	saw_4.tween_property(
		$"TRAPS/saw 4/merge", "global_position:y",
		$"MARKERS/merge 1".global_position.y, 6.0
	)
	
	await saw_4.finished
	$"TRAPS/saw 4".queue_free()

func _on_gate_trigger_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/gate trigger/CollisionShape2D".set_deferred("disabled", true)
	$"Gate portal".show()
	$"Gate portal/gate portal 1".set_deferred("monitoring", true)
	$"Gate portal2".show()


func _on_gate_portal_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
		
	$"Gate portal/gate portal 1/CollisionShape2D".set_deferred("disabled", true)
	player.hide()
	player.set_physics_process(false)
	player.velocity = Vector2.ZERO
	$"Gate portal".global_position = $"MARKERS/portal SP".global_position
	player.run_sfx.stop()
	await get_tree().create_timer(1.0).timeout
	player.show()
	player.set_physics_process(true)
	player.run_sfx.play()
	

func _on_saw_3_sp_area_entered(area: Area2D) -> void:
	if not (area != $"TRAPS/saw 3/merge"):
		return
	
	saw_3.kill()
	$"TRAPS/saw 3".queue_free()


func _on_saw_4_sp_area_entered(area: Area2D) -> void:
	if not (area != $"TRAPS/saw 4/merge"):
		return
	
	saw_4.kill()
	$"TRAPS/saw 4".queue_free()
