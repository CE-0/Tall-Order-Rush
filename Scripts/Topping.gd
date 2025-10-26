extends Sprite2D

enum TOPPING {
	LETTUCE, ONIONS, PICKLES, CHEESE, KETCHUP, MUSTARD, MAYO, SPECIAL
}

@export var type : TOPPING 

func _process(delta: float) -> void:
	frame = type
