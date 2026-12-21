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
	$"TRAPS/trap 2".hide()
	
	
func _on_death_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	if body.has_method("die"):
		body.die()
		
func _on_gate_door_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
		
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect2", "global_position:y",
		$"MARKERS/gate door 2".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_gate_door_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect4", "global_position:y",
		$"MARKERS/gate door 4".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_gate_door_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect", "global_position:y",
		$"MARKERS/gate door 1".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_gate_door_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect3", "global_position:y",
		$"MARKERS/gate door 3".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_gate_door_5_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	gate_count += 1
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect5", "global_position:y",
		$"MARKERS/gate door 5".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_trap_1_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS/trap 1".show()

func _on_trap_7_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	if gate_count != 5:
		$"TRAPS/trap 2".show()
	else:
		for i in $"TRAPS/trap 2".get_children():
			if i is Area2D:
				i.set_deferred("monitoring", false)


func _on_saw_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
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
	
	


func _on_saw_3_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_saw_4_body_entered(body: Node2D) -> void:
	pass # Replace with function body.
