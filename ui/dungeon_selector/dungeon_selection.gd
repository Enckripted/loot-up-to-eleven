class_name DungeonSelection
extends PanelContainer

@export var dungeon_selection_menu_path: String

@onready var title_label = $VBoxContainer/Title as Label
@onready var flavor_label = $VBoxContainer/Flavor as RichTextLabel
@onready var reward_label = $VBoxContainer/Reward as Label
@onready var play_button = $VBoxContainer/CenterContainer/Play as Button

var dungeon: Dungeon
var game_scene: PackedScene

func _on_pressed():
	var scene = game_scene.instantiate() as GameScene
	scene.setup(dungeon, dungeon_selection_menu_path)
	get_tree().change_scene_to_node(scene)

func setup(_dungeon: Dungeon, _game_scene: PackedScene):
	dungeon = _dungeon
	game_scene = _game_scene

func _ready() -> void:
	title_label.text = dungeon.name
	flavor_label.text = "[color=black][i]\"%s\"[/i][/color]" % dungeon.flavor
	reward_label.text = "Reward: %d gold" % [dungeon.gold_reward]
	play_button.pressed.connect(_on_pressed)
