extends Node2D

@export var character: AnimatedSprite2D
@export var text_label: Label
@export var name_label: Label
@export var next_button: Button
@export var Background: TextureRect
@export var click: AudioStreamPlayer
@export var typing: AudioStreamPlayer

signal dialog_end
signal no_cut

const FIL_PATH = "res://dialogs.json"

var day: int = 0
var dialog_data: Array = []
var current_line_index: int = 0
var is_good: int = 0
var dialog_tween: Tween

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	typing.stream = load("res://sound/typing.mp3")
	if load_dialog():
		show_current_line()


func _process(delta: float) -> void:
	if dialog_tween and dialog_tween.is_running():
		if not typing.playing:
			typing.play()
	else:
		if typing.playing:
			typing.stop()
		
		
func load_dialog() -> bool:
	if not FileAccess.file_exists(FIL_PATH):
		print("Error: no dialog bruh")
		return false
	
	var file = FileAccess.open(FIL_PATH, FileAccess.READ)
	var json_string = file.get_as_text()
	file.close()
	
	var json = JSON.new()
	var error = json.parse(json_string)
	
	if error == OK:
		if json.data.size() > day:
			print(day)
			dialog_data = (json.data)[day][is_good]
		else:
			print("Day does not exist")
			no_cut.emit()
			return false
	else: 
		print("Json parse error")
		return false
	return true
		
func show_current_line() -> void:
	if current_line_index < dialog_data.size():
		var current_data = dialog_data[current_line_index]
		
		var character_name = current_data["character"]
		var line = current_data["line"]
		var back = current_data["back"]
		var anim = current_data["anim"]
		
		name_label.text = character_name
		text_label.text = line
		text_label.visible_characters = 0
		
		var text_length = len(line)
		var printing_speed = 0.06
		var duration = printing_speed * float(text_length)
		
		dialog_tween = create_tween()
		dialog_tween.tween_property(text_label, 'visible_characters', text_length, duration)
		
		if character.sprite_frames.has_animation(anim):
			character.play(anim)
		else:
			character.play("default")
			
		Background.texture = load(back)
	else:
		dialog_end.emit()
		

func advance_dialog() -> void:
	if dialog_tween and dialog_tween.is_running():
		text_label.visible_characters = -1
		dialog_tween.kill()
	else:
		if current_line_index < dialog_data.size():
			current_line_index += 1
			show_current_line()
		else:
			dialog_end.emit()
	

func _on_next_button_pressed() -> void:
	click.play()
	advance_dialog()
