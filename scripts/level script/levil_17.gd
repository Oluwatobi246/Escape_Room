extends Node2D

var number: String = "dcb800"

func _ready() -> void:
	$TRAP/trap.hide()
	$TRAP/trap2.hide()
	$TRAP/trap2.hide()
	$TRAP/trap3.hide()
	$TRAP/trap4.hide()
	
	1547.143
	748.572
	

func _on_saw_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 1 trig/CollisionShape2D".set_deferred("disabled", true)

	var tween = create_tween()
	tween.tween_property($TRAP/saw, "global_position:y", $"MARKERS/saw 1 SP".global_position.y, 0.3)
	
	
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
	tween.tween_property($TRAP/saw2, "global_position:y", $"MARKERS/saw 2 SP".global_position.y, 0.3)


func _on_spike_2_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/spike 2 trig/CollisionShape2D".set_deferred("disabled", true)
	
	$TRAP/trap2.show()


func _on_saw_3_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 3 trig/CollisionShape2D".set_deferred("disabled", true)

	var tween = create_tween()
	tween.tween_property($TRAP/saw3, "global_position:y", $"MARKERS/saw 3 SP".global_position.y, 0.3)


func _on_spike_3_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/spike 3 trig/CollisionShape2D".set_deferred("disabled", true)
	
	$TRAP/trap3.show()


func _on_spike_4_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/spike 4 trig/CollisionShape2D".set_deferred("disabled", true)
	
	$TRAP/trap4.show()


func _on_saw_4_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 4 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"TRAP/saw4", "global_position:y",
		$"MARKERS/saw 4 SP".global_position.y, 0.3
	)


func _on_push_up_1_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/push up 1 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$"FLOOR/push up 1", "global_position:y",
		$"MARKERS/push up 1 SP".global_position.y, 1.0
	)


func _on_saw_5_trig_body_entered(body: Node2D) -> void:
	if not(body.name == "player" or body.is_in_group("player")):
		return
	
	$"TRAP TRIGGER/saw 5 trig/CollisionShape2D".set_deferred("disabled", true)
	
	var tween = create_tween()
	tween.tween_property(
		$TRAP/saw5, "global_position:x",
		$"MARKERS/saw 5 SP".global_position.x, 0.2
	)
