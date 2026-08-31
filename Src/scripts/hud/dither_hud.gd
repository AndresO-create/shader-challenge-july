extends HUD
@export var slider : Slider
#controls strength of dither effect for shader
func _ready() -> void:
	slider.connect("value_changed", _on_slider_value_changed)


func _on_slider_value_changed(value : float) -> void:
	main.image.material.set_shader_parameter("dither_strength", value)
	
func _on_increase_pressed() -> void: pass

func _on_decrease_pressed() -> void: pass
