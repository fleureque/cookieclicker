extends CharacterBody2D


var speed = 300.0
const JUMP_VELOCITY = -400.0
var motion = "left"
var direction: int = -1
var vert_motion = "up"
var vert_direction: int = -1

func _physics_process(delta: float) -> void:
	var world_pos: Vector2 = global_position
	if motion == "left":
		if world_pos[0] < 2:
			motion = "right"
			direction = 1
	elif motion == "right":
		if world_pos[0] > 550:
			motion = "left"
			direction = -1
	if vert_motion == "up":
		if self.global_position.y < 50:
			vert_motion = "down"
			vert_direction = 1
	elif vert_motion == "down":
		if self.global_position.y > 200:
			vert_motion = "up"
			vert_direction = -1
	#%CookieAdd.text = str(self.global_position.y)
	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	if direction:
		velocity.x = direction * speed
		velocity.y = vert_direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	move_and_slide()
