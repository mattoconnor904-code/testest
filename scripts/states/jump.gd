extends "res://assets/scripts/states/state.gd"
class_name jump

func enter():
	print("jump")
	player.velocity.y = -player.jump_force
	player.animated_sprite.play("jump")
	player.coyote_timer = 0  # Reset coyote time explicitly

func physics_update(delta):
	player.apply_gravity(delta)
	player.move()#Input.get_axis("ui_left", "ui_right"))

	if player.velocity.y > 0:
		player.change_state(player.fall_state)
