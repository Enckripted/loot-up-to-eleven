extends CanvasLayer

@export var dungeon_selection_scene: PackedScene
@export var game_scene: PackedScene

@onready var dungeon_container = $Panel/MarginContainer/GridContainer as GridContainer

func _ready() -> void:
	for dungeon_id in DungeonTable.dungeons:
		dungeon_id = dungeon_id as String

		var nscene = dungeon_selection_scene.instantiate() as DungeonSelection
		nscene.setup(DungeonTable.dungeons[dungeon_id], game_scene)
		dungeon_container.add_child(nscene)
