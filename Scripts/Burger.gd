extends CharacterBody2D

@onready var raycast = $RayCast2D
@onready var toppings = $Toppings

@export var toppingNo = 0 
var toppingsArray : Array[String] 

var stdRaycastLength : float

func stack(topping):
	toppingsArray.push_back(topping) 

func reset():
	for n in toppings.get_children():
		n.queue_free()
	raycast.target_position.y = stdRaycastLength

func _ready() -> void:
	stdRaycastLength = raycast.target_position.y

func _process(delta: float) -> void:
	toppingNo = len(toppingsArray) 
	
	if (raycast.is_colliding()):
		if (str(raycast.get_collider()) == "Condiment"):
			var c = raycast.get_collider() 
			stack(str(c.type))
