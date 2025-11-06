class_name Column
extends Node2D

@onready var visible_on_screen_enabler_2d: VisibleOnScreenEnabler2D = $VisibleOnScreenEnabler2D

@export var speed: float = 0.1

signal exited

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	#position.x -= speed
	pass

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Bird:
		print("bird")
		(get_parent().get_parent() as GameParent).gameover.emit()


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	#print("exited")
	queue_free()
