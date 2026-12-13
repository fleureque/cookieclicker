extends CharacterBody2D


const SPEED = 500.0
const JUMP_VELOCITY = -400.0
var motion = "left"
var direction = -1

func _physics_process(delta: float) -> void:
	var world_pos: Vector2 = global_position
	
	if motion == "left":
		if world_pos[0] < 2:
			motion = "right"
			direction = 1
	elif motion == "right":
		if world_pos[0] > 1000:
			motion = "left"
			direction = -1
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
