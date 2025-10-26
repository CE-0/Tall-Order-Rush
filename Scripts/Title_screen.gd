extends Node2D

@onready var startBtn = $Start 
@onready var leadBtn = $Leaderboards 

func to_game():
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")

func _input(event: InputEvent) -> void: 
	if (Input.is_key_pressed(KEY_ENTER)):
		get_tree().change_scene_to_file("res://Scenes/Game.tscn")
