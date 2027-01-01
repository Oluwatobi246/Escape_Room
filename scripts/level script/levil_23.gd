extends Node2D

"303fb5"

@onready var jumper: float = $FLOOR/jumper.global_position.y
@onready var player: Player = $player


func _ready() -> void:
	$TRAPS/trap6.hide()
	$TRAPS/trap7.hide()
	$TRAPS/trap8.hide()
	$TRAPS/trap9.hide()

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
	
	$TRAPS/trap9.show()


func _on_trap_6_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/trap 6 trig/CollisionShape2D")
	$TRAPS/trap6.show()


func _on_trap_6_off_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/trap 6 off/CollisionShape2D")
	disable_collision($"TRIGGERS/trap 6 trig/CollisionShape2D", false)
	$TRAPS/trap6.hide()
	$TRAPS/trap6.set_deferred("monitoring", false)
	
