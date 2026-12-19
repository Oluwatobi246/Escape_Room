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
		
func _physics_process(delta: float) -> void:
	var on_surface: bool = player.is_on_floor() or player.is_on_ceiling()
	
	if Input.is_action_just_pressed("ui_accept") and on_surface:
		moving_floor_start = true
		if moving_floor_start == true:
			var moving_wall = create_tween()
			moving_wall.tween_property(
				$"FLOOR/moving wall", "global_position:x",
				$"MARKERS/moving wall SP".global_position.x, 40.0
			)
		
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
		moving_floor_start = true
		if moving_floor_start == true:
			var moving_wall = create_tween()
			moving_wall.tween_property(
				$"FLOOR/moving wall", "global_position:x",
				$"MARKERS/moving wall SP".global_position.x, 40.0
			)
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
