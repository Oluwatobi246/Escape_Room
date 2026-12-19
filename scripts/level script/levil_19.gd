extends Node2D
"213f12"



func _ready() -> void:
	var moving_wall = create_tween()
	moving_wall.tween_property(
		$"FLOOR/moving wall", "global_position:x",
		$"MARKERS/moving wall SP".global_position.x, 7.0
	)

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
