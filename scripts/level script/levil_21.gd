extends Node2D

"940a00"

@onready var player: Player = $player
var switch_movenment: bool = false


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
	

func _on_saw_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 2/CollisionShape2D", true)
	disable_collision($"TRIGGERS/small floor trig2/CollisionShape2D", false)
	


func _on_small_floor_trig_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/small floor trig2/CollisionShape2D")
	
