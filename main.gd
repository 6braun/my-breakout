extends Node
const LEVEL_1 = preload("uid://bdlwn4biw2cdv")
@onready var main_menu: Control = $MainMenu
@onready var levelroot: Node = $Levelroot

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalSignals.lvl1_started.connect(startLevelOne)
	GlobalSignals.game_over.connect(handleGameover)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func startLevelOne():
	levelroot.add_child(LEVEL_1.instantiate())
	
func handleGameover():
	levelroot.get_child(0).queue_free()
