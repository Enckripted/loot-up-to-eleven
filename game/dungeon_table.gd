extends Node

var dungeons: Dictionary[String, Dungeon]

func _ready() -> void:
	dungeons = {
		"test_dungeon": Dungeon.new("Test Dungeon", "flavor text that will go here for all dungeons", 10, EnemyProbTable.new()
			.add_enemy(null, 2)
			.add_enemy(EnemyTable.enemies["rat"], 1)
			.add_enemy(EnemyTable.enemies["bat"], 1)
		, 1, 2).add_table_at_floor(EnemyProbTable.new()
			.add_enemy(null, 2)
			.add_enemy(EnemyTable.enemies["rat"], 2)
			.add_enemy(EnemyTable.enemies["bat"], 2)
			.add_enemy(EnemyTable.enemies["skeleton"], 1)
			.add_enemy(EnemyTable.enemies["zombie"], 1)
		, 2, 1, 3),
	}
