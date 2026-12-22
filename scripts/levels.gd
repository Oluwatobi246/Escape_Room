extends Control

@onready var level_1: TextureButton = $"level 1"
@onready var level_2: TextureButton = $"level 2"
"""
func _ready() -> void:
	# Update buttons when opening Main Menu
	update_level(GameManager.max_unlocked_level)
	
	# Listen for unlock signals live
	if GameManager.has_signal("level_unlocked"):
		GameManager.level_unlocked.connect(update_level)

func update_level(num: int) -> void:
	# Level 1 is always playable
	level_1.disabled = false
	
	# Lock Level 2 ONLY if max unlocked level is less than 2
	level_2.disabled = (num < 2)
	
	$"level 3".disabled = num < 3
	
	$"level 4".disabled = num < 4
	$"level 5".disabled = num < 5
	$"level 6".disabled = num < 6
	$"level 7".disabled = num < 7
	$"level 8".disabled = num < 8
	$"level 9".disabled = num < 9
	$"level 10".disabled = num < 10
	$"level 11".disabled = num < 11
	$"level 12".disabled = num < 12
	$"level 13".disabled = num < 13
	$"level 14".disabled = num < 14
	$"level 15".disabled = num < 15
	$"level 16".disabled = num < 16
	$"level 17".disabled = num < 17
	$"level 18".disabled = num < 18
	$"level 19".disabled = num < 19
	$"level 20".disabled = num < 20
	$"level 21".disabled = num < 21
	$"level 22".disabled = num < 22
	$"level 23".disabled = num < 23
"""
