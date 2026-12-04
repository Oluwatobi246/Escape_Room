extends Node2D

@onready var player: CharacterBody2D = $player
@onready var trap_8 = $TRAPS/trap8.global_position.x


func _ready() -> void:
	if player:
		player.JUMP_VELOCITY = -370
		player.fall_gravity_multiplier = 2.0

	$"TRIGGERS/saw 4 trig".set_deferred("monitoring", false)
	
	for trap in $"TRAPS/trap floor/Node".get_children():
		trap.hide()
		trap.set_deferred("monitoring", false)
	
	$"TRAPS/trap floor".hide()
	$"TRAPS/trap floor/Area2D".set_deferred("monitoring", false)
	
	$TRAPS/trap.hide()
	$TRAPS/trap.set_deferred("monitoring", false)
	$"TRIGGERS/trap trig".set_deferred("monitoring", false)
	
	$TRAPS/trap2.hide()
	
	$TRAPS/trap4.hide()
	$TRAPS/trap5.hide()
	$TRAPS/trap6.hide()
	$TRAPS/trap7.hide()
	$TRAPS/trap10.hide()
	$TRAPS/trap11.hide()
	
	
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
	

func _on_trap_floor_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap floor trig/CollisionShape2D".set_deferred("disabled", true)
	$"TRIGGERS/saw 4 trig".set_deferred("monitoring", true)
	$"TRAPS/trap floor".show()
	
	for trap in $"TRAPS/trap floor/Node".get_children():
		trap.show()
		trap.set_deferred("monitoring", true)
	
	await get_tree().create_timer(0.5).timeout
	
	var tween = create_tween()
	tween.tween_property($"TRAPS/trap floor", "global_position:x", $"MARKERS/trap floor SP".global_position.x, 0.5)
	
	await tween.finished
	
	$"TRAPS/trap floor/Area2D".set_deferred("monitoring", true)
	$"TRAPS/trap floor/Node/trap2".set_deferred("monitoring", false)
	
	$"TRIGGERS/trap trig".set_deferred("monitoring", true)
	
	
func _on_area_2d_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS/trap floor/Area2D/CollisionShape2D".set_deferred("disabled",true)
	$"TRAPS/trap floor/ColorRect2".hide()
	$"TRAPS/trap floor/CollisionShape2D2".set_deferred("disabled", true)
	$"TRAPS/trap floor/Node/trap2".hide()


func _on_trap_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap.show()
	$TRAPS/trap.set_deferred("monitoring", true)


func _on_trap_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
		
	$"TRIGGERS/trap 2 trig/CollisionShape2D".set_deferred("disabled", true)
	
	$TRAPS/trap2.show()


func _on_saw_5_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 5 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw5, "global_position:y", $"MARKERS/saw 5 SP".global_position.y, 0.2)

	await tween.finished
	$TRAPS/saw5.queue_free()
	
	$"FLOOR/floor 3".hide()
	$"FLOOR/floor 3".get_node("CollisionShape2D").set_deferred("disabled", true)


func _on_saw_6_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 6 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw6, "global_position:y", $"MARKERS/saw 6 SP".global_position.y, 0.2)


func _on_saw_6_trig_remove_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 6 trig remove/CollisionShape2D".set_deferred("disabled", true)
	$"TRIGGERS/saw 6 trig".set_deferred("monitoring", false)


func _on_trap_4_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap 4 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap4.show()

func _on_saw_7_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 7 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw7, "global_position:x", $"MARKERS/saw 7 SP".global_position.x, 0.2)


func _on_floor_5_move_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/floor 5 move/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($"FLOOR/floor 5", "global_position:y", $"MARKERS/floor 5 SP".global_position.y, 0.2)
	
	await tween.finished
	$TRAPS/trap5.show()
	$TRAPS/trap6.show()
	$TRAPS/trap7.show()


func _on_saw_8_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 8 trig/CollisionShape2D".set_deferred("disabled", true)
	
	await get_tree().create_timer(0.5, false).timeout
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw8, "global_position:y", $"MARKERS/saw 8 SP".global_position.y, 0.2)
	
	await tween.finished
	
	$"TRIGGERS/trap 8 trig".set_deferred("monitoring", true)
	$"TRIGGERS/trap 10 trig/CollisionShape2D".set_deferred("disabled", true)


func _on_trap_8_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap 8 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property($TRAPS/trap8, "global_position:x", $"MARKERS/trap 8 SP".global_position.x, 0.2)
	
	await tween.finished
	
	await get_tree().create_timer(1.0, false).timeout
	
	var return_tween = create_tween()
	return_tween.tween_property($TRAPS/trap8, "global_position:x", trap_8, 0.2)
	
	$TRAPS/trap10.set_deferred("monitoring", false)
	$TRAPS/trap11.set_deferred("monitoring", false)
	$TRAPS/trap9.hide()
	$TRAPS/trap9.set_deferred("monitoring", false)
	$"TRIGGERS/saw 9 trig".set_deferred("monitoring", true)

func _on_trap_10_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap 10 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap10.show()
	$TRAPS/trap11.show()
	

func _on_saw_9_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 9 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw9, "global_position:x", $"MARKERS/saw 9 SP".global_position.x, 0.2)
	
	await tween.finished
	$TRAPS/ColorRect2.hide()
