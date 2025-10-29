extends CharacterBody2D

var SPEED = 1000;

func _enter_tree() -> void:

	print(get_viewport_rect().size.x)
	var halfX = get_viewport_rect().size.x / 2
	var y = get_viewport_rect().size.y / 1.1
	
	position = Vector2(halfX, y)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	var direction = Vector2.ZERO
	if Input.is_action_pressed("right") && position.x < get_viewport_rect().size.x:
		direction.x += 1
	elif Input.is_action_pressed("left") && position.x  > 0:
		direction.x -= 1
	
	velocity = direction * SPEED
	move_and_slide()
