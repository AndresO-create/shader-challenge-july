extends Node2D
@export var increase : Button
@export var decrease : Button
@export var current_palette: Label
@export var image : Sprite2D

@export var image_res : ImageRes

##current index of palette
var palette_index : int = 0:
	set(index):
		if index >= 0 and index < 12:
			palette_index = index
		elif index < 0:
			palette_index = palette_names.size() - 1
		else:
			palette_index = 0
		image.material.set_shader_parameter("selected_palette", palette_index)

	get():
		current_palette.text = str("Current Palette: %s" % palette_names[palette_index].to_pascal_case())
		return palette_index
	
##name of current palette
var palette_names : Array[String] = [
	"Black & White",
	"green",
	"purple haze",
	"purple pride",
	"marvelous pink",
	"silly putty",
	"real rasberry",
	"dizzy days",
	"troll slayer orange",
	"goldfinch yellow",
	"lepton gold",
	"slick mud",
]

func _ready() -> void:
	#set image name and texture
	image.texture = image_res.texture
	
	#connect signals
	increase.connect("pressed", _on_increase_pressed)
	decrease.connect("pressed", _on_decrease_pressed)

func _on_increase_pressed() -> void:
	palette_index += 1


func _on_decrease_pressed() -> void:
	palette_index -= 1
