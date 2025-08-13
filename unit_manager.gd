extends Node2D

@export var enemy_ship: PackedScene  # This exposes the variable in the editor
#
#func _ready():
	#var ship = enemy_ship.instantiate()  # Use the variable name you declared!
	#add_child(ship)
	#ship.global_position = Vector2(400, 300)  # Optional: position it where you want
	
	
#@onready var player: CharacterBody2D = $"../Player"

@export var player_node_path: NodePath

@export var min_distance_from_player = 1400  # minimum distance away


func _ready():
	randomize()

func _startTimer():
	$Timer.start()  # ✅ This is valid inside a function
	return
	#it is set to autstart in the inspector
	
func _stopTimer():
	$Timer.stop()
	return

func spawnunit():
	pass
	var player = get_node(player_node_path)
	if not player:
		print("Player node not found!")
		return
	
	var spawn_pos = Vector2.ZERO
	# Repeat until position is far enough from player
	while true:
		spawn_pos = Vector2(
			randf_range(-3000, 3000),
			randf_range(-3000, 3000)
		)
		if spawn_pos.distance_to(player.global_position) >= min_distance_from_player:
			break
	
	var ship = enemy_ship.instantiate()
	add_child(ship)
	ship.global_position = spawn_pos
