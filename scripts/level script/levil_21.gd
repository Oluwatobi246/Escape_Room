extends Node2D

"940a00"

@onready var player: Player = $player
@onready var saw_5: Area2D = $TRAPS/saw5
var switch_movenment: bool = false

var saw_following: bool = false
var saw_offset_x: float = 0.0

var is_stretching: bool = false
var stretch_speed: float = 250.0
var extra_height: float = 0.0

var player_col: CollisionShape2D
var orig_sprite_scale: Vector2
var orig_sprite_pos: Vector2
var orig_visible_h: float = 32.0
var orig_feet_offset: float = 16.0
var col_scale_y: float = 1.0
var orig_col_pos: Vector2
var orig_shape_h: float = 32.0

func _ready() -> void:
	$TRAPS/trap.hide()
	$TRAPS/trap2.hide()
	$TRAPS/trap3.hide()
	$TRAPS/trap3.set_deferred("monitoring", false)
	$TRAPS/trap4.hide()
	$TRAPS/trap4.set_deferred("monitoring", false)
	$"TRIGGERS/button 5".hide()
	$"TRIGGERS/button 5".set_deferred("monitoring", false)
	$TRAPS/trap5.hide()
	$TRAPS/trap6.hide()
	$TRAPS/trap7.hide()
	$TRAPS/trap8.hide()
	$TRAPS/trap9.hide()
	$TRAPS/trap10.hide()
	$TRAPS/trap11.hide()
	$TRAPS/trap12.hide()
	
	$"TRIGGERS/button 7".hide()
	$"TRAPS/floor trap".hide()
	disable_collision($"TRAPS/floor trap/CollisionShape2D")
	$"TRAPS/floor trap/trap5".set_deferred("monitoring", false)

	saw_5.hide()
	saw_5.set_deferred("monitoring", false)
	
	# Save normal player size/position and duplicate the shape so respawns start normal
	player_col = player.get_node("CollisionShape2D")
	player_col.shape = player_col.shape.duplicate()
	col_scale_y = maxf(absf(player_col.scale.y), 0.001)

	orig_sprite_scale = player.sprite.scale
	orig_sprite_pos = player.sprite.position
	orig_col_pos = player_col.position

	var anim := player.sprite.animation
	if player.sprite.sprite_frames and player.sprite.sprite_frames.has_animation(anim) and player.sprite.sprite_frames.get_frame_count(anim) > 0:
		var tex := player.sprite.sprite_frames.get_frame_texture(anim, 0)
		var full_h: float = tex.get_height()
		var visible_h: float = full_h
		var bottom_pad: float = 0.0

		var img := tex.get_image()
		if img and not img.is_empty():
			var used: Rect2i = img.get_used_rect()
			if used.size.y > 0:
				full_h = float(img.get_height())
				visible_h = float(used.size.y)
				bottom_pad = full_h - float(used.end.y)

		orig_visible_h = visible_h * absf(orig_sprite_scale.y)
		orig_feet_offset = ((full_h * 0.5 - bottom_pad) + player.sprite.offset.y) * absf(orig_sprite_scale.y)

	if player_col.shape is RectangleShape2D:
		orig_shape_h = player_col.shape.size.y
	elif player_col.shape is CapsuleShape2D:
		orig_shape_h = player_col.shape.height
	
func disable_collision(colliision: CollisionShape2D, choice: bool = true) -> void:
	if choice == true:
		colliision.set_deferred("disabled", true)
	else:
		colliision.set_deferred("disabled", false)
		
func _on_button_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	if switch_movenment:
		return
		
	$"key sounds".play()
	disable_collision($"TRIGGERS/small floor trig/CollisionShape2D", false)
	$"TRIGGERS/button 1/button on".hide()
	switch_movenment = true
	
	player.SPEED = 60.0
	#player.sprite.speed_scale = 0.4 optional its just to lower speed animation
	
	disable_collision($"TRIGGERS/button 1/CollisionShape2D", true)

	var tween = create_tween()
	tween.tween_property(
		$TRAPS/saw, "global_position:x",
		$"MARKERS/saw 1 trig".global_position.x, 8.5
	)
	
func _on_small_floor_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/small floor trig/CollisionShape2D", true)
	
	$"FLOOR/floor 4/small floor".hide()
	disable_collision($"FLOOR/floor 4/CollisionShape2D2", true)
	


func _on_end_1_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/end 1/CollisionShape2D", true)
	
	player.SPEED = player.DEFAULT_SPEED


func _on_phase_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/phase 2/CollisionShape2D", true)
	
	player.SPEED = 500


func _on_button_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/button 2/CollisionShape2D", true)
	
	$"key sounds".play()
	$"TRIGGERS/button 2/button on".hide()
	disable_collision($"TRIGGERS/saw 2/CollisionShape2D", false)
	
