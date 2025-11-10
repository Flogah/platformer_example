extends CharacterBody2D

# a reference to the main menu, so we know where to go on a game over
var main_menu = load("res://Level/MainMenu.tscn")

@onready var health_label = $Health_Label
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

# export variables can be changed in the inspector, so we don't have to keep going into the code
@export var speed = 300.0
@export var jump_force = -400.0
@export var start_health : int = 3

var current_health:int

func _ready():
	# we reset the health and set the label so it shows the right number
	current_health = start_health
	update_health_label()

func _physics_process(delta):
	# Add constant gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handles the jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_force
	
	
	# Deactivates collision with mask 3 (=OneWayTerrain)
	if Input.is_action_just_pressed("down"):
		set_collision_mask_value(3, false)
	# Enables collision again
	if Input.is_action_just_released("down"):
		set_collision_mask_value(3, true)
	
	# Get the input direction and handle the movement/deceleration
	# You can find actions under project_settings/input_map
	var direction = Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * speed
		
		# we check if we are going left or we are going right
		if direction > 0:
			sprite.flip_h = false
		if direction < 0:
			sprite.flip_h = true
			
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	
	# our little state machine to see what animation plays under what circumstances
	if not is_on_floor():
		sprite.play("jump")
	elif direction:
		sprite.play("walking")
	else:
		sprite.play("idle")
	
	# move and slide catches all inputs and applies physics
	move_and_slide()

func hurt(damage:int) -> void:
	# this is basically a set_health function
	# the name is more intuitive and we can do some useful stuff, like checking if player is dead now
	current_health -= damage
	update_health_label()
	if current_health <= 0:
		game_over()

func game_over() -> void:
	# we call_deferred because this happens during a physics collision
	# call_deferred waits until the next frame to execute, to make sure nothing breaks
	get_tree().change_scene_to_packed.call_deferred(main_menu)

func update_health_label() -> void:
	pass
	#health_label.text = "HEALTH: " + str(current_health)
