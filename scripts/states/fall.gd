extends "res://assets/scripts/states/state.gd"
class_name fall

func enter():
	print("fall")
	player.animated_sprite.play("fall")

func physics_update(delta):
	player.apply_gravity(delta)
	player.move()#Input.get_axis("ui_left", "ui_right"))

	if player.is_on_floor():
		player.change_state(player.idle_state)
	elif Input.is_action_pressed("Special_1"):
		player.change_state(player.special_state)
