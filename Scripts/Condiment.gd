extends CharacterBody2D

enum TYPE {
	Lettuce, Onions, Pickles, Cheese, Ketchup, Mustard, Mayo, Special
} 

@onready var sprite = $Sprite2D

@export var type : TYPE 
var fall_spd = 200.0 

func _ready() -> void:
	sprite.frame = type

func _process(delta: float) -> void:
	velocity.y = fall_spd
	move_and_slide() 
