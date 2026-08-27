extends HUD
##controls current image being displayed
##contains array of image names which are used to load current res.

##names of all image resources
var image_names : Array[String] = [
								"logo_crt",
								"logo_nu",
								"streetcar",
								"zelda",
								"lighthouse",
								"batman",
								"daredevil",
								"icon",
								]


func _on_increase_pressed() -> void:
	main.image_index += 1

func _on_decrease_pressed() -> void:
	main.image_index -= 1
