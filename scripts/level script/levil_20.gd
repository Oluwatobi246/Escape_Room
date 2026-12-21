extends Node2D

@onready var player: Player = $player

"9c0008"
func _ready() -> void:
	$CanvasLayer/MobileButtons/up.visible = false
	$CanvasLayer/MobileButtons/up.set_process_input(false)
	player.can_jump = false
