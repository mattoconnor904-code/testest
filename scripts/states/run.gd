extends "res://assets/scripts/states/state.gd"
class_name run

func enter():
	print("run")
	player.animated_sprite.play("run")

func physics_update(delta):
	player.apply_gravity(delta)
	var input = Input.get_axis("MoveLeft_1", "MoveRight_1")

	player.move()#input)

	if Input.is_action_just_pressed("Jump_1") and (player.is_on_floor() or player.coyote_timer > 0):
		player.change_state(player.jump_state)
	elif not player.is_on_floor():
		player.change_state(player.fall_state)
	elif input == 0:
		player.change_state(player.idle_state)
		
	elif Input.is_action_pressed("Special_1") and player.is_on_floor():
		player.change_state(player.special_state)
	elif Input.is_action_pressed("Taunt_1") and player.is_on_floor():
		player.change_state(player.taunt_state)
#func _update():
#		player.animated_sprite.play("run")
