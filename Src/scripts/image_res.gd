class_name ImageRes extends Resource
@export var texture : CompressedTexture2D
@export var name : String
@export var scale : float = 1.0
@export_enum("LINEAR", "NEAREST") var filter = 0
 
func _init(texture_ : CompressedTexture2D = null, name_ : String = "", scale_ : float = 1.0, filter_ : int = 0) -> void:
	texture = texture_
	name = name_
	scale = scale_
	filter = filter_
