extends Node2D

"940a00"

@onready var player: Player = $player
var switch_movenment: bool = false


func disable_collision(colliision: CollisionShape2D, choice: bool) -> void:
	if choice == true:
		colliision.set_deferred("disabled", true)
	else:
		colliision.set_deferred("disabled", false)
		
func _on_button_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	if not switch_movenment:
		return
	
	switch_movenment = true
	
	player.SPEED = 60.0
	#player.sprite.speed_scale = 0.4 optional its just to lower speed animation
	
	disable_collision($"TRIGGERS/button 1/CollisionShape2D", true
	)

	var tween = create_tween()
	tween.tween_property(
		$TRAPS/saw, "global_position:x",
		$"MARKERS/saw 1 trig".global_position.x, 10.0
	)
	
