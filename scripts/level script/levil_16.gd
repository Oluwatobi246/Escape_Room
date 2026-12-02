extends Node2D

@onready var player: CharacterBody2D = $player

func _ready() -> void:
	if player:
		player.JUMP_VELOCITY = -370
		player.fall_gravity_multiplier = 2.0


func _on_saw_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRIGGERS/saw 1 trig/CollisionShape2D".set_deferred("disabled",true)
	
	var tween = create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property($TRAPS/saw, "global_position:y", $"MARKERS/saw 1 SP".global_position.y, 0.5)
