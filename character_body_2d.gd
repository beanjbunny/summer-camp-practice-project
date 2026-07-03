extends CharacterBody2D

@onready var sprite_2d: Sprite2D = $Sprite2D
@export var speed : int = 1000
@export var gravity : int = 4000
@export var jump_speed : int = -1500

func _physics_process(delta : float):
	#Here's the gravity:
	velocity.y += gravity * delta
	#This moves us back and forth
	velocity.x = Input.get_axis("walk_left", "walk_right") * speed
	move_and_slide()
	#jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_speed 
