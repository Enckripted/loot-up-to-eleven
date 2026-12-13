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

		"gnaw": Attack.new("Gnaw", 1.0)
			.set_damage_range(0, 1)
			.set_sfx(load("res://audio/bite.mp3")),

		"bite": Attack.new("Bite", 1.5)
			.set_damage_range(1, 2)
			.set_sfx(load("res://audio/bite.mp3")),

		"zombie_claw": Attack.new("Claw", 2)
			.set_damage_range(2, 3)
			.set_sfx(load("res://audio/claw.mp3")),

		"skeleton_claw": Attack.new("Claw", 3)
			.set_damage_range(3, 4)
			.set_sfx(load("res://audio/claw.mp3")),

		"hand_psionic_blast": Attack.new("Psionic Blast", 6)
			.set_damage_range(20, 20),
		"hand_shove": Attack.new("Quick Shove", 0.45)
			.set_damage_range(1, 2),
	}

	enemies = {
		"bat": Enemy.new("Bat", 10)
			.set_texture("res://images/vermin.png", Vector2(1, 0))
			.set_sprite_scale(Vector2(1.5, 1.5))
			.set_death_sfx(load("res://audio/bat_die.mp3"))
			.add_attack(enemy_attacks["gnaw"], 1)
			.set_no_item_weight(3)
			.add_item_drop(ItemTable.get_item_with_id("bat_wing"), 1)
			.set_item_rolls(2),

		"rat": Enemy.new("Rat", 15)
			.set_texture("res://images/vermin.png", Vector2(4, 0))
			.set_sprite_scale(Vector2(1.5, 1.5))
			.set_death_sfx(load("res://audio/rat_die.mp3"))
			.add_attack(enemy_attacks["bite"], 1)
			.set_no_item_weight(3)
			.add_item_drop(ItemTable.get_item_with_id("rat_tail"), 1)
			.set_item_rolls(2),
		
		"skeleton": Enemy.new("Skeleton", 30)
			.set_texture("res://images/undead.png", Vector2(3, 1))
			.set_sprite_scale(Vector2(1.5, 1.5))
			.set_death_sfx(load("res://audio/skeleton_die.mp3"))
			.add_attack(enemy_attacks["skeleton_claw"], 1)
			.set_no_item_weight(4)
			.add_item_drop(ItemTable.get_item_with_id("sword_bronze"), 1)
			.add_item_drop(ItemTable.get_item_with_id("shield_bronze"), 1)
			.set_item_rolls(3),

		"zombie": Enemy.new("Zombie", 30)
			.set_texture("res://images/undead.png", Vector2(4, 2))
			.set_sprite_scale(Vector2(1.5, 1.5))
			.set_death_sfx(load("res://audio/zombie_die.mp3"))
			.add_attack(enemy_attacks["zombie_claw"], 1)
			.set_no_item_weight(3)
			.add_item_drop(ItemTable.get_item_with_id("helmet_bronze"), 1)
			.add_item_drop(ItemTable.get_item_with_id("chestplate_bronze"), 1)
			.add_item_drop(ItemTable.get_item_with_id("boots_bronze"), 1)
			.set_item_rolls(3),

		"ominous_hand": Enemy.new("Ominous Hand", 70)
			.set_texture("res://images/undead.png", Vector2(0, 0))
			.set_sprite_scale(Vector2(1.5, 1.5))
			.add_attack(enemy_attacks["hand_psionic_blast"], 1)
			.add_attack(enemy_attacks["hand_shove"], 4)
	}
