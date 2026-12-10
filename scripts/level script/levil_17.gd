extends Node2D

@onready var player: CharacterBody2D = $player

var is_bounce: bool = false

func _ready() -> void:
	$TRAP/trap.hide()
	$TRAP/trap2.hide()
	$TRAP/trap2.hide()
	$TRAP/trap3.hide()
	$TRAP/trap4.hide()
	$TRAP/trap5.hide()
	$TRAP/trap7.hide()
	$TRAP/trap8.hide()
	$TRAP/trap14.hide()
	$TRAP/trap15.hide()
	
	for child in $"FLOOR/move floor 1".get_children():
		child.hide()
		if child is ColorRect:
			child.hide()
		elif child is CollisionShape2D:
			child.set_deferred("disabled", true)
		elif child is Area2D:
			child.set_deferred("monitoring", false)

	for child in $"FLOOR/move floor 2".get_children():
		child.hide()
		if child is ColorRect:
			child.hide()
		elif child is CollisionShape2D:
			child.set_deferred("disabled", true)
		elif child is Area2D:
			child.set_deferred("monitoring", false)
	

func _on_saw_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 1 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property($TRAP/saw, "global_position:y", $"MARKERS/saw 1 SP".global_position.y, 0.3)
	
	
func _on_spike_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/spike 1 trig/CollisionShape2D".set_deferred("disabled", true)
	$"spikes sound".play()
	$TRAP/trap.show()
	

func _on_saw_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 2 trig/CollisionShape2D".set_deferred("disabled", true)

	var tween = create_tween()
	tween.tween_property($TRAP/saw2, "global_position:y", $"MARKERS/saw 2 SP".global_position.y, 0.3)


func _on_spike_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/spike 2 trig/CollisionShape2D".set_deferred("disabled", true)
	$"spikes sound".play()
	$TRAP/trap2.show()


func _on_saw_3_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 3 trig/CollisionShape2D".set_deferred("disabled", true)

	var tween = create_tween()
	tween.tween_property($TRAP/saw3, "global_position:y", $"MARKERS/saw 3 SP".global_position.y, 0.3)


func _on_spike_3_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/spike 3 trig/CollisionShape2D".set_deferred("disabled", true)
	$"spikes sound".play()
	$TRAP/trap3.show()


func _on_spike_4_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/spike 4 trig/CollisionShape2D".set_deferred("disabled", true)
	$"spikes sound".play()
	$TRAP/trap4.show()


func _on_saw_4_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 4 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"TRAP/saw4", "global_position:y",
		$"MARKERS/saw 4 SP".global_position.y, 0.3
	)


func _on_push_up_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/push up 1 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/push up 1", "global_position:y",
		$"MARKERS/push up 1 SP".global_position.y, 1.0
	)


func _on_saw_5_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 5 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$TRAP/saw5, "global_position:x",
		$"MARKERS/saw 5 SP".global_position.x, 0.2
	)
	await tween.finished
	await get_tree().create_timer(1.0).timeout
	$TRAP/saw5.queue_free()


func _on_bounce_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	if is_bounce:
		return
	
	is_bounce = true
	$"spikes sound".play()
	$TRAP/trap5.show()
	$TRAP/trap8.show()
	
	if body is CharacterBody2D:
		body.velocity.y = -1000
	
	var y_block: int = $"FLOOR/bounce 1".global_position.y
	
	$"bounce up SFX".play()
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)

	tween.tween_property($"FLOOR/bounce 1", "global_position:y", 
	$"MARKERS/bounce 1 SP".global_position.y, 0.08
	)
	
	tween.tween_property($"FLOOR/bounce 1", "global_position:y", 
	y_block, 0.08
	)
	
	await tween.finished
	is_bounce = false


func _on_bounce_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
		
	if is_bounce:
		return
	
	is_bounce = true
	
	if body is CharacterBody2D:
		body.velocity.y = -500
	
	var y_block: int = $"FLOOR/bounce 2".global_position.y
	
	$"bounce up SFX".play()
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)

	tween.tween_property($"FLOOR/bounce 2", "global_position:y", 
	$"MARKERS/bounce 2 SP".global_position.y, 0.08
	)
	
	tween.tween_property($"FLOOR/bounce 2", "global_position:y", 
	y_block, 0.08
	)
	
	await tween.finished
	is_bounce = false


func _on_spike_7_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$TRAP/trap7.hide()
	$TRAP/trap7.set_deferred("monitoring", false)
	$"TRAP TRIGGER/spike 7 on trig".set_deferred("monitoring", false)
	

