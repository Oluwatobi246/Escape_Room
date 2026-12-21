extends Node2D

@onready var player: Player = $player

"9c0008"
func _ready() -> void:
	$CanvasLayer/MobileButtons/up.visible = false
	$CanvasLayer/MobileButtons/up.set_process_input(false)
	player.can_jump = false
	
	#$TRAPS/trap7.hide()
	#$TRAPS/trap7.set_deferred("monitoring", false)
	
	$"TRAPS/trap 1".hide()
	$"Gate portal".hide()

func _on_gate_door_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect2", "global_position:y",
		$"MARKERS/gate door 2".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)


func _on_gate_door_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect4", "global_position:y",
		$"MARKERS/gate door 4".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)


func _on_gate_door_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect", "global_position:y",
		$"MARKERS/gate door 1".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)


func _on_gate_door_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect3", "global_position:y",
		$"MARKERS/gate door 3".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)


func _on_gate_door_5_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/gate doors/ColorRect5", "global_position:y",
		$"MARKERS/gate door 5".global_position.y, 1.0
	).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)

func _on_trap_1_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS/trap 1".show()
