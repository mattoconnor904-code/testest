class_name Player2
extends CharacterBody2D
var Controller_Num = 1


#@onready var animations = $animations
@onready var state_machine = $StateMachine

#var input_direction := Input.get_axis("MoveLeft_1", "MoveRight_1")
@export var JUMP_VELOCITY = -1200
@export var SPEED = 300
#var double_count:float = 1

#func move(speed: float, acceleration: float, delta: float) -> void:
#	velocity = lerp(velocity, input_direction * speed, acceleration * delta)
	
func _physics_process(delta: float) -> void:
	#input_direction = Input.get_vector("MoveLeft_1","MoveRight_1","Null","Null")#.normalized()
		# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta * 3

	# Handle jump.
	if Input.is_action_just_pressed("Jump_2") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var direction := Input.get_axis("MoveLeft_2", "MoveRight_2")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	#print(state_machine.current_state)
	#print(direction)
