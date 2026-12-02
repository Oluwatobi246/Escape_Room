extends Node2D

@onready var player: CharacterBody2D = $player


func _ready() -> void:
	if player:
		player.JUMP_VELOCITY = -370
		player.fall_gravity_multiplier = 2.0

	$"TRIGGERS/saw 4 trig".set_deferred("monitoring", false)
	
	for trap in $"TRAPS/trap floor/Node".get_children():
		trap.hide()
		trap.set_deferred("monitoring", false)
	
	$"TRAPS/trap floor".hide()
	
func _on_saw_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 1 trig/CollisionShape2D".set_deferred("disabled",true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw, "global_position:y", $"MARKERS/saw 1 SP".global_position.y, 0.45)


func _on_saw_2_trig_come_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 2 trig come/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw2, "global_position:x", $"MARKERS/saw 2 SP".global_position.x, 0.3)


func _on_saw_2_trig_end_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 2 trig end/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property($TRAPS/saw2, "global_position:x", $"MARKERS/saw 2 SP 2".global_position.x, 0.3)
	
	await tween.finished
	await get_tree().create_timer(1.0,false).timeout

	$TRAPS/saw2.hide()
	$TRAPS/saw2.set_deferred("monitoring", false)


func _on_saw_3_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 3 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw3, "global_position:y", $"MARKERS/saw 3 SP".global_position.y, 0.2)
	

func _on_saw_4_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 4 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw4, "global_position:y", $"MARKERS/saw 4 SP".global_position.y, 0.2)
	
	
	
	
	
