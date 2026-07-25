extends AnimatedSprite2D

var sheep_type = "Sheep"
var all_sheep: Array = ["alpaca_sheep", "bat_sheep", "black_sheep", "cup_sheep", "dog_sheep", "fancy_sheep",
						"goated_sheep", "gray_sheep", "pig_sheep", "prince_sheep", "sheep", "sheep_little",
						"sheep_rocker", "super_sheep", "uni_sheep", "wolf_sheep"]
var sheep_sheep: Array = ["bat_sheep", "black_sheep", "fancy_sheep", "gray_sheep", "prince_sheep", "sheep", "sheep_little", "sheep_rocker", "super_sheep", "uni_sheep"]
var sheep_not_sheep: Array = ["alpaca_sheep", "cup_sheep", "dog_sheep", "goated_sheep", "pig_sheep", "wolf_sheep"]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func next_sheep() -> void:
	print("Next Sheep")
	
	randomize()
	var sheep_pick = (all_sheep).pick_random()
	
	if sheep_pick in sheep_sheep:
		sheep_type = "Sheep"
	else:
		sheep_type = "Not Sheep"
	print(sheep_type)
	print(sheep_pick)
	play(sheep_pick)
