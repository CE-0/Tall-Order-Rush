extends Node2D

@onready var waitress = $Waitress 
@onready var scoreboard = $"Camera2D/Score" 
@onready var custTimer = $"Customer Timer"
@onready var lvlDisplay = $Camera2D/Level 
@onready var tables = $Tables

@export var level = 1 
@export var game_speed = 1.0
@export var score = 0 
@export var customers_served = 0 
@export var customer_count : int
var to_next_lvl = 6
var lvl_up_req_increase = 3 
var cust_spawn_time = 9.0 
var condiment_spd = 200.0 
var cond_spawn_y : float 
var min_cond_spawn_x : float
var max_cond_spawn_x : float
var cond = null

var condiment_on_screen = false 
var at_capacity = false

func _ready() -> void:
	score = 0
	level = 1
	customer_count = 0
	cust_spawn_time = 3.0
	cond_spawn_y = -477.0
	min_cond_spawn_x = -445.0 
	max_cond_spawn_x = 445.0
	
	custTimer.wait_time = cust_spawn_time
	lvlDisplay.text = "LEVEL " + str(level)

func check_capacity(): 
	if (customer_count >= 6):
		at_capacity = true
	else:
		at_capacity = false 
		if (custTimer.is_paused()):
			custTimer.set_paused(false)
			custTimer.start(cust_spawn_time)

func spawn_condiment():
	cond = preload("res://Sprites/Condiment.tscn").instantiate()
	cond.type = (randi() % 8) 
	cond.fall_spd = condiment_spd * game_speed 
	add_child(cond) 
	cond.position.y = cond_spawn_y

func lvl_up(): 
	level += 1 
	lvlDisplay.text = "LEVEL " + level 
	
	game_speed += 0.4 
	if (cust_spawn_time > 4.5):
		cust_spawn_time -= 1.5 
	
	to_next_lvl += to_next_lvl + lvl_up_req_increase 
	print_debug(to_next_lvl)
	
	match level:
		2:
			waitress.enable_burger_two()
		3: 
			waitress.enable_burger_three() 
	

func cust_timer_timeout():
	print_debug("Time's Up!") 
	if (at_capacity): 
		print_debug("We'll be right back!")
		custTimer.set_paused(true) 
	else:
		seat_customer()

func seat_customer(): 
	var tableNo = (randi() % 3) 
	while (len(tables.get_child(tableNo).customers) >= 2):
		tableNo = (randi() % 3) 
	var c = preload("res://Sprites/Customer.tscn").instantiate() 
	c.type = 0
	tables.get_child(tableNo).seat_customer(c) 
	customer_count += 1 
	check_capacity()

func add_score(n): 
	score += n 

func serve(table, burger): 
	var c = table.serve_customer(burger) 
	burger.reset()
	customers_served += 1 
	score += round((floor(5*c.score_multiplier))*table.multiplier) 
	c.queue_free() 
	customer_count -= 1
	check_capacity()

func remove_condiment(c):
	c.queue_free() 
	condiment_on_screen = false

func _input(event: InputEvent) -> void:
	if (Input.is_key_pressed(KEY_Z)):
		for n in tables.get_children():
			if (n.overlaps_body(waitress)):
				serve(n, waitress.burgers[0]) 
				break
	if (Input.is_key_pressed(KEY_X)):
		for n in tables.get_children():
			if (n.overlaps_body(waitress)):
				if (waitress.burgers[2].visible):
					serve(n, waitress.burgers[2])
				break
	if (Input.is_key_pressed(KEY_C)):
		for n in tables.get_children():
			if (n.overlaps_body(waitress)):
				if (waitress.burgers[1].visible):
					serve(n, waitress.burgers[1])
				break

func _process(delta: float) -> void: 
	scoreboard.text = str(score) 
	#custTimer.wait_time = cust_spawn_time
	if (customers_served == to_next_lvl):
		lvl_up()
	

func save_game():
	var save_file = FileAccess.open("user://savegame.save", FileAccess.WRITE)
	var save_nodes = get_tree().get_nodes_in_group("Persist")
	for node in save_nodes:
		# Check the node is an instanced scene so it can be instanced again during load.
		if node.scene_file_path.is_empty():
			print("persistent node '%s' is not an instanced scene, skipped" % node.name)
			continue

		# Check the node has a save function.
		if !node.has_method("save"):
			print("persistent node '%s' is missing a save() function, skipped" % node.name)
			continue

		# Call the node's save function.
		var node_data = node.call("save")

		# JSON provides a static method to serialized JSON string.
		var json_string = JSON.stringify(node_data)

		# Store the save dictionary as a new line in the save file.
		save_file.store_line(json_string)


func _on_customer_timer_timeout() -> void:
	pass # Replace with function body.


func _on_floor_body_entered(cond) -> void:
	remove_condiment(cond) # Replace with function body.
