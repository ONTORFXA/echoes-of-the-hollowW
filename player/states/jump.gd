class_name PlayerStateJump extends PlayerState


@export var jump_velocity : float = 450.0



func init() -> void:
	pass



func enter() -> void:
	player.animation_player.play( "jump" )
	player.velocity.y = -jump_velocity
	pass



func exit() -> void:
	pass



func handle_input( _event : InputEvent ) -> PlayerState:
	#handle input
	if _event .is_action_released( "jump" ):
		player.velocity.y *= 0.5
		return fall 
	return next_state


func process( _delta : float ) -> PlayerState:
	
	return next_state


func physics_process( _delta : float ) -> PlayerState:
	if  player.is_on_floor():
		return idle
	if player.velocity.y >= 0:
		return fall
	player.velocity.x = player.direction.x * player.move_speed
	return next_state
