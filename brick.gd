extends StaticBody2D

class_name Brick

@onready var health_sprite: AnimatedSprite2D = $Health
@onready var collision_shape_2d: CollisionShape2D = $StaticBody2D/CollisionShape2D
@export var health = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func hit():
	health -= 1
	if(health == 0):
		queue_free()
	health_sprite.play(str(health))
