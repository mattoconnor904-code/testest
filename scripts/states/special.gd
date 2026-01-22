extends "res://assets/scripts/states/state.gd"
class_name special


func enter():
	print("special")
	player.animated_sprite.play("special")

func physics_update(delta):
	player.apply_gravity(delta)
	var input = Input.get_axis("MoveLeft_1", "MoveRight_1")
	var sp_check = Input.get_axis("Special_1", "Null") 
	player.move()#input)
#	if sp_check == 0:
#		player.change_state(player.idle_state) 
	if Input.is_action_just_pressed("Jump_1") and (player.is_on_floor() or player.coyote_timer > 0):
		player.change_state(player.jump_state)
	elif not player.is_on_floor():
		player.change_state(player.fall_state)
	elif input and sp_check == 0:
		player.change_state(player.idle_state)
