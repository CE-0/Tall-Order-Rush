extends Node2D

enum MOOD {
	HAPPY, 
	CONTENT, 
	UPSET, 
	ANGRY, 
	FURIOUS
} 

@onready var chef_face = $Chef
@onready var pointer = $Pointer

var mood_level = 100.0 
@export var mood = MOOD.HAPPY 

func meter_down(n): 
	mood_level -= n 

func meter_up(n):
	if (mood_level < 100.0 and mood_level + n <= 100.0):
		mood_level += n 
	else:
		mood_level = 100.0

func _process(delta: float) -> void:
	pointer.transform.rotated((100.0-mood_level)*1.8) 
	chef_face.frame = mood
