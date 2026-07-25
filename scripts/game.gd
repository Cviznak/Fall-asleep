extends Node2D

@export var musicPlayer: AudioStreamPlayer
@export var winImage: TextureRect

const DIALOG_SCENE = preload("res://scenes/dialog.tscn")
const STATUS_SCENE = preload("res://scenes/status.tscn")
const SHEEP_SCENE = preload("res://scenes/sheep.tscn")

var day: int = 0
var days_amount: int = 6

var dialog_child: Node = null
var dialog_status = true
var is_good: int = 0

var status_child: Node = null
var is_sheep_enough: String = "no"
var sheeped_sheep: int = 0
var sheeped_not_sheep: int = 0
var not_sheeped_sheep: int = 0

var sheep_child: Node = null

func _ready() -> void:
	winImage.hide()
	start_dialog()

func _on_dialog_dialog_end() -> void:
	print("got signal")
	if is_instance_valid(dialog_child):
		dialog_child.queue_free()
		dialog_child = null
	
	if day < days_amount-1:
		start_sheep()
	else:
		game_end()

func _on_dialog_no_cut() -> void:
	print("Dialog Done")
	dialog_status = false
	_on_dialog_dialog_end()

func _on_status_continue() -> void:
	print("Status Done")
	
	if is_instance_valid(status_child):
		status_child.queue_free()
		status_child = null
		
		if dialog_status:
			start_dialog()

func _on_sheep_end_sheep(the_sheeped_sheep: int, the_sheeped_not_sheep: int, the_not_sheeped_sheep: int):
	print("End Sheep")
	print(the_sheeped_sheep)
	if the_sheeped_sheep >= ((day+1) * 4):
		print("Is good")
		is_sheep_enough = "yes"
		is_good = 0
		day += 1
	else:
		print("Is bad")
		is_sheep_enough = "no"
		is_good = 1
	
	if is_instance_valid(sheep_child):
		sheep_child.queue_free()
		sheep_child = null
		
	sheeped_sheep = the_sheeped_sheep
	sheeped_not_sheep = the_sheeped_not_sheep
	not_sheeped_sheep = the_not_sheeped_sheep
	
	show_status()

func start_dialog() -> void:
	musicPlayer.stream = load("res://sound/countdown.mp3")
	musicPlayer.play()
	
	dialog_child = DIALOG_SCENE.instantiate()
	dialog_child.dialog_end.connect(_on_dialog_dialog_end)
	dialog_child.no_cut.connect(_on_dialog_no_cut)
	dialog_child.is_good = is_good
	dialog_child.day = day
	add_child(dialog_child)

func show_status() -> void:
	musicPlayer.stream = load("res://sound/countdown.mp3")
	musicPlayer.play()
	
	status_child = STATUS_SCENE.instantiate()
	status_child.continue_signal.connect(_on_status_continue)
	status_child.is_enough_sheep = is_sheep_enough
	status_child.sheeped_sheep = sheeped_sheep
	status_child.sheeped_not_sheep = sheeped_not_sheep
	status_child.not_sheeped_sheep = not_sheeped_sheep
	add_child(status_child)
	
func start_sheep() -> void:
	musicPlayer.stream = load("res://sound/countdownv2.mp3")
	musicPlayer.play()
	
	sheep_child = SHEEP_SCENE.instantiate()
	sheep_child.end_sheep.connect(_on_sheep_end_sheep)
	sheep_child.sec_to_countdown = 120 / (day+1)
	sheep_child.sheep_to_sheep = (day+1) * 4
	sheep_child.nightLabel.text = "Night %s" % (day+1)
	add_child(sheep_child)
	
func game_end() -> void:
	musicPlayer.stream = load("res://sound/countdownv2.mp3")
	musicPlayer.play()
	winImage.show()
	print("Win. Cool picture with Sheep will be here")
