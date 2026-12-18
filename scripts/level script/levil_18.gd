extends Node2D

@onready var player: Player = $player

var vertical_direction = 1
"213f12"

func _ready() -> void:
	player.set_physics_process(false)
	
	$TRAPS/trap.hide()
	$TRAPS/trap2.hide()
	$TRAPS/trap3.hide()
	$TRAPS/trap4.hide()
	$TRAPS/trap5.hide()
	$TRAPS/trap8.hide()
	
func _on_death_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	if body.has_method("die"):
		body.die()

func _physics_process(delta: float) -> void:
	var on_surface: bool = player.is_on_floor() or player.is_on_ceiling()
	
	if Input.is_action_just_pressed("ui_accept") and on_surface:
		vertical_direction = -vertical_direction
		player.velocity.y = 350 * vertical_direction
		player.sprite.flip_v = (vertical_direction < 0)
		player.jump_sfx.play()
		
	# 2. Apply gravity in whichever direction vertical_direction currently points
	if not on_surface:
		if (vertical_direction == 1 and player.velocity.y > 0) or (vertical_direction == -1 and player.velocity.y < 0):
			player.velocity.y += player.gravity * player.fall_gravity_multiplier * vertical_direction * delta
		else:
			player.velocity.y += player.gravity * vertical_direction * delta
		
	# 3. Normal left/right walking speed
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction != 0:
		player.velocity.x = direction * player.SPEED
		player.sprite.flip_h = (direction < 0)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0.0, player.SPEED)
	
	# 4. Play the right animation on both floor and ceiling
	if not on_surface:
		player.run_sfx.stop()
		if (vertical_direction == 1 and player.velocity.y < 0) or (vertical_direction == -1 and player.velocity.y > 0):
			player.sprite.play("jump")
		else:
			player.sprite.play("fall")
	elif direction != 0:
		player.sprite.play("run")
		if not player.run_sfx.playing:
			player.run_sfx.play()
	else:
		player.sprite.play("idle")
		player.run_sfx.stop()

	# 5. Apply movement once per frame
	player.move_and_slide()


func _on_trap_1_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGERS/trap 1 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap.show()


func _on_trap_1_off_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap 1 off trig/CollisionShape2D".set_deferred("disabled", true)
	
	$"TRAP TRIGGERS/trap 1 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap.set_deferred("monitoring", false)
	
	$"TRIGGERS/floor 2 trig/CollisionShape2D".set_deferred("disabled", true)


func _on_floor_2_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/floor 2 trig/CollisionShape2D".set_deferred("disabled", true)
	$"FLOOR/floor 3".hide()
	$"FLOOR/floor 3/CollisionShape2D".set_deferred("disabled", true)


func _on_trap_2_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGERS/trap 2 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap2.show()


func _on_trap_2_off_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap 2 off trig/CollisionShape2D".set_deferred("disabled", true)
	$"TRAP TRIGGERS/trap 2 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap2.hide()
	$TRAPS/trap2.set_deferred("monitoring", false)
	$TRAPS/trap.hide()


func _on_trap_3_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGERS/trap 3 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap3.show()
	$TRAPS/trap4.show()
	


func _on_trap_3_on_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap 3 on trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap3.show()
	$TRAPS/trap3.set_deferred("monitoring", true)
	$TRAPS/trap5.show()
	$TRAPS/trap4.show()
	$TRAPS/trap4.set_deferred("monitoring", false)
	$"TRAP TRIGGERS/trap 3 trig/CollisionShape2D".set_deferred("disabled", true)
	

func _on_trap_5_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return

	$"TRAP TRIGGERS/trap 5/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property($TRAPS/trap5, "global_position:x", $"MARKERS/trap 5 SP".global_position.x, 0.03)


func _on_floor_6_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/floor 6 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap12.hide()
	$TRAPS/trap12.set_deferred("monitoring", false)
	var tween = create_tween()
	tween.tween_property($"FLOOR/floor 6", "global_position:x", $"MARKERS/floor 6 SP".global_position.x, 0.08)
	

func _on_saw_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGERS/saw trig/CollisionShape2D".set_deferred("disabled",true)
	
	var tween = create_tween()
	tween.tween_property($TRAPS/saw, "global_position:y", $"MARKERS/saw SP".global_position.y, 0.5)
	

func _on_floor_7_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/floor 7 trig/CollisionShape2D".set_deferred("disabled", true)
	
	$"FLOOR/floor 8".hide()
	$"FLOOR/floor 8/CollisionShape2D".set_deferred("disabled", true)


func _on_trap_6_move_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap 6 move trig/CollisionShape2D".set_deferred("disabled", true)
	$"TRAPS/trap6".set_deferred("monitoring", true)
	await get_tree().create_timer(0.3).timeout
	var tween = create_tween()
	tween.tween_property($"TRAPS/trap6", "global_position:x",
	$"MARKERS/trap 6 SP".global_position.x, 0.08
	)
	
func _on_trap_7_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return

	$"TRAP TRIGGERS/trap 7 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap8.show()
	
	
func _on_saw_trig_on_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw trig on/CollisionShape2D".set_deferred("disabled", true)
	$"TRAP TRIGGERS/saw trig".set_deferred("monitoring", true)


func _on_saw_2_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGERS/saw 2 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$TRAPS/saw2, "global_position:y",
		$"MARKERS/saw 2 SP".global_position.y, 0.2
	)

func _on_saw_2_trig_on_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 2 trig on/CollisionShape2D".set_deferred("disabled", true)
	$"TRAP TRIGGERS/saw 2 trig".set_deferred("monitoring", true)
	$"TRIGGERS/trap 10 trig on".set_deferred("monitoring", true)


func _on_trap_10_trig_on_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/trap 10 trig on/CollisionShape2D".set_deferred("disabled", true)
	$"TRAP TRIGGERS/trap 10 trig".set_deferred("monitoring", true)


func _on_trap_10_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGERS/trap 10 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap9.set_deferred("monitoring", false)
	$TRAPS/trap10.show()
	$TRAPS/trap10.set_deferred("monitoring", true)


func _on_trap_11_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGERS/trap 11 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap11.show()


func _on_trap_12_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGERS/trap 12 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap12.show()
