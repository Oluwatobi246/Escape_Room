extends Node2D

var number: String = "dcb800"
@onready var part_1: Node2D = $"PART 1"
@onready var part_2: Node2D = $"PART 2"

func _ready() -> void:
	part_2.hide()
	
func _on_part_1_trigger_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
		
	$"PART 1/part 1 trigger/CollisionShape2D".set_deferred("disabled", true)
	
	for Pt2 in part_2.get_children():
		Pt2.hide()
		Pt2.get_node("CollisionShape2D").set_deferred("disabled", true)
		Pt2.get_node("ColorRect").hide()
		for area in Pt2:
			if area is Area2D:
				area.set_deferred("monitoring", false)
