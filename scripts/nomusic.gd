extends Node2D

@export var nobutton: Button
var state: bool = false
var master_bus = AudioServer.get_bus_index("Master")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nobutton.icon = load("res://assets/sound.png")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_button_pressed() -> void:
	print("Button")
	state = not state
	AudioServer.set_bus_mute(master_bus, state)
	if state:
		nobutton.icon = load("res://assets/nosound.png")
	else:
		nobutton.icon = load("res://assets/sound.png")
