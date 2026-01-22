extends "res://assets/scripts/states/state.gd"
class_name idle

@onready var animated_sprite: AnimatedSprite2D = $"../AnimatedSprite2D"

func enter():
	print("idle")
	print(Input.get_axis("MoveLeft_1", "MoveRight_1"))
	player.animated_sprite.play("idle")
#	player.animated_sprite.set_frame(1)
	print("thoop")	
	player.velocity.x = 0

func physics_update(delta):
	player.apply_gravity(delta)
	var input = Input.get_axis("MoveLeft_1", "MoveRight_1")

	if Input.is_action_just_pressed("Jump_1") and (player.is_on_floor() or player.coyote_timer > 0):
		player.change_state(player.jump_state)
	elif not player.is_on_floor():
		player.change_state(player.fall_state)
	elif input != 0:
		player.change_state(player.run_state)
	elif Input.is_action_pressed("Special_1") and player.is_on_floor():
		player.change_state(player.special_state)
	elif Input.is_action_pressed("Taunt_1") and player.is_on_floor():
		player.change_state(player.taunt_state)
	elif Input.is_action_just_pressed("Kick_1"):
		player.change_state(player.kick_state)