var saw_2: Tween
func _on_saw_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 2/CollisionShape2D", true)
	disable_collision($"TRIGGERS/small floor trig2/CollisionShape2D", false)
	$TRAPS/trap.set_deferred("monitoring", false)
	saw_2 = create_tween()
	saw_2.tween_property(
		$TRAPS/saw2, "global_position:x",
		$"MARKERS/saw 2 trig".global_position.x, 3.0
	)

func _on_small_floor_trig_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/small floor trig2/CollisionShape2D")
	if saw_2 and saw_2.is_valid():
		saw_2.kill()
	if is_instance_valid($TRAPS/saw2):
		$TRAPS/saw2.queue_free()
		
	$"key sounds".play()
	$"FLOOR/floor 5/small floor 2".hide()
	disable_collision($"FLOOR/floor 5/CollisionShape2D2")

func _on_trap_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap/CollisionShape2D)
	$"spike sounds".play()
	$TRAPS/trap.show()
	
func _on_trap_2_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap2/CollisionShape2D)
	$"spike sounds".play()
	$TRAPS/trap2.show()


func _on_button_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/button 3/CollisionShape2D")
	$"key sounds".play()
	$"TRIGGERS/button 3/button on".hide()
	
	disable_collision($"TRIGGERS/saw 3/CollisionShape2D", false)
	
var saw_3: Tween
func _on_saw_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 3/CollisionShape2D")
	disable_collision($"TRIGGERS/saw 4/CollisionShape2D", false)
	disable_collision($TRIGGERS/trap3/CollisionShape2D, false)
	disable_collision($TRIGGERS/unlock/CollisionShape2D,false)
	
	saw_3 = create_tween()
	saw_3.tween_property(
		$TRAPS/saw3, "global_position:x",
		$"MARKERS/saw 3 trig".global_position.x, 6.0
	)

var saw_4: Tween
func _on_saw_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 4/CollisionShape2D")
	disable_collision($TRIGGERS/trap4/CollisionShape2D, false)
	
	saw_4 = create_tween()
	saw_4.tween_property(
		$TRAPS/saw4, "global_position:x",
		$"MARKERS/saw 4 trig".global_position.x, 3.0
	)


func _on_trap_3_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return

	disable_collision($TRIGGERS/trap3/CollisionShape2D)
	$"TRIGGERS/button 3".hide()
	player.fall_gravity_multiplier = 0.7
	$TRAPS/trap3.show()
	$TRAPS/trap3.set_deferred("monitoring", true)
	$"spike sounds".play()


func _on_trap_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap4/CollisionShape2D)
	$TRAPS/trap4.show()
	$TRAPS/trap4.set_deferred("monitoring", true)
	$"spike sounds".play()


func _on_unlock_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/unlock/CollisionShape2D)
	$"key sounds".play()
	$"FLOOR/floor 6/small floor 3".hide()
	disable_collision($"FLOOR/floor 6/CollisionShape2D2")
	 
	if saw_3.is_valid() and saw_4.is_valid():
		saw_3.kill()
		saw_4.kill()
	
	if is_instance_valid($TRAPS/saw3) or is_instance_valid($TRAPS/saw4):
		$TRAPS/saw3.queue_free()
		$TRAPS/saw4.queue_free()


func _on_button_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/button 4/CollisionShape2D")
	$"key sounds".play()
	$"TRIGGERS/button 4/button on".hide()
	$"FLOOR/floor 7/small floor 4".hide()
	disable_collision($"FLOOR/floor 7/CollisionShape2D2")
	disable_collision($"TRIGGERS/floor trap/CollisionShape2D", false)

var floor_trap: Tween
func _on_floor_trap_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/floor trap/CollisionShape2D")
	disable_collision($TRIGGERS/trap7/CollisionShape2D, false)
	disable_collision($TRIGGERS/trap6/CollisionShape2D, false)
	disable_collision($TRIGGERS/trap5/CollisionShape2D, false)
	
	$TRAPS/trap5.set_deferred("monitoring", true)
	$TRAPS/trap6.set_deferred("monitoring", true)
	$TRAPS/trap7.set_deferred("monitoring", true)
	
	$"TRIGGERS/button 5".show()
	$"TRIGGERS/button 5".set_deferred("monitoring", true)
	
	$"TRIGGERS/button 4".hide()
	
	$"TRAPS/floor trap".show()
	disable_collision($"TRAPS/floor trap/CollisionShape2D", false)
	$"TRAPS/floor trap/trap5".set_deferred("monitoring", true)
	await get_tree().create_timer(1.0).timeout
	
	floor_trap = create_tween()
	floor_trap.tween_property(
		$"TRAPS/floor trap", "global_position:x",
		$"MARKERS/floor trap".global_position.x, 11.0
	)

func _on_button_5_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/button 5/CollisionShape2D")
	$"TRIGGERS/button 5/button on".hide()
	if floor_trap.is_valid():
		floor_trap.kill()
	
	if is_instance_valid($"TRAPS/floor trap"):
		$"TRAPS/floor trap".queue_free()


func _on_trap_5_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap5/CollisionShape2D)
	$TRAPS/trap5.show()

