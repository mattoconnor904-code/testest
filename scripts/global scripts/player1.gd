extends CharacterBody2D
class_name player

@export var idle_TF = false
# Movement settings
@export var gravity: float = 400
@export var jump_force: float = 150
@export var speed: float = 125

# Dash settings
@export var dash_speed: float = 400
@export var dash_duration: float = 0.15
@export var dash_cooldown: float = 0.5

# Ghost trail settings
@export var ghost_scene: PackedScene
@export var ghost_spawn_interval: float = 0.05
@export var ghost_vertical_offset: float = -8.0
@export var ghost_horizontal_offset: float = 0.0

# Coyote time (grace period for jumping after leaving ground)
@export var coyote_time: float = 0.1
var coyote_timer: float = 0.0

# Node references
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# FSM setup
@export var current_state = null
var taunt_state
var idle_state
var run_state
var jump_state
var fall_state
var dash_state
var special_state
var kick_state

# Dash cooldown timer
var dash_cooldown_timer: float = 0.0

func _ready():
	taunt_state = preload("res://assets/scripts/states/taunt.gd").new()
	idle_state = preload("res://assets/scripts/states/idle.gd").new()
	run_state = preload("res://assets/scripts/states/run.gd").new()
	jump_state = preload("res://assets/scripts/states/jump.gd").new()
	fall_state = preload("res://assets/scripts/states/fall.gd").new()
	special_state = preload("res://assets/scripts/states/special.gd").new()
#	sp_fall_state = preload("res://assets/scripts/states/sp_fall.gd").new()
	kick_state = preload("res://assets/scripts/states/kick.gd").new()
#	punch_state
#	sp_p_state
#	sp_k_state
	
	for state in [idle_state, run_state, jump_state, fall_state, special_state, taunt_state, kick_state]:
		state.player = self

	change_state(idle_state)

func _physics_process(delta):
	if dash_cooldown_timer > 0:
		dash_cooldown_timer -= delta

	if is_on_floor():
		coyote_timer = coyote_time
	else:
		coyote_timer -= delta

	if current_state:
		current_state.physics_update(delta)

	move_and_slide()

func move():
	if Input.is_action_just_pressed("Jump_1") and is_on_floor():
		velocity.y = jump_force

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("MoveLeft_1", "MoveRight_1")
	if direction:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)
	animated_sprite.scale.x = sign(-velocity.x)


func change_state(new_state):
	if current_state:
		current_state.exit()
	current_state = new_state
	current_state.enter()

func apply_gravity(delta):
	if not is_on_floor():
		velocity.y += gravity * delta
		velocity.y = min(velocity.y, 500)


#func _process(delta: float) -> void:
#	animated_sprite.play(current_state)
