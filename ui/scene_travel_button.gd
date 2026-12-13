class_name SceneTravelButton
extends Button

@export var scene_path: String

func _on_pressed():
	get_tree().change_scene_to_file(scene_path)
    
func _ready() -> void:
	pressed.connect(_on_pressed)