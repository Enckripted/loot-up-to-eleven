extends Node

#this could be moved to its own script later
var enemy_attacks: Dictionary[String, Attack]

var enemies: Dictionary[String, Enemy] 

func get_enemy_with_id(id: String) -> Enemy:
	assert(id in enemies)
	return enemies[id]

func _ready() -> void:
	enemy_attacks = {
		"slash": Attack.new("Slash", 1.2)
			.set_damage_range(1, 2)
	}
	
	var enemy := Enemy.new("Test Enemy", 20)
	print(enemy.add_attack(enemy_attacks["slash"], 1))
	#print(Enemy.new("Test Enemy", 20).add_attack(enemy_attacks["slash"], 1))
	enemies = {
		"test_enemy": Enemy.new("Test Enemy", 20).fuck()
			.add_attack(enemy_attacks["slash"], 1)
			.add_item_drop(ItemTable.items[0], 1)
	}