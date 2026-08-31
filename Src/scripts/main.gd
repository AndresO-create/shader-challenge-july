class_name Main 
extends Node2D
##main scene of project. 
##
##Sets and gets current palette and image of demo.

#hud variables
@export var image_hud : HUD
@export var palette_hud : HUD
@export var dither_hud : HUD

#image varaibles
@export var image : Sprite2D

@export var image_res : ImageRes

##current index of palette
var palette_index : int = 0:
	set(index):
		if index >= 0 and index < 12:
			palette_index = index
		elif index < 0:
			palette_index = palette_hud.palette_names.size() - 1
		else:
			palette_index = 0
		image.material.set_shader_parameter("selected_palette", palette_index)

	get():
		palette_hud.label.text = str("Current Palette: %s" % palette_hud.palette_names[palette_index].to_pascal_case())
		return palette_index
	
##current index of images
var image_index : int = 0:
	set(index):
		if index >= 0 and index < image_hud.image_names.size():
			image_index = index
		elif index < 0:
			image_index = image_hud.image_names.size() - 1
		else:
			image_index = 0
		
		#load resource
		image_res = load("res://Src/resources/%s.tres" % image_hud.image_names[image_index])
		
		#set image using res
		set_image(image_res)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("HIDE"): hide_ui()

func _ready() -> void:
	#initialize image
	image.texture = image_res.texture
	image.scale = Vector2(image_res.scale, image_res.scale)
	
	#set Main variable for huds
	image_hud.main = self
	palette_hud.main = self


##sets image texture, scale, name, and filter type
func set_image(res : ImageRes) -> void:
	image.texture = res.texture
	image.scale = Vector2(res.scale, res.scale)
	image_hud.label.text = str("Current Image: %s" % image_hud.image_names[image_index].to_pascal_case())

	#set filter type
	match res.filter:
		0:
			image.texture_filter = image.TextureFilter.TEXTURE_FILTER_LINEAR
		1:
			image.texture_filter = image.TextureFilter.TEXTURE_FILTER_NEAREST

#hide or unhide ui depending on current state
func hide_ui() -> void:
	$HUD.visible = abs(int($HUD.visible) - 1)
