class_name Player
extends CharacterBody2D

const DEFAULT_SPEED: float = 200.0
var  SPEED: float= DEFAULT_SPEED
var JUMP_VELOCITY = -290.0
var fall_gravity_multiplier: float = 1.0 # 1.0 = normal gravity for level 1-7

var gravity: float = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var run_sfx: AudioStreamPlayer2D = $RunSFX
@onready var jump_sfx: AudioStreamPlayer2D = $JumpSFX
@onready var death_sfx: AudioStreamPlayer2D = $DeathSFX
@onready var death_particles: GPUParticles2D = $DeathParticles

const DEATH_CHUNK = preload("res://scene/death_chunk.tscn")

var is_dying: bool = false
var can_jump = true

func _ready() -> void:
	add_to_group("player") # Helps traps detect the player easily!
	
	sprite.show()
	
	# Pre-compile the GPUParticles2D shader invisibly when the level loads
	#death_particles.modulate.a = 0.0
	#death_particles.emitting = true
	#await get_tree().process_frame
	#death_particles.emitting = false
	#death_particles.modulate.a = 1.0
	
func _physics_process(delta: float) -> void:
	# 1. Handle Gravity
	if not is_on_floor():
		if velocity.y > 0:
			velocity.y += gravity * fall_gravity_multiplier * delta
		
		else:
			velocity.y += gravity * delta

	# 2. Handle Jump
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		if not can_jump:
			return
		
		velocity.y = JUMP_VELOCITY
		jump_sfx.play()

	# 3. Handle Left/Right Movement (Without overwriting Y velocity!)
	var move_dir = 0.0
	
	if Input.is_action_pressed("ui_right"):
		move_dir += 1.0
		sprite.flip_h = false
	
	if Input.is_action_pressed("ui_left"):
		move_dir -= 1.0
		sprite.flip_h = true

	# Set X velocity directly (Do NOT multiply by delta here!)
	velocity.x = move_dir * SPEED

	# 4. Handle Animations
	if not is_on_floor():
		if velocity.y < 0:
			sprite.play("jump") # Make sure this matches your SpriteFrames name!
		else:
			sprite.play("fall")
	else:
		if move_dir != 0:
			sprite.play("run")
		else:
			sprite.play("idle")
	
	if is_on_floor() and move_dir != 0:
		if not run_sfx.playing:
			run_sfx.play()
	else:
		run_sfx.stop()
	
	move_and_slide()

func add_particle_occluders() -> void:
	var current_level := get_tree().current_scene
	if current_level == null:
		return
	
	for node in current_level.find_children("*","CollisionShape2D",true,false):
		var col := node as CollisionShape2D
		var parent := col.get_parent()
		
		# Only add occluders to solid floors/walls (not Area2D triggers or the player)
		if not (parent is StaticBody2D or parent is AnimatableBody2D):
			continue
		if col.disabled or not col.is_visible_in_tree():
			continue
		if not (col.shape is RectangleShape2D):
			continue
		
		# Build a 4-corner occluder matching the exact size of the floor's RectangleShape2D
		var half: Vector2 = (col.shape as RectangleShape2D).size * 0.5
		var poly := OccluderPolygon2D.new()
		poly.polygon = PackedVector2Array([
			Vector2(-half.x, -half.y),
			Vector2(half.x, -half.y),
			Vector2(half.x, half.y),
			Vector2(-half.x, half.y)
		])

		var occluder := LightOccluder2D.new()
		occluder.occluder = poly
		col.add_child(occluder)

#func spawn_death_chunks() -> void:
	#for i in range(20):
		#var chunk: RigidBody2D = DEATH_CHUNK.instantiate()
		#
		## Spawn near the center of the player's body with a tiny random spread
		#chunk.global_position = global_position + Vector2(randf_range(-8.0, 8.0), randf_range(-16.0, 0.0))
		#
		## Blast each square outward (left/right) and upward before gravity pulls it down
		#chunk.linear_velocity = Vector2(randf_range(-320.0, 320.0), randf_range(-420.0, -150.0))
		#
		## Give each square a random spin
		#chunk.angular_velocity = randf_range(-15.0, 15.0)
		#
		## Add to the level scene safely
		#get_tree().current_scene.add_child.call_deferred(chunk)

#func spawn_death_chunks() -> void:
	#for i in range(18):
		#var chunk: RigidBody2D = DEATH_CHUNK.instantiate()
		#chunk.global_position = global_position + Vector2(randf_range(-10.0, 10.0), randf_range(-28.0, -10.0))
		#
		#get_tree().current_scene.add_child.call_deferred(chunk)
		#launch_chunk.call_deferred(chunk)
#
#func launch_chunk(chunk: RigidBody2D) -> void:
	#chunk.linear_velocity = Vector2(randf_range(-550.0, 550.0), randf_range(-600.0, -250.0))
	#chunk.angular_velocity = randf_range(-20.0, 20.0)
	
func die() -> void:
	#Prevent the player from dying again when dying action is running
	if is_dying:
		return
	
	is_dying = true
	
	# Hide player briefly and reset to starting position
	set_physics_process(false) # Lock movement during death
	#$CollisionShape2D.set_deferred("disabled", true)
	add_particle_occluders()
	
	sprite.hide()
	death_particles.emitting = true
	#spawn_death_chunks()
	
	death_sfx.play()
	
	
	# 1. Switch to Always mode ONLY when dying so the animation can play
	process_mode = Node.PROCESS_MODE_ALWAYS
	
	get_tree().paused = true
	#PhysicsServer2D.set_active(true) # this makes the RigidBody2d not get affected by the tree pause
	"""
	if owner and owner.has_method("stop_level_trap"):
		owner.stop_level_trap()
	"""
	await get_tree().create_timer(1.0, true, false, true).timeout
	
	
	get_tree().paused = false
	
	# to reset the game to it's innitial state
	get_tree().reload_current_scene()
