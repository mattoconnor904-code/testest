class_name Player1
extends CharacterBody2D
var Controller_Num = 0

@onready var animations = $AnimatedSprite2D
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
#	if is_on_floor():
#		Input.start_joy_vibration(0,1,0,0.3)		
#		Input.stop_joy_vibration(0)
	# Handle jump.
func _process(_delta):
	if Input.get_axis("MoveLeft_1", "MoveRight_1"):
		animations.scale.x = sign(-velocity.x)
		animations.play("Run")
	else:
		animations.stop()
	
	if Input.is_action_just_pressed("Jump_1") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	var direction := Input.get_axis("MoveLeft_1", "MoveRight_1")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	
	if Input.is_action_just_pressed("Punch_1"):
		animations.scale.x = sign(-velocity.x)
		animations.play("punch")
		Input.start_joy_vibration(0, 1.0, 0.0, 0.2)
	
	if Input.is_action_pressed("Kick_1"):
		animations.scale.x = sign(-velocity.x)
		animations.play("Kick")
		Input.start_joy_vibration((Controller_Num), 0.0, 1.0, 0.2)
		
	

	#print(state_machine.current_state)
	#print(direction)
