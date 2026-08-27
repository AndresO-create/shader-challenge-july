@abstract
class_name HUD 
extends Control
##handles user input
##abstract class containing variables for buttons, a label, and the main scene
##contains abstract functions to handle button inputs

@export var increase : Button
@export var decrease : Button
@export var label: Label
@export var main : Main

func _ready() -> void:
	#connect signals
	increase.connect("pressed", _on_increase_pressed)
	decrease.connect("pressed", _on_decrease_pressed)
	
@abstract
func _on_increase_pressed() -> void

@abstract
func _on_decrease_pressed() -> void
