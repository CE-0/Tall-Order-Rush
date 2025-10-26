extends StaticBody2D

enum TYPE {
	S, M, L
}

@export var type : TYPE
@export var min_capacity : int 
@export var score_multiplier : float 
@export var seat : int

@onready var sprite = $Sprite2D

func _ready() -> void:
	sprite.frame = type 
	match type:
		TYPE.S:
			min_capacity = 4
			score_multiplier = 1.0
		TYPE.M:
			min_capacity = 8
			score_multiplier = 1.5
		TYPE.L:
			min_capacity = 12
			score_multiplier = 2.0
