extends CharacterBody2D

const SPEED = 800.0

func _enter_tree() -> void:
	
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	
	var halfX = get_viewport_rect().size.x / 2
	var y = get_viewport_rect().size.y / 1.5
	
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
		var n := collision.get_normal()
		velocity = velocity.bounce(n).normalized() * SPEED
		move_and_slide()
		var hit := collision.get_collider()
		
		if hit.has_method("hit"):
			hit.hit()
	
		
func handleOutOfBounds():
	handleX()
	handleY()
	
func handleX():
	var viewport = get_viewport_rect()
	if(position.x < 0):
		velocity.x = 1 * SPEED
	if(position.x > viewport.size.x):
		velocity.x = -1 * SPEED
	
func handleY():
	var viewport = get_viewport_rect()
	if(position.y < 0):
		velocity.y = -velocity.y
		
	if(position.y > viewport.size.y):
		GlobalSignals.game_over.emit()
