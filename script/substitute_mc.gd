extends CharacterBody2D

const speed = 250
const acceleration = 1200

# To assign character body to a group

func _ready()-> void:
	add_to_group("player")

# To apply physics, we use physics proccess

func _physics_process(delta: float) -> void:
	
	#handle movement
	var direction = Input.get_vector("move_left", "move_right","move_up","move_down")
	
	if direction:
		velocity = velocity.move_toward(direction * speed, acceleration * delta)
	
	else:
		velocity = velocity.move_toward(Vector2.ZERO, acceleration * delta)
	
	move_and_slide()
