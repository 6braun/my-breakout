extends Node2D
const BrickScene = preload("uid://dfb33n1syxw3m")
@onready var bricks_root: Node2D = $Bricks
@export var cell_size: Vector2 = Vector2(64, 24)
@export var origin: Vector2 = Vector2(64, 80)  # top-left where first brick goes
@export var layout: Array[String] = [
	"...",
	"111",
	"..12221"
]

func _ready() -> void:
	build_level()

func build_level() -> void:
	# clear old bricks if rebuilding
	for c in bricks_root.get_children():
		c.queue_free()
	await get_tree().process_frame

	for y in layout.size():
		var row := layout[y]
		for x in row.length():
			var ch := row[x]
			if ch == ".":
				continue
			var b := BrickScene.instantiate()
			b.position = origin + Vector2(x * cell_size.x, y * cell_size.y)
			bricks_root.add_child(b)
