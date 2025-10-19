extends CharacterBody2D


const SPEED = 800.0
const VELOCITY = Vector2.ZERO


func _enter_tree() -> void:

	print(get_viewport_rect().size.x)
	var halfX = get_viewport_rect().size.x / 2
	var y = get_viewport_rect().size.y / 1.3
	
	position = Vector2(halfX, y)
	
	# Todo: random angle on begin
	velocity = Vector2(0, 1).normalized() * SPEED

func _physics_process(delta: float) -> void:
	move_and_slide()
	handleCollisions()
	handleOutOfBounds()

func handleCollisions():
	var collisionCount = get_slide_collision_count()
	if collisionCount > 0:
		print("collisions: ", collisionCount)
		var collision: KinematicCollision2D  = get_slide_collision(0)
		print(collision.get_angle())
		velocity.y = -1 * SPEED
		
func handleOutOfBounds():
	var viewport = get_viewport_rect()
	print(position.y, "viewport:" , viewport.position.y)
	if(position.y < viewport.position.y):
		print("OUT")
		velocity.y = 1 * SPEED
	
