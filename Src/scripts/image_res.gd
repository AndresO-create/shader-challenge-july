class_name ImageRes extends Resource
@export var texture : CompressedTexture2D
@export var name : String

func _init(texture_ : CompressedTexture2D = null, name_ : String = "") -> void:
	texture = texture_
	name = name_
