class_name Level
extends Node2D

@onready var color_rect: ColorRect = $ColorRect

@export var speed: float = 0.1
@export var color: Enums.BirdColor

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	color = randi_range(0, 2) as Enums.BirdColor
	
	if color == Enums.BirdColor.RED:
		color_rect.color = Color(Color.RED, 0.9)

	if color == Enums.BirdColor.GREEN:
		color_rect.color = Color(Color.LIME_GREEN, 0.9)

	if color == Enums.BirdColor.BLUE:
		color_rect.color = Color(Color.BLUE, 0.9)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x -= speed 


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("pass")
	var bird = body as Bird
	
	if bird.color != color:
		(get_parent() as GameParent).gameover.emit()
	else:
		(get_parent() as GameParent).score_update.emit()
	
