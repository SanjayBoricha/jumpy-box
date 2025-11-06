class_name Bird
extends CharacterBody2D

const SPEED = 10.0
const JUMP_VELOCITY = -30.0

@onready var color_rect: ColorRect = $ColorRect
@export var color: Enums.BirdColor = Enums.BirdColor.RED

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		velocity.y = JUMP_VELOCITY

	move_and_slide()

	if Input.is_action_just_pressed("color_red"):
		color = Enums.BirdColor.RED
		color_rect.color = Color.RED

	if Input.is_action_just_pressed("color_green"):
		color = Enums.BirdColor.GREEN
		color_rect.color = Color.LIME_GREEN

	if Input.is_action_just_pressed("color_blue"):
		color = Enums.BirdColor.BLUE
		color_rect.color = Color.BLUE
		
	if is_on_floor() or is_on_ceiling():
		(get_parent() as GameParent).gameover.emit()
	
