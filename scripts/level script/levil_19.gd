extends Node2D
"213f12"

@onready var player: Player = $player

var vertical_direction = 1
var moving_floor_start: bool = false

func _ready() -> void:
	player.set_physics_process(false)
	
	$TRAPS/trap.hide()
	$TRAPS/trap2.hide()
	$TRAPS/trap3.hide()
	$TRAPS/trap4.hide()
	$TRAPS/trap5.hide()
	$TRAPS/trap6.hide()
	$TRAPS/trap12.hide()
	$"FLOOR/up floor 4/trap7".hide()
	$TRAPS/trap8.hide()
	$TRAPS/trap9.hide()
	$TRAPS/trap10.hide()
	$TRAPS/trap10.set_deferred("monitoring", false)
	$TRAPS/trap11.hide()
	$TRAPS/trap11.set_deferred("monitoring", false)
	$TRAPS/trap13.hide()
	$TRAPS/trap14.hide()
	$TRAPS/trap15.hide()
	$TRAPS/trap16.hide()
	$TRAPS/trap16.set_deferred("monitoring", false)
	$TRAPS/trap17.hide()
	$TRAPS/trap18.hide()
	$TRAPS/trap19.hide()
	$TRAPS/trap20.hide()
	$TRAPS/trap21.hide()
	$TRAPS/trap22.hide()
	$TRAPS/trap23.hide()
	$TRAPS/trap24.hide()
	$TRAPS/trap25.hide()
	
	$"FLOOR/up floor 5".hide()
	
	$"FLOOR/up floor 7".hide()
	$"FLOOR/up floor 7/CollisionShape2D".set_deferred("disabled", true)
	
	$"FLOOR/up floor 8".hide()
	$"FLOOR/up floor 8/CollisionShape2D".set_deferred("disabled", true)
	
	
	
	
func _on_death_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	if body.has_method("die"):
		body.die()

func _on_death_2_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	if body.has_method("die"):
		body.die()
		

func start_moving_wall() -> void:
	if moving_floor_start:
		return

	moving_floor_start = true
	var moving_wall := create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	moving_wall.tween_property(
		$"FLOOR/moving wall",
		"global_position:x",
		$"MARKERS/moving wall SP".global_position.x,
		20.0 
	)
			
func _physics_process(delta: float) -> void:
	var on_surface: bool = player.is_on_floor() or player.is_on_ceiling()
	
	if Input.is_action_just_pressed("ui_accept") and on_surface:
		start_moving_wall()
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
		start_moving_wall()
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


func _on_trap_1_2_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 1_2/CollisionShape2D".set_deferred("disabled", true)
	$"TRAPS TRIGGER/trap 3/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap.show()
	$TRAPS/trap2.show()
	$TRAPS/trap3.set_deferred("monitoring", false)


func _on_trap_3_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return

	$"TRAPS TRIGGER/trap 3/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap3.show()

func _on_trap_4_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
		
	$"TRAPS TRIGGER/trap 4/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap4.show()

func _on_trap_6_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 6/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap6.show()

func _on_trap_5_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 5/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap5.show()


func _on_down_floor_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/down floor 2 trig/CollisionShape2D".set_deferred("disabled", true)
	$"FLOOR/down floor 3".hide()
	$"FLOOR/down floor 3/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap18.show()
	
func _on_up_floor_4_on_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/up floor 4 on trig/CollisionShape2D".set_deferred("disabled", true)
	$"TRAPS TRIGGER/up floor 4 trig".set_deferred("monitoring", true)
	$"TRAPS TRIGGER/down floor 2 trig".set_deferred("monitoring", false)
	$"TRAPS TRIGGER/trap 9 trig/CollisionShape2D".set_deferred("disabled", true)


func _on_up_floor_4_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/up floor 4 trig/CollisionShape2D".set_deferred("disabled", true)
	$"TRAPS TRIGGER/up floor 7_8 trig".set_deferred("monitoring", true)
	$"FLOOR/up floor 5".show()
	$TRAPS/trap8.show()
	$"FLOOR/up floor 4/trap7".show()
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(
		$"FLOOR/up floor 4", "global_position:x",
		$"MARKERS/up floor 4".global_position.x, 0.08
	)


func _on_trap_9_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 9 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap9.show()


func _on_up_floor_7_8_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/up floor 7_8 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap12.show()
	$TRAPS/trap10.show()
	$TRAPS/trap10.set_deferred("monitoring", true)
	$TRAPS/trap11.show()
	$TRAPS/trap11.set_deferred("monitoring", true)
	$"FLOOR/up floor 7".show()
	$"FLOOR/up floor 7/CollisionShape2D".set_deferred("disabled", false)
	
	$"FLOOR/up floor 8".show()
	$"FLOOR/up floor 8/CollisionShape2D".set_deferred("disabled", false)
	
func _on_trap_13_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 13/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap13.show()


func _on_saw_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/saw trig/CollisionShape2D".set_deferred("disabled", true)
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(
		$TRAPS/saw, "global_position:y",
		$"MARKERS/saw SP".global_position.y, 0.3
	)

func _on_trap_11_off_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 11 off/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap11.set_deferred("monitoring", false)
	$"TRAPS TRIGGER/trap 16 trig".set_deferred("monitoring", true)
	$"TRAPS TRIGGER/saw trig off".set_deferred("monitoring", true)
	
func _on_trap_15_on_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 15 on/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap15.show()


func _on_trap_14_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 14 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap14.show()

func _on_trap_16_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 16 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap16.show()
	$TRAPS/trap16.set_deferred("monitoring", true)

func _on_trap_17_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 17 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap17.show()
	
func _on_saw_trig_off_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/saw trig off/CollisionShape2D".set_deferred("disabled", true)
	$"TRAPS TRIGGER/saw trig".set_deferred("monitoring", false)
	$"TRAPS TRIGGER/trap 17 trig".set_deferred("monitoring", false)
	$TRAPS/trap17.hide()
	$TRAPS/trap17.set_deferred("monitoring", false)
	$TRAPS/trap12.set_deferred("monitoring", true)
	$"TRAPS TRIGGER/trap 15 on".set_deferred("monitoring", false)
	$TRAPS/trap15.show()
	$TRAPS/trap18.show()
	
func _on_saw_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/saw 2 trig/CollisionShape2D".set_deferred("disabled", false)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(
		$TRAPS/saw2, "global_position:y",
		$"MARKERS/saw 2 SP".global_position.y, 0.3
	)

func _on_show_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/show/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap19.show()
	$TRAPS/trap20.show()
	
func _on_saw_2_off_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/saw 2 off/CollisionShape2D".set_deferred("disabled", true)
	$"TRAPS TRIGGER/saw 2 trig".set_deferred("monitoring", false)
	
	
func _on_trap_21_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 21/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap21.show()

func _on_trap_22_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
		
	$"TRAPS TRIGGER/trap 22 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap22.show()


func _on_trap_22_off_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 22 off/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap20.show()
	$TRAPS/trap20.set_deferred("monitoring", true)
	$TRAPS/trap23.show()


func _on_down_floor_8_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/down floor 8 trig/CollisionShape2D".set_deferred("disabled", true)
	$"FLOOR/down floor 8".hide()
	$"FLOOR/down floor 8/CollisionShape2D".set_deferred("disabled", true)


func _on_trap_24_25_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAPS TRIGGER/trap 24_25 trig/CollisionShape2D".set_deferred("disabled", true)
	$TRAPS/trap24.show()
	$TRAPS/trap25.show()
