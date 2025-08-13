extends CharacterBody2D

@onready var ray_cast_2d = $RayCast2D
@onready var ray_cast_2d2 = $RayCast2D2
@export var move_speed = 350
@export var turn_speed = 2.0
@export var kill_count = 0
@export var label_score: Label

var current_speed: float = 0.0
@export var acceleration: float = 200.0
@export var friction: float = 300.0


var dead = false

func _process(delta):
	if Input.is_action_just_pressed("exit"):
		get_tree().quit()
	if Input.is_action_just_pressed("restart"):
		restart()
	if dead:
		return
		
	# Optional: face mouse (remove if not needed for ships)
	# global_rotation = global_position.direction_to(get_global_mouse_position()).angle() + PI/2.0
	if Input.is_action_just_pressed("shoot"):
		shoot()

	if Input.is_action_just_pressed("shoot_right"):
		shootRight()

func _physics_process(delta):
	if dead:
		return

	# Rotate left/right
	if Input.is_action_pressed("move_left"):
		rotation -= turn_speed * delta
	elif Input.is_action_pressed("move_right"):
		rotation += turn_speed * delta

	# Accelerate or apply friction
	if Input.is_action_pressed("move_up"):
		current_speed += acceleration * delta
	else:
		current_speed -= friction * delta

	# Clamp the speed so it doesn't go negative or exceed max
	current_speed = clamp(current_speed, 0, move_speed)

	# Apply movement in the direction the ship is facing
	velocity = Vector2.UP.rotated(rotation) * current_speed
	move_and_slide()


func kill():
	if dead:
		return
	dead = true
	$DeathSound.play()
	$Graphics/Dead.show()
	$Graphics/Alive.hide()
	$CanvasLayer/DeathScreen.show()
	z_index = -1

func restart():
	get_tree().reload_current_scene()
	
func shoot():
	$MuzzleFlash.show()
	$MuzzleFlash/Timer.start()
	$ShootSound.play()
	if ray_cast_2d.is_colliding() and ray_cast_2d.get_collider().has_method("kill"):
		ray_cast_2d.get_collider().kill()
		kill_count += 1
		label_score.text = "Kills: %d" % kill_count
		
	
func shootRight():
	$MuzzleFlash2.show()
	$MuzzleFlash2/Timer.start()
	$ShootSound.play()
	if ray_cast_2d2.is_colliding() and ray_cast_2d2.get_collider().has_method("kill"):
		ray_cast_2d2.get_collider().kill()
		kill_count += 1
		label_score.text = "Kills: %d" % kill_count
