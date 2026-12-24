extends Node2D

"940a00"

@onready var player: Player = $player
var switch_movenment: bool = false

func _ready() -> void:
	$TRAPS/trap.hide()
	$TRAPS/trap2.hide()
	$TRAPS/trap3.hide()
	$TRAPS/trap4.hide()
	$TRAPS/trap4.set_deferred("monitoring", false)

func disable_collision(colliision: CollisionShape2D, choice: bool = true) -> void:
	if choice == true:
		colliision.set_deferred("disabled", true)
	else:
		colliision.set_deferred("disabled", false)
		
func _on_button_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	if switch_movenment:
		return
		
	$"key sounds".play()
	disable_collision($"TRIGGERS/small floor trig/CollisionShape2D", false)
	$"TRIGGERS/button 1/button on".hide()
	switch_movenment = true
	
	player.SPEED = 60.0
	#player.sprite.speed_scale = 0.4 optional its just to lower speed animation
	
	disable_collision($"TRIGGERS/button 1/CollisionShape2D", true)

	var tween = create_tween()
	tween.tween_property(
		$TRAPS/saw, "global_position:x",
		$"MARKERS/saw 1 trig".global_position.x, 8.5
	)
	
func _on_small_floor_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/small floor trig/CollisionShape2D", true)
	
	$"FLOOR/floor 4/small floor".hide()
	disable_collision($"FLOOR/floor 4/CollisionShape2D2", true)
	


func _on_end_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/end 1/CollisionShape2D", true)
	
	player.SPEED = player.DEFAULT_SPEED


func _on_phase_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/phase 2/CollisionShape2D", true)
	
	player.SPEED = 500


func _on_button_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/button 2/CollisionShape2D", true)
	
	$"key sounds".play()
	$"TRIGGERS/button 2/button on".hide()
	disable_collision($"TRIGGERS/saw 2/CollisionShape2D", false)
	
var saw_2: Tween
func _on_saw_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 2/CollisionShape2D", true)
	disable_collision($"TRIGGERS/small floor trig2/CollisionShape2D", false)
	$TRAPS/trap.set_deferred("monitoring", false)
	saw_2 = create_tween()
	saw_2.tween_property(
		$TRAPS/saw2, "global_position:x",
		$"MARKERS/saw 2 trig".global_position.x, 3.0
	)

func _on_small_floor_trig_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/small floor trig2/CollisionShape2D")
	if saw_2 and saw_2.is_valid():
		saw_2.kill()
	if is_instance_valid($TRAPS/saw2):
		$TRAPS/saw2.queue_free()
		
	$"key sounds".play()
	$"FLOOR/floor 5/small floor 2".hide()
	disable_collision($"FLOOR/floor 5/CollisionShape2D2")

func _on_trap_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap/CollisionShape2D)
	$"spike sounds".play()
	$TRAPS/trap.show()
	
func _on_trap_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap2/CollisionShape2D)
	$"spike sounds".play()
	$TRAPS/trap2.show()


func _on_button_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/button 3/CollisionShape2D")
	$"key sounds".play()
	$"TRIGGERS/button 3/button on".hide()
	
	disable_collision($"TRIGGERS/saw 3/CollisionShape2D", false)
	
var saw_3: Tween
func _on_saw_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 3/CollisionShape2D")
	disable_collision($"TRIGGERS/saw 4/CollisionShape2D", false)
	disable_collision($TRIGGERS/trap3/CollisionShape2D, false)
	
	saw_3 = create_tween()
	saw_3.tween_property(
		$TRAPS/saw3, "global_position:x",
		$"MARKERS/saw 3 trig".global_position.x, 2.0
	)

var saw_4: Tween
func _on_saw_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 4/CollisionShape2D")
	disable_collision($TRIGGERS/trap4/CollisionShape2D, false)
	
	saw_4 = create_tween()
	saw_4.tween_property(
		$TRAPS/saw4, "global_Position:x",
		$"MARKERS/saw 4 trig".global_position.x, 2.0
	)


func _on_trap_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap3/CollisionShape2D)
	$TRAPS/trap3.show()
	$"spike sounds".play()


func _on_trap_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap4/CollisionShape2D)
	$TRAPS/trap4.show()
	$TRAPS/trap4.set_deferred("monitoring", true)
	$"spike sounds".play()


func _on_unlock_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/unlock/CollisionShape2D)
	$"key sounds".play()
	$"FLOOR/floor 6/small floor 3".hide()
	disable_collision($"FLOOR/floor 6/CollisionShape2D2")
	
