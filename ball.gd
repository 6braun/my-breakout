extends CharacterBody2D


const SPEED = 800.0
const VELOCITY = Vector2.ZERO


func _enter_tree() -> void:

	print(get_viewport_rect().size.x)
	var halfX = get_viewport_rect().size.x / 2
	var y = get_viewport_rect().size.y / 1.3
	
	position = Vector2(halfX, y)
	
	# Todo: random angle on begin
	velocity = Vector2(1, 1).normalized() * SPEED

func _physics_process(delta: float) -> void:
	move_and_slide()
	handleCollisions()
	handleOutOfBounds()

func handleCollisions():
	var collisionCount = get_slide_collision_count()
	if collisionCount > 0:
		var collision: KinematicCollision2D  = get_slide_collision(0)
		print(collision.get_angle())
		velocity.y = -1 * SPEED
		
func handleOutOfBounds():
	var viewport = get_viewport_rect()
	if(position.y < 0):
		velocity.y = 1 * SPEED
	if(position.y > viewport.size.y):
		velocity.y = -1 * SPEED
	if(position.x < 0):
		velocity.x = 1 * SPEED
	if(position.x > viewport.size.x):
		velocity.x = -1 * SPEED
	
