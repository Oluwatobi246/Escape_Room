extends Node2D

@onready var jumper: float = $FLOOR/jumper.global_position.y
@onready var player: Player = $player


func _ready() -> void:
	$TRAPS/trap6.hide()
	$TRAPS/trap7.hide()
	$TRAPS/trap8.hide()
	$TRAPS/trap9.hide()
	$TRAPS/trap10.hide()
	$TRAPS/trap11.hide()
	$TRAPS/trap12.hide()
	
	$FLOOR/blockage.hide()
	
	for item in $TRAPS.get_node("traps loop").get_children():
		item.hide()
		if item is Area2D:
			item.set_deferred("monitoring", false)
		
	$TRAPS/trap13.hide()
	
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

func _on_saw_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw trig/CollisionShape2D")
	
	var tween = tween_bodies_x(
		$TRAPS/saw, $"MARKERS/saw SP", 0.35
	)
	await tween.finished
	
	$TRAPS/saw.set_deferred("monitoring", false)
	
func _on_saw_2_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 2 trig/CollisionShape2D")
	
	tween_bodies_y(
		$TRAPS/saw2, $"MARKERS/saw SP", 0.2
	)


func _on_jump_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return

	$TRAPS/trap7.show()
	$TRAPS/trap8.show()
	
	player.velocity.y = -500
	
	$"spike sound".play()
	var tween_start = tween_bodies_y(
		$FLOOR/jumper, $"MARKERS/jump SP", 0.08
	)
	
	await tween_start.finished
	
	var tween_back = create_tween()
	tween_back.tween_property(
		$FLOOR/jumper, "global_position:y",
		jumper, 0.08
	)

func _on_trap_9_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/trap 9 trig/CollisionShape2D")
	
	$"spike sound".play()
	$TRAPS/trap9.show()


func _on_trap_6_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/trap 6 trig/CollisionShape2D")
	$"spike sound".play()
	$TRAPS/trap6.show()


func _on_trap_6_off_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/trap 6 off/CollisionShape2D")
	disable_collision($"TRIGGERS/trap 6 trig/CollisionShape2D")
	$TRAPS/trap6.hide()
	$TRAPS/trap6.set_deferred("monitoring", false)
	
	
func _on_trap_10_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/trap 10/CollisionShape2D")
	$"spike sound".play()
	$TRAPS/trap10.show()
	
	
func _on_trap_11_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/trap 11 trig/CollisionShape2D")
	$"spike sound".play()
	$TRAPS/trap11.show()


func _on_saw_3_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 3 trig/CollisionShape2D")
	
	
	tween_bodies_y(
		$TRAPS/saw3, $"MARKERS/saw 3 SP", 0.5
	)
	
	await get_tree().create_timer(1.0).timeout
	$"TRAPS/saw 3 cover".hide()


func _on_lift_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/lift trig/CollisionShape2D")
	
	tween_bodies_y(
		$FLOOR/lift, $MARKERS/lift, 1.5
	)


func _on_lift_2_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/lift 2 trig/CollisionShape2D")
	
	tween_bodies_y(
		$FLOOR/lift2, $"MARKERS/lift 2", 1.5
	)


func _on_blockage_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/blockage trig/CollisionShape2D")
	$"spike sound".play()
	$FLOOR/blockage.show()
	
func _on_trap_loop_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/trap loop trig/CollisionShape2D")
	$TRAPS/trap12.show()
	
	await get_tree().create_timer(1.5).timeout
	$"spike sound repeat".play()
	for item in $TRAPS.get_node("traps loop").get_children():
		item.show()
		if item is Area2D:
			item.set_deferred("monitoring", true)
			await get_tree().create_timer(0.05, false).timeout
	$"spike sound repeat".stop()


func _on_trap_13_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/trap 13 trig/CollisionShape2D")
	
	$TRAPS/trap13.show()


func _on_fast_run_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/fast run/CollisionShape2D")
	
	player.SPEED = 400


func _on_saw_4_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 4 trig/CollisionShape2D")
	
	tween_bodies_x(
		$TRAPS/saw4, $"MARKERS/saw 4 SP", 0.4
	)
