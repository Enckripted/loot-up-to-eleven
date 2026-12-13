class_name MenuTab
extends Control

@onready var button := $Button as Button

var menu_name: String
var bind: Callable

func setup(_menu_name: String, _bind: Callable):
	menu_name = _menu_name
	bind = _bind

func _ready() -> void:
	button.text = menu_name
	button.pressed.connect(bind)
	
