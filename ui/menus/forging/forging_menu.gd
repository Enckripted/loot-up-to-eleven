extends Menu

@export var melter_scene: PackedScene
@export var anvil_scene: PackedScene

@onready var machine_container := $VBoxContainer as VBoxContainer

var game_scene: GameScene

func initialize(_game_scene: GameScene):
	game_scene = _game_scene

func _ready() -> void:
	for melter in game_scene.melters:
		var nscene = melter_scene.instantiate() as MelterMachineUi
		nscene.setup(melter)
		machine_container.add_child(nscene)
	for anvil in game_scene.anvils:
		var nscene = anvil_scene.instantiate() as AnvilMachineUi
		nscene.setup(anvil)
		machine_container.add_child(nscene)
