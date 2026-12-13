class_name MenuSelector
extends Control

@export var menu_tab_scene: PackedScene
@export var menu_names: Array[String]
@export var menu_scenes: Array[PackedScene]

@onready var menu_container = $MarginContainer/VBoxContainer
@onready var menu_tabs_container = $MarginContainer/VBoxContainer/MenuTabs as HBoxContainer

var menu_nodes: Array[Control] = []
var shown_menu_index := 0

func _hide_menu(index: int):
	menu_nodes[index].visible = false

func show_menu(index: int):
	_hide_menu(shown_menu_index)
	menu_nodes[index].visible = true
	shown_menu_index = index

func intialize(_game_scene: GameScene) -> void:
	assert(len(menu_names) == len(menu_scenes), "Each menu scene should have a corresponding name")

	for i in range(len(menu_names)):
		var scene := menu_scenes[i].instantiate() as Menu
		scene.initialize(_game_scene)
		scene.visible = false
		scene.size_flags_vertical = 2
		menu_nodes.append(scene)
		menu_container.add_child(scene)

		var menu_name := menu_names[i]
		var ntab := menu_tab_scene.instantiate() as MenuTab
		ntab.setup(menu_name, show_menu.bind(i))
		menu_tabs_container.add_child(ntab)

	show_menu(0)
