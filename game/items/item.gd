#TODO: learn how to turn this into a resource
class_name Item

var id: int
var name: String
var sheet_pos: Vector2

func _init(_id, _name, _sheet_pos:Vector2) -> void:
	id = _id
	name = _name
	sheet_pos = _sheet_pos
