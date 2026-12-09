extends Node2D

var number: String = "dcb800"
@onready var part_1: Node2D = $"PART 1"
@onready var part_2: Node2D = $"PART 2"

func _ready() -> void:
	part_2.hide()
	
	$"PART 1/SPIKES/trap".hide()
	1547.143
	748.572
	
#func _on_part_1_trigger_body_entered(body: Node2D) -> void:
	#if not(body.name == "player" or body.is_in_group("player")):
		#return
		#
	#$"PART 1/part 1 trigger/CollisionShape2D".set_deferred("disabled", true)
	#
	#for Pt2 in part_2.get_children():
		#Pt2.hide()
		#Pt2.get_node("CollisionShape2D").set_deferred("disabled", true)
		#Pt2.get_node("ColorRect").hide()
		#for area in Pt2:
			#if area is Area2D:
				#area.set_deferred("monitoring", false)

func _on_saw_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"PART 1/TRIGGERS/saw 1 trig/CollisionShape2D".set_deferred("disabled", true)

	var tween = create_tween()
	tween.tween_property($"PART 1/SAW TRAPS/saw", "global_position:y", $"PART 1/MARKERS/saw 1 SP".global_position.y, 0.3)
	
	await tween.finished

func _on_spike_1_trig_2_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"PART 1/TRIGGERS/spike 1 trig2/CollisionShape2D".set_deferred("disabled", true)
	$"PART 1/SPIKES/trap".show()


func _on_push_up_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"PART 1/TRIGGERS/push up 1 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property($"PART 1/FLOOR/push up 1", "global_position:y", $"PART 1/MARKERS/push up 1 SP".global_position.y, 1.0)


func _on_saw_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"PART 1/TRIGGERS/saw 2 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property($"PART 1/SAW TRAPS/saw2", "global_position:y", $"PART 1/MARKERS/saw 2 SP".global_position.y, 0.3)
	

func _on_saw_3_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"PART 1/TRIGGERS/saw 3 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property($"PART 1/SAW TRAPS/saw3", "global_position:x", $"PART 1/MARKERS/saw 3 SP".global_position.x, 0.15)
	
	await tween.finished
	await get_tree().create_timer(1.0).timeout
	$"PART 1/SAW TRAPS/saw3".queue_free()
	
	
	
	
	
	
	
	
	
	
	
	
	200
	
