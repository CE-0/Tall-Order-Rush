extends CharacterBody2D 

@onready var plates = $"Burger Plates" 
@onready var burgers = [$"Burger Plates/Burger", $"Burger Plates/Burger2", $"Burger Plates/Burger3"] 

enum DIRECTIONS {
	NEUTRAL, LEFT, RIGHT
}

@export var speed = 495.0 
@export var direction : DIRECTIONS

func dash():
	speed += 20.0 

func enable_burger_two():
	burgers[1].set_process(true) 
	burgers[1].show() 

func enable_burger_three():
	burgers[2].set_process(true) 
	burgers[2].show()

func _ready() -> void:
	burgers[1].set_process(false)
	burgers[2].set_process(false)

func _physics_process(delta): 
	velocity.y = 0.0
	if(Input.get_axis("ui_left", "ui_right")):
		velocity.x = Input.get_axis("ui_left", "ui_right") * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed) 
	
	move_and_slide()

func _process(delta: float) -> void: 
	velocity.y = 0.0
