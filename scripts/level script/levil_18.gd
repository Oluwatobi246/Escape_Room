extends Node2D

@onready var player: Player = $player

"213f12"

func _ready() -> void:
	pass
			
func _on_death_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		if body is CharacterBody2D:
			if body.has_method("die"):
				body.die()

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		player.velocity.y = player.JUMP_VELOCITY
		
	if not player.is_on_floor():
		if player.velocity.y > 0:
			player.velocity.y += player.gravity * player.fall_gravity_multiplier * delta
		
		else:
			player.velocity.y += player.gravity * delta