func _on_trap_6_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap6/CollisionShape2D)
	$TRAPS/trap6.show()

func _on_trap_7_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($TRIGGERS/trap7/CollisionShape2D)
	$TRAPS/trap7.show()


func _on_saw_5_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 5/CollisionShape2D")
	
	saw_5.show()
	saw_5.set_deferred("monitoring", true)
	
	saw_offset_x = saw_5.global_position.x - player.global_position.x
	saw_following = true
	
func _physics_process(_delta: float) -> void:
	if saw_following:
		saw_5.global_position.x = player.global_position.x + saw_offset_x
	
	if is_stretching:
		var scale_y: float = maxf(absf(player.global_scale.y), 0.001)
		var current_head_top_y: float = player_col.global_position.y - ((orig_shape_h * col_scale_y + extra_height) * 0.5 * scale_y)
		var stop_y: float = $"MARKERS/height stop".global_position.y
		var room_left: float = current_head_top_y - stop_y

		if room_left > 0.0:
			extra_height += minf(stretch_speed * _delta, room_left) / scale_y
			apply_player_stretch()
			
			
func _on_end_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/end 4/CollisionShape2D")
	
	player.SPEED = player.DEFAULT_SPEED
	player.fall_gravity_multiplier = 1.0

func _on_saw_sp_follow_area_entered(area: Area2D) -> void:
	if area != saw_5:
		return
	
	saw_following = false
	disable_collision($"TRIGGERS/saw SP follow/CollisionShape2D")
	
	var tween = create_tween()
	tween.tween_property(
		$TRAPS/saw5, "global_position:x",
		$"MARKERS/saw 5 trig".global_position.x, 4.0
	)
	
	disable_collision($"TRIGGERS/saw 6/CollisionShape2D", false)

func _on_small_floor_trig_4_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/small floor trig4/CollisionShape2D")
	$"FLOOR/floor 8/small floor 5".hide()
	disable_collision($"FLOOR/floor 8/CollisionShape2D2")

var saw_6: Tween
func _on_saw_6_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 6/CollisionShape2D")
	saw_6 = create_tween()
	saw_6.tween_property(
		$TRAPS/saw6, "global_position:x",
		$"MARKERS/saw 6 trig".global_position.x, 4.0
	)
	
	$TRAPS/saw5.set_deferred("monitoring", false)


func _on_button_6_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/button 6/CollisionShape2D")
	$"key sounds".play()
	disable_collision($"TRIGGERS/small floor trig4/CollisionShape2D", false)
	$"TRIGGERS/button 6/button on".hide()
	
	if saw_6.is_valid():
		saw_6.kill()
	
	if is_instance_valid($TRAPS/saw6):
		$TRAPS/saw6.queue_free()
	
	disable_collision($"TRIGGERS/saw 7/CollisionShape2D", false)


func _on_saw_7_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/saw 7/CollisionShape2D")
	
	player.SPEED = 60
	
	var tween = create_tween()
	tween.tween_property(
		$TRAPS/saw7, "global_position:x",
		$"MARKERS/saw 7 trig".global_position.x, 6.8
	)

func _on_final_trigger_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/final trigger/CollisionShape2D")
	$TRAPS/trap8.show()
	$TRAPS/trap9.show()
	$TRAPS/trap10.show()
	$TRAPS/trap11.show()
	$TRAPS/trap12.show()


func _on_height_trig_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return
	
	disable_collision($"TRIGGERS/height trig/CollisionShape2D")
	$"TRIGGERS/button 7".show()
	extra_height = 0.0
	is_stretching = true

func apply_player_stretch() -> void:
	var stretch_ratio: float = (orig_visible_h + extra_height) / orig_visible_h
	player.sprite.scale.y = orig_sprite_scale.y * stretch_ratio
	player.sprite.position.y = orig_sprite_pos.y - (orig_feet_offset * (stretch_ratio - 1.0))

	var new_shape_h: float = orig_shape_h + (extra_height / col_scale_y)
	if player_col.shape is RectangleShape2D:
		player_col.shape.size.y = new_shape_h
	elif player_col.shape is CapsuleShape2D:
		player_col.shape.height = new_shape_h

	player_col.position.y = orig_col_pos.y - (extra_height * 0.5)
	
func reset_player_stretch() -> void:
	is_stretching = false
	extra_height = 0.0
	player.sprite.scale = orig_sprite_scale
	player.sprite.position = orig_sprite_pos
	player_col.position = orig_col_pos

	if player_col.shape is RectangleShape2D:
		player_col.shape.size.y = orig_shape_h
	elif player_col.shape is CapsuleShape2D:
		player_col.shape.height = orig_shape_h


func _on_button_7_body_entered(body: Node2D) -> void:
	if not (body.name == "player" or body.is_in_group("player")):
		return

	disable_collision($"TRIGGERS/button 7/CollisionShape2D", true)
	$"key sounds".play()
	$"TRIGGERS/button 7/button off".show()
	$"TRIGGERS/button 7/button on".hide()
	reset_player_stretch()
