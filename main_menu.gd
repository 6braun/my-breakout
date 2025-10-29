extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalSignals.game_start.connect(handleStart)
	GlobalSignals.game_over.connect(handleGameover)

func handleStart():
	self.visible=false
	
func handleGameover():
	self.visible = true
	print("Game Over")


func _on_lvl_1_pressed() -> void:
	GlobalSignals.lvl1_started.emit()
	handleStart()


func _on_lvl_2_pressed() -> void:
	GlobalSignals.lvl2_started.emit()
	handleStart()



func _on_lvl_3_pressed() -> void:
	GlobalSignals.lvl3_started.emit()
	handleStart()
