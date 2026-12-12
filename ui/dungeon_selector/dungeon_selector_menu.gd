extends CanvasLayer

@export var dungeon_selection_scene: PackedScene
@export var game_scene: PackedScene

@onready var dungeon_container = $VBoxContainer as VBoxContainer

var dungeons: Array[Dungeon] = [
	Dungeon.new("Test Dungeon", "flavor text that will go here for all dungeons", 10, EnemyProbTable.new()
		.add_enemy(null, 2)
		.add_enemy(EnemyTable.enemies["rat"], 1)
		.add_enemy(EnemyTable.enemies["bat"], 1)
	, 1, 2).add_table_at_floor(EnemyProbTable.new()
		.add_enemy(null, 2)
		.add_enemy(EnemyTable.enemies["rat"], 2)
		.add_enemy(EnemyTable.enemies["bat"], 2)
		.add_enemy(EnemyTable.enemies["skeleton"], 1)
		.add_enemy(EnemyTable.enemies["zombie"], 1)
	, 2, 1, 5),
]

func _ready() -> void:
	for dungeon in dungeons:
		var nscene = dungeon_selection_scene.instantiate() as DungeonSelection
		nscene.setup(dungeon, game_scene)
		dungeon_container.add_child(nscene)
