extends Node2D
const BrickScene = preload("uid://dfb33n1syxw3m")
var SCALE = 1.5

@onready var bricks_root: Node2D = $Bricks
@export var origin: Vector2 = Vector2(200 * SCALE, 100)  # top-left where first brick goes
@export var layout: Array[String] = [
	"11111111111111111111",
	"11111111111111111111",
	"11111111111111111111",
]

func _ready() -> void:
	build_level()

func build_level() -> void:
	# clear old bricks if rebuilding
	for c in bricks_root.get_children():
		c.queue_free()
	await get_tree().process_frame

	var temp_brick := BrickScene.instantiate()
	var shape := temp_brick.get_node("CollisionShape2D") # Its a RectangleShape
	var brick_size = shape.shape.extents * 2 * SCALE # extents are half-size
	temp_brick.queue_free()
	
	for y in layout.size():
		var row := layout[y]
		for x in row.length():
			var ch := row[x]
			if ch == ".":
				continue
			var b := BrickScene.instantiate()
			b.position = origin + Vector2(x * brick_size.x, y * brick_size.y)
			print(b.scale)
			scaleBricks(b)
			print(b.scale)
			bricks_root.add_child(b)

func scaleBricks(brick: Brick):
	brick.scale = Vector2(SCALE, SCALE)
