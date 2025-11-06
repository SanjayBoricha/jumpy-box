class_name GameParent
extends Node

var column = preload("res://scenes/column/column.tscn")
var level = preload("res://scenes/level/level.tscn")

@onready var score_control: ScoreControl = $CanvasLayer/ScoreControl
@onready var game_over_ui: Control = $CanvasLayer/GameOver
@onready var restart_button: Button = %RestartButton

signal gameover
signal score_update

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#get_tree().paused = true
	game_over_ui.visible = false
	gameover.connect(show_game_over)
	_on_timer_timeout()
	restart_button.pressed.connect(_on_restart_pressed)
	score_update.connect(_on_score_update)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var top_y = randi_range(-60, -20)

	var new_level = level.instantiate() as Level
	new_level.speed = 0.3
	new_level.position.y = top_y
	new_level.position.x += 120
	add_child(new_level)


func show_game_over():
	get_tree().paused = true
	game_over_ui.visible = true
	print("show game over")

func _on_restart_pressed():
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_score_update():
	score_control.score += 1
