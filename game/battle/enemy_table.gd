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
			.set_damage_range(1, 2),
		"bite": Attack.new("Bite", 1.5)
			.set_damage_range(1, 2)
	}

	enemies = {
		"test_enemy": Enemy.new("Test Enemy", 20)
			.add_attack(enemy_attacks["slash"], 1)
			.add_item_drop(ItemTable.get_item_with_id("ingot_bronze"), 1),

		"rat": Enemy.new("Rat", 15)
			.set_texture("res://images/vermin.png", Vector2(4, 0))
			.set_sprite_scale(Vector2(1.5, 1.5))
			.add_attack(enemy_attacks["bite"], 1)
			.set_no_item_weight(3)
			.add_item_drop(ItemTable.get_item_with_id("helmet_bronze"), 1),
	}
