extends Node2D

@onready var player: Player = $player

var vertical_direction = 1
"213f12"

func _ready() -> void:
	player.set_physics_process(false)
			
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
		
	
