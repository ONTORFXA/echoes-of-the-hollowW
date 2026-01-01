class_name PlayerStateFall extends PlayerState

@export var fall_gravity_multiplier : float = 1.165
@export var cyote_time : float = 0.125
@export var jump_buffer_time : float = 0.2
var cyote_timer : float = 0
var buffer_timer : float = 0


func init() -> void:
	pass



func enter() -> void:
	#play animation
	player.gravity_multiplier = fall_gravity_multiplier
	if player.previous_state == jump:
		cyote_timer = 0
	else:
		cyote_timer = cyote_time
	pass



func exit() -> void:
	player.gravity_multiplier = 1.0
	pass



func handle_input( _event : InputEvent ) -> PlayerState:
	#handle input
	if _event.is_action_pressed( "jump" ):
		if cyote_timer > 0:
			return jump
		else:
			buffer_timer = jump_buffer_time
	return next_state


func process( _delta : float ) -> PlayerState:
	cyote_timer -= _delta
	buffer_timer -= _delta
	return next_state


func physics_process( _delta : float ) -> PlayerState:
	if player.is_on_floor():
		if buffer_timer > 0:
			return jump
		return idle
	player.velocity.x = player.direction.x * player.move_speed
	return next_state
