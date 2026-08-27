extends HUD
##controls the current palette of the scene 
##holds an array containing the names of each palette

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

func _on_increase_pressed() -> void:
	main.palette_index += 1

func _on_decrease_pressed() -> void:
	main.palette_index -= 1
