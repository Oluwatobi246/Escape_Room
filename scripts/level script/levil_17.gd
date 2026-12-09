extends Node2D

var number: String = "dcb800"

func _ready() -> void:
	$TRAP/trap.hide()
	
	
	1547.143
	748.572
	

func _on_saw_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 1 trig/CollisionShape2D".set_deferred("disabled", true)

	var tween = create_tween()
	tween.tween_property($TRAP/saw, "global_position:y", $"MARKERS/saw 1 SP".global_position.y, 0.3)
	
	await tween.finished
	
	
func _on_spike_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/spike 1 trig/CollisionShape2D".set_deferred("disabled", true)
	
	$TRAP/trap.show()
	

func _on_saw_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 2 trig/CollisionShape2D".set_deferred("disabled", true)

	var tween = create_tween()
	tween.tween_property($TRAP/saw2, "global_position:y", $"MARKERS/saw 1 SP".global_position.y, 0.3)
	
	await tween.finished
