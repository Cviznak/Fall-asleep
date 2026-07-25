extends Node2D

signal continue_signal

@export var enoughSheep: Label
@export var sheepedSheep: Label
@export var sheepedNotSheep: Label
@export var notSheepedSheep: Label
@export var click: AudioStreamPlayer

var is_enough_sheep: String = "no"
var sheeped_sheep: int = 0
var sheeped_not_sheep: int = 0
var not_sheeped_sheep: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enoughSheep.text = "ENOUGH SHEEP: %s" % is_enough_sheep
	sheepedSheep.text = "SHEEPED SHEEP: %s" % sheeped_sheep
	sheepedNotSheep.text = "SHEEPED NOT SHEEP: %s" % sheeped_not_sheep
	notSheepedSheep.text = "NOT SHEEPED SHEEP: %s" % not_sheeped_sheep


func _on_continue_button_pressed() -> void:
	click.play()
	continue_signal.emit()
