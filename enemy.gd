extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D
@onready var SPEED = 60.0
const GRAVITY = 980.0
@export var direction = -1
@onready var collision = $"CollisionShape2D"
@onready var capsule = collision.shape as CapsuleShape2D
@export var detect_cliffs = true


func _ready() -> void:
	if direction == 1:
		animated_sprite.flip_h = true
		$FloorChecker.position.x = capsule.radius * direction
		$FloorChecker.enabled = detect_cliffs
		
	
	
func _physics_process(delta):
	
	if is_on_wall() or not $FloorChecker.is_colliding() and detect_cliffs and is_on_floor():
		direction = direction * -1
		animated_sprite.flip_h = not animated_sprite.flip_h
		$FloorChecker.position.x = ($CollisionShape2D.shape.size.x / 2) * direction

		
		
		#Gravity
	if not is_on_floor():
		velocity.y += GRAVITY * delta
		
	#Horizontal movement
		velocity.x = direction * SPEED


	move_and_slide()
	
func _on_top_checker_body_entered(body: Node2D) -> void:
	animated_sprite.play("squash")
	SPEED = 0
	set_collision_layer_value(4, false)
	set_collision_mask_value(0, false)
	$TopChecker.set_collision_layer_value(4, false)
	$TopChecker.set_collision_mask_value(0, false)
	$SidesChecker.set_collision_layer_value(4, false)
	$SidesChecker.set_collision_mask_value(0, false)
	$Timer.start()
	body.bounce()
	


func _on_sides_checker_body_entered(_body: Node2D) -> void:
	pass


func _on_timer_timeout() -> void:
	queue_free()
