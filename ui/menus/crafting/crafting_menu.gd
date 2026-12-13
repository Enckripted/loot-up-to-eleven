extends Menu

@export var brewer_scene: PackedScene

@onready var machine_container := $VBoxContainer as VBoxContainer

var game_scene: GameScene

func initialize(_game_scene: GameScene):
	game_scene = _game_scene

func _ready() -> void:
	for brewer in game_scene.brewers:
		var nscene = brewer_scene.instantiate() as BrewerMachineUi
		nscene.setup(brewer)
		machine_container.add_child(nscene)
