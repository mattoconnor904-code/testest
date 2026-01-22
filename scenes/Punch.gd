extends State

@onready var player: Player1 = get_parent().get_parent()

func physics_update(_delta:float) -> void:
	if player.direction == 0:#Vector2.ZERO:
		state_machine.change_state("Idle")
		
	if player.input.is_action_pressed("Kick_2"):
		player.input.start_joy_vibration(-1, 1, 1, 1)
		player.input.vibrate_handheld(500, 0.5)
