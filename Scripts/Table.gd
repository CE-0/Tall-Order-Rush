extends Area2D 

var customers : Array 
const seatsNo = 2 
var multiplier = 1.0 

@onready var s1 = $"Seat 1"
@onready var s2 = $"Seat 2" 

var seats : Array 

func _ready() -> void:
	seats = [s1, s2]

func pick_seat(): 
	for s in seats:
		if (!s.occupied): 
			return s

func seat_customer(c):
	if (len(customers) == 0):
		customers.push_back(c) 
		add_child(c) 
		var s = pick_seat() 
		c.seat = s.index
		c.position.x = s.position.x
		c.position.y = s.position.y 
		c.z_index = -3
		s.occupied = true
	elif (c.min_capacity <= customers[0].min_capacity): 
		customers.push_back(c) 
		add_child(c) 
		var s = pick_seat()
		c.position.x = s.position.x
		c.position.y = s.position.y 
		c.z_index = -3
		s.occupied = true
	else: 
		customers.push_front(c) 
		add_child(c) 
		var s = pick_seat()
		c.position.x = s.position.x
		c.position.y = s.position.y 
		c.z_index = -3
		s.occupied = true

#b: the burger being served to the customer
func serve_customer(b): 
	var n = b.topping_count 
	var c = null
	if (n >= customers[0].min_capacity):
		c = customers[0] 
		multiplier += ((n-c.min_capacity)/c.min_capacity) 
		seats[c.seat].occupied = false 
		customers.pop_front() 
	elif (n >= customers[1].min_capacity):  
		c = customers[1]
		multiplier += ((n-c.min_capacity)/c.min_capacity) 
		seats[c.seat].occupied = false 
		customers.pop_back() 
