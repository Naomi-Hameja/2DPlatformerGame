
extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $Sprite2D

var coins= 0
const SPEED = 300.0
const JUMP_VELOCITY = -900.0


func _physics_process(delta: float) -> void:
	
	#Add animation
	if velocity.x > 1 or velocity.x < -1:
		animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("idle")
			
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		animated_sprite_2d.play("jump")
	#elif is_on_floor():
		#animated_sprite_2d.play("duck")

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	
	move_and_slide()
	
	if direction == 1.0:
		animated_sprite_2d.flip_h = false
	elif direction == -1.0:
		animated_sprite_2d.flip_h = true

func _on_fall_zonee_body_entered(body: Node2D) -> void:
	get_tree().change_scene_to_file("res://level_1.tscn") 

func bounce():
	velocity.y= JUMP_VELOCITY * 0.8