func _on_spike_7_on_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"spikes sound".play()
	$TRAP/trap7.show()


func _on_saw_6_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 6 trig/CollisionShape2D".set_deferred("disabled", true)

	var tween = create_tween()
	tween.tween_property($TRAP/saw6, "global_position:y", 
	$"MARKERS/saw 6 SP".global_position.y, 0.2
	)

func _on_move_floor_1_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/move floor 1/CollisionShape2D".set_deferred("disabled", true)
	if player:
		player.JUMP_VELOCITY = -450
	
	for child in $"FLOOR/move floor 1".get_children():
		child.show()
		if child is ColorRect:
			child.show()
		elif child is CollisionShape2D:
			child.set_deferred("disabled", false)
		elif child is Area2D:
			child.set_deferred("monitoring", true)
			$"FLOOR/move floor 1/trap 1".set_deferred("monitoring", false)
			$"FLOOR/move floor 1/trap 2".set_deferred("monitoring", false)

	for child in $"FLOOR/move floor 2".get_children():
		child.show()
		if child is ColorRect:
			child.show()
		elif child is CollisionShape2D:
			child.set_deferred("disabled", false)
		elif child is Area2D:
			child.set_deferred("monitoring", true)
			$"FLOOR/move floor 2/trap 1".set_deferred("monitoring", false)
			$"FLOOR/move floor 2/trap 2".set_deferred("monitoring", false)
	
	await get_tree().create_timer(1.0).timeout
	var tween = create_tween().set_parallel(true)
	tween.tween_property(
		$"FLOOR/move floor 1", "global_position:x",
		$"MARKERS/move floor 1 SP".global_position.x, 1.5
	)
	
	tween.tween_property(
		$"FLOOR/move floor 2", "global_position:x",
		$"MARKERS/move floor 1 SP".global_position.x, 1.5
	)


func _on_open_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"FLOOR/move floor 1/open trig/CollisionShape2D".set_deferred("disabled", true)
	$"FLOOR/move floor 2/open trig2".set_deferred("monitoring", false)
	
	for child in $"FLOOR/move floor 1".get_children().slice(2, 6):
		if child is ColorRect:
			child.hide()
		if child is CollisionShape2D:
			child.set_deferred("disabled", true)
			child.hide()
		if child is Area2D:
			child.hide()
	
	for child in $"FLOOR/move floor 2".get_children().slice(2, 6):
		if child is ColorRect:
			child.hide()
		if child is CollisionShape2D:
			child.set_deferred("disabled", true)
			child.hide()
		if child is Area2D:
			child.hide()
	
	if player:
		player.JUMP_VELOCITY = -290


func _on_saw_7_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 7 trig/CollisionShape2D".set_deferred("disabled", true)

	var tween = create_tween()
	tween.tween_property($"TRAP/saw7", "global_position:y", $"MARKERS/saw 7 SP".global_position.y, 0.3)


func _on_push_up_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/push up 2 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/push up 2", "global_position:y",
		$"MARKERS/push up 2 SP".global_position.y, 1.0
	)

func _on_saw_8_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 8 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"TRAP/saw8", "global_position:y",
		$"MARKERS/saw 8 SP".global_position.y, 0.5
	)


func _on_saw_9_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 9 trig/CollisionShape2D".set_deferred("disabled", true)
	await get_tree().create_timer(0.3).timeout
	
	var tween = create_tween()
	tween.tween_property(
		$"TRAP/saw9", "global_position:y",
		$"MARKERS/saw 9 SP".global_position.y, 0.2
	)

func _on_saw_10_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 10 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"TRAP/saw10", "global_position:y",
		$"MARKERS/saw 10 SP".global_position.y, 0.3
	)

func _on_saw_11_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 11 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"TRAP/saw11", "global_position:y",
		$"MARKERS/saw 11 SP".global_position.y, 0.2
	)


func _on_saw_12_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 12 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"TRAP/saw12", "global_position:y",
		$"MARKERS/saw 12 SP".global_position.y, 0.2
	)


func _on_saw_13_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 13 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"TRAP/saw13", "global_position:y",
		$"MARKERS/saw 13 SP".global_position.y, 0.2
	)


func _on_spike_14_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/spike 14 trig/CollisionShape2D".set_deferred("disabled", true)
	
	$"spikes sound".play()
	$TRAP/trap14.show()
	$TRAP/trap15.show()
	

func _on_floor_5_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/floor 5 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/floor 5", "global_position:y",
		$"MARKERS/floor 5 SP".global_position.y, 0.2
	)
