extends CharacterBody2D

# Player Stats
@onready var health: int = 100
@onready var core_memories: int
@onready var coins: int = 0

# Player Signals
signal player_health_changed(health: int)
signal coin_collected(amount: int)
signal core_memories_dumped

# Player Movement Stats
const SPEED = 500.0
const JUMP_VELOCITY = -500.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_backward", "move_forward")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	if Input.is_action_just_pressed("hit"):
		health = maxi(health - 5, 0)
		player_health_changed.emit(health)
	
	if Input.is_action_just_pressed("heal"):
		health = mini(health + 2, 100)
		player_health_changed.emit(health)
		
	if Input.is_action_just_pressed("coin_collected"):
		coins += 2
		coin_collected.emit(coins)


func set_player_position(pos: Vector2):
	$".".position = pos
