extends CanvasLayer

@onready var main_menu: PanelContainer = $"main menu"
@onready var instruction: PanelContainer = $instruction
@onready var level_panel: PanelContainer = $"level panel"

func lock_level(level: TextureButton, Number: int) -> void:
	if not level.disabled:
		GameManager.load_level(Number)
		
func _on_start_button_pressed() -> void:
	level_panel.show()

func _on_instructions_pressed() -> void:
	instruction.show()

func _on_back_button_pressed() -> void:
	level_panel.hide()
	instruction.hide()
	
func _on_level_1_pressed() -> void:
	GameManager.load_level(1)
	
func _on_level_2_pressed() -> void:
	if not $"level panel/levels/level 2".disabled:
		GameManager.load_level(2)

func _on_level_3_pressed() -> void:
	if not $"level panel/levels/level 3".disabled:
		GameManager.load_level(3)

func _on_level_4_pressed() -> void:
	if not $"level panel/levels/level 4".disabled:
		GameManager.load_level(4)

func _on_level_5_pressed() -> void:
	if not $"level panel/levels/level 5".disabled:
		GameManager.load_level(5)

func _on_level_6_pressed() -> void:
	if not $"level panel/levels/level 6".disabled:
		GameManager.load_level(6)

func _on_level_7_pressed() -> void:
	if not $"level panel/levels/level 6".disabled:
		GameManager.load_level(7)

func _on_level_8_pressed() -> void:
	if not $"level panel/levels/level 8".disabled:
		GameManager.load_level(8)

func _on_level_9_pressed() -> void:
	if not $"level panel/levels/level 9".disabled:
		GameManager.load_level(9)
		
func _on_level_10_pressed() -> void:
	if not $"level panel/levels/level 10".disabled:
		GameManager.load_level(10)

func _on_level_11_pressed() -> void:
	if not $"level panel/levels/level 11".disabled:
		GameManager.load_level(11)
		
func _on_level_12_pressed() -> void:
	if not $"level panel/levels/level 12".disabled:
		GameManager.load_level(12)

func _on_level_13_pressed() -> void:
	if not $"level panel/levels/level 13".disabled:
		GameManager.load_level(13)

func _on_level_14_pressed() -> void:
	if not $"level panel/levels/level 14".disabled:
		GameManager.load_level(14)

func _on_level_15_pressed() -> void:
	if not $"level panel/levels/level 15".disabled:
		GameManager.load_level(15)

func _on_level_16_pressed() -> void:
	if not $"level panel/levels/level 16".disabled:
		GameManager.load_level(16)

func _on_level_17_pressed() -> void:
	if not $"level panel/levels/level 17".disabled:
		GameManager.load_level(17)

func _on_level_18_pressed() -> void:
	if not $"level panel/levels/level 18".disabled:
		GameManager.load_level(18)

func _on_level_19_pressed() -> void:
	if not $"level panel/levels/level 19".disabled:
		GameManager.load_level(19)

func _on_level_20_pressed() -> void:
	if not $"level panel/levels/level 20".disabled:
		GameManager.load_level(20)

func _on_level_21_pressed() -> void:
	if not $"level panel/levels/level 21".disabled:
		GameManager.load_level(21)

#func _on_level_22_pressed() -> void:
	#if not $"level panel/levels/level 22".disabled:
		#GameManager.load_level(22)
#
#func _on_level_23_pressed() -> void:
	#if not $"level panel/levels/level 23".disabled:
		#GameManager.load_level(23)
