extends Node

var dungeons: Dictionary[String, Dungeon]

func _ready() -> void:
	dungeons = {
		"abandoned_catacombs": Dungeon.new("Abandoned Catacombs", 
		"Looking for a patient loot goblin to aid a newcomer in exploring old abandoned tunnels near hometown.", 
		10, 100, Color.from_rgba8(0, 66, 112, 255), EnemyProbTable.new()
			.add_enemy(null, 2)
			.add_enemy(EnemyTable.enemies["rat"], 1)
			.add_enemy(EnemyTable.enemies["bat"], 1), 1, 2)
			.add_table_at_floor(EnemyProbTable.new()
			.add_enemy(null, 2)
			.add_enemy(EnemyTable.enemies["rat"], 2)
			.add_enemy(EnemyTable.enemies["bat"], 2)
			.add_enemy(EnemyTable.enemies["skeleton"], 1)
			.add_enemy(EnemyTable.enemies["zombie"], 1), 2, 1, 3)
			.add_table_at_floor(EnemyProbTable.new()
			.add_enemy(EnemyTable.enemies["ominous_hand"], 1), 1, 0, 10), #boss battle

		"goblin_raider_camp": Dungeon.new("Goblin Raider Camp",
		"Searching for moderately experienced loot goblins to aid in clearing out raider camps near the Beltaford river. Must be able to stomach murder of own species.",
		15, 500, Color.from_rgba8(0, 112, 66, 255), EnemyProbTable.new()
			.add_enemy(null, 2)
			.add_enemy(EnemyTable.enemies["rat"], 1)
			.add_enemy(EnemyTable.enemies["bat"], 1), 1, 2),
	}
