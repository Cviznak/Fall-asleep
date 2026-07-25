extends Node2D

signal end_sheep(sheeped_sheep: int, sheeped_not_sheep: int, not_sheeped_sheep: int)

@export var sheepLeft: Label
@export var countdownLabel: Label
@export var nightLabel: Label
@export var Sheep: AnimatedSprite2D
@export var click: AudioStreamPlayer

var sec_to_countdown: int = 120
var sheeped_sheep: int = 0
var sheeped_not_sheep: int = 0
var not_sheeped_sheep: int = 0
var sheep_to_sheep: int = 10

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	sheepLeft.text = str(sheep_to_sheep)
	start_countdown()
	Sheep.next_sheep()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func start_countdown() -> void:
	for i in range(sec_to_countdown, -1, -1):
		var min = int(i / 60)
		var sec = int(i % 60)
		countdownLabel.text = "%s:%s" % [(min if min > 9 else "0%s" % min),(sec if sec > 9 else "0%s" % sec)]
		await get_tree().create_timer(1.0).timeout
	end_sheep.emit(sheeped_sheep, sheeped_not_sheep, not_sheeped_sheep)


func _on_not_sheep_pressed() -> void:
	click.play()
	if Sheep.sheep_type == "Sheep":
		print("Not sheeped sheep")
		not_sheeped_sheep += 1
	
	Sheep.next_sheep()

func _on_sheep_pressed() -> void:
	click.play()
	if Sheep.sheep_type == "Sheep":
		print("Sheeped sheep")
		sheeped_sheep += 1
	else:
		print("Sheeped not sheep")
		sheeped_not_sheep += 1
	Sheep.next_sheep()
	
	var sheep_left = int(sheepLeft.text)
	if sheep_left > 1:
		sheepLeft.text = str(sheep_left - 1)
	else:
		sheepLeft.text = str(sheep_left - 1)
		end_sheep.emit(sheeped_sheep, sheeped_not_sheep, not_sheeped_sheep)
